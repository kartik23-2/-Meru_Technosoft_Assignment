// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Contact {

 String get localId; int? get serverId; String get firstName; String get lastName; String get email; String get phone; String? get username; int? get age; String? get gender; String? get birthDate; String? get bloodGroup; String? get imageUrl; String? get university; String? get companyName; String? get companyTitle; String? get companyDepartment; String? get addressStreet; String? get addressCity; String? get addressState; String? get addressPostalCode; String? get addressCountry; SyncStatus get syncStatus; String? get syncError; bool get isDeleted; bool get isLocalOnly; DateTime get updatedAt;
/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactCopyWith<Contact> get copyWith => _$ContactCopyWithImpl<Contact>(this as Contact, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Contact;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Contact&&(identical(other.localId, _this.localId) || other.localId == _this.localId)&&(identical(other.serverId, _this.serverId) || other.serverId == _this.serverId)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.age, _this.age) || other.age == _this.age)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.birthDate, _this.birthDate) || other.birthDate == _this.birthDate)&&(identical(other.bloodGroup, _this.bloodGroup) || other.bloodGroup == _this.bloodGroup)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.university, _this.university) || other.university == _this.university)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.companyTitle, _this.companyTitle) || other.companyTitle == _this.companyTitle)&&(identical(other.companyDepartment, _this.companyDepartment) || other.companyDepartment == _this.companyDepartment)&&(identical(other.addressStreet, _this.addressStreet) || other.addressStreet == _this.addressStreet)&&(identical(other.addressCity, _this.addressCity) || other.addressCity == _this.addressCity)&&(identical(other.addressState, _this.addressState) || other.addressState == _this.addressState)&&(identical(other.addressPostalCode, _this.addressPostalCode) || other.addressPostalCode == _this.addressPostalCode)&&(identical(other.addressCountry, _this.addressCountry) || other.addressCountry == _this.addressCountry)&&(identical(other.syncStatus, _this.syncStatus) || other.syncStatus == _this.syncStatus)&&(identical(other.syncError, _this.syncError) || other.syncError == _this.syncError)&&(identical(other.isDeleted, _this.isDeleted) || other.isDeleted == _this.isDeleted)&&(identical(other.isLocalOnly, _this.isLocalOnly) || other.isLocalOnly == _this.isLocalOnly)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as Contact;
  return Object.hashAll([runtimeType,_this.localId,_this.serverId,_this.firstName,_this.lastName,_this.email,_this.phone,_this.username,_this.age,_this.gender,_this.birthDate,_this.bloodGroup,_this.imageUrl,_this.university,_this.companyName,_this.companyTitle,_this.companyDepartment,_this.addressStreet,_this.addressCity,_this.addressState,_this.addressPostalCode,_this.addressCountry,_this.syncStatus,_this.syncError,_this.isDeleted,_this.isLocalOnly,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as Contact;
  return 'Contact(localId: ${_this.localId}, serverId: ${_this.serverId}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, email: ${_this.email}, phone: ${_this.phone}, username: ${_this.username}, age: ${_this.age}, gender: ${_this.gender}, birthDate: ${_this.birthDate}, bloodGroup: ${_this.bloodGroup}, imageUrl: ${_this.imageUrl}, university: ${_this.university}, companyName: ${_this.companyName}, companyTitle: ${_this.companyTitle}, companyDepartment: ${_this.companyDepartment}, addressStreet: ${_this.addressStreet}, addressCity: ${_this.addressCity}, addressState: ${_this.addressState}, addressPostalCode: ${_this.addressPostalCode}, addressCountry: ${_this.addressCountry}, syncStatus: ${_this.syncStatus}, syncError: ${_this.syncError}, isDeleted: ${_this.isDeleted}, isLocalOnly: ${_this.isLocalOnly}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ContactCopyWith<$Res>  {
  factory $ContactCopyWith(Contact value, $Res Function(Contact) _then) = _$ContactCopyWithImpl;
@useResult
$Res call({
 String localId, int? serverId, String firstName, String lastName, String email, String phone, String? username, int? age, String? gender, String? birthDate, String? bloodGroup, String? imageUrl, String? university, String? companyName, String? companyTitle, String? companyDepartment, String? addressStreet, String? addressCity, String? addressState, String? addressPostalCode, String? addressCountry, SyncStatus syncStatus, String? syncError, bool isDeleted, bool isLocalOnly, DateTime updatedAt
});




}
/// @nodoc
class _$ContactCopyWithImpl<$Res>
    implements $ContactCopyWith<$Res> {
  _$ContactCopyWithImpl(this._self, this._then);

  final Contact _self;
  final $Res Function(Contact) _then;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? localId = null,Object? serverId = freezed,Object? firstName = null,Object? lastName = null,Object? email = null,Object? phone = null,Object? username = freezed,Object? age = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? bloodGroup = freezed,Object? imageUrl = freezed,Object? university = freezed,Object? companyName = freezed,Object? companyTitle = freezed,Object? companyDepartment = freezed,Object? addressStreet = freezed,Object? addressCity = freezed,Object? addressState = freezed,Object? addressPostalCode = freezed,Object? addressCountry = freezed,Object? syncStatus = null,Object? syncError = freezed,Object? isDeleted = null,Object? isLocalOnly = null,Object? updatedAt = null,}) {
  return _then(Contact(
localId: null == localId ? _self.localId : localId // ignore: cast_nullable_to_non_nullable
as String,serverId: freezed == serverId ? _self.serverId : serverId // ignore: cast_nullable_to_non_nullable
as int?,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,bloodGroup: freezed == bloodGroup ? _self.bloodGroup : bloodGroup // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,university: freezed == university ? _self.university : university // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,companyTitle: freezed == companyTitle ? _self.companyTitle : companyTitle // ignore: cast_nullable_to_non_nullable
as String?,companyDepartment: freezed == companyDepartment ? _self.companyDepartment : companyDepartment // ignore: cast_nullable_to_non_nullable
as String?,addressStreet: freezed == addressStreet ? _self.addressStreet : addressStreet // ignore: cast_nullable_to_non_nullable
as String?,addressCity: freezed == addressCity ? _self.addressCity : addressCity // ignore: cast_nullable_to_non_nullable
as String?,addressState: freezed == addressState ? _self.addressState : addressState // ignore: cast_nullable_to_non_nullable
as String?,addressPostalCode: freezed == addressPostalCode ? _self.addressPostalCode : addressPostalCode // ignore: cast_nullable_to_non_nullable
as String?,addressCountry: freezed == addressCountry ? _self.addressCountry : addressCountry // ignore: cast_nullable_to_non_nullable
as String?,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,syncError: freezed == syncError ? _self.syncError : syncError // ignore: cast_nullable_to_non_nullable
as String?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isLocalOnly: null == isLocalOnly ? _self.isLocalOnly : isLocalOnly // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Contact].
extension ContactPatterns on Contact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Contact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Contact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Contact value)  $default,){
final _that = this;
switch (_that) {
case _Contact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Contact value)?  $default,){
final _that = this;
switch (_that) {
case _Contact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String localId,  int? serverId,  String firstName,  String lastName,  String email,  String phone,  String? username,  int? age,  String? gender,  String? birthDate,  String? bloodGroup,  String? imageUrl,  String? university,  String? companyName,  String? companyTitle,  String? companyDepartment,  String? addressStreet,  String? addressCity,  String? addressState,  String? addressPostalCode,  String? addressCountry,  SyncStatus syncStatus,  String? syncError,  bool isDeleted,  bool isLocalOnly,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Contact() when $default != null:
return $default(_that.localId,_that.serverId,_that.firstName,_that.lastName,_that.email,_that.phone,_that.username,_that.age,_that.gender,_that.birthDate,_that.bloodGroup,_that.imageUrl,_that.university,_that.companyName,_that.companyTitle,_that.companyDepartment,_that.addressStreet,_that.addressCity,_that.addressState,_that.addressPostalCode,_that.addressCountry,_that.syncStatus,_that.syncError,_that.isDeleted,_that.isLocalOnly,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String localId,  int? serverId,  String firstName,  String lastName,  String email,  String phone,  String? username,  int? age,  String? gender,  String? birthDate,  String? bloodGroup,  String? imageUrl,  String? university,  String? companyName,  String? companyTitle,  String? companyDepartment,  String? addressStreet,  String? addressCity,  String? addressState,  String? addressPostalCode,  String? addressCountry,  SyncStatus syncStatus,  String? syncError,  bool isDeleted,  bool isLocalOnly,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Contact():
return $default(_that.localId,_that.serverId,_that.firstName,_that.lastName,_that.email,_that.phone,_that.username,_that.age,_that.gender,_that.birthDate,_that.bloodGroup,_that.imageUrl,_that.university,_that.companyName,_that.companyTitle,_that.companyDepartment,_that.addressStreet,_that.addressCity,_that.addressState,_that.addressPostalCode,_that.addressCountry,_that.syncStatus,_that.syncError,_that.isDeleted,_that.isLocalOnly,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String localId,  int? serverId,  String firstName,  String lastName,  String email,  String phone,  String? username,  int? age,  String? gender,  String? birthDate,  String? bloodGroup,  String? imageUrl,  String? university,  String? companyName,  String? companyTitle,  String? companyDepartment,  String? addressStreet,  String? addressCity,  String? addressState,  String? addressPostalCode,  String? addressCountry,  SyncStatus syncStatus,  String? syncError,  bool isDeleted,  bool isLocalOnly,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Contact() when $default != null:
return $default(_that.localId,_that.serverId,_that.firstName,_that.lastName,_that.email,_that.phone,_that.username,_that.age,_that.gender,_that.birthDate,_that.bloodGroup,_that.imageUrl,_that.university,_that.companyName,_that.companyTitle,_that.companyDepartment,_that.addressStreet,_that.addressCity,_that.addressState,_that.addressPostalCode,_that.addressCountry,_that.syncStatus,_that.syncError,_that.isDeleted,_that.isLocalOnly,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _Contact extends Contact {
  const _Contact({required this.localId, this.serverId, required this.firstName, this.lastName = '', this.email = '', this.phone = '', this.username, this.age, this.gender, this.birthDate, this.bloodGroup, this.imageUrl, this.university, this.companyName, this.companyTitle, this.companyDepartment, this.addressStreet, this.addressCity, this.addressState, this.addressPostalCode, this.addressCountry, this.syncStatus = SyncStatus.synced, this.syncError, this.isDeleted = false, this.isLocalOnly = false, required this.updatedAt}): super._();
  

@override final  String localId;
@override final  int? serverId;
@override final  String firstName;
@override@JsonKey() final  String lastName;
@override@JsonKey() final  String email;
@override@JsonKey() final  String phone;
@override final  String? username;
@override final  int? age;
@override final  String? gender;
@override final  String? birthDate;
@override final  String? bloodGroup;
@override final  String? imageUrl;
@override final  String? university;
@override final  String? companyName;
@override final  String? companyTitle;
@override final  String? companyDepartment;
@override final  String? addressStreet;
@override final  String? addressCity;
@override final  String? addressState;
@override final  String? addressPostalCode;
@override final  String? addressCountry;
@override@JsonKey() final  SyncStatus syncStatus;
@override final  String? syncError;
@override@JsonKey() final  bool isDeleted;
@override@JsonKey() final  bool isLocalOnly;
@override final  DateTime updatedAt;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactCopyWith<_Contact> get copyWith => __$ContactCopyWithImpl<_Contact>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Contact&&(identical(other.localId, localId) || other.localId == localId)&&(identical(other.serverId, serverId) || other.serverId == serverId)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.username, username) || other.username == username)&&(identical(other.age, age) || other.age == age)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.bloodGroup, bloodGroup) || other.bloodGroup == bloodGroup)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.university, university) || other.university == university)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.companyTitle, companyTitle) || other.companyTitle == companyTitle)&&(identical(other.companyDepartment, companyDepartment) || other.companyDepartment == companyDepartment)&&(identical(other.addressStreet, addressStreet) || other.addressStreet == addressStreet)&&(identical(other.addressCity, addressCity) || other.addressCity == addressCity)&&(identical(other.addressState, addressState) || other.addressState == addressState)&&(identical(other.addressPostalCode, addressPostalCode) || other.addressPostalCode == addressPostalCode)&&(identical(other.addressCountry, addressCountry) || other.addressCountry == addressCountry)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.syncError, syncError) || other.syncError == syncError)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.isLocalOnly, isLocalOnly) || other.isLocalOnly == isLocalOnly)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,localId,serverId,firstName,lastName,email,phone,username,age,gender,birthDate,bloodGroup,imageUrl,university,companyName,companyTitle,companyDepartment,addressStreet,addressCity,addressState,addressPostalCode,addressCountry,syncStatus,syncError,isDeleted,isLocalOnly,updatedAt]);
}

