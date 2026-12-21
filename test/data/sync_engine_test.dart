import 'dart:async';

import 'package:contacts_manager/core/network/connectivity_service.dart';
import 'package:contacts_manager/data/datasources/local/app_database.dart';
import 'package:contacts_manager/data/datasources/local/contacts_local_data_source.dart';
import 'package:contacts_manager/data/datasources/remote/contacts_remote_data_source.dart';
import 'package:contacts_manager/data/sync/backoff_calculator.dart';
import 'package:contacts_manager/data/sync/sync_engine.dart';
import 'package:contacts_manager/domain/entities/app_failure.dart';
import 'package:contacts_manager/domain/entities/contact.dart';
import 'package:contacts_manager/domain/entities/sync_operation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fixtures.dart';
import '../helpers/test_database.dart';

class MockRemoteDataSource extends Mock implements ContactsRemoteDataSource {}

class FakeConnectivityService implements ConnectivityService {
  FakeConnectivityService({bool initialOnline = true})
      : _online = initialOnline;

  final StreamController<bool> _controller = StreamController<bool>.broadcast();
  bool _online;

  void setOnline(bool online) {
    _online = online;
    _controller.add(online);
  }

  @override
  Future<bool> get isOnline async => _online;

  @override
  Stream<bool> get onStatusChanged => _controller.stream;

  @override
  void dispose() {
    unawaited(_controller.close());
  }
}

void main() {
  late AppDatabase db;
  late ContactsLocalDataSource local;
  late MockRemoteDataSource remote;
  late FakeConnectivityService connectivity;
  late SyncEngine engine;
  late DateTime now;

  setUp(() {
    db = createTestDatabase();
    now = fixtureNow;
    local = ContactsLocalDataSource(db, clock: () => now);
    remote = MockRemoteDataSource();
    connectivity = FakeConnectivityService(initialOnline: true);
    engine = SyncEngine(
      localDataSource: local,
      remoteDataSource: remote,
      connectivityService: connectivity,
      backoffCalculator: const BackoffCalculator(
        baseDelay: Duration(seconds: 2),
        maxDelay: Duration(seconds: 60),
      ),
      clock: () => now,
      autoStart: false,
    );
  });

  tearDown(() async {
    engine.dispose();
    connectivity.dispose();
    await db.close();
  });

  test('does not hit remote while offline and keeps queue pending', () async {
    connectivity.setOnline(false);
    await local.createLocalContact(localId: 'loc_1', draft: sampleDraft());

    await engine.flushPending();

    verifyNever(() => remote.createUser(any()));
    final queue = await local.getDuePendingQueueItems(now);
    expect(queue, hasLength(1));
  });

  test('two offline creates syncing to duplicate DummyJSON id 209 do not collide', () async {
    await local.createLocalContact(
      localId: 'loc_a',
      draft: sampleDraft(firstName: 'Alpha'),
    );
    await local.createLocalContact(
      localId: 'loc_b',
      draft: sampleDraft(firstName: 'Beta'),
    );

    when(() => remote.createUser(any())).thenAnswer(
      (_) async => sampleUserDto(id: 209),
    );

    await engine.flushPending();

    final contacts = await local.watchContacts().first;
    expect(contacts, hasLength(2));
    expect(contacts.every((c) => c.syncStatus == SyncStatus.synced), isTrue);
    expect(contacts.every((c) => c.serverId == 209), isTrue);
    expect(await local.getDuePendingQueueItems(now), isEmpty);
  });

  test('retries transient 500 with exponential backoff and fails after maxAttempts', () async {
    await local.createLocalContact(localId: 'loc_retry', draft: sampleDraft());
    when(() => remote.createUser(any())).thenThrow(
      const ServerFailure('Service unavailable', statusCode: 500),
    );

    // Attempt 1 -> next retry in 2s.
    await engine.flushPending();
    var item = (await db.select(db.syncQueueTable).get()).single;
    expect(item.attemptCount, 1);
    expect(item.status, SyncQueueStatus.pending.name);
    expect(
      item.nextRetryAt,
      now.add(const Duration(seconds: 2)).millisecondsSinceEpoch,
    );

    // Not due yet at +1s.
    now = now.add(const Duration(seconds: 1));
    await engine.flushPending();
    verify(() => remote.createUser(any())).called(1);

    // Drive remaining attempts to reach maxAttempts (5).
    for (var expectedAttempt = 2; expectedAttempt <= 5; expectedAttempt++) {
      now = now.add(const Duration(minutes: 2));
      await engine.flushPending();
      item = (await db.select(db.syncQueueTable).get()).single;
      expect(item.attemptCount, expectedAttempt);
    }

    expect(item.status, SyncQueueStatus.failed.name);
    final row = await local.getContactRowById('loc_retry');
    expect(row?.syncStatus, SyncStatus.failed.name);
    expect(row?.syncError, 'Service unavailable');

    // Manual retry resets state and succeeds.
    when(() => remote.createUser(any())).thenAnswer(
      (_) async => sampleUserDto(id: 209),
    );
    await engine.retryFailed(contactLocalId: 'loc_retry');

    final syncedRow = await local.getContactRowById('loc_retry');
    expect(syncedRow?.syncStatus, SyncStatus.synced.name);
    expect(await db.select(db.syncQueueTable).get(), isEmpty);
  });

  test('non-retryable 400 marks item failed immediately', () async {
    await local.createLocalContact(localId: 'loc_400', draft: sampleDraft());
    when(() => remote.createUser(any())).thenThrow(
      const ServerFailure('Bad request', statusCode: 400),
    );

    await engine.flushPending();

    final item = (await db.select(db.syncQueueTable).get()).single;
    expect(item.status, SyncQueueStatus.failed.name);
    expect(item.attemptCount, 1);
  });

  test('stops cleanly when connectivity drops mid-sync preserving remaining items', () async {
    await local.createLocalContact(
      localId: 'loc_1',
      draft: sampleDraft(firstName: 'First'),
    );
    await local.createLocalContact(
      localId: 'loc_2',
      draft: sampleDraft(firstName: 'Second'),
    );

    when(() => remote.createUser(any())).thenAnswer((invocation) async {
      // Simulate dropping connection right after item 1 completes.
      connectivity.setOnline(false);
      return sampleUserDto(id: 209);
    });

    await engine.flushPending();

    verify(() => remote.createUser(any())).called(1);
    final row1 = await local.getContactRowById('loc_1');
    final row2 = await local.getContactRowById('loc_2');
    expect(row1?.syncStatus, SyncStatus.synced.name);
    expect(row2?.syncStatus, SyncStatus.pending.name);
  });

  test('auto-flushes queue when connectivity transitions offline -> online', () async {
    connectivity.setOnline(false);
    engine.start();
    await local.createLocalContact(localId: 'loc_auto', draft: sampleDraft());

    when(() => remote.createUser(any())).thenAnswer(
      (_) async => sampleUserDto(id: 209),
    );

    connectivity.setOnline(true);
    await Future<void>.delayed(const Duration(milliseconds: 50));

    final row = await local.getContactRowById('loc_auto');
    expect(row?.syncStatus, SyncStatus.synced.name);
  });
}
