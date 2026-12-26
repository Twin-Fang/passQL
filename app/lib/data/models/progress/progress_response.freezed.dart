// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progress_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProgressResponse {

 int get solvedCount; double get correctRate; int get streakDays; ReadinessResponse? get readiness;
/// Create a copy of ProgressResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressResponseCopyWith<ProgressResponse> get copyWith => _$ProgressResponseCopyWithImpl<ProgressResponse>(this as ProgressResponse, _$identity);

  /// Serializes this ProgressResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressResponse&&(identical(other.solvedCount, solvedCount) || other.solvedCount == solvedCount)&&(identical(other.correctRate, correctRate) || other.correctRate == correctRate)&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays)&&(identical(other.readiness, readiness) || other.readiness == readiness));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,solvedCount,correctRate,streakDays,readiness);

@override
String toString() {
  return 'ProgressResponse(solvedCount: $solvedCount, correctRate: $correctRate, streakDays: $streakDays, readiness: $readiness)';
}


}

/// @nodoc
abstract mixin class $ProgressResponseCopyWith<$Res>  {
  factory $ProgressResponseCopyWith(ProgressResponse value, $Res Function(ProgressResponse) _then) = _$ProgressResponseCopyWithImpl;
@useResult
$Res call({
 int solvedCount, double correctRate, int streakDays, ReadinessResponse? readiness
});


$ReadinessResponseCopyWith<$Res>? get readiness;

}
/// @nodoc
class _$ProgressResponseCopyWithImpl<$Res>
    implements $ProgressResponseCopyWith<$Res> {
  _$ProgressResponseCopyWithImpl(this._self, this._then);

  final ProgressResponse _self;
  final $Res Function(ProgressResponse) _then;

/// Create a copy of ProgressResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? solvedCount = null,Object? correctRate = null,Object? streakDays = null,Object? readiness = freezed,}) {
  return _then(_self.copyWith(
solvedCount: null == solvedCount ? _self.solvedCount : solvedCount // ignore: cast_nullable_to_non_nullable
as int,correctRate: null == correctRate ? _self.correctRate : correctRate // ignore: cast_nullable_to_non_nullable
as double,streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,readiness: freezed == readiness ? _self.readiness : readiness // ignore: cast_nullable_to_non_nullable
as ReadinessResponse?,
  ));
}
/// Create a copy of ProgressResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadinessResponseCopyWith<$Res>? get readiness {
    if (_self.readiness == null) {
    return null;
  }

  return $ReadinessResponseCopyWith<$Res>(_self.readiness!, (value) {
    return _then(_self.copyWith(readiness: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProgressResponse].
extension ProgressResponsePatterns on ProgressResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgressResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgressResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgressResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProgressResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgressResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProgressResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int solvedCount,  double correctRate,  int streakDays,  ReadinessResponse? readiness)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgressResponse() when $default != null:
return $default(_that.solvedCount,_that.correctRate,_that.streakDays,_that.readiness);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int solvedCount,  double correctRate,  int streakDays,  ReadinessResponse? readiness)  $default,) {final _that = this;
switch (_that) {
case _ProgressResponse():
return $default(_that.solvedCount,_that.correctRate,_that.streakDays,_that.readiness);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int solvedCount,  double correctRate,  int streakDays,  ReadinessResponse? readiness)?  $default,) {final _that = this;
switch (_that) {
case _ProgressResponse() when $default != null:
return $default(_that.solvedCount,_that.correctRate,_that.streakDays,_that.readiness);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProgressResponse implements ProgressResponse {
  const _ProgressResponse({required this.solvedCount, required this.correctRate, required this.streakDays, this.readiness});
  factory _ProgressResponse.fromJson(Map<String, dynamic> json) => _$ProgressResponseFromJson(json);

@override final  int solvedCount;
@override final  double correctRate;
@override final  int streakDays;
@override final  ReadinessResponse? readiness;

/// Create a copy of ProgressResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressResponseCopyWith<_ProgressResponse> get copyWith => __$ProgressResponseCopyWithImpl<_ProgressResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProgressResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressResponse&&(identical(other.solvedCount, solvedCount) || other.solvedCount == solvedCount)&&(identical(other.correctRate, correctRate) || other.correctRate == correctRate)&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays)&&(identical(other.readiness, readiness) || other.readiness == readiness));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,solvedCount,correctRate,streakDays,readiness);

@override
String toString() {
  return 'ProgressResponse(solvedCount: $solvedCount, correctRate: $correctRate, streakDays: $streakDays, readiness: $readiness)';
}


}

/// @nodoc
abstract mixin class _$ProgressResponseCopyWith<$Res> implements $ProgressResponseCopyWith<$Res> {
  factory _$ProgressResponseCopyWith(_ProgressResponse value, $Res Function(_ProgressResponse) _then) = __$ProgressResponseCopyWithImpl;
@override @useResult
$Res call({
 int solvedCount, double correctRate, int streakDays, ReadinessResponse? readiness
});


@override $ReadinessResponseCopyWith<$Res>? get readiness;

}
/// @nodoc
class __$ProgressResponseCopyWithImpl<$Res>
    implements _$ProgressResponseCopyWith<$Res> {
  __$ProgressResponseCopyWithImpl(this._self, this._then);

  final _ProgressResponse _self;
  final $Res Function(_ProgressResponse) _then;

/// Create a copy of ProgressResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? solvedCount = null,Object? correctRate = null,Object? streakDays = null,Object? readiness = freezed,}) {
  return _then(_ProgressResponse(
solvedCount: null == solvedCount ? _self.solvedCount : solvedCount // ignore: cast_nullable_to_non_nullable
as int,correctRate: null == correctRate ? _self.correctRate : correctRate // ignore: cast_nullable_to_non_nullable
as double,streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,readiness: freezed == readiness ? _self.readiness : readiness // ignore: cast_nullable_to_non_nullable
as ReadinessResponse?,
  ));
}

/// Create a copy of ProgressResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReadinessResponseCopyWith<$Res>? get readiness {
    if (_self.readiness == null) {
    return null;
  }

  return $ReadinessResponseCopyWith<$Res>(_self.readiness!, (value) {
    return _then(_self.copyWith(readiness: value));
  });
}
}

// dart format on
