import 'package:contacts_manager/data/models/user_dto.dart';
import 'package:contacts_manager/data/models/users_page_dto.dart';
import 'package:contacts_manager/domain/entities/contact.dart';

final DateTime fixtureNow = DateTime.utc(2026, 12, 21, 12, 0, 0);

UserDto sampleUserDto({
  int id = 1,
  String firstName = 'Emily',
  String lastName = 'Johnson',
  String email = 'emily.johnson@example.com',
  String phone = '+81 965-431-3024',
  String? city = 'Phoenix',
  String? country = 'United States',
  String? companyName = 'Acme Corp',
  String? companyTitle = 'Engineer',
  String? image,
}) {
  return UserDto(
    id: id,
    firstName: firstName,
    lastName: lastName,
    email: email,
    phone: phone,
    image: image,
    username: firstName.toLowerCase(),
    age: 29,
    gender: 'female',
    birthDate: '1996-05-30',
    bloodGroup: 'O-',
    university: 'State University',
    address: UserAddressDto(
      address: '626 Main Street',
      city: city,
      state: 'Arizona',
      postalCode: '85001',
      country: country,
    ),
    company: UserCompanyDto(
      name: companyName,
      title: companyTitle,
      department: 'Engineering',
    ),
  );
}

UsersPageDto sampleUsersPage({
  required List<UserDto> users,
  int total = 40,
  int skip = 0,
  int limit = 20,
}) {
  return UsersPageDto(
    users: users,
    total: total,
    skip: skip,
    limit: limit,
  );
}

Contact sampleContact({
  String localId = 'srv_1',
  int? serverId = 1,
  String firstName = 'Emily',
  String lastName = 'Johnson',
  String email = 'emily.johnson@example.com',
  String phone = '+81 965-431-3024',
  String? city = 'Phoenix',
  String? companyName = 'Acme Corp',
  String? companyTitle = 'Engineer',
  SyncStatus syncStatus = SyncStatus.synced,
  String? syncError,
  bool isLocalOnly = false,
  String? imageUrl,
}) {
  return Contact(
    localId: localId,
    serverId: serverId,
    firstName: firstName,
    lastName: lastName,
    email: email,
    phone: phone,
    imageUrl: imageUrl,
    addressCity: city,
    companyName: companyName,
    companyTitle: companyTitle,
    syncStatus: syncStatus,
    syncError: syncError,
    isLocalOnly: isLocalOnly,
    updatedAt: fixtureNow,
  );
}

ContactDraft sampleDraft({
  String firstName = 'Aarav',
  String lastName = 'Mehta',
  String email = 'aarav.mehta@example.com',
  String phone = '+91 98765-43210',
  String? companyName = 'Meru Tech',
  String? companyTitle = 'Developer',
  String? addressCity = 'Pune',
  String? addressCountry = 'India',
}) {
  return ContactDraft(
    firstName: firstName,
    lastName: lastName,
    email: email,
    phone: phone,
    companyName: companyName,
    companyTitle: companyTitle,
    addressCity: addressCity,
    addressCountry: addressCountry,
  );
}
