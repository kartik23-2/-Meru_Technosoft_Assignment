import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

/// Abstraction over platform network connectivity so repositories and the
/// sync engine remain unit-testable without platform channels.
abstract interface class ConnectivityService {
  /// Returns `true` when at least one network interface is active.
  Future<bool> get isOnline;

  /// Broadcast stream emitting `true`/`false` whenever connectivity changes.
  Stream<bool> get onStatusChanged;

  void dispose();
}

class ConnectivityPlusService implements ConnectivityService {
  ConnectivityPlusService([Connectivity? connectivity])
      : _connectivity = connectivity ?? Connectivity() {
    _controller = StreamController<bool>.broadcast();
    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      final online = _hasConnection(results);
      _lastKnownOnline = online;
      if (!_controller.isClosed) {
        _controller.add(online);
      }
    });
  }

  final Connectivity _connectivity;
  late final StreamController<bool> _controller;
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  bool? _lastKnownOnline;

  @override
  Future<bool> get isOnline async {
    try {
      final results = await _connectivity.checkConnectivity();
      final online = _hasConnection(results);
      _lastKnownOnline = online;
      return online;
    } catch (_) {
      return _lastKnownOnline ?? true;
    }
  }

  @override
  Stream<bool> get onStatusChanged => _controller.stream;

  bool _hasConnection(List<ConnectivityResult> results) {
    return results.any((result) => result != ConnectivityResult.none);
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    unawaited(_controller.close());
  }
}
