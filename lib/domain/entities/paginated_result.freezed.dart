// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paginated_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaginationMeta {

 int get totalRemoteCount; int get lastSyncedSkip; bool get hasMore; DateTime? get lastRefreshAt;
/// Create a copy of PaginationMeta
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginationMetaCopyWith<PaginationMeta> get copyWith => _$PaginationMetaCopyWithImpl<PaginationMeta>(this as PaginationMeta, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PaginationMeta;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginationMeta&&(identical(other.totalRemoteCount, _this.totalRemoteCount) || other.totalRemoteCount == _this.totalRemoteCount)&&(identical(other.lastSyncedSkip, _this.lastSyncedSkip) || other.lastSyncedSkip == _this.lastSyncedSkip)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.lastRefreshAt, _this.lastRefreshAt) || other.lastRefreshAt == _this.lastRefreshAt));
}


@override
int get hashCode {
  final _this = this as PaginationMeta;
  return Object.hash(runtimeType,_this.totalRemoteCount,_this.lastSyncedSkip,_this.hasMore,_this.lastRefreshAt);
}

@override
String toString() {
  final _this = this as PaginationMeta;
  return 'PaginationMeta(totalRemoteCount: ${_this.totalRemoteCount}, lastSyncedSkip: ${_this.lastSyncedSkip}, hasMore: ${_this.hasMore}, lastRefreshAt: ${_this.lastRefreshAt})';
}


}

/// @nodoc
abstract mixin class $PaginationMetaCopyWith<$Res>  {
  factory $PaginationMetaCopyWith(PaginationMeta value, $Res Function(PaginationMeta) _then) = _$PaginationMetaCopyWithImpl;
@useResult
$Res call({
 int totalRemoteCount, int lastSyncedSkip, bool hasMore, DateTime? lastRefreshAt
});




}
/// @nodoc
class _$PaginationMetaCopyWithImpl<$Res>
    implements $PaginationMetaCopyWith<$Res> {
  _$PaginationMetaCopyWithImpl(this._self, this._then);

  final PaginationMeta _self;
  final $Res Function(PaginationMeta) _then;

/// Create a copy of PaginationMeta
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalRemoteCount = null,Object? lastSyncedSkip = null,Object? hasMore = null,Object? lastRefreshAt = freezed,}) {
  return _then(PaginationMeta(
totalRemoteCount: null == totalRemoteCount ? _self.totalRemoteCount : totalRemoteCount // ignore: cast_nullable_to_non_nullable
as int,lastSyncedSkip: null == lastSyncedSkip ? _self.lastSyncedSkip : lastSyncedSkip // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,lastRefreshAt: freezed == lastRefreshAt ? _self.lastRefreshAt : lastRefreshAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginationMeta].
extension PaginationMetaPatterns on PaginationMeta {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginationMeta value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginationMeta() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginationMeta value)  $default,){
final _that = this;
switch (_that) {
case _PaginationMeta():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginationMeta value)?  $default,){
final _that = this;
switch (_that) {
case _PaginationMeta() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalRemoteCount,  int lastSyncedSkip,  bool hasMore,  DateTime? lastRefreshAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginationMeta() when $default != null:
return $default(_that.totalRemoteCount,_that.lastSyncedSkip,_that.hasMore,_that.lastRefreshAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalRemoteCount,  int lastSyncedSkip,  bool hasMore,  DateTime? lastRefreshAt)  $default,) {final _that = this;
switch (_that) {
case _PaginationMeta():
return $default(_that.totalRemoteCount,_that.lastSyncedSkip,_that.hasMore,_that.lastRefreshAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalRemoteCount,  int lastSyncedSkip,  bool hasMore,  DateTime? lastRefreshAt)?  $default,) {final _that = this;
switch (_that) {
case _PaginationMeta() when $default != null:
return $default(_that.totalRemoteCount,_that.lastSyncedSkip,_that.hasMore,_that.lastRefreshAt);case _:
  return null;

}
}

}

/// @nodoc


class _PaginationMeta implements PaginationMeta {
  const _PaginationMeta({this.totalRemoteCount = 0, this.lastSyncedSkip = 0, this.hasMore = true, this.lastRefreshAt});
  

@override@JsonKey() final  int totalRemoteCount;
@override@JsonKey() final  int lastSyncedSkip;
@override@JsonKey() final  bool hasMore;
@override final  DateTime? lastRefreshAt;

/// Create a copy of PaginationMeta
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginationMetaCopyWith<_PaginationMeta> get copyWith => __$PaginationMetaCopyWithImpl<_PaginationMeta>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginationMeta&&(identical(other.totalRemoteCount, totalRemoteCount) || other.totalRemoteCount == totalRemoteCount)&&(identical(other.lastSyncedSkip, lastSyncedSkip) || other.lastSyncedSkip == lastSyncedSkip)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.lastRefreshAt, lastRefreshAt) || other.lastRefreshAt == lastRefreshAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,totalRemoteCount,lastSyncedSkip,hasMore,lastRefreshAt);
}

@override
String toString() {
    return 'PaginationMeta(totalRemoteCount: $totalRemoteCount, lastSyncedSkip: $lastSyncedSkip, hasMore: $hasMore, lastRefreshAt: $lastRefreshAt)';
}


}

/// @nodoc
abstract mixin class _$PaginationMetaCopyWith<$Res> implements $PaginationMetaCopyWith<$Res> {
  factory _$PaginationMetaCopyWith(_PaginationMeta value, $Res Function(_PaginationMeta) _then) = __$PaginationMetaCopyWithImpl;
@override @useResult
$Res call({
 int totalRemoteCount, int lastSyncedSkip, bool hasMore, DateTime? lastRefreshAt
});




}
/// @nodoc
class __$PaginationMetaCopyWithImpl<$Res>
    implements _$PaginationMetaCopyWith<$Res> {
  __$PaginationMetaCopyWithImpl(this._self, this._then);

  final _PaginationMeta _self;
  final $Res Function(_PaginationMeta) _then;

/// Create a copy of PaginationMeta
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalRemoteCount = null,Object? lastSyncedSkip = null,Object? hasMore = null,Object? lastRefreshAt = freezed,}) {
  return _then(_PaginationMeta(
totalRemoteCount: null == totalRemoteCount ? _self.totalRemoteCount : totalRemoteCount // ignore: cast_nullable_to_non_nullable
as int,lastSyncedSkip: null == lastSyncedSkip ? _self.lastSyncedSkip : lastSyncedSkip // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,lastRefreshAt: freezed == lastRefreshAt ? _self.lastRefreshAt : lastRefreshAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
