import 'package:drift/drift.dart';

import '../../../domain/entities/contact.dart';
import '../../../domain/entities/paginated_result.dart';
import '../../../domain/entities/sync_operation.dart';
import '../datasources/local/app_database.dart';
import 'user_dto.dart';

abstract final class ContactMapper {
  /// Builds the deterministic local primary key for a remote DummyJSON user.
  static String serverLocalId(int serverId) => 'srv_$serverId';

  static String computeFullNameLower(String firstName, String lastName) {
    return '${firstName.trim()} ${lastName.trim()}'.trim().toLowerCase();
  }

  static Contact fromRow(ContactRow row) {
    return Contact(
      localId: row.localId,
      serverId: row.serverId,
      firstName: row.firstName,
      lastName: row.lastName,
      email: row.email,
      phone: row.phone,
      username: row.username,
      age: row.age,
      gender: row.gender,
      birthDate: row.birthDate,
      bloodGroup: row.bloodGroup,
      imageUrl: row.imageUrl,
      university: row.university,
      companyName: row.companyName,
      companyTitle: row.companyTitle,
      companyDepartment: row.companyDepartment,
      addressStreet: row.addressStreet,
      addressCity: row.addressCity,
      addressState: row.addressState,
      addressPostalCode: row.addressPostalCode,
      addressCountry: row.addressCountry,
      syncStatus: SyncStatus.fromStorage(row.syncStatus),
      syncError: row.syncError,
      isDeleted: row.isDeleted,
      isLocalOnly: row.isLocalOnly,
      updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
    );
  }

  static ContactsTableCompanion dtoToCompanion(
    UserDto dto, {
    required int? sortOrder,
    required DateTime updatedAt,
  }) {
    return ContactsTableCompanion.insert(
      localId: serverLocalId(dto.id),
      serverId: Value(dto.id),
      firstName: dto.firstName,
      lastName: Value(dto.lastName),
      fullNameLower: computeFullNameLower(dto.firstName, dto.lastName),
      email: Value(dto.email),
      phone: Value(dto.phone),
      username: Value(dto.username),
      age: Value(dto.age),
      gender: Value(dto.gender),
      birthDate: Value(dto.birthDate),
      bloodGroup: Value(dto.bloodGroup),
      imageUrl: Value(dto.image),
      university: Value(dto.university),
      companyName: Value(dto.company?.name),
      companyTitle: Value(dto.company?.title),
      companyDepartment: Value(dto.company?.department),
      addressStreet: Value(dto.address?.address),
      addressCity: Value(dto.address?.city),
      addressState: Value(dto.address?.state),
      addressPostalCode: Value(dto.address?.postalCode),
      addressCountry: Value(dto.address?.country),
      syncStatus: Value(SyncStatus.synced.name),
      syncError: const Value(null),
      isDeleted: const Value(false),
      isLocalOnly: const Value(false),
      sortOrder: Value(sortOrder),
      updatedAt: updatedAt.millisecondsSinceEpoch,
    );
  }

  static Map<String, dynamic> draftToApiPayload(ContactDraft draft) {
    final payload = <String, dynamic>{
      'firstName': draft.firstName.trim(),
      'lastName': draft.lastName.trim(),
      'email': draft.email.trim(),
      'phone': draft.phone.trim(),
    };

    final companyName = _cleanNullable(draft.companyName);
    final companyTitle = _cleanNullable(draft.companyTitle);
    if (companyName != null || companyTitle != null) {
      payload['company'] = <String, dynamic>{
        'name': ?companyName,
        'title': ?companyTitle,
      };
    }

    final city = _cleanNullable(draft.addressCity);
    final country = _cleanNullable(draft.addressCountry);
    if (city != null || country != null) {
      payload['address'] = <String, dynamic>{
        'city': ?city,
        'country': ?country,
      };
    }

    return payload;
  }

  static SyncQueueItem queueItemFromRow(SyncQueueRow row) {
    return SyncQueueItem(
      id: row.id,
      contactLocalId: row.contactLocalId,
      operation: SyncOperationType.fromStorage(row.operation),
      payloadJson: row.payloadJson,
      attemptCount: row.attemptCount,
      maxAttempts: row.maxAttempts,
      nextRetryAt: row.nextRetryAt != null
          ? DateTime.fromMillisecondsSinceEpoch(row.nextRetryAt!)
          : null,
      lastError: row.lastError,
      status: SyncQueueStatus.fromStorage(row.status),
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
    );
  }

  static PaginationMeta paginationFromRow(PaginationMetaRow? row) {
    if (row == null) return const PaginationMeta();
    return PaginationMeta(
      totalRemoteCount: row.totalRemoteCount,
      lastSyncedSkip: row.lastSyncedSkip,
      hasMore: row.hasMore,
      lastRefreshAt: row.lastRefreshAt != null
          ? DateTime.fromMillisecondsSinceEpoch(row.lastRefreshAt!)
          : null,
    );
  }

  static String? cleanNullable(String? value) => _cleanNullable(value);

  static String? _cleanNullable(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
