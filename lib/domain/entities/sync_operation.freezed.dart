// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_operation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SyncQueueItem {

 int get id; String get contactLocalId; SyncOperationType get operation; String get payloadJson; int get attemptCount; int get maxAttempts; DateTime? get nextRetryAt; String? get lastError; SyncQueueStatus get status; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of SyncQueueItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncQueueItemCopyWith<SyncQueueItem> get copyWith => _$SyncQueueItemCopyWithImpl<SyncQueueItem>(this as SyncQueueItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SyncQueueItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncQueueItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.contactLocalId, _this.contactLocalId) || other.contactLocalId == _this.contactLocalId)&&(identical(other.operation, _this.operation) || other.operation == _this.operation)&&(identical(other.payloadJson, _this.payloadJson) || other.payloadJson == _this.payloadJson)&&(identical(other.attemptCount, _this.attemptCount) || other.attemptCount == _this.attemptCount)&&(identical(other.maxAttempts, _this.maxAttempts) || other.maxAttempts == _this.maxAttempts)&&(identical(other.nextRetryAt, _this.nextRetryAt) || other.nextRetryAt == _this.nextRetryAt)&&(identical(other.lastError, _this.lastError) || other.lastError == _this.lastError)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as SyncQueueItem;
  return Object.hash(runtimeType,_this.id,_this.contactLocalId,_this.operation,_this.payloadJson,_this.attemptCount,_this.maxAttempts,_this.nextRetryAt,_this.lastError,_this.status,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as SyncQueueItem;
  return 'SyncQueueItem(id: ${_this.id}, contactLocalId: ${_this.contactLocalId}, operation: ${_this.operation}, payloadJson: ${_this.payloadJson}, attemptCount: ${_this.attemptCount}, maxAttempts: ${_this.maxAttempts}, nextRetryAt: ${_this.nextRetryAt}, lastError: ${_this.lastError}, status: ${_this.status}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $SyncQueueItemCopyWith<$Res>  {
  factory $SyncQueueItemCopyWith(SyncQueueItem value, $Res Function(SyncQueueItem) _then) = _$SyncQueueItemCopyWithImpl;
@useResult
$Res call({
 int id, String contactLocalId, SyncOperationType operation, String payloadJson, int attemptCount, int maxAttempts, DateTime? nextRetryAt, String? lastError, SyncQueueStatus status, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$SyncQueueItemCopyWithImpl<$Res>
    implements $SyncQueueItemCopyWith<$Res> {
  _$SyncQueueItemCopyWithImpl(this._self, this._then);

  final SyncQueueItem _self;
  final $Res Function(SyncQueueItem) _then;

/// Create a copy of SyncQueueItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? contactLocalId = null,Object? operation = null,Object? payloadJson = null,Object? attemptCount = null,Object? maxAttempts = null,Object? nextRetryAt = freezed,Object? lastError = freezed,Object? status = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(SyncQueueItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,contactLocalId: null == contactLocalId ? _self.contactLocalId : contactLocalId // ignore: cast_nullable_to_non_nullable
as String,operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as SyncOperationType,payloadJson: null == payloadJson ? _self.payloadJson : payloadJson // ignore: cast_nullable_to_non_nullable
as String,attemptCount: null == attemptCount ? _self.attemptCount : attemptCount // ignore: cast_nullable_to_non_nullable
as int,maxAttempts: null == maxAttempts ? _self.maxAttempts : maxAttempts // ignore: cast_nullable_to_non_nullable
as int,nextRetryAt: freezed == nextRetryAt ? _self.nextRetryAt : nextRetryAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastError: freezed == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SyncQueueStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncQueueItem].
extension SyncQueueItemPatterns on SyncQueueItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncQueueItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncQueueItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncQueueItem value)  $default,){
final _that = this;
switch (_that) {
case _SyncQueueItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncQueueItem value)?  $default,){
final _that = this;
switch (_that) {
case _SyncQueueItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String contactLocalId,  SyncOperationType operation,  String payloadJson,  int attemptCount,  int maxAttempts,  DateTime? nextRetryAt,  String? lastError,  SyncQueueStatus status,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncQueueItem() when $default != null:
return $default(_that.id,_that.contactLocalId,_that.operation,_that.payloadJson,_that.attemptCount,_that.maxAttempts,_that.nextRetryAt,_that.lastError,_that.status,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String contactLocalId,  SyncOperationType operation,  String payloadJson,  int attemptCount,  int maxAttempts,  DateTime? nextRetryAt,  String? lastError,  SyncQueueStatus status,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SyncQueueItem():
return $default(_that.id,_that.contactLocalId,_that.operation,_that.payloadJson,_that.attemptCount,_that.maxAttempts,_that.nextRetryAt,_that.lastError,_that.status,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String contactLocalId,  SyncOperationType operation,  String payloadJson,  int attemptCount,  int maxAttempts,  DateTime? nextRetryAt,  String? lastError,  SyncQueueStatus status,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SyncQueueItem() when $default != null:
return $default(_that.id,_that.contactLocalId,_that.operation,_that.payloadJson,_that.attemptCount,_that.maxAttempts,_that.nextRetryAt,_that.lastError,_that.status,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _SyncQueueItem implements SyncQueueItem {
  const _SyncQueueItem({required this.id, required this.contactLocalId, required this.operation, required this.payloadJson, this.attemptCount = 0, this.maxAttempts = 5, this.nextRetryAt, this.lastError, this.status = SyncQueueStatus.pending, required this.createdAt, required this.updatedAt});
  

@override final  int id;
@override final  String contactLocalId;
@override final  SyncOperationType operation;
@override final  String payloadJson;
@override@JsonKey() final  int attemptCount;
@override@JsonKey() final  int maxAttempts;
@override final  DateTime? nextRetryAt;
@override final  String? lastError;
@override@JsonKey() final  SyncQueueStatus status;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of SyncQueueItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncQueueItemCopyWith<_SyncQueueItem> get copyWith => __$SyncQueueItemCopyWithImpl<_SyncQueueItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncQueueItem&&(identical(other.id, id) || other.id == id)&&(identical(other.contactLocalId, contactLocalId) || other.contactLocalId == contactLocalId)&&(identical(other.operation, operation) || other.operation == operation)&&(identical(other.payloadJson, payloadJson) || other.payloadJson == payloadJson)&&(identical(other.attemptCount, attemptCount) || other.attemptCount == attemptCount)&&(identical(other.maxAttempts, maxAttempts) || other.maxAttempts == maxAttempts)&&(identical(other.nextRetryAt, nextRetryAt) || other.nextRetryAt == nextRetryAt)&&(identical(other.lastError, lastError) || other.lastError == lastError)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,contactLocalId,operation,payloadJson,attemptCount,maxAttempts,nextRetryAt,lastError,status,createdAt,updatedAt);
}

@override
String toString() {
    return 'SyncQueueItem(id: $id, contactLocalId: $contactLocalId, operation: $operation, payloadJson: $payloadJson, attemptCount: $attemptCount, maxAttempts: $maxAttempts, nextRetryAt: $nextRetryAt, lastError: $lastError, status: $status, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SyncQueueItemCopyWith<$Res> implements $SyncQueueItemCopyWith<$Res> {
  factory _$SyncQueueItemCopyWith(_SyncQueueItem value, $Res Function(_SyncQueueItem) _then) = __$SyncQueueItemCopyWithImpl;
@override @useResult
$Res call({
 int id, String contactLocalId, SyncOperationType operation, String payloadJson, int attemptCount, int maxAttempts, DateTime? nextRetryAt, String? lastError, SyncQueueStatus status, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$SyncQueueItemCopyWithImpl<$Res>
    implements _$SyncQueueItemCopyWith<$Res> {
  __$SyncQueueItemCopyWithImpl(this._self, this._then);

  final _SyncQueueItem _self;
  final $Res Function(_SyncQueueItem) _then;

/// Create a copy of SyncQueueItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? contactLocalId = null,Object? operation = null,Object? payloadJson = null,Object? attemptCount = null,Object? maxAttempts = null,Object? nextRetryAt = freezed,Object? lastError = freezed,Object? status = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_SyncQueueItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,contactLocalId: null == contactLocalId ? _self.contactLocalId : contactLocalId // ignore: cast_nullable_to_non_nullable
as String,operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as SyncOperationType,payloadJson: null == payloadJson ? _self.payloadJson : payloadJson // ignore: cast_nullable_to_non_nullable
as String,attemptCount: null == attemptCount ? _self.attemptCount : attemptCount // ignore: cast_nullable_to_non_nullable
as int,maxAttempts: null == maxAttempts ? _self.maxAttempts : maxAttempts // ignore: cast_nullable_to_non_nullable
as int,nextRetryAt: freezed == nextRetryAt ? _self.nextRetryAt : nextRetryAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastError: freezed == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SyncQueueStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$SyncSummary {

 int get pendingCount; int get failedCount; bool get isSyncing; bool get isOnline; String? get lastError;
/// Create a copy of SyncSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncSummaryCopyWith<SyncSummary> get copyWith => _$SyncSummaryCopyWithImpl<SyncSummary>(this as SyncSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SyncSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncSummary&&(identical(other.pendingCount, _this.pendingCount) || other.pendingCount == _this.pendingCount)&&(identical(other.failedCount, _this.failedCount) || other.failedCount == _this.failedCount)&&(identical(other.isSyncing, _this.isSyncing) || other.isSyncing == _this.isSyncing)&&(identical(other.isOnline, _this.isOnline) || other.isOnline == _this.isOnline)&&(identical(other.lastError, _this.lastError) || other.lastError == _this.lastError));
}


@override
int get hashCode {
  final _this = this as SyncSummary;
  return Object.hash(runtimeType,_this.pendingCount,_this.failedCount,_this.isSyncing,_this.isOnline,_this.lastError);
}

@override
String toString() {
  final _this = this as SyncSummary;
  return 'SyncSummary(pendingCount: ${_this.pendingCount}, failedCount: ${_this.failedCount}, isSyncing: ${_this.isSyncing}, isOnline: ${_this.isOnline}, lastError: ${_this.lastError})';
}


}

/// @nodoc
abstract mixin class $SyncSummaryCopyWith<$Res>  {
  factory $SyncSummaryCopyWith(SyncSummary value, $Res Function(SyncSummary) _then) = _$SyncSummaryCopyWithImpl;
@useResult
$Res call({
 int pendingCount, int failedCount, bool isSyncing, bool isOnline, String? lastError
});




}
/// @nodoc
class _$SyncSummaryCopyWithImpl<$Res>
    implements $SyncSummaryCopyWith<$Res> {
  _$SyncSummaryCopyWithImpl(this._self, this._then);

  final SyncSummary _self;
  final $Res Function(SyncSummary) _then;

/// Create a copy of SyncSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pendingCount = null,Object? failedCount = null,Object? isSyncing = null,Object? isOnline = null,Object? lastError = freezed,}) {
  return _then(SyncSummary(
pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,failedCount: null == failedCount ? _self.failedCount : failedCount // ignore: cast_nullable_to_non_nullable
as int,isSyncing: null == isSyncing ? _self.isSyncing : isSyncing // ignore: cast_nullable_to_non_nullable
as bool,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,lastError: freezed == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncSummary].
extension SyncSummaryPatterns on SyncSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncSummary value)  $default,){
final _that = this;
switch (_that) {
case _SyncSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncSummary value)?  $default,){
final _that = this;
switch (_that) {
case _SyncSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pendingCount,  int failedCount,  bool isSyncing,  bool isOnline,  String? lastError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncSummary() when $default != null:
return $default(_that.pendingCount,_that.failedCount,_that.isSyncing,_that.isOnline,_that.lastError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pendingCount,  int failedCount,  bool isSyncing,  bool isOnline,  String? lastError)  $default,) {final _that = this;
switch (_that) {
case _SyncSummary():
return $default(_that.pendingCount,_that.failedCount,_that.isSyncing,_that.isOnline,_that.lastError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pendingCount,  int failedCount,  bool isSyncing,  bool isOnline,  String? lastError)?  $default,) {final _that = this;
switch (_that) {
case _SyncSummary() when $default != null:
return $default(_that.pendingCount,_that.failedCount,_that.isSyncing,_that.isOnline,_that.lastError);case _:
  return null;

}
}

}

/// @nodoc


class _SyncSummary extends SyncSummary {
  const _SyncSummary({this.pendingCount = 0, this.failedCount = 0, this.isSyncing = false, this.isOnline = true, this.lastError}): super._();
  

@override@JsonKey() final  int pendingCount;
@override@JsonKey() final  int failedCount;
@override@JsonKey() final  bool isSyncing;
@override@JsonKey() final  bool isOnline;
@override final  String? lastError;

/// Create a copy of SyncSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncSummaryCopyWith<_SyncSummary> get copyWith => __$SyncSummaryCopyWithImpl<_SyncSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncSummary&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.failedCount, failedCount) || other.failedCount == failedCount)&&(identical(other.isSyncing, isSyncing) || other.isSyncing == isSyncing)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.lastError, lastError) || other.lastError == lastError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pendingCount,failedCount,isSyncing,isOnline,lastError);
}

@override
String toString() {
    return 'SyncSummary(pendingCount: $pendingCount, failedCount: $failedCount, isSyncing: $isSyncing, isOnline: $isOnline, lastError: $lastError)';
}


}

/// @nodoc
abstract mixin class _$SyncSummaryCopyWith<$Res> implements $SyncSummaryCopyWith<$Res> {
  factory _$SyncSummaryCopyWith(_SyncSummary value, $Res Function(_SyncSummary) _then) = __$SyncSummaryCopyWithImpl;
@override @useResult
$Res call({
 int pendingCount, int failedCount, bool isSyncing, bool isOnline, String? lastError
});




}
/// @nodoc
class __$SyncSummaryCopyWithImpl<$Res>
    implements _$SyncSummaryCopyWith<$Res> {
  __$SyncSummaryCopyWithImpl(this._self, this._then);

  final _SyncSummary _self;
  final $Res Function(_SyncSummary) _then;

/// Create a copy of SyncSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pendingCount = null,Object? failedCount = null,Object? isSyncing = null,Object? isOnline = null,Object? lastError = freezed,}) {
  return _then(_SyncSummary(
pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,failedCount: null == failedCount ? _self.failedCount : failedCount // ignore: cast_nullable_to_non_nullable
as int,isSyncing: null == isSyncing ? _self.isSyncing : isSyncing // ignore: cast_nullable_to_non_nullable
as bool,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,lastError: freezed == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
