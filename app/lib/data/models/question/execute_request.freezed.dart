// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'execute_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExecuteRequest {

 String get sql;
/// Create a copy of ExecuteRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExecuteRequestCopyWith<ExecuteRequest> get copyWith => _$ExecuteRequestCopyWithImpl<ExecuteRequest>(this as ExecuteRequest, _$identity);

  /// Serializes this ExecuteRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExecuteRequest&&(identical(other.sql, sql) || other.sql == sql));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sql);

@override
String toString() {
  return 'ExecuteRequest(sql: $sql)';
}


}

/// @nodoc
abstract mixin class $ExecuteRequestCopyWith<$Res>  {
  factory $ExecuteRequestCopyWith(ExecuteRequest value, $Res Function(ExecuteRequest) _then) = _$ExecuteRequestCopyWithImpl;
@useResult
$Res call({
 String sql
});




}
/// @nodoc
class _$ExecuteRequestCopyWithImpl<$Res>
    implements $ExecuteRequestCopyWith<$Res> {
  _$ExecuteRequestCopyWithImpl(this._self, this._then);

  final ExecuteRequest _self;
  final $Res Function(ExecuteRequest) _then;

/// Create a copy of ExecuteRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sql = null,}) {
  return _then(_self.copyWith(
sql: null == sql ? _self.sql : sql // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ExecuteRequest].
extension ExecuteRequestPatterns on ExecuteRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExecuteRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExecuteRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExecuteRequest value)  $default,){
final _that = this;
switch (_that) {
case _ExecuteRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExecuteRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ExecuteRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sql)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExecuteRequest() when $default != null:
return $default(_that.sql);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sql)  $default,) {final _that = this;
switch (_that) {
case _ExecuteRequest():
return $default(_that.sql);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sql)?  $default,) {final _that = this;
switch (_that) {
case _ExecuteRequest() when $default != null:
return $default(_that.sql);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExecuteRequest implements ExecuteRequest {
  const _ExecuteRequest({required this.sql});
  factory _ExecuteRequest.fromJson(Map<String, dynamic> json) => _$ExecuteRequestFromJson(json);

@override final  String sql;

/// Create a copy of ExecuteRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExecuteRequestCopyWith<_ExecuteRequest> get copyWith => __$ExecuteRequestCopyWithImpl<_ExecuteRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExecuteRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExecuteRequest&&(identical(other.sql, sql) || other.sql == sql));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sql);

@override
String toString() {
  return 'ExecuteRequest(sql: $sql)';
}


}

/// @nodoc
abstract mixin class _$ExecuteRequestCopyWith<$Res> implements $ExecuteRequestCopyWith<$Res> {
  factory _$ExecuteRequestCopyWith(_ExecuteRequest value, $Res Function(_ExecuteRequest) _then) = __$ExecuteRequestCopyWithImpl;
@override @useResult
$Res call({
 String sql
});




}
/// @nodoc
class __$ExecuteRequestCopyWithImpl<$Res>
    implements _$ExecuteRequestCopyWith<$Res> {
  __$ExecuteRequestCopyWithImpl(this._self, this._then);

  final _ExecuteRequest _self;
  final $Res Function(_ExecuteRequest) _then;

/// Create a copy of ExecuteRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sql = null,}) {
  return _then(_ExecuteRequest(
sql: null == sql ? _self.sql : sql // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
