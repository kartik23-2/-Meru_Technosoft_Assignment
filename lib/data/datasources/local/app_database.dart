import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

@DataClassName('ContactRow')
@TableIndex(name: 'idx_contacts_full_name_lower', columns: {#fullNameLower})
@TableIndex(name: 'idx_contacts_email', columns: {#email})
@TableIndex(name: 'idx_contacts_sync_status', columns: {#syncStatus})
@TableIndex(name: 'idx_contacts_is_deleted', columns: {#isDeleted})
@TableIndex(name: 'idx_contacts_server_id', columns: {#serverId})
class ContactsTable extends Table {
  @override
  String get tableName => 'contacts';

  TextColumn get localId => text()();
  IntColumn get serverId => integer().nullable()();
  TextColumn get firstName => text()();
  TextColumn get lastName => text().withDefault(const Constant(''))();
  TextColumn get fullNameLower => text()();
  TextColumn get email => text().withDefault(const Constant(''))();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get username => text().nullable()();
  IntColumn get age => integer().nullable()();
  TextColumn get gender => text().nullable()();
  TextColumn get birthDate => text().nullable()();
  TextColumn get bloodGroup => text().nullable()();
  TextColumn get imageUrl => text().nullable()();
  TextColumn get university => text().nullable()();
  TextColumn get companyName => text().nullable()();
  TextColumn get companyTitle => text().nullable()();
  TextColumn get companyDepartment => text().nullable()();
  TextColumn get addressStreet => text().nullable()();
  TextColumn get addressCity => text().nullable()();
  TextColumn get addressState => text().nullable()();
  TextColumn get addressPostalCode => text().nullable()();
  TextColumn get addressCountry => text().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  TextColumn get syncError => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  BoolColumn get isLocalOnly => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().nullable()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {localId};
}

@DataClassName('SyncQueueRow')
@TableIndex(name: 'idx_sync_queue_contact', columns: {#contactLocalId})
@TableIndex(name: 'idx_sync_queue_status_retry', columns: {#status, #nextRetryAt})
class SyncQueueTable extends Table {
  @override
  String get tableName => 'sync_queue';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get contactLocalId => text()();
  TextColumn get operation => text()();
  TextColumn get payloadJson => text()();
  IntColumn get attemptCount => integer().withDefault(const Constant(0))();
  IntColumn get maxAttempts => integer().withDefault(const Constant(5))();
  IntColumn get nextRetryAt => integer().nullable()();
  TextColumn get lastError => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
}

@DataClassName('PaginationMetaRow')
class PaginationMetaTable extends Table {
  @override
  String get tableName => 'pagination_meta';

  IntColumn get id => integer()();
  IntColumn get totalRemoteCount => integer().withDefault(const Constant(0))();
  IntColumn get lastSyncedSkip => integer().withDefault(const Constant(0))();
  BoolColumn get hasMore => boolean().withDefault(const Constant(true))();
  IntColumn get lastRefreshAt => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    ContactsTable,
    SyncQueueTable,
    PaginationMetaTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'contacts_manager_db');
  }
}
