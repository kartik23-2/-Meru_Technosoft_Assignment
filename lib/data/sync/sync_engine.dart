import 'dart:async';
import 'dart:convert';

import '../../core/network/connectivity_service.dart';
import '../../domain/entities/app_failure.dart';
import '../../domain/entities/sync_operation.dart';
import '../datasources/local/contacts_local_data_source.dart';
import '../datasources/remote/contacts_remote_data_source.dart';
import 'backoff_calculator.dart';

/// Single-flight background sync processor for the persistent `sync_queue`.
///
/// - Automatically flushes pending items when connectivity returns.
/// - Retries transient failures using exponential backoff.
/// - Stops cleanly if connectivity drops mid-sync so remaining items stay intact.
/// - Transitions exhausted/non-retryable items to `failed` so the UI surfaces
///   them with a manual retry control.
class SyncEngine {
  SyncEngine({
    required ContactsLocalDataSource localDataSource,
    required ContactsRemoteDataSource remoteDataSource,
    required ConnectivityService connectivityService,
    BackoffCalculator backoffCalculator = const BackoffCalculator(),
    DateTime Function()? clock,
    bool autoStart = true,
  })  : _local = localDataSource,
        _remote = remoteDataSource,
        _connectivity = connectivityService,
        _backoff = backoffCalculator,
        _clock = clock ?? DateTime.now {
    _isSyncingController = StreamController<bool>.broadcast();
    _isOnlineController = StreamController<bool>.broadcast();
    if (autoStart) {
      start();
    }
  }

  final ContactsLocalDataSource _local;
  final ContactsRemoteDataSource _remote;
  final ConnectivityService _connectivity;
  final BackoffCalculator _backoff;
  final DateTime Function() _clock;

  late final StreamController<bool> _isSyncingController;
  late final StreamController<bool> _isOnlineController;
  StreamSubscription<bool>? _connectivitySubscription;
  Timer? _retryTimer;

  bool _isSyncing = false;
  bool _isOnline = true;
  bool _disposed = false;
  bool _started = false;

  bool get isSyncing => _isSyncing;
  bool get isOnline => _isOnline;
  Stream<bool> get onSyncingChanged => _isSyncingController.stream;
  Stream<bool> get onOnlineChanged => _isOnlineController.stream;

  void start() {
    if (_started || _disposed) return;
    _started = true;

    _connectivitySubscription = _connectivity.onStatusChanged.listen((online) {
      _setOnline(online);
      if (online) {
        unawaited(flushPending());
      } else {
        _cancelRetryTimer();
      }
    });

    unawaited(_initConnectivityAndFlush());
  }

  Future<void> _initConnectivityAndFlush() async {
    final online = await _connectivity.isOnline;
    if (_disposed) return;
    _setOnline(online);
    if (online) {
      await flushPending();
    }
  }

  /// Flushes all due pending queue entries in FIFO order.
  Future<void> flushPending() async {
    if (_disposed || _isSyncing) return;

    final online = await _connectivity.isOnline;
    _setOnline(online);
    if (!online) return;

    _cancelRetryTimer();
    _setSyncing(true);

    try {
      final dueItems = await _local.getDuePendingQueueItems(_clock());
      for (final item in dueItems) {
        if (_disposed) break;

        final stillOnline = await _connectivity.isOnline;
        _setOnline(stillOnline);
        if (!stillOnline) {
          // Connection dropped mid-sync: stop cleanly and keep remaining items.
          break;
        }

        final shouldStop = await _processItem(item);
        if (shouldStop) break;
      }
    } finally {
      _setSyncing(false);
      await _scheduleNextRetryIfNeeded();
    }
  }

  /// Resets failed/delayed items (optionally for one contact) and flushes now.
  Future<void> retryFailed({String? contactLocalId}) async {
    await _local.resetFailedItems(contactLocalId: contactLocalId);
    await flushPending();
  }

  /// Returns `true` if flushing the remainder of the batch should stop
  /// (e.g., connectivity dropped).
  Future<bool> _processItem(SyncQueueItem item) async {
    try {
      switch (item.operation) {
        case SyncOperationType.create:
          final payload = _decodePayload(item.payloadJson);
          final created = await _remote.createUser(payload);
          await _local.markQueueItemSucceeded(
            item: item,
            assignedServerId: created.id,
          );
          return false;

        case SyncOperationType.update:
          final contactRow = await _local.getContactRowById(item.contactLocalId);
          final serverId = contactRow?.serverId;
          final payload = _decodePayload(item.payloadJson);
          if (serverId == null) {
            // Defensive recovery: treat as create if serverId is missing.
            final created = await _remote.createUser(payload);
            await _local.markQueueItemSucceeded(
              item: item,
              assignedServerId: created.id,
            );
          } else {
            await _remote.updateUser(serverId, payload);
            await _local.markQueueItemSucceeded(item: item);
          }
          return false;

        case SyncOperationType.delete:
          final contactRow = await _local.getContactRowById(item.contactLocalId);
          final payload = _decodePayload(item.payloadJson);
          final serverId = contactRow?.serverId ?? (payload['serverId'] as int?);
          if (serverId != null) {
            await _remote.deleteUser(serverId);
          }
          await _local.markQueueItemSucceeded(item: item);
          return false;
      }
    } on AppFailure catch (failure) {
      final attempt = item.attemptCount + 1;
      final isTerminal = failure is ServerFailure && !failure.isRetryable;
      final now = _clock();
      final nextRetry = isTerminal || attempt >= item.maxAttempts
          ? null
          : _backoff.nextRetryTime(now: now, attemptCount: attempt);

      await _local.markQueueItemFailed(
        item: item,
        attemptCount: attempt,
        errorMessage: failure.message,
        nextRetryAt: nextRetry,
        isTerminal: isTerminal,
      );

      if (failure is NoConnectionFailure) {
        _setOnline(false);
        return true;
      }
      return false;
    } catch (error) {
      final attempt = item.attemptCount + 1;
      final now = _clock();
      final nextRetry = attempt >= item.maxAttempts
          ? null
          : _backoff.nextRetryTime(now: now, attemptCount: attempt);

      await _local.markQueueItemFailed(
        item: item,
        attemptCount: attempt,
        errorMessage: 'Unexpected sync error.',
        nextRetryAt: nextRetry,
        isTerminal: false,
      );
      return false;
    }
  }

  Map<String, dynamic> _decodePayload(String payloadJson) {
    final decoded = jsonDecode(payloadJson);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    return const <String, dynamic>{};
  }

  Future<void> _scheduleNextRetryIfNeeded() async {
    if (_disposed || !_isOnline) return;
    _cancelRetryTimer();

    final earliest = await _local.getEarliestPendingRetryTime();
    if (earliest == null || _disposed) return;

    final now = _clock();
    final delay = earliest.isAfter(now) ? earliest.difference(now) : Duration.zero;
    _retryTimer = Timer(delay, () {
      if (!_disposed) {
        unawaited(flushPending());
      }
    });
  }

  void _setSyncing(bool value) {
    if (_isSyncing == value) return;
    _isSyncing = value;
    if (!_isSyncingController.isClosed) {
      _isSyncingController.add(value);
    }
  }

  void _setOnline(bool value) {
    if (_isOnline == value) return;
    _isOnline = value;
    if (!_isOnlineController.isClosed) {
      _isOnlineController.add(value);
    }
  }

  void _cancelRetryTimer() {
    _retryTimer?.cancel();
    _retryTimer = null;
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _cancelRetryTimer();
    unawaited(_connectivitySubscription?.cancel());
    unawaited(_isSyncingController.close());
    unawaited(_isOnlineController.close());
  }
}
