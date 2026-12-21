// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserAddressDto _$UserAddressDtoFromJson(Map<String, dynamic> json) =>
    _UserAddressDto(
      address: json['address'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      stateCode: json['stateCode'] as String?,
      postalCode: json['postalCode'] as String?,
      country: json['country'] as String?,
    );

Map<String, dynamic> _$UserAddressDtoToJson(_UserAddressDto instance) =>
    <String, dynamic>{
      'address': instance.address,
      'city': instance.city,
      'state': instance.state,
      'stateCode': instance.stateCode,
      'postalCode': instance.postalCode,
      'country': instance.country,
    };

_UserCompanyDto _$UserCompanyDtoFromJson(Map<String, dynamic> json) =>
    _UserCompanyDto(
      department: json['department'] as String?,
      name: json['name'] as String?,
      title: json['title'] as String?,
    );

Map<String, dynamic> _$UserCompanyDtoToJson(_UserCompanyDto instance) =>
    <String, dynamic>{
      'department': instance.department,
      'name': instance.name,
      'title': instance.title,
    };

_UserDto _$UserDtoFromJson(Map<String, dynamic> json) => _UserDto(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String? ?? '',
  lastName: json['lastName'] as String? ?? '',
  age: (json['age'] as num?)?.toInt(),
  gender: json['gender'] as String?,
  email: json['email'] as String? ?? '',
  phone: json['phone'] as String? ?? '',
  username: json['username'] as String?,
  birthDate: json['birthDate'] as String?,
  image: json['image'] as String?,
  bloodGroup: json['bloodGroup'] as String?,
  university: json['university'] as String?,
  address: json['address'] == null
      ? null
      : UserAddressDto.fromJson(json['address'] as Map<String, dynamic>),
  company: json['company'] == null
      ? null
      : UserCompanyDto.fromJson(json['company'] as Map<String, dynamic>),
  isDeleted: json['isDeleted'] as bool?,
);

Map<String, dynamic> _$UserDtoToJson(_UserDto instance) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'age': instance.age,
  'gender': instance.gender,
  'email': instance.email,
  'phone': instance.phone,
  'username': instance.username,
  'birthDate': instance.birthDate,
  'image': instance.image,
  'bloodGroup': instance.bloodGroup,
  'university': instance.university,
  'address': instance.address,
  'company': instance.company,
  'isDeleted': instance.isDeleted,
};
