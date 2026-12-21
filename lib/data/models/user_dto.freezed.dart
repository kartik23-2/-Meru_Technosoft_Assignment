// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserAddressDto {

 String? get address; String? get city; String? get state; String? get stateCode; String? get postalCode; String? get country;
/// Create a copy of UserAddressDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserAddressDtoCopyWith<UserAddressDto> get copyWith => _$UserAddressDtoCopyWithImpl<UserAddressDto>(this as UserAddressDto, _$identity);

  /// Serializes this UserAddressDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserAddressDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserAddressDto&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.stateCode, _this.stateCode) || other.stateCode == _this.stateCode)&&(identical(other.postalCode, _this.postalCode) || other.postalCode == _this.postalCode)&&(identical(other.country, _this.country) || other.country == _this.country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserAddressDto;
  return Object.hash(runtimeType,_this.address,_this.city,_this.state,_this.stateCode,_this.postalCode,_this.country);
}

@override
String toString() {
  final _this = this as UserAddressDto;
  return 'UserAddressDto(address: ${_this.address}, city: ${_this.city}, state: ${_this.state}, stateCode: ${_this.stateCode}, postalCode: ${_this.postalCode}, country: ${_this.country})';
}


}

/// @nodoc
abstract mixin class $UserAddressDtoCopyWith<$Res>  {
  factory $UserAddressDtoCopyWith(UserAddressDto value, $Res Function(UserAddressDto) _then) = _$UserAddressDtoCopyWithImpl;
@useResult
$Res call({
 String? address, String? city, String? state, String? stateCode, String? postalCode, String? country
});




}
/// @nodoc
class _$UserAddressDtoCopyWithImpl<$Res>
    implements $UserAddressDtoCopyWith<$Res> {
  _$UserAddressDtoCopyWithImpl(this._self, this._then);

  final UserAddressDto _self;
  final $Res Function(UserAddressDto) _then;

/// Create a copy of UserAddressDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? address = freezed,Object? city = freezed,Object? state = freezed,Object? stateCode = freezed,Object? postalCode = freezed,Object? country = freezed,}) {
  return _then(UserAddressDto(
address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,stateCode: freezed == stateCode ? _self.stateCode : stateCode // ignore: cast_nullable_to_non_nullable
as String?,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserAddressDto].
extension UserAddressDtoPatterns on UserAddressDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserAddressDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserAddressDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserAddressDto value)  $default,){
final _that = this;
switch (_that) {
case _UserAddressDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserAddressDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserAddressDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? address,  String? city,  String? state,  String? stateCode,  String? postalCode,  String? country)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserAddressDto() when $default != null:
return $default(_that.address,_that.city,_that.state,_that.stateCode,_that.postalCode,_that.country);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? address,  String? city,  String? state,  String? stateCode,  String? postalCode,  String? country)  $default,) {final _that = this;
switch (_that) {
case _UserAddressDto():
return $default(_that.address,_that.city,_that.state,_that.stateCode,_that.postalCode,_that.country);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? address,  String? city,  String? state,  String? stateCode,  String? postalCode,  String? country)?  $default,) {final _that = this;
switch (_that) {
case _UserAddressDto() when $default != null:
return $default(_that.address,_that.city,_that.state,_that.stateCode,_that.postalCode,_that.country);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserAddressDto implements UserAddressDto {
  const _UserAddressDto({this.address, this.city, this.state, this.stateCode, this.postalCode, this.country});
  factory _UserAddressDto.fromJson(Map<String, dynamic> json) => _$UserAddressDtoFromJson(json);

@override final  String? address;
@override final  String? city;
@override final  String? state;
@override final  String? stateCode;
@override final  String? postalCode;
@override final  String? country;

/// Create a copy of UserAddressDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserAddressDtoCopyWith<_UserAddressDto> get copyWith => __$UserAddressDtoCopyWithImpl<_UserAddressDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserAddressDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserAddressDto&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.stateCode, stateCode) || other.stateCode == stateCode)&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.country, country) || other.country == country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,address,city,state,stateCode,postalCode,country);
}

@override
String toString() {
    return 'UserAddressDto(address: $address, city: $city, state: $state, stateCode: $stateCode, postalCode: $postalCode, country: $country)';
}


}

/// @nodoc
abstract mixin class _$UserAddressDtoCopyWith<$Res> implements $UserAddressDtoCopyWith<$Res> {
  factory _$UserAddressDtoCopyWith(_UserAddressDto value, $Res Function(_UserAddressDto) _then) = __$UserAddressDtoCopyWithImpl;
@override @useResult
$Res call({
 String? address, String? city, String? state, String? stateCode, String? postalCode, String? country
});




}
/// @nodoc
class __$UserAddressDtoCopyWithImpl<$Res>
    implements _$UserAddressDtoCopyWith<$Res> {
  __$UserAddressDtoCopyWithImpl(this._self, this._then);

  final _UserAddressDto _self;
  final $Res Function(_UserAddressDto) _then;

/// Create a copy of UserAddressDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? address = freezed,Object? city = freezed,Object? state = freezed,Object? stateCode = freezed,Object? postalCode = freezed,Object? country = freezed,}) {
  return _then(_UserAddressDto(
address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,stateCode: freezed == stateCode ? _self.stateCode : stateCode // ignore: cast_nullable_to_non_nullable
as String?,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$UserCompanyDto {

 String? get department; String? get name; String? get title;
/// Create a copy of UserCompanyDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserCompanyDtoCopyWith<UserCompanyDto> get copyWith => _$UserCompanyDtoCopyWithImpl<UserCompanyDto>(this as UserCompanyDto, _$identity);

  /// Serializes this UserCompanyDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserCompanyDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserCompanyDto&&(identical(other.department, _this.department) || other.department == _this.department)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserCompanyDto;
  return Object.hash(runtimeType,_this.department,_this.name,_this.title);
}

@override
String toString() {
  final _this = this as UserCompanyDto;
  return 'UserCompanyDto(department: ${_this.department}, name: ${_this.name}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $UserCompanyDtoCopyWith<$Res>  {
  factory $UserCompanyDtoCopyWith(UserCompanyDto value, $Res Function(UserCompanyDto) _then) = _$UserCompanyDtoCopyWithImpl;
@useResult
$Res call({
 String? department, String? name, String? title
});




}
/// @nodoc
class _$UserCompanyDtoCopyWithImpl<$Res>
    implements $UserCompanyDtoCopyWith<$Res> {
  _$UserCompanyDtoCopyWithImpl(this._self, this._then);

  final UserCompanyDto _self;
  final $Res Function(UserCompanyDto) _then;

/// Create a copy of UserCompanyDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? department = freezed,Object? name = freezed,Object? title = freezed,}) {
  return _then(UserCompanyDto(
department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserCompanyDto].
extension UserCompanyDtoPatterns on UserCompanyDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserCompanyDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserCompanyDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserCompanyDto value)  $default,){
final _that = this;
switch (_that) {
case _UserCompanyDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserCompanyDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserCompanyDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? department,  String? name,  String? title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserCompanyDto() when $default != null:
return $default(_that.department,_that.name,_that.title);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? department,  String? name,  String? title)  $default,) {final _that = this;
switch (_that) {
case _UserCompanyDto():
return $default(_that.department,_that.name,_that.title);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? department,  String? name,  String? title)?  $default,) {final _that = this;
switch (_that) {
case _UserCompanyDto() when $default != null:
return $default(_that.department,_that.name,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserCompanyDto implements UserCompanyDto {
  const _UserCompanyDto({this.department, this.name, this.title});
  factory _UserCompanyDto.fromJson(Map<String, dynamic> json) => _$UserCompanyDtoFromJson(json);

@override final  String? department;
@override final  String? name;
@override final  String? title;

/// Create a copy of UserCompanyDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserCompanyDtoCopyWith<_UserCompanyDto> get copyWith => __$UserCompanyDtoCopyWithImpl<_UserCompanyDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserCompanyDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserCompanyDto&&(identical(other.department, department) || other.department == department)&&(identical(other.name, name) || other.name == name)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,department,name,title);
}

@override
String toString() {
    return 'UserCompanyDto(department: $department, name: $name, title: $title)';
}


}

/// @nodoc
abstract mixin class _$UserCompanyDtoCopyWith<$Res> implements $UserCompanyDtoCopyWith<$Res> {
  factory _$UserCompanyDtoCopyWith(_UserCompanyDto value, $Res Function(_UserCompanyDto) _then) = __$UserCompanyDtoCopyWithImpl;
@override @useResult
$Res call({
 String? department, String? name, String? title
});




}
/// @nodoc
class __$UserCompanyDtoCopyWithImpl<$Res>
    implements _$UserCompanyDtoCopyWith<$Res> {
  __$UserCompanyDtoCopyWithImpl(this._self, this._then);

  final _UserCompanyDto _self;
  final $Res Function(_UserCompanyDto) _then;

/// Create a copy of UserCompanyDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? department = freezed,Object? name = freezed,Object? title = freezed,}) {
  return _then(_UserCompanyDto(
department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$UserDto {

 int get id; String get firstName; String get lastName; int? get age; String? get gender; String get email; String get phone; String? get username; String? get birthDate; String? get image; String? get bloodGroup; String? get university; UserAddressDto? get address; UserCompanyDto? get company; bool? get isDeleted;
/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserDtoCopyWith<UserDto> get copyWith => _$UserDtoCopyWithImpl<UserDto>(this as UserDto, _$identity);

  /// Serializes this UserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.age, _this.age) || other.age == _this.age)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.birthDate, _this.birthDate) || other.birthDate == _this.birthDate)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.bloodGroup, _this.bloodGroup) || other.bloodGroup == _this.bloodGroup)&&(identical(other.university, _this.university) || other.university == _this.university)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.company, _this.company) || other.company == _this.company)&&(identical(other.isDeleted, _this.isDeleted) || other.isDeleted == _this.isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserDto;
  return Object.hash(runtimeType,_this.id,_this.firstName,_this.lastName,_this.age,_this.gender,_this.email,_this.phone,_this.username,_this.birthDate,_this.image,_this.bloodGroup,_this.university,_this.address,_this.company,_this.isDeleted);
}

@override
String toString() {
  final _this = this as UserDto;
  return 'UserDto(id: ${_this.id}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, age: ${_this.age}, gender: ${_this.gender}, email: ${_this.email}, phone: ${_this.phone}, username: ${_this.username}, birthDate: ${_this.birthDate}, image: ${_this.image}, bloodGroup: ${_this.bloodGroup}, university: ${_this.university}, address: ${_this.address}, company: ${_this.company}, isDeleted: ${_this.isDeleted})';
}


}

/// @nodoc
abstract mixin class $UserDtoCopyWith<$Res>  {
  factory $UserDtoCopyWith(UserDto value, $Res Function(UserDto) _then) = _$UserDtoCopyWithImpl;
@useResult
$Res call({
 int id, String firstName, String lastName, int? age, String? gender, String email, String phone, String? username, String? birthDate, String? image, String? bloodGroup, String? university, UserAddressDto? address, UserCompanyDto? company, bool? isDeleted
});


$UserAddressDtoCopyWith<$Res>? get address;$UserCompanyDtoCopyWith<$Res>? get company;

}
/// @nodoc
class _$UserDtoCopyWithImpl<$Res>
    implements $UserDtoCopyWith<$Res> {
  _$UserDtoCopyWithImpl(this._self, this._then);

  final UserDto _self;
  final $Res Function(UserDto) _then;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? age = freezed,Object? gender = freezed,Object? email = null,Object? phone = null,Object? username = freezed,Object? birthDate = freezed,Object? image = freezed,Object? bloodGroup = freezed,Object? university = freezed,Object? address = freezed,Object? company = freezed,Object? isDeleted = freezed,}) {
  return _then(UserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,bloodGroup: freezed == bloodGroup ? _self.bloodGroup : bloodGroup // ignore: cast_nullable_to_non_nullable
as String?,university: freezed == university ? _self.university : university // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as UserAddressDto?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as UserCompanyDto?,isDeleted: freezed == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserAddressDtoCopyWith<$Res>? get address {
    if (_self.address == null) {
    return null;
  }

  return $UserAddressDtoCopyWith<$Res>(_self.address!, (value) {
    return _then(_self.copyWith(address: value));
  });
}/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCompanyDtoCopyWith<$Res>? get company {
    if (_self.company == null) {
    return null;
  }

  return $UserCompanyDtoCopyWith<$Res>(_self.company!, (value) {
    return _then(_self.copyWith(company: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserDto].
extension UserDtoPatterns on UserDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserDto value)  $default,){
final _that = this;
switch (_that) {
case _UserDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String firstName,  String lastName,  int? age,  String? gender,  String email,  String phone,  String? username,  String? birthDate,  String? image,  String? bloodGroup,  String? university,  UserAddressDto? address,  UserCompanyDto? company,  bool? isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserDto() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.age,_that.gender,_that.email,_that.phone,_that.username,_that.birthDate,_that.image,_that.bloodGroup,_that.university,_that.address,_that.company,_that.isDeleted);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String firstName,  String lastName,  int? age,  String? gender,  String email,  String phone,  String? username,  String? birthDate,  String? image,  String? bloodGroup,  String? university,  UserAddressDto? address,  UserCompanyDto? company,  bool? isDeleted)  $default,) {final _that = this;
switch (_that) {
case _UserDto():
return $default(_that.id,_that.firstName,_that.lastName,_that.age,_that.gender,_that.email,_that.phone,_that.username,_that.birthDate,_that.image,_that.bloodGroup,_that.university,_that.address,_that.company,_that.isDeleted);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String firstName,  String lastName,  int? age,  String? gender,  String email,  String phone,  String? username,  String? birthDate,  String? image,  String? bloodGroup,  String? university,  UserAddressDto? address,  UserCompanyDto? company,  bool? isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _UserDto() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.age,_that.gender,_that.email,_that.phone,_that.username,_that.birthDate,_that.image,_that.bloodGroup,_that.university,_that.address,_that.company,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserDto implements UserDto {
  const _UserDto({required this.id, this.firstName = '', this.lastName = '', this.age, this.gender, this.email = '', this.phone = '', this.username, this.birthDate, this.image, this.bloodGroup, this.university, this.address, this.company, this.isDeleted});
  factory _UserDto.fromJson(Map<String, dynamic> json) => _$UserDtoFromJson(json);

@override final  int id;
@override@JsonKey() final  String firstName;
@override@JsonKey() final  String lastName;
@override final  int? age;
@override final  String? gender;
@override@JsonKey() final  String email;
@override@JsonKey() final  String phone;
@override final  String? username;
@override final  String? birthDate;
@override final  String? image;
@override final  String? bloodGroup;
@override final  String? university;
@override final  UserAddressDto? address;
@override final  UserCompanyDto? company;
@override final  bool? isDeleted;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserDtoCopyWith<_UserDto> get copyWith => __$UserDtoCopyWithImpl<_UserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.age, age) || other.age == age)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.username, username) || other.username == username)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.image, image) || other.image == image)&&(identical(other.bloodGroup, bloodGroup) || other.bloodGroup == bloodGroup)&&(identical(other.university, university) || other.university == university)&&(identical(other.address, address) || other.address == address)&&(identical(other.company, company) || other.company == company)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,firstName,lastName,age,gender,email,phone,username,birthDate,image,bloodGroup,university,address,company,isDeleted);
}

@override
String toString() {
    return 'UserDto(id: $id, firstName: $firstName, lastName: $lastName, age: $age, gender: $gender, email: $email, phone: $phone, username: $username, birthDate: $birthDate, image: $image, bloodGroup: $bloodGroup, university: $university, address: $address, company: $company, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$UserDtoCopyWith<$Res> implements $UserDtoCopyWith<$Res> {
  factory _$UserDtoCopyWith(_UserDto value, $Res Function(_UserDto) _then) = __$UserDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String firstName, String lastName, int? age, String? gender, String email, String phone, String? username, String? birthDate, String? image, String? bloodGroup, String? university, UserAddressDto? address, UserCompanyDto? company, bool? isDeleted
});


@override $UserAddressDtoCopyWith<$Res>? get address;@override $UserCompanyDtoCopyWith<$Res>? get company;

}
/// @nodoc
class __$UserDtoCopyWithImpl<$Res>
    implements _$UserDtoCopyWith<$Res> {
  __$UserDtoCopyWithImpl(this._self, this._then);

  final _UserDto _self;
  final $Res Function(_UserDto) _then;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? age = freezed,Object? gender = freezed,Object? email = null,Object? phone = null,Object? username = freezed,Object? birthDate = freezed,Object? image = freezed,Object? bloodGroup = freezed,Object? university = freezed,Object? address = freezed,Object? company = freezed,Object? isDeleted = freezed,}) {
  return _then(_UserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,bloodGroup: freezed == bloodGroup ? _self.bloodGroup : bloodGroup // ignore: cast_nullable_to_non_nullable
as String?,university: freezed == university ? _self.university : university // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as UserAddressDto?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as UserCompanyDto?,isDeleted: freezed == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserAddressDtoCopyWith<$Res>? get address {
    if (_self.address == null) {
    return null;
  }

  return $UserAddressDtoCopyWith<$Res>(_self.address!, (value) {
    return _then(_self.copyWith(address: value));
  });
}/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCompanyDtoCopyWith<$Res>? get company {
    if (_self.company == null) {
    return null;
  }

  return $UserCompanyDtoCopyWith<$Res>(_self.company!, (value) {
    return _then(_self.copyWith(company: value));
  });
}
}

// dart format on
