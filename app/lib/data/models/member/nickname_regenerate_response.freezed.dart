// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nickname_regenerate_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NicknameRegenerateResponse {

 String get nickname;
/// Create a copy of NicknameRegenerateResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NicknameRegenerateResponseCopyWith<NicknameRegenerateResponse> get copyWith => _$NicknameRegenerateResponseCopyWithImpl<NicknameRegenerateResponse>(this as NicknameRegenerateResponse, _$identity);

  /// Serializes this NicknameRegenerateResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NicknameRegenerateResponse&&(identical(other.nickname, nickname) || other.nickname == nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nickname);

@override
String toString() {
  return 'NicknameRegenerateResponse(nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class $NicknameRegenerateResponseCopyWith<$Res>  {
  factory $NicknameRegenerateResponseCopyWith(NicknameRegenerateResponse value, $Res Function(NicknameRegenerateResponse) _then) = _$NicknameRegenerateResponseCopyWithImpl;
@useResult
$Res call({
 String nickname
});




}
/// @nodoc
class _$NicknameRegenerateResponseCopyWithImpl<$Res>
    implements $NicknameRegenerateResponseCopyWith<$Res> {
  _$NicknameRegenerateResponseCopyWithImpl(this._self, this._then);

  final NicknameRegenerateResponse _self;
  final $Res Function(NicknameRegenerateResponse) _then;

/// Create a copy of NicknameRegenerateResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nickname = null,}) {
  return _then(_self.copyWith(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NicknameRegenerateResponse].
extension NicknameRegenerateResponsePatterns on NicknameRegenerateResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NicknameRegenerateResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NicknameRegenerateResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NicknameRegenerateResponse value)  $default,){
final _that = this;
switch (_that) {
case _NicknameRegenerateResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NicknameRegenerateResponse value)?  $default,){
final _that = this;
switch (_that) {
case _NicknameRegenerateResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nickname)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NicknameRegenerateResponse() when $default != null:
return $default(_that.nickname);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nickname)  $default,) {final _that = this;
switch (_that) {
case _NicknameRegenerateResponse():
return $default(_that.nickname);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nickname)?  $default,) {final _that = this;
switch (_that) {
case _NicknameRegenerateResponse() when $default != null:
return $default(_that.nickname);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NicknameRegenerateResponse implements NicknameRegenerateResponse {
  const _NicknameRegenerateResponse({required this.nickname});
  factory _NicknameRegenerateResponse.fromJson(Map<String, dynamic> json) => _$NicknameRegenerateResponseFromJson(json);

@override final  String nickname;

/// Create a copy of NicknameRegenerateResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NicknameRegenerateResponseCopyWith<_NicknameRegenerateResponse> get copyWith => __$NicknameRegenerateResponseCopyWithImpl<_NicknameRegenerateResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NicknameRegenerateResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NicknameRegenerateResponse&&(identical(other.nickname, nickname) || other.nickname == nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nickname);

@override
String toString() {
  return 'NicknameRegenerateResponse(nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class _$NicknameRegenerateResponseCopyWith<$Res> implements $NicknameRegenerateResponseCopyWith<$Res> {
  factory _$NicknameRegenerateResponseCopyWith(_NicknameRegenerateResponse value, $Res Function(_NicknameRegenerateResponse) _then) = __$NicknameRegenerateResponseCopyWithImpl;
@override @useResult
$Res call({
 String nickname
});




}
/// @nodoc
class __$NicknameRegenerateResponseCopyWithImpl<$Res>
    implements _$NicknameRegenerateResponseCopyWith<$Res> {
  __$NicknameRegenerateResponseCopyWithImpl(this._self, this._then);

  final _NicknameRegenerateResponse _self;
  final $Res Function(_NicknameRegenerateResponse) _then;

/// Create a copy of NicknameRegenerateResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nickname = null,}) {
  return _then(_NicknameRegenerateResponse(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
