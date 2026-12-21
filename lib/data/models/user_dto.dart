import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

@freezed
abstract class UserAddressDto with _$UserAddressDto {
  const factory UserAddressDto({
    String? address,
    String? city,
    String? state,
    String? stateCode,
    String? postalCode,
    String? country,
  }) = _UserAddressDto;

  factory UserAddressDto.fromJson(Map<String, dynamic> json) =>
      _$UserAddressDtoFromJson(json);
}

@freezed
abstract class UserCompanyDto with _$UserCompanyDto {
  const factory UserCompanyDto({
    String? department,
    String? name,
    String? title,
  }) = _UserCompanyDto;

  factory UserCompanyDto.fromJson(Map<String, dynamic> json) =>
      _$UserCompanyDtoFromJson(json);
}

@freezed
abstract class UserDto with _$UserDto {
  const factory UserDto({
    required int id,
    @Default('') String firstName,
    @Default('') String lastName,
    int? age,
    String? gender,
    @Default('') String email,
    @Default('') String phone,
    String? username,
    String? birthDate,
    String? image,
    String? bloodGroup,
    String? university,
    UserAddressDto? address,
    UserCompanyDto? company,
    bool? isDeleted,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}