@override
String toString() {
    return 'Contact(localId: $localId, serverId: $serverId, firstName: $firstName, lastName: $lastName, email: $email, phone: $phone, username: $username, age: $age, gender: $gender, birthDate: $birthDate, bloodGroup: $bloodGroup, imageUrl: $imageUrl, university: $university, companyName: $companyName, companyTitle: $companyTitle, companyDepartment: $companyDepartment, addressStreet: $addressStreet, addressCity: $addressCity, addressState: $addressState, addressPostalCode: $addressPostalCode, addressCountry: $addressCountry, syncStatus: $syncStatus, syncError: $syncError, isDeleted: $isDeleted, isLocalOnly: $isLocalOnly, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ContactCopyWith<$Res> implements $ContactCopyWith<$Res> {
  factory _$ContactCopyWith(_Contact value, $Res Function(_Contact) _then) = __$ContactCopyWithImpl;
@override @useResult
$Res call({
 String localId, int? serverId, String firstName, String lastName, String email, String phone, String? username, int? age, String? gender, String? birthDate, String? bloodGroup, String? imageUrl, String? university, String? companyName, String? companyTitle, String? companyDepartment, String? addressStreet, String? addressCity, String? addressState, String? addressPostalCode, String? addressCountry, SyncStatus syncStatus, String? syncError, bool isDeleted, bool isLocalOnly, DateTime updatedAt
});




}
/// @nodoc
class __$ContactCopyWithImpl<$Res>
    implements _$ContactCopyWith<$Res> {
  __$ContactCopyWithImpl(this._self, this._then);

  final _Contact _self;
  final $Res Function(_Contact) _then;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? localId = null,Object? serverId = freezed,Object? firstName = null,Object? lastName = null,Object? email = null,Object? phone = null,Object? username = freezed,Object? age = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? bloodGroup = freezed,Object? imageUrl = freezed,Object? university = freezed,Object? companyName = freezed,Object? companyTitle = freezed,Object? companyDepartment = freezed,Object? addressStreet = freezed,Object? addressCity = freezed,Object? addressState = freezed,Object? addressPostalCode = freezed,Object? addressCountry = freezed,Object? syncStatus = null,Object? syncError = freezed,Object? isDeleted = null,Object? isLocalOnly = null,Object? updatedAt = null,}) {
  return _then(_Contact(
localId: null == localId ? _self.localId : localId // ignore: cast_nullable_to_non_nullable
as String,serverId: freezed == serverId ? _self.serverId : serverId // ignore: cast_nullable_to_non_nullable
as int?,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,bloodGroup: freezed == bloodGroup ? _self.bloodGroup : bloodGroup // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,university: freezed == university ? _self.university : university // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,companyTitle: freezed == companyTitle ? _self.companyTitle : companyTitle // ignore: cast_nullable_to_non_nullable
as String?,companyDepartment: freezed == companyDepartment ? _self.companyDepartment : companyDepartment // ignore: cast_nullable_to_non_nullable
as String?,addressStreet: freezed == addressStreet ? _self.addressStreet : addressStreet // ignore: cast_nullable_to_non_nullable
as String?,addressCity: freezed == addressCity ? _self.addressCity : addressCity // ignore: cast_nullable_to_non_nullable
as String?,addressState: freezed == addressState ? _self.addressState : addressState // ignore: cast_nullable_to_non_nullable
as String?,addressPostalCode: freezed == addressPostalCode ? _self.addressPostalCode : addressPostalCode // ignore: cast_nullable_to_non_nullable
as String?,addressCountry: freezed == addressCountry ? _self.addressCountry : addressCountry // ignore: cast_nullable_to_non_nullable
as String?,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,syncError: freezed == syncError ? _self.syncError : syncError // ignore: cast_nullable_to_non_nullable
as String?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isLocalOnly: null == isLocalOnly ? _self.isLocalOnly : isLocalOnly // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$ContactDraft {

 String get firstName; String get lastName; String get email; String get phone; String? get companyName; String? get companyTitle; String? get addressCity; String? get addressCountry;
/// Create a copy of ContactDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactDraftCopyWith<ContactDraft> get copyWith => _$ContactDraftCopyWithImpl<ContactDraft>(this as ContactDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ContactDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactDraft&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.companyTitle, _this.companyTitle) || other.companyTitle == _this.companyTitle)&&(identical(other.addressCity, _this.addressCity) || other.addressCity == _this.addressCity)&&(identical(other.addressCountry, _this.addressCountry) || other.addressCountry == _this.addressCountry));
}


@override
int get hashCode {
  final _this = this as ContactDraft;
  return Object.hash(runtimeType,_this.firstName,_this.lastName,_this.email,_this.phone,_this.companyName,_this.companyTitle,_this.addressCity,_this.addressCountry);
}

@override
String toString() {
  final _this = this as ContactDraft;
  return 'ContactDraft(firstName: ${_this.firstName}, lastName: ${_this.lastName}, email: ${_this.email}, phone: ${_this.phone}, companyName: ${_this.companyName}, companyTitle: ${_this.companyTitle}, addressCity: ${_this.addressCity}, addressCountry: ${_this.addressCountry})';
}


}

/// @nodoc
abstract mixin class $ContactDraftCopyWith<$Res>  {
  factory $ContactDraftCopyWith(ContactDraft value, $Res Function(ContactDraft) _then) = _$ContactDraftCopyWithImpl;
@useResult
$Res call({
 String firstName, String lastName, String email, String phone, String? companyName, String? companyTitle, String? addressCity, String? addressCountry
});




}
/// @nodoc
class _$ContactDraftCopyWithImpl<$Res>
    implements $ContactDraftCopyWith<$Res> {
  _$ContactDraftCopyWithImpl(this._self, this._then);

  final ContactDraft _self;
  final $Res Function(ContactDraft) _then;

/// Create a copy of ContactDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? firstName = null,Object? lastName = null,Object? email = null,Object? phone = null,Object? companyName = freezed,Object? companyTitle = freezed,Object? addressCity = freezed,Object? addressCountry = freezed,}) {
  return _then(ContactDraft(
firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,companyTitle: freezed == companyTitle ? _self.companyTitle : companyTitle // ignore: cast_nullable_to_non_nullable
as String?,addressCity: freezed == addressCity ? _self.addressCity : addressCity // ignore: cast_nullable_to_non_nullable
as String?,addressCountry: freezed == addressCountry ? _self.addressCountry : addressCountry // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactDraft].
extension ContactDraftPatterns on ContactDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactDraft value)  $default,){
final _that = this;
switch (_that) {
case _ContactDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactDraft value)?  $default,){
final _that = this;
switch (_that) {
case _ContactDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String firstName,  String lastName,  String email,  String phone,  String? companyName,  String? companyTitle,  String? addressCity,  String? addressCountry)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactDraft() when $default != null:
return $default(_that.firstName,_that.lastName,_that.email,_that.phone,_that.companyName,_that.companyTitle,_that.addressCity,_that.addressCountry);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String firstName,  String lastName,  String email,  String phone,  String? companyName,  String? companyTitle,  String? addressCity,  String? addressCountry)  $default,) {final _that = this;
switch (_that) {
case _ContactDraft():
return $default(_that.firstName,_that.lastName,_that.email,_that.phone,_that.companyName,_that.companyTitle,_that.addressCity,_that.addressCountry);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String firstName,  String lastName,  String email,  String phone,  String? companyName,  String? companyTitle,  String? addressCity,  String? addressCountry)?  $default,) {final _that = this;
switch (_that) {
case _ContactDraft() when $default != null:
return $default(_that.firstName,_that.lastName,_that.email,_that.phone,_that.companyName,_that.companyTitle,_that.addressCity,_that.addressCountry);case _:
  return null;

}
}

}

