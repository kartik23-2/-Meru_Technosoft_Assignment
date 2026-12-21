import 'dart:async';

import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';

import '../../core/config/app_constants.dart';
import '../../core/network/connectivity_service.dart';
import '../../domain/entities/app_failure.dart';
import '../../domain/entities/contact.dart';
import '../../domain/entities/paginated_result.dart';
import '../../domain/entities/sync_operation.dart';
import '../../domain/repositories/contacts_repository.dart';
import '../datasources/local/contacts_local_data_source.dart';
import '../datasources/remote/contacts_remote_data_source.dart';
import '../sync/sync_engine.dart';

/// Concrete offline-first implementation of [ContactsRepository].
///
/// Every read stream comes strictly from Drift SQLite. Network calls reconcile
/// remote data into SQLite while preserving pending local edits/deletes.
class ContactsRepositoryImpl implements ContactsRepository {
  ContactsRepositoryImpl({
    required ContactsLocalDataSource localDataSource,
    required ContactsRemoteDataSource remoteDataSource,
    required ConnectivityService connectivityService,
    required SyncEngine syncEngine,
    Uuid uuid = const Uuid(),
    DateTime Function()? clock,
  })  : _local = localDataSource,
        _remote = remoteDataSource,
        _connectivity = connectivityService,
        _syncEngine = syncEngine,
        _uuid = uuid,
        _clock = clock ?? DateTime.now;

  final ContactsLocalDataSource _local;
  final ContactsRemoteDataSource _remote;
  final ConnectivityService _connectivity;
  final SyncEngine _syncEngine;
  final Uuid _uuid;
  final DateTime Function() _clock;

  CancelToken? _activeSearchCancelToken;
  int _latestSearchRequestId = 0;

  @override
  Stream<List<Contact>> watchContacts({
    String query = '',
    ContactSortOption sort = ContactSortOption.defaultOrder,
  }) {
    return _local.watchContacts(query: query, sort: sort);
  }

  @override
  Stream<Contact?> watchContactById(String localId) {
    return _local.watchContactById(localId);
  }

  @override
  Stream<SyncSummary> watchSyncSummary() {
    late final StreamController<SyncSummary> controller;
    QueueCounts latestQueue = const QueueCounts();
    bool latestSyncing = _syncEngine.isSyncing;
    bool latestOnline = _syncEngine.isOnline;

    StreamSubscription<QueueCounts>? queueSub;
    StreamSubscription<bool>? syncingSub;
    StreamSubscription<bool>? onlineSub;

    void emit() {
      if (controller.isClosed) return;
      controller.add(
        SyncSummary(
          pendingCount: latestQueue.pendingCount,
          failedCount: latestQueue.failedCount,
          isSyncing: latestSyncing,
          isOnline: latestOnline,
          lastError: latestQueue.lastError,
        ),
      );
    }

    controller = StreamController<SyncSummary>(
      onListen: () {
        emit();
        queueSub = _local.watchQueueCounts().listen((counts) {
          latestQueue = counts;
          emit();
        });
        syncingSub = _syncEngine.onSyncingChanged.listen((syncing) {
          latestSyncing = syncing;
          emit();
        });
        onlineSub = _syncEngine.onOnlineChanged.listen((online) {
          latestOnline = online;
          emit();
        });
      },
      onCancel: () async {
        await queueSub?.cancel();
        await syncingSub?.cancel();
        await onlineSub?.cancel();
      },
    );

    return controller.stream;
  }

  @override
  Future<PaginationMeta> getPaginationMeta() => _local.getPaginationMeta();

  @override
  Future<PaginationMeta> refreshContacts() async {
    final online = await _connectivity.isOnline;
    if (!online) {
      throw const NoConnectionFailure();
    }

    final page = await _remote.fetchUsers(
      limit: AppConstants.pageSize,
      skip: 0,
    );

    final nextSkip = page.skip + page.users.length;
    final meta = PaginationMeta(
      totalRemoteCount: page.total,
      lastSyncedSkip: nextSkip,
      hasMore: nextSkip < page.total && page.users.isNotEmpty,
      lastRefreshAt: _clock(),
    );

    await _local.upsertRemoteContacts(
      page.users,
      startSortOrder: 0,
      paginationMeta: meta,
    );

    // Opportunistically flush pending mutations whenever a refresh succeeds.
    unawaited(_syncEngine.flushPending());

    return meta;
  }

