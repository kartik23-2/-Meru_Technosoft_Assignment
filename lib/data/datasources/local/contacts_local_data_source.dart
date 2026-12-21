import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/config/app_constants.dart';
import '../../../domain/entities/contact.dart';
import '../../../domain/entities/paginated_result.dart';
import '../../../domain/entities/sync_operation.dart';
import '../../models/contact_mapper.dart';
import '../../models/user_dto.dart';
import 'app_database.dart';

/// Aggregated counts derived reactively from the local `sync_queue` table.
class QueueCounts {
  const QueueCounts({
    this.pendingCount = 0,
    this.failedCount = 0,
    this.lastError,
  });

  final int pendingCount;
  final int failedCount;
  final String? lastError;
}

/// Local SQLite data source backed by Drift.
///
/// Acts as the single source of truth for all UI reads and encapsulates
/// atomic offline mutation coalescing inside database transactions.
class ContactsLocalDataSource {
  ContactsLocalDataSource(
    this._db, {
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final AppDatabase _db;
  final DateTime Function() _clock;

  static const int _paginationRowId = 1;

  Stream<List<Contact>> watchContacts({
    String query = '',
    ContactSortOption sort = ContactSortOption.defaultOrder,
  }) {
    final trimmed = query.trim().toLowerCase();
    final select = _db.select(_db.contactsTable)
      ..where((t) {
        final notDeleted = t.isDeleted.equals(false);
        if (trimmed.isEmpty) return notDeleted;
        final pattern = '%$trimmed%';
        return notDeleted &
            (t.fullNameLower.like(pattern) | t.email.lower().like(pattern));
      })
      ..orderBy([
        (t) {
          switch (sort) {
            case ContactSortOption.defaultOrder:
              // Local-only contacts (sortOrder < 0) stay pinned at top.
              return OrderingTerm(
                expression: t.sortOrder.isNull(),
                mode: OrderingMode.asc,
              );
            case ContactSortOption.nameAsc:
              return OrderingTerm.asc(t.fullNameLower);
            case ContactSortOption.cityAsc:
              return OrderingTerm(
                expression: t.addressCity.isNull(),
                mode: OrderingMode.asc,
              );
          }
        },
        (t) {
          switch (sort) {
            case ContactSortOption.defaultOrder:
              return OrderingTerm.asc(t.sortOrder);
            case ContactSortOption.nameAsc:
              return OrderingTerm.desc(t.updatedAt);
            case ContactSortOption.cityAsc:
              return OrderingTerm.asc(t.addressCity.lower());
          }
        },
        (t) => OrderingTerm.desc(t.updatedAt),
      ]);

    return select.watch().map((rows) => rows.map(ContactMapper.fromRow).toList());
  }

  Stream<Contact?> watchContactById(String localId) {
    final select = _db.select(_db.contactsTable)
      ..where((t) => t.localId.equals(localId) & t.isDeleted.equals(false));
    return select.watchSingleOrNull().map(
          (row) => row == null ? null : ContactMapper.fromRow(row),
        );
  }

  Future<ContactRow?> getContactRowById(String localId) {
    return (_db.select(_db.contactsTable)
          ..where((t) => t.localId.equals(localId)))
        .getSingleOrNull();
  }

  Future<PaginationMeta> getPaginationMeta() async {
    final row = await (_db.select(_db.paginationMetaTable)
          ..where((t) => t.id.equals(_paginationRowId)))
        .getSingleOrNull();
    return ContactMapper.paginationFromRow(row);
  }

  Future<void> savePaginationMeta(PaginationMeta meta) async {
    await _db.into(_db.paginationMetaTable).insertOnConflictUpdate(
          PaginationMetaTableCompanion.insert(
            id: const Value(_paginationRowId),
            totalRemoteCount: Value(meta.totalRemoteCount),
            lastSyncedSkip: Value(meta.lastSyncedSkip),
            hasMore: Value(meta.hasMore),
            lastRefreshAt: Value(meta.lastRefreshAt?.millisecondsSinceEpoch),
          ),
        );
  }

  /// Merges remote contacts into SQLite without overwriting records that have
  /// pending or failed local mutations or local tombstones (`isDeleted = true`).
  Future<void> upsertRemoteContacts(
    List<UserDto> users, {
    int? startSortOrder,
    PaginationMeta? paginationMeta,
  }) async {
    final now = _clock();
    await _db.transaction(() async {
      for (var i = 0; i < users.length; i++) {
        final dto = users[i];
        final localId = ContactMapper.serverLocalId(dto.id);
        final existing = await getContactRowById(localId);

        if (existing != null) {
          final hasLocalConflict = existing.isDeleted ||
              existing.syncStatus != SyncStatus.synced.name;
          if (hasLocalConflict) {
            // Local pending/failed edit or delete wins over stale remote data.
            continue;
          }
        }

        final sortOrder =
            startSortOrder != null ? startSortOrder + i : existing?.sortOrder;

        await _db.into(_db.contactsTable).insertOnConflictUpdate(
              ContactMapper.dtoToCompanion(
                dto,
                sortOrder: sortOrder,
                updatedAt: now,
              ),
            );
      }

      if (paginationMeta != null) {
        await savePaginationMeta(paginationMeta);
      }
    });
  }

  /// Inserts a newly created contact locally and enqueues a `CREATE` operation.
  Future<Contact> createLocalContact({
    required String localId,
    required ContactDraft draft,
  }) async {
    final now = _clock();
    final nowMs = now.millisecondsSinceEpoch;
    final payload = ContactMapper.draftToApiPayload(draft);

    final row = await _db.transaction(() async {
      final companion = ContactsTableCompanion.insert(
        localId: localId,
        serverId: const Value(null),
        firstName: draft.firstName.trim(),
        lastName: Value(draft.lastName.trim()),
        fullNameLower:
            ContactMapper.computeFullNameLower(draft.firstName, draft.lastName),
        email: Value(draft.email.trim()),
        phone: Value(draft.phone.trim()),
        companyName: Value(ContactMapper.cleanNullable(draft.companyName)),
        companyTitle: Value(ContactMapper.cleanNullable(draft.companyTitle)),
        addressCity: Value(ContactMapper.cleanNullable(draft.addressCity)),
        addressCountry:
            Value(ContactMapper.cleanNullable(draft.addressCountry)),
        syncStatus: Value(SyncStatus.pending.name),
        syncError: const Value(null),
        isDeleted: const Value(false),
        isLocalOnly: const Value(true),
        sortOrder: const Value(-1),
        updatedAt: nowMs,
      );

      await _db.into(_db.contactsTable).insert(companion);

      await _db.into(_db.syncQueueTable).insert(
            SyncQueueTableCompanion.insert(
              contactLocalId: localId,
              operation: SyncOperationType.create.name,
              payloadJson: jsonEncode(payload),
              maxAttempts: const Value(AppConstants.syncMaxAttempts),
              status: Value(SyncQueueStatus.pending.name),
              createdAt: nowMs,
              updatedAt: nowMs,
            ),
          );

      return (await getContactRowById(localId))!;
    });

    return ContactMapper.fromRow(row);
  }

  /// Updates a contact locally and coalesces with any existing queue entry:
  /// - `CREATE` (pending/failed) + `UPDATE` => merge payload into `CREATE`.
  /// - `UPDATE` (pending/failed) + `UPDATE` => overwrite payload, reset retry.
  /// - *(none)* + `UPDATE` => enqueue a new `UPDATE`.
  Future<Contact> updateLocalContact({
    required String localId,
    required ContactDraft draft,
  }) async {
    final now = _clock();
    final nowMs = now.millisecondsSinceEpoch;
    final payload = ContactMapper.draftToApiPayload(draft);
    final payloadJson = jsonEncode(payload);

    final row = await _db.transaction(() async {
      final existing = await getContactRowById(localId);
      if (existing == null || existing.isDeleted) {
        throw StateError('Contact $localId does not exist.');
      }

      await (_db.update(_db.contactsTable)
            ..where((t) => t.localId.equals(localId)))
          .write(
        ContactsTableCompanion(
          firstName: Value(draft.firstName.trim()),
          lastName: Value(draft.lastName.trim()),
          fullNameLower: Value(
            ContactMapper.computeFullNameLower(draft.firstName, draft.lastName),
          ),
          email: Value(draft.email.trim()),
          phone: Value(draft.phone.trim()),
          companyName: Value(ContactMapper.cleanNullable(draft.companyName)),
          companyTitle: Value(ContactMapper.cleanNullable(draft.companyTitle)),
          addressCity: Value(ContactMapper.cleanNullable(draft.addressCity)),
          addressCountry:
              Value(ContactMapper.cleanNullable(draft.addressCountry)),
          syncStatus: Value(SyncStatus.pending.name),
          syncError: const Value(null),
          updatedAt: Value(nowMs),
        ),
      );

      final existingQueue = await _getLatestQueueRow(localId);
      if (existingQueue != null) {
        final existingOp = SyncOperationType.fromStorage(existingQueue.operation);
        final nextOp = existingOp == SyncOperationType.create
            ? SyncOperationType.create
            : SyncOperationType.update;

        await (_db.update(_db.syncQueueTable)
              ..where((t) => t.id.equals(existingQueue.id)))
            .write(
          SyncQueueTableCompanion(
            operation: Value(nextOp.name),
            payloadJson: Value(payloadJson),
            attemptCount: const Value(0),
            nextRetryAt: const Value(null),
            lastError: const Value(null),
            status: Value(SyncQueueStatus.pending.name),
            updatedAt: Value(nowMs),
          ),
        );
      } else {
        await _db.into(_db.syncQueueTable).insert(
              SyncQueueTableCompanion.insert(
                contactLocalId: localId,
                operation: SyncOperationType.update.name,
                payloadJson: payloadJson,
                maxAttempts: const Value(AppConstants.syncMaxAttempts),
                status: Value(SyncQueueStatus.pending.name),
                createdAt: nowMs,
                updatedAt: nowMs,
              ),
            );
      }

      return (await getContactRowById(localId))!;
    });

    return ContactMapper.fromRow(row);
  }

  /// Optimistically deletes a contact locally with queue coalescing:
  /// - `CREATE` (not yet synced) + `DELETE` => remove queue row & purge contact.
  /// - `UPDATE` + `DELETE` => replace `UPDATE` with `DELETE` & soft-delete row.
  /// - *(none)* + `DELETE` => soft-delete row & enqueue `DELETE`.
  Future<void> deleteLocalContact(String localId) async {
    final nowMs = _clock().millisecondsSinceEpoch;

    await _db.transaction(() async {
      final existing = await getContactRowById(localId);
      if (existing == null) return;

      final existingQueue = await _getLatestQueueRow(localId);
      final existingOp = existingQueue != null
          ? SyncOperationType.fromStorage(existingQueue.operation)
          : null;

      if (existing.isLocalOnly && existingOp == SyncOperationType.create) {
        // Never existed on the server: cancel CREATE and purge locally.
        await (_db.delete(_db.syncQueueTable)
              ..where((t) => t.contactLocalId.equals(localId)))
            .go();
        await (_db.delete(_db.contactsTable)
              ..where((t) => t.localId.equals(localId)))
            .go();
        return;
      }

      if (existing.isLocalOnly && existing.serverId == null) {
        await (_db.delete(_db.syncQueueTable)
              ..where((t) => t.contactLocalId.equals(localId)))
            .go();
        await (_db.delete(_db.contactsTable)
              ..where((t) => t.localId.equals(localId)))
            .go();
        return;
      }

      await (_db.update(_db.contactsTable)
            ..where((t) => t.localId.equals(localId)))
          .write(
        ContactsTableCompanion(
          isDeleted: const Value(true),
          syncStatus: Value(SyncStatus.pending.name),
          syncError: const Value(null),
          updatedAt: Value(nowMs),
        ),
      );

      final deletePayload = jsonEncode({'serverId': existing.serverId});
      if (existingQueue != null) {
        await (_db.update(_db.syncQueueTable)
              ..where((t) => t.id.equals(existingQueue.id)))
            .write(
          SyncQueueTableCompanion(
            operation: Value(SyncOperationType.delete.name),
            payloadJson: Value(deletePayload),
            attemptCount: const Value(0),
            nextRetryAt: const Value(null),
            lastError: const Value(null),
            status: Value(SyncQueueStatus.pending.name),
            updatedAt: Value(nowMs),
          ),
        );
      } else {
        await _db.into(_db.syncQueueTable).insert(
              SyncQueueTableCompanion.insert(
                contactLocalId: localId,
                operation: SyncOperationType.delete.name,
                payloadJson: deletePayload,
                maxAttempts: const Value(AppConstants.syncMaxAttempts),
                status: Value(SyncQueueStatus.pending.name),
                createdAt: nowMs,
                updatedAt: nowMs,
              ),
            );
      }
    });
  }

  /// Returns all pending queue items whose retry window has elapsed, FIFO.
  Future<List<SyncQueueItem>> getDuePendingQueueItems(DateTime now) async {
    final nowMs = now.millisecondsSinceEpoch;
    final rows = await (_db.select(_db.syncQueueTable)
          ..where(
            (t) =>
                t.status.equals(SyncQueueStatus.pending.name) &
                (t.nextRetryAt.isNull() | t.nextRetryAt.isSmallerOrEqualValue(nowMs)),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .get();
    return rows.map(ContactMapper.queueItemFromRow).toList();
  }

  /// Returns the earliest `nextRetryAt` among waiting pending items, if any.
  Future<DateTime?> getEarliestPendingRetryTime() async {
    final row = await (_db.select(_db.syncQueueTable)
          ..where(
            (t) =>
                t.status.equals(SyncQueueStatus.pending.name) &
                t.nextRetryAt.isNotNull(),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.nextRetryAt)])
          ..limit(1))
        .getSingleOrNull();
    final ms = row?.nextRetryAt;
    return ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
  }

  /// Marks a queue item complete and reconciles the local contact row.
  Future<void> markQueueItemSucceeded({
    required SyncQueueItem item,
    int? assignedServerId,
  }) async {
    final nowMs = _clock().millisecondsSinceEpoch;
    await _db.transaction(() async {
      final currentQueueRow = await (_db.select(_db.syncQueueTable)
            ..where((t) => t.id.equals(item.id)))
          .getSingleOrNull();

      // If the user mutated this same contact while the request was in flight,
      // preserve the queue item with the newer payload instead of dropping it.
      final wasMutatedInFlight = currentQueueRow != null &&
          currentQueueRow.updatedAt > item.updatedAt.millisecondsSinceEpoch;
      if (wasMutatedInFlight) {
        if (assignedServerId != null) {
          await (_db.update(_db.contactsTable)
                ..where((t) => t.localId.equals(item.contactLocalId)))
              .write(
            ContactsTableCompanion(
              serverId: Value(assignedServerId),
              isLocalOnly: const Value(false),
              updatedAt: Value(nowMs),
            ),
          );
          if (item.operation == SyncOperationType.create &&
              currentQueueRow.operation == SyncOperationType.create.name) {
            await (_db.update(_db.syncQueueTable)
                  ..where((t) => t.id.equals(item.id)))
                .write(
              SyncQueueTableCompanion(
                operation: Value(SyncOperationType.update.name),
              ),
            );
          }
        }
        return;
      }

      await (_db.delete(_db.syncQueueTable)..where((t) => t.id.equals(item.id)))
          .go();

      if (item.operation == SyncOperationType.delete) {
        // Keep tombstone for server-backed contacts so subsequent page-1
        // refreshes against DummyJSON's simulated API don't resurrect them!
        final row = await getContactRowById(item.contactLocalId);
        if (row == null) return;
        if (row.isLocalOnly) {
          await (_db.delete(_db.contactsTable)
                ..where((t) => t.localId.equals(item.contactLocalId)))
              .go();
        } else {
          await (_db.update(_db.contactsTable)
                ..where((t) => t.localId.equals(item.contactLocalId)))
              .write(
            ContactsTableCompanion(
              isDeleted: const Value(true),
              syncStatus: Value(SyncStatus.synced.name),
              syncError: const Value(null),
              updatedAt: Value(nowMs),
            ),
          );
        }
        return;
      }

      // Guard: if a newer mutation queued on the same contact mid-flight,
      // keep the contact marked pending so the newer op isn't hidden.
      final remaining = await _getLatestQueueRow(item.contactLocalId);
      if (remaining != null) {
        if (assignedServerId != null) {
          await (_db.update(_db.contactsTable)
                ..where((t) => t.localId.equals(item.contactLocalId)))
              .write(
            ContactsTableCompanion(
              serverId: Value(assignedServerId),
              isLocalOnly: const Value(false),
              updatedAt: Value(nowMs),
            ),
          );
        }
        return;
      }

      await (_db.update(_db.contactsTable)
            ..where((t) => t.localId.equals(item.contactLocalId)))
          .write(
        ContactsTableCompanion(
          serverId: assignedServerId != null
              ? Value(assignedServerId)
              : const Value.absent(),
          isLocalOnly: item.operation == SyncOperationType.create
              ? const Value(false)
              : const Value.absent(),
          syncStatus: Value(SyncStatus.synced.name),
          syncError: const Value(null),
          updatedAt: Value(nowMs),
        ),
      );
    });
  }

  /// Updates a queue item after a failed attempt, transitioning to `failed`
  /// once [isTerminal] is true or `attemptCount >= maxAttempts`.
  Future<void> markQueueItemFailed({
    required SyncQueueItem item,
    required int attemptCount,
    required String errorMessage,
    required DateTime? nextRetryAt,
    required bool isTerminal,
  }) async {
    final nowMs = _clock().millisecondsSinceEpoch;
    final exhausted = isTerminal || attemptCount >= item.maxAttempts;
    final queueStatus =
        exhausted ? SyncQueueStatus.failed : SyncQueueStatus.pending;
    final contactStatus = exhausted ? SyncStatus.failed : SyncStatus.pending;

    await _db.transaction(() async {
      await (_db.update(_db.syncQueueTable)..where((t) => t.id.equals(item.id)))
          .write(
        SyncQueueTableCompanion(
          attemptCount: Value(attemptCount),
          lastError: Value(errorMessage),
          nextRetryAt: Value(exhausted ? null : nextRetryAt?.millisecondsSinceEpoch),
          status: Value(queueStatus.name),
          updatedAt: Value(nowMs),
        ),
      );

      await (_db.update(_db.contactsTable)
            ..where((t) => t.localId.equals(item.contactLocalId)))
          .write(
        ContactsTableCompanion(
          syncStatus: Value(contactStatus.name),
          syncError: Value(errorMessage),
          updatedAt: Value(nowMs),
        ),
      );
    });
  }

  /// Resets failed (and optionally delayed) queue items so they retry now.
  Future<void> resetFailedItems({String? contactLocalId}) async {
    final nowMs = _clock().millisecondsSinceEpoch;
    await _db.transaction(() async {
      final queueUpdate = _db.update(_db.syncQueueTable)
        ..where((t) {
          final statusMatch = t.status.equals(SyncQueueStatus.failed.name) |
              t.nextRetryAt.isNotNull();
          if (contactLocalId == null) return statusMatch;
          return statusMatch & t.contactLocalId.equals(contactLocalId);
        });

      await queueUpdate.write(
        SyncQueueTableCompanion(
          status: Value(SyncQueueStatus.pending.name),
          attemptCount: const Value(0),
          nextRetryAt: const Value(null),
          lastError: const Value(null),
          updatedAt: Value(nowMs),
        ),
      );

      final contactUpdate = _db.update(_db.contactsTable)
        ..where((t) {
          final statusMatch = t.syncStatus.equals(SyncStatus.failed.name);
          if (contactLocalId == null) return statusMatch;
          return statusMatch & t.localId.equals(contactLocalId);
        });

      await contactUpdate.write(
        ContactsTableCompanion(
          syncStatus: Value(SyncStatus.pending.name),
          syncError: const Value(null),
          updatedAt: Value(nowMs),
        ),
      );
    });
  }

  Stream<QueueCounts> watchQueueCounts() {
    return _db.select(_db.syncQueueTable).watch().map((rows) {
      var pending = 0;
      var failed = 0;
      String? lastError;
      for (final row in rows) {
        if (row.status == SyncQueueStatus.failed.name) {
          failed++;
          lastError = row.lastError ?? lastError;
        } else {
          pending++;
          lastError ??= row.lastError;
        }
      }
      return QueueCounts(
        pendingCount: pending,
        failedCount: failed,
        lastError: lastError,
      );
    });
  }

  Future<SyncQueueRow?> _getLatestQueueRow(String contactLocalId) {
    return (_db.select(_db.syncQueueTable)
          ..where((t) => t.contactLocalId.equals(contactLocalId))
          ..orderBy([(t) => OrderingTerm.desc(t.id)])
          ..limit(1))
        .getSingleOrNull();
  }
}
