// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_store_verify_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppStoreVerifyRequest {

 String get productId; String get signedTransaction;
/// Create a copy of AppStoreVerifyRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppStoreVerifyRequestCopyWith<AppStoreVerifyRequest> get copyWith => _$AppStoreVerifyRequestCopyWithImpl<AppStoreVerifyRequest>(this as AppStoreVerifyRequest, _$identity);

  /// Serializes this AppStoreVerifyRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppStoreVerifyRequest&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.signedTransaction, signedTransaction) || other.signedTransaction == signedTransaction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,signedTransaction);

@override
String toString() {
  return 'AppStoreVerifyRequest(productId: $productId, signedTransaction: $signedTransaction)';
}


}

/// @nodoc
abstract mixin class $AppStoreVerifyRequestCopyWith<$Res>  {
  factory $AppStoreVerifyRequestCopyWith(AppStoreVerifyRequest value, $Res Function(AppStoreVerifyRequest) _then) = _$AppStoreVerifyRequestCopyWithImpl;
@useResult
$Res call({
 String productId, String signedTransaction
});




}
/// @nodoc
class _$AppStoreVerifyRequestCopyWithImpl<$Res>
    implements $AppStoreVerifyRequestCopyWith<$Res> {
  _$AppStoreVerifyRequestCopyWithImpl(this._self, this._then);

  final AppStoreVerifyRequest _self;
  final $Res Function(AppStoreVerifyRequest) _then;

/// Create a copy of AppStoreVerifyRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? signedTransaction = null,}) {
  return _then(_self.copyWith(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,signedTransaction: null == signedTransaction ? _self.signedTransaction : signedTransaction // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AppStoreVerifyRequest].
extension AppStoreVerifyRequestPatterns on AppStoreVerifyRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppStoreVerifyRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppStoreVerifyRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppStoreVerifyRequest value)  $default,){
final _that = this;
switch (_that) {
case _AppStoreVerifyRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppStoreVerifyRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AppStoreVerifyRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  String signedTransaction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppStoreVerifyRequest() when $default != null:
return $default(_that.productId,_that.signedTransaction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  String signedTransaction)  $default,) {final _that = this;
switch (_that) {
case _AppStoreVerifyRequest():
return $default(_that.productId,_that.signedTransaction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  String signedTransaction)?  $default,) {final _that = this;
switch (_that) {
case _AppStoreVerifyRequest() when $default != null:
return $default(_that.productId,_that.signedTransaction);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppStoreVerifyRequest implements AppStoreVerifyRequest {
  const _AppStoreVerifyRequest({required this.productId, required this.signedTransaction});
  factory _AppStoreVerifyRequest.fromJson(Map<String, dynamic> json) => _$AppStoreVerifyRequestFromJson(json);

@override final  String productId;
@override final  String signedTransaction;

/// Create a copy of AppStoreVerifyRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppStoreVerifyRequestCopyWith<_AppStoreVerifyRequest> get copyWith => __$AppStoreVerifyRequestCopyWithImpl<_AppStoreVerifyRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppStoreVerifyRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppStoreVerifyRequest&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.signedTransaction, signedTransaction) || other.signedTransaction == signedTransaction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,signedTransaction);

@override
String toString() {
  return 'AppStoreVerifyRequest(productId: $productId, signedTransaction: $signedTransaction)';
}


}

/// @nodoc
abstract mixin class _$AppStoreVerifyRequestCopyWith<$Res> implements $AppStoreVerifyRequestCopyWith<$Res> {
  factory _$AppStoreVerifyRequestCopyWith(_AppStoreVerifyRequest value, $Res Function(_AppStoreVerifyRequest) _then) = __$AppStoreVerifyRequestCopyWithImpl;
@override @useResult
$Res call({
 String productId, String signedTransaction
});




}
/// @nodoc
class __$AppStoreVerifyRequestCopyWithImpl<$Res>
    implements _$AppStoreVerifyRequestCopyWith<$Res> {
  __$AppStoreVerifyRequestCopyWithImpl(this._self, this._then);

  final _AppStoreVerifyRequest _self;
  final $Res Function(_AppStoreVerifyRequest) _then;

/// Create a copy of AppStoreVerifyRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? signedTransaction = null,}) {
  return _then(_AppStoreVerifyRequest(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,signedTransaction: null == signedTransaction ? _self.signedTransaction : signedTransaction // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
