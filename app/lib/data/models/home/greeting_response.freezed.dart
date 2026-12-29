// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'greeting_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GreetingResponse {

 String get nickname; String get message; String get messageType;
/// Create a copy of GreetingResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GreetingResponseCopyWith<GreetingResponse> get copyWith => _$GreetingResponseCopyWithImpl<GreetingResponse>(this as GreetingResponse, _$identity);

  /// Serializes this GreetingResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GreetingResponse&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.message, message) || other.message == message)&&(identical(other.messageType, messageType) || other.messageType == messageType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nickname,message,messageType);

@override
String toString() {
  return 'GreetingResponse(nickname: $nickname, message: $message, messageType: $messageType)';
}


}

/// @nodoc
abstract mixin class $GreetingResponseCopyWith<$Res>  {
  factory $GreetingResponseCopyWith(GreetingResponse value, $Res Function(GreetingResponse) _then) = _$GreetingResponseCopyWithImpl;
@useResult
$Res call({
 String nickname, String message, String messageType
});




}
/// @nodoc
class _$GreetingResponseCopyWithImpl<$Res>
    implements $GreetingResponseCopyWith<$Res> {
  _$GreetingResponseCopyWithImpl(this._self, this._then);

  final GreetingResponse _self;
  final $Res Function(GreetingResponse) _then;

/// Create a copy of GreetingResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nickname = null,Object? message = null,Object? messageType = null,}) {
  return _then(_self.copyWith(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,messageType: null == messageType ? _self.messageType : messageType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GreetingResponse].
extension GreetingResponsePatterns on GreetingResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GreetingResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GreetingResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GreetingResponse value)  $default,){
final _that = this;
switch (_that) {
case _GreetingResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GreetingResponse value)?  $default,){
final _that = this;
switch (_that) {
case _GreetingResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nickname,  String message,  String messageType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GreetingResponse() when $default != null:
return $default(_that.nickname,_that.message,_that.messageType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nickname,  String message,  String messageType)  $default,) {final _that = this;
switch (_that) {
case _GreetingResponse():
return $default(_that.nickname,_that.message,_that.messageType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nickname,  String message,  String messageType)?  $default,) {final _that = this;
switch (_that) {
case _GreetingResponse() when $default != null:
return $default(_that.nickname,_that.message,_that.messageType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GreetingResponse implements GreetingResponse {
  const _GreetingResponse({required this.nickname, required this.message, required this.messageType});
  factory _GreetingResponse.fromJson(Map<String, dynamic> json) => _$GreetingResponseFromJson(json);

@override final  String nickname;
@override final  String message;
@override final  String messageType;

/// Create a copy of GreetingResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GreetingResponseCopyWith<_GreetingResponse> get copyWith => __$GreetingResponseCopyWithImpl<_GreetingResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GreetingResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GreetingResponse&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.message, message) || other.message == message)&&(identical(other.messageType, messageType) || other.messageType == messageType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nickname,message,messageType);

@override
String toString() {
  return 'GreetingResponse(nickname: $nickname, message: $message, messageType: $messageType)';
}


}

/// @nodoc
abstract mixin class _$GreetingResponseCopyWith<$Res> implements $GreetingResponseCopyWith<$Res> {
  factory _$GreetingResponseCopyWith(_GreetingResponse value, $Res Function(_GreetingResponse) _then) = __$GreetingResponseCopyWithImpl;
@override @useResult
$Res call({
 String nickname, String message, String messageType
});




}
/// @nodoc
class __$GreetingResponseCopyWithImpl<$Res>
    implements _$GreetingResponseCopyWith<$Res> {
  __$GreetingResponseCopyWithImpl(this._self, this._then);

  final _GreetingResponse _self;
  final $Res Function(_GreetingResponse) _then;

/// Create a copy of GreetingResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nickname = null,Object? message = null,Object? messageType = null,}) {
  return _then(_GreetingResponse(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,messageType: null == messageType ? _self.messageType : messageType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