/// @nodoc


class _ContactDraft implements ContactDraft {
  const _ContactDraft({required this.firstName, this.lastName = '', required this.email, required this.phone, this.companyName, this.companyTitle, this.addressCity, this.addressCountry});
  

@override final  String firstName;
@override@JsonKey() final  String lastName;
@override final  String email;
@override final  String phone;
@override final  String? companyName;
@override final  String? companyTitle;
@override final  String? addressCity;
@override final  String? addressCountry;

/// Create a copy of ContactDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactDraftCopyWith<_ContactDraft> get copyWith => __$ContactDraftCopyWithImpl<_ContactDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactDraft&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.companyTitle, companyTitle) || other.companyTitle == companyTitle)&&(identical(other.addressCity, addressCity) || other.addressCity == addressCity)&&(identical(other.addressCountry, addressCountry) || other.addressCountry == addressCountry));
}


@override
int get hashCode {
    return Object.hash(runtimeType,firstName,lastName,email,phone,companyName,companyTitle,addressCity,addressCountry);
}

@override
String toString() {
    return 'ContactDraft(firstName: $firstName, lastName: $lastName, email: $email, phone: $phone, companyName: $companyName, companyTitle: $companyTitle, addressCity: $addressCity, addressCountry: $addressCountry)';
}


}

