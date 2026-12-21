import 'dart:async';

import 'package:contacts_manager/core/network/connectivity_service.dart';
import 'package:contacts_manager/data/datasources/local/app_database.dart';
import 'package:contacts_manager/data/datasources/local/contacts_local_data_source.dart';
import 'package:contacts_manager/data/datasources/remote/contacts_remote_data_source.dart';
import 'package:contacts_manager/data/repositories/contacts_repository_impl.dart';
import 'package:contacts_manager/data/sync/sync_engine.dart';
import 'package:contacts_manager/domain/entities/app_failure.dart';
import 'package:contacts_manager/domain/entities/contact.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fixtures.dart';
import '../helpers/test_database.dart';

class MockRemoteDataSource extends Mock implements ContactsRemoteDataSource {}

class StubConnectivity implements ConnectivityService {
  StubConnectivity({this.online = true});

  bool online;
  final _controller = StreamController<bool>.broadcast();

  @override
  Future<bool> get isOnline async => online;

  @override
  Stream<bool> get onStatusChanged => _controller.stream;

  @override
  void dispose() => unawaited(_controller.close());
}

void main() {
  late AppDatabase db;
  late ContactsLocalDataSource local;
  late MockRemoteDataSource remote;
  late StubConnectivity connectivity;
  late SyncEngine syncEngine;
  late ContactsRepositoryImpl repository;

  setUp(() {
    db = createTestDatabase();
    local = ContactsLocalDataSource(db, clock: () => fixtureNow);
    remote = MockRemoteDataSource();
    connectivity = StubConnectivity(online: true);
    syncEngine = SyncEngine(
      localDataSource: local,
      remoteDataSource: remote,
      connectivityService: connectivity,
      clock: () => fixtureNow,
      autoStart: false,
    );
    repository = ContactsRepositoryImpl(
      localDataSource: local,
      remoteDataSource: remote,
      connectivityService: connectivity,
      syncEngine: syncEngine,
      clock: () => fixtureNow,
    );
  });

  tearDown(() async {
    syncEngine.dispose();
    connectivity.dispose();
    await db.close();
  });

  test('first-run offline refresh throws NoConnectionFailure and stream stays empty', () async {
    connectivity.online = false;

    await expectLater(
      () => repository.refreshContacts(),
      throwsA(isA<NoConnectionFailure>()),
    );
    expect(await repository.watchContacts().first, isEmpty);
  });

  test('refresh and loadNextPage persist pages and retain page 1 on mid-pagination failure', () async {
    when(
      () => remote.fetchUsers(limit: 20, skip: 0),
    ).thenAnswer(
      (_) async => sampleUsersPage(
        users: [sampleUserDto(id: 1, firstName: 'PageOne')],
        total: 40,
        skip: 0,
        limit: 1,
      ),
    );

    final meta1 = await repository.refreshContacts();
    expect(meta1.lastSyncedSkip, 1);
    expect(meta1.hasMore, isTrue);

    when(
      () => remote.fetchUsers(limit: 20, skip: 1),
    ).thenThrow(const TimeoutFailure());

    await expectLater(
      () => repository.loadNextPage(),
      throwsA(isA<TimeoutFailure>()),
    );

    // Page 1 data stays intact in local DB.
    final cached = await repository.watchContacts().first;
    expect(cached.map((c) => c.firstName), ['PageOne']);
  });

  test('searchRemote cancels superseded request and drops stale response', () async {
    final firstStarted = Completer<void>();
    final firstCompleter = Completer<void>();
    CancelToken? firstToken;

    when(
      () => remote.searchUsers(
        query: 'em',
        limit: 20,
        skip: 0,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((invocation) async {
      firstToken = invocation.namedArguments[#cancelToken] as CancelToken;
      if (!firstStarted.isCompleted) firstStarted.complete();
      await firstCompleter.future;
      return sampleUsersPage(
        users: [sampleUserDto(id: 100, firstName: 'StaleResult')],
        total: 1,
      );
    });

    when(
      () => remote.searchUsers(
        query: 'emily',
        limit: 20,
        skip: 0,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => sampleUsersPage(
        users: [sampleUserDto(id: 200, firstName: 'FreshEmily')],
        total: 1,
      ),
    );

    final firstFuture = repository.searchRemote('em', requestId: 1);
    await firstStarted.future;

    final secondFuture = repository.searchRemote('emily', requestId: 2);
    await secondFuture;

    expect(firstToken?.isCancelled, isTrue);

    firstCompleter.complete();
    await firstFuture;

    final contacts = await repository.watchContacts().first;
    expect(contacts.map((c) => c.firstName), ['FreshEmily']);
  });

  test('offline CRUD updates local stream immediately without remote call', () async {
    connectivity.online = false;

    final created = await repository.createContact(
      sampleDraft(firstName: 'OfflineOne'),
    );
    expect(created.syncStatus, SyncStatus.pending);
    expect(
      (await repository.watchContacts().first).map((c) => c.firstName),
      ['OfflineOne'],
    );

    await repository.updateContact(
      created.localId,
      sampleDraft(firstName: 'OfflineEdited'),
    );
    expect(
      (await repository.watchContacts().first).map((c) => c.firstName),
      ['OfflineEdited'],
    );

    await repository.deleteContact(created.localId);
    expect(await repository.watchContacts().first, isEmpty);
    verifyNever(() => remote.createUser(any()));
  });
}
