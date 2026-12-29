// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ad_bonus_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdBonusRequest {

 String? get rewardNonce;
/// Create a copy of AdBonusRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdBonusRequestCopyWith<AdBonusRequest> get copyWith => _$AdBonusRequestCopyWithImpl<AdBonusRequest>(this as AdBonusRequest, _$identity);

  /// Serializes this AdBonusRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdBonusRequest&&(identical(other.rewardNonce, rewardNonce) || other.rewardNonce == rewardNonce));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rewardNonce);

@override
String toString() {
  return 'AdBonusRequest(rewardNonce: $rewardNonce)';
}


}

/// @nodoc
abstract mixin class $AdBonusRequestCopyWith<$Res>  {
  factory $AdBonusRequestCopyWith(AdBonusRequest value, $Res Function(AdBonusRequest) _then) = _$AdBonusRequestCopyWithImpl;
@useResult
$Res call({
 String? rewardNonce
});




}
/// @nodoc
class _$AdBonusRequestCopyWithImpl<$Res>
    implements $AdBonusRequestCopyWith<$Res> {
  _$AdBonusRequestCopyWithImpl(this._self, this._then);

  final AdBonusRequest _self;
  final $Res Function(AdBonusRequest) _then;

/// Create a copy of AdBonusRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rewardNonce = freezed,}) {
  return _then(_self.copyWith(
rewardNonce: freezed == rewardNonce ? _self.rewardNonce : rewardNonce // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdBonusRequest].
extension AdBonusRequestPatterns on AdBonusRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdBonusRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdBonusRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdBonusRequest value)  $default,){
final _that = this;
switch (_that) {
case _AdBonusRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdBonusRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AdBonusRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? rewardNonce)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdBonusRequest() when $default != null:
return $default(_that.rewardNonce);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? rewardNonce)  $default,) {final _that = this;
switch (_that) {
case _AdBonusRequest():
return $default(_that.rewardNonce);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? rewardNonce)?  $default,) {final _that = this;
switch (_that) {
case _AdBonusRequest() when $default != null:
return $default(_that.rewardNonce);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdBonusRequest implements AdBonusRequest {
  const _AdBonusRequest({this.rewardNonce});
  factory _AdBonusRequest.fromJson(Map<String, dynamic> json) => _$AdBonusRequestFromJson(json);

@override final  String? rewardNonce;

/// Create a copy of AdBonusRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdBonusRequestCopyWith<_AdBonusRequest> get copyWith => __$AdBonusRequestCopyWithImpl<_AdBonusRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdBonusRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdBonusRequest&&(identical(other.rewardNonce, rewardNonce) || other.rewardNonce == rewardNonce));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rewardNonce);

@override
String toString() {
  return 'AdBonusRequest(rewardNonce: $rewardNonce)';
}


}

/// @nodoc
abstract mixin class _$AdBonusRequestCopyWith<$Res> implements $AdBonusRequestCopyWith<$Res> {
  factory _$AdBonusRequestCopyWith(_AdBonusRequest value, $Res Function(_AdBonusRequest) _then) = __$AdBonusRequestCopyWithImpl;
@override @useResult
$Res call({
 String? rewardNonce
});




}
/// @nodoc
class __$AdBonusRequestCopyWithImpl<$Res>
    implements _$AdBonusRequestCopyWith<$Res> {
  __$AdBonusRequestCopyWithImpl(this._self, this._then);

  final _AdBonusRequest _self;
  final $Res Function(_AdBonusRequest) _then;

/// Create a copy of AdBonusRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rewardNonce = freezed,}) {
  return _then(_AdBonusRequest(
rewardNonce: freezed == rewardNonce ? _self.rewardNonce : rewardNonce // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