/// @nodoc
abstract mixin class _$ContactDraftCopyWith<$Res> implements $ContactDraftCopyWith<$Res> {
  factory _$ContactDraftCopyWith(_ContactDraft value, $Res Function(_ContactDraft) _then) = __$ContactDraftCopyWithImpl;
@override @useResult
$Res call({
 String firstName, String lastName, String email, String phone, String? companyName, String? companyTitle, String? addressCity, String? addressCountry
});




}
/// @nodoc
class __$ContactDraftCopyWithImpl<$Res>
    implements _$ContactDraftCopyWith<$Res> {
  __$ContactDraftCopyWithImpl(this._self, this._then);

  final _ContactDraft _self;
  final $Res Function(_ContactDraft) _then;

/// Create a copy of ContactDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? firstName = null,Object? lastName = null,Object? email = null,Object? phone = null,Object? companyName = freezed,Object? companyTitle = freezed,Object? addressCity = freezed,Object? addressCountry = freezed,}) {
  return _then(_ContactDraft(
firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,companyTitle: freezed == companyTitle ? _self.companyTitle : companyTitle // ignore: cast_nullable_to_non_nullable
as String?,addressCity: freezed == addressCity ? _self.addressCity : addressCity // ignore: cast_nullable_to_non_nullable
as String?,addressCountry: freezed == addressCountry ? _self.addressCountry : addressCountry // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
