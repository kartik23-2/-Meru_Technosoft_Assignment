import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/datasources/local/app_database.dart';
import '../../data/datasources/local/contacts_local_data_source.dart';
import '../../data/datasources/remote/contacts_remote_data_source.dart';
import '../../data/repositories/contacts_repository_impl.dart';
import '../../data/sync/backoff_calculator.dart';
import '../../data/sync/sync_engine.dart';
import '../../domain/repositories/contacts_repository.dart';
import '../../domain/usecases/contacts_usecases.dart';
import '../network/connectivity_service.dart';
import '../network/dio_client.dart';

/// Overridden at bootstrap in `main.dart` (and in tests when needed).
final sharedPreferencesProvider = Provider<SharedPreferences?>((ref) => null);

final dioProvider = Provider<Dio>((ref) {
  final dio = createDioClient();
  ref.onDispose(() => dio.close(force: true));
  return dio;
});

final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  final service = ConnectivityPlusService();
  ref.onDispose(service.dispose);
  return service;
});

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

final contactsLocalDataSourceProvider = Provider<ContactsLocalDataSource>((ref) {
  return ContactsLocalDataSource(ref.watch(appDatabaseProvider));
});

final contactsRemoteDataSourceProvider = Provider<ContactsRemoteDataSource>((ref) {
  return ContactsRemoteDataSourceImpl(ref.watch(dioProvider));
});

final backoffCalculatorProvider = Provider<BackoffCalculator>((ref) {
  return const BackoffCalculator();
});

final syncEngineProvider = Provider<SyncEngine>((ref) {
  final engine = SyncEngine(
    localDataSource: ref.watch(contactsLocalDataSourceProvider),
    remoteDataSource: ref.watch(contactsRemoteDataSourceProvider),
    connectivityService: ref.watch(connectivityServiceProvider),
    backoffCalculator: ref.watch(backoffCalculatorProvider),
  );
  ref.onDispose(engine.dispose);
  return engine;
});

final contactsRepositoryProvider = Provider<ContactsRepository>((ref) {
  return ContactsRepositoryImpl(
    localDataSource: ref.watch(contactsLocalDataSourceProvider),
    remoteDataSource: ref.watch(contactsRemoteDataSourceProvider),
    connectivityService: ref.watch(connectivityServiceProvider),
    syncEngine: ref.watch(syncEngineProvider),
  );
});

// Use cases
final watchContactsUseCaseProvider = Provider<WatchContactsUseCase>((ref) {
  return WatchContactsUseCase(ref.watch(contactsRepositoryProvider));
});

final watchContactByIdUseCaseProvider = Provider<WatchContactByIdUseCase>((ref) {
  return WatchContactByIdUseCase(ref.watch(contactsRepositoryProvider));
});

final watchSyncSummaryUseCaseProvider = Provider<WatchSyncSummaryUseCase>((ref) {
  return WatchSyncSummaryUseCase(ref.watch(contactsRepositoryProvider));
});

final getPaginationMetaUseCaseProvider = Provider<GetPaginationMetaUseCase>((ref) {
  return GetPaginationMetaUseCase(ref.watch(contactsRepositoryProvider));
});

final refreshContactsUseCaseProvider = Provider<RefreshContactsUseCase>((ref) {
  return RefreshContactsUseCase(ref.watch(contactsRepositoryProvider));
});

final loadNextPageUseCaseProvider = Provider<LoadNextPageUseCase>((ref) {
  return LoadNextPageUseCase(ref.watch(contactsRepositoryProvider));
});

final searchContactsRemoteUseCaseProvider =
    Provider<SearchContactsRemoteUseCase>((ref) {
  return SearchContactsRemoteUseCase(ref.watch(contactsRepositoryProvider));
});

final refreshContactDetailUseCaseProvider =
    Provider<RefreshContactDetailUseCase>((ref) {
  return RefreshContactDetailUseCase(ref.watch(contactsRepositoryProvider));
});

final createContactUseCaseProvider = Provider<CreateContactUseCase>((ref) {
  return CreateContactUseCase(ref.watch(contactsRepositoryProvider));
});

final updateContactUseCaseProvider = Provider<UpdateContactUseCase>((ref) {
  return UpdateContactUseCase(ref.watch(contactsRepositoryProvider));
});

final deleteContactUseCaseProvider = Provider<DeleteContactUseCase>((ref) {
  return DeleteContactUseCase(ref.watch(contactsRepositoryProvider));
});

final syncPendingChangesUseCaseProvider =
    Provider<SyncPendingChangesUseCase>((ref) {
  return SyncPendingChangesUseCase(ref.watch(contactsRepositoryProvider));
});

final retryFailedSyncUseCaseProvider = Provider<RetryFailedSyncUseCase>((ref) {
  return RetryFailedSyncUseCase(ref.watch(contactsRepositoryProvider));
});