  @override
  Future<PaginationMeta> loadNextPage() async {
    final currentMeta = await _local.getPaginationMeta();
    if (!currentMeta.hasMore && currentMeta.totalRemoteCount > 0) {
      return currentMeta;
    }

    final online = await _connectivity.isOnline;
    if (!online) {
      throw const NoConnectionFailure();
    }

    final skip = currentMeta.lastSyncedSkip;
    final page = await _remote.fetchUsers(
      limit: AppConstants.pageSize,
      skip: skip,
    );

    final nextSkip = skip + page.users.length;
    final meta = PaginationMeta(
      totalRemoteCount: page.total,
      lastSyncedSkip: nextSkip,
      hasMore: nextSkip < page.total && page.users.isNotEmpty,
      lastRefreshAt: currentMeta.lastRefreshAt ?? _clock(),
    );

    await _local.upsertRemoteContacts(
      page.users,
      startSortOrder: skip,
      paginationMeta: meta,
    );

    return meta;
  }

  @override
  Future<void> searchRemote(String query, {required int requestId}) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      _cancelActiveSearch();
      return;
    }

    // Track latest request sequence number and cancel any in-flight search.
    if (requestId > _latestSearchRequestId) {
      _latestSearchRequestId = requestId;
    }
    _cancelActiveSearch();

    final online = await _connectivity.isOnline;
    if (!online) return;

    final cancelToken = CancelToken();
    _activeSearchCancelToken = cancelToken;

    try {
      final page = await _remote.searchUsers(
        query: trimmed,
        limit: AppConstants.pageSize,
        skip: 0,
        cancelToken: cancelToken,
      );

      // Stale-response guard: drop results if a newer search started.
      if (requestId != _latestSearchRequestId || cancelToken.isCancelled) {
        return;
      }

      // Cache results locally without disturbing pagination sort order or meta.
      await _local.upsertRemoteContacts(page.users);
    } on CancelledFailure {
      // Expected when superseded by a newer search query.
    } on AppFailure {
      // Offline / transient search errors fall back silently to local DB stream.
    } finally {
      if (identical(_activeSearchCancelToken, cancelToken)) {
        _activeSearchCancelToken = null;
      }
    }
  }

  @override
  Future<void> refreshContactDetail(String localId) async {
    final row = await _local.getContactRowById(localId);
    if (row == null || row.serverId == null) return;
    if (row.syncStatus != SyncStatus.synced.name || row.isDeleted) return;

    final online = await _connectivity.isOnline;
    if (!online) return;

    try {
      final dto = await _remote.fetchUserById(row.serverId!);
      await _local.upsertRemoteContacts([dto]);
    } on AppFailure {
      // Keep locally cached detail visible if remote refresh fails.
    }
  }

  @override
  Future<Contact> createContact(ContactDraft draft) async {
    final localId = 'loc_${_uuid.v4()}';
    final contact = await _local.createLocalContact(
      localId: localId,
      draft: draft,
    );
    unawaited(_syncEngine.flushPending());
    return contact;
  }

  @override
  Future<Contact> updateContact(String localId, ContactDraft draft) async {
    final contact = await _local.updateLocalContact(
      localId: localId,
      draft: draft,
    );
    unawaited(_syncEngine.flushPending());
    return contact;
  }

  @override
  Future<void> deleteContact(String localId) async {
    await _local.deleteLocalContact(localId);
    unawaited(_syncEngine.flushPending());
  }

  @override
  Future<void> syncPendingChanges() => _syncEngine.flushPending();

  @override
  Future<void> retryFailedSync({String? contactLocalId}) {
    return _syncEngine.retryFailed(contactLocalId: contactLocalId);
  }

  void _cancelActiveSearch() {
    final token = _activeSearchCancelToken;
    if (token != null && !token.isCancelled) {
      token.cancel('Superseded by newer search query');
    }
    _activeSearchCancelToken = null;
  }
}
