import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact.freezed.dart';

/// Synchronization state of a locally stored contact.
enum SyncStatus {
  synced,
  pending,
  failed;

  static SyncStatus fromStorage(String value) {
    return SyncStatus.values.firstWhere(
      (s) => s.name == value,
      orElse: () => SyncStatus.pending,
    );
  }
}

/// Optional local sort modes for the contacts list.
enum ContactSortOption {
  defaultOrder,
  nameAsc,
  cityAsc,
}

/// Core immutable Contact domain entity.
///
/// Uses [localId] as the stable primary key because DummyJSON's simulated
/// `POST /users/add` always returns `id: 209`. Storing [serverId] separately
/// prevents primary-key collisions when multiple offline contacts sync.
@freezed
abstract class Contact with _$Contact {
  const Contact._();

  const factory Contact({
    required String localId,
    int? serverId,
    required String firstName,
    @Default('') String lastName,
    @Default('') String email,
    @Default('') String phone,
    String? username,
    int? age,
    String? gender,
    String? birthDate,
    String? bloodGroup,
    String? imageUrl,
    String? university,
    String? companyName,
    String? companyTitle,
    String? companyDepartment,
    String? addressStreet,
    String? addressCity,
    String? addressState,
    String? addressPostalCode,
    String? addressCountry,
    @Default(SyncStatus.synced) SyncStatus syncStatus,
    String? syncError,
    @Default(false) bool isDeleted,
    @Default(false) bool isLocalOnly,
    required DateTime updatedAt,
  }) = _Contact;

  String get fullName {
    final parts = [firstName.trim(), lastName.trim()]
        .where((p) => p.isNotEmpty)
        .toList();
    return parts.isEmpty ? 'Unnamed Contact' : parts.join(' ');
  }

  String get formattedAddress {
    final parts = [
      addressStreet,
      addressCity,
      addressState,
      addressPostalCode,
      addressCountry,
    ].whereType<String>().map((p) => p.trim()).where((p) => p.isNotEmpty);
    return parts.join(', ');
  }
}

/// Input payload validated by the form layer for create/update mutations.
@freezed
abstract class ContactDraft with _$ContactDraft {
  const factory ContactDraft({
    required String firstName,
    @Default('') String lastName,
    required String email,
    required String phone,
    String? companyName,
    String? companyTitle,
    String? addressCity,
    String? addressCountry,
  }) = _ContactDraft;
}
