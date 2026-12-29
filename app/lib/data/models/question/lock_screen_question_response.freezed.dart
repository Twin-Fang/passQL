// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lock_screen_question_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LockScreenQuestionResponse {

 String get questionUuid;
/// Create a copy of LockScreenQuestionResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LockScreenQuestionResponseCopyWith<LockScreenQuestionResponse> get copyWith => _$LockScreenQuestionResponseCopyWithImpl<LockScreenQuestionResponse>(this as LockScreenQuestionResponse, _$identity);

  /// Serializes this LockScreenQuestionResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LockScreenQuestionResponse&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid);

@override
String toString() {
  return 'LockScreenQuestionResponse(questionUuid: $questionUuid)';
}


}

/// @nodoc
abstract mixin class $LockScreenQuestionResponseCopyWith<$Res>  {
  factory $LockScreenQuestionResponseCopyWith(LockScreenQuestionResponse value, $Res Function(LockScreenQuestionResponse) _then) = _$LockScreenQuestionResponseCopyWithImpl;
@useResult
$Res call({
 String questionUuid
});




}
/// @nodoc
class _$LockScreenQuestionResponseCopyWithImpl<$Res>
    implements $LockScreenQuestionResponseCopyWith<$Res> {
  _$LockScreenQuestionResponseCopyWithImpl(this._self, this._then);

  final LockScreenQuestionResponse _self;
  final $Res Function(LockScreenQuestionResponse) _then;

/// Create a copy of LockScreenQuestionResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionUuid = null,}) {
  return _then(_self.copyWith(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LockScreenQuestionResponse].
extension LockScreenQuestionResponsePatterns on LockScreenQuestionResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LockScreenQuestionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LockScreenQuestionResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LockScreenQuestionResponse value)  $default,){
final _that = this;
switch (_that) {
case _LockScreenQuestionResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LockScreenQuestionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _LockScreenQuestionResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String questionUuid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LockScreenQuestionResponse() when $default != null:
return $default(_that.questionUuid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String questionUuid)  $default,) {final _that = this;
switch (_that) {
case _LockScreenQuestionResponse():
return $default(_that.questionUuid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String questionUuid)?  $default,) {final _that = this;
switch (_that) {
case _LockScreenQuestionResponse() when $default != null:
return $default(_that.questionUuid);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LockScreenQuestionResponse implements LockScreenQuestionResponse {
  const _LockScreenQuestionResponse({required this.questionUuid});
  factory _LockScreenQuestionResponse.fromJson(Map<String, dynamic> json) => _$LockScreenQuestionResponseFromJson(json);

@override final  String questionUuid;

/// Create a copy of LockScreenQuestionResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LockScreenQuestionResponseCopyWith<_LockScreenQuestionResponse> get copyWith => __$LockScreenQuestionResponseCopyWithImpl<_LockScreenQuestionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LockScreenQuestionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LockScreenQuestionResponse&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionUuid);

@override
String toString() {
  return 'LockScreenQuestionResponse(questionUuid: $questionUuid)';
}


}

/// @nodoc
abstract mixin class _$LockScreenQuestionResponseCopyWith<$Res> implements $LockScreenQuestionResponseCopyWith<$Res> {
  factory _$LockScreenQuestionResponseCopyWith(_LockScreenQuestionResponse value, $Res Function(_LockScreenQuestionResponse) _then) = __$LockScreenQuestionResponseCopyWithImpl;
@override @useResult
$Res call({
 String questionUuid
});




}
/// @nodoc
class __$LockScreenQuestionResponseCopyWithImpl<$Res>
    implements _$LockScreenQuestionResponseCopyWith<$Res> {
  __$LockScreenQuestionResponseCopyWithImpl(this._self, this._then);

  final _LockScreenQuestionResponse _self;
  final $Res Function(_LockScreenQuestionResponse) _then;

/// Create a copy of LockScreenQuestionResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionUuid = null,}) {
  return _then(_LockScreenQuestionResponse(
questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
