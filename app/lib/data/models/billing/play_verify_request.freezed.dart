// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'play_verify_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlayVerifyRequest {

 String get productId; String get purchaseToken;
/// Create a copy of PlayVerifyRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayVerifyRequestCopyWith<PlayVerifyRequest> get copyWith => _$PlayVerifyRequestCopyWithImpl<PlayVerifyRequest>(this as PlayVerifyRequest, _$identity);

  /// Serializes this PlayVerifyRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayVerifyRequest&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.purchaseToken, purchaseToken) || other.purchaseToken == purchaseToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,purchaseToken);

@override
String toString() {
  return 'PlayVerifyRequest(productId: $productId, purchaseToken: $purchaseToken)';
}


}

/// @nodoc
abstract mixin class $PlayVerifyRequestCopyWith<$Res>  {
  factory $PlayVerifyRequestCopyWith(PlayVerifyRequest value, $Res Function(PlayVerifyRequest) _then) = _$PlayVerifyRequestCopyWithImpl;
@useResult
$Res call({
 String productId, String purchaseToken
});




}
/// @nodoc
class _$PlayVerifyRequestCopyWithImpl<$Res>
    implements $PlayVerifyRequestCopyWith<$Res> {
  _$PlayVerifyRequestCopyWithImpl(this._self, this._then);

  final PlayVerifyRequest _self;
  final $Res Function(PlayVerifyRequest) _then;

/// Create a copy of PlayVerifyRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? purchaseToken = null,}) {
  return _then(_self.copyWith(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,purchaseToken: null == purchaseToken ? _self.purchaseToken : purchaseToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayVerifyRequest].
extension PlayVerifyRequestPatterns on PlayVerifyRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayVerifyRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayVerifyRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayVerifyRequest value)  $default,){
final _that = this;
switch (_that) {
case _PlayVerifyRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayVerifyRequest value)?  $default,){
final _that = this;
switch (_that) {
case _PlayVerifyRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  String purchaseToken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayVerifyRequest() when $default != null:
return $default(_that.productId,_that.purchaseToken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  String purchaseToken)  $default,) {final _that = this;
switch (_that) {
case _PlayVerifyRequest():
return $default(_that.productId,_that.purchaseToken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  String purchaseToken)?  $default,) {final _that = this;
switch (_that) {
case _PlayVerifyRequest() when $default != null:
return $default(_that.productId,_that.purchaseToken);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayVerifyRequest implements PlayVerifyRequest {
  const _PlayVerifyRequest({required this.productId, required this.purchaseToken});
  factory _PlayVerifyRequest.fromJson(Map<String, dynamic> json) => _$PlayVerifyRequestFromJson(json);

@override final  String productId;
@override final  String purchaseToken;

/// Create a copy of PlayVerifyRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayVerifyRequestCopyWith<_PlayVerifyRequest> get copyWith => __$PlayVerifyRequestCopyWithImpl<_PlayVerifyRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlayVerifyRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayVerifyRequest&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.purchaseToken, purchaseToken) || other.purchaseToken == purchaseToken));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,purchaseToken);

@override
String toString() {
  return 'PlayVerifyRequest(productId: $productId, purchaseToken: $purchaseToken)';
}


}

/// @nodoc
abstract mixin class _$PlayVerifyRequestCopyWith<$Res> implements $PlayVerifyRequestCopyWith<$Res> {
  factory _$PlayVerifyRequestCopyWith(_PlayVerifyRequest value, $Res Function(_PlayVerifyRequest) _then) = __$PlayVerifyRequestCopyWithImpl;
@override @useResult
$Res call({
 String productId, String purchaseToken
});




}
/// @nodoc
class __$PlayVerifyRequestCopyWithImpl<$Res>
    implements _$PlayVerifyRequestCopyWith<$Res> {
  __$PlayVerifyRequestCopyWithImpl(this._self, this._then);

  final _PlayVerifyRequest _self;
  final $Res Function(_PlayVerifyRequest) _then;

/// Create a copy of PlayVerifyRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? purchaseToken = null,}) {
  return _then(_PlayVerifyRequest(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,purchaseToken: null == purchaseToken ? _self.purchaseToken : purchaseToken // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
