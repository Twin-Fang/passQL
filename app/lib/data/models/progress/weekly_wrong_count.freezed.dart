// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weekly_wrong_count.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WeeklyWrongCount {

 String get weekStartDate; int get remainingWrongCount;
/// Create a copy of WeeklyWrongCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeeklyWrongCountCopyWith<WeeklyWrongCount> get copyWith => _$WeeklyWrongCountCopyWithImpl<WeeklyWrongCount>(this as WeeklyWrongCount, _$identity);

  /// Serializes this WeeklyWrongCount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeeklyWrongCount&&(identical(other.weekStartDate, weekStartDate) || other.weekStartDate == weekStartDate)&&(identical(other.remainingWrongCount, remainingWrongCount) || other.remainingWrongCount == remainingWrongCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,weekStartDate,remainingWrongCount);

@override
String toString() {
  return 'WeeklyWrongCount(weekStartDate: $weekStartDate, remainingWrongCount: $remainingWrongCount)';
}


}

/// @nodoc
abstract mixin class $WeeklyWrongCountCopyWith<$Res>  {
  factory $WeeklyWrongCountCopyWith(WeeklyWrongCount value, $Res Function(WeeklyWrongCount) _then) = _$WeeklyWrongCountCopyWithImpl;
@useResult
$Res call({
 String weekStartDate, int remainingWrongCount
});




}
/// @nodoc
class _$WeeklyWrongCountCopyWithImpl<$Res>
    implements $WeeklyWrongCountCopyWith<$Res> {
  _$WeeklyWrongCountCopyWithImpl(this._self, this._then);

  final WeeklyWrongCount _self;
  final $Res Function(WeeklyWrongCount) _then;

/// Create a copy of WeeklyWrongCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weekStartDate = null,Object? remainingWrongCount = null,}) {
  return _then(_self.copyWith(
weekStartDate: null == weekStartDate ? _self.weekStartDate : weekStartDate // ignore: cast_nullable_to_non_nullable
as String,remainingWrongCount: null == remainingWrongCount ? _self.remainingWrongCount : remainingWrongCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WeeklyWrongCount].
extension WeeklyWrongCountPatterns on WeeklyWrongCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeeklyWrongCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeeklyWrongCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeeklyWrongCount value)  $default,){
final _that = this;
switch (_that) {
case _WeeklyWrongCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeeklyWrongCount value)?  $default,){
final _that = this;
switch (_that) {
case _WeeklyWrongCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String weekStartDate,  int remainingWrongCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeeklyWrongCount() when $default != null:
return $default(_that.weekStartDate,_that.remainingWrongCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String weekStartDate,  int remainingWrongCount)  $default,) {final _that = this;
switch (_that) {
case _WeeklyWrongCount():
return $default(_that.weekStartDate,_that.remainingWrongCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String weekStartDate,  int remainingWrongCount)?  $default,) {final _that = this;
switch (_that) {
case _WeeklyWrongCount() when $default != null:
return $default(_that.weekStartDate,_that.remainingWrongCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WeeklyWrongCount implements WeeklyWrongCount {
  const _WeeklyWrongCount({required this.weekStartDate, this.remainingWrongCount = 0});
  factory _WeeklyWrongCount.fromJson(Map<String, dynamic> json) => _$WeeklyWrongCountFromJson(json);

@override final  String weekStartDate;
@override@JsonKey() final  int remainingWrongCount;

/// Create a copy of WeeklyWrongCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeeklyWrongCountCopyWith<_WeeklyWrongCount> get copyWith => __$WeeklyWrongCountCopyWithImpl<_WeeklyWrongCount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeeklyWrongCountToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeeklyWrongCount&&(identical(other.weekStartDate, weekStartDate) || other.weekStartDate == weekStartDate)&&(identical(other.remainingWrongCount, remainingWrongCount) || other.remainingWrongCount == remainingWrongCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,weekStartDate,remainingWrongCount);

@override
String toString() {
  return 'WeeklyWrongCount(weekStartDate: $weekStartDate, remainingWrongCount: $remainingWrongCount)';
}


}

/// @nodoc
abstract mixin class _$WeeklyWrongCountCopyWith<$Res> implements $WeeklyWrongCountCopyWith<$Res> {
  factory _$WeeklyWrongCountCopyWith(_WeeklyWrongCount value, $Res Function(_WeeklyWrongCount) _then) = __$WeeklyWrongCountCopyWithImpl;
@override @useResult
$Res call({
 String weekStartDate, int remainingWrongCount
});




}
/// @nodoc
class __$WeeklyWrongCountCopyWithImpl<$Res>
    implements _$WeeklyWrongCountCopyWith<$Res> {
  __$WeeklyWrongCountCopyWithImpl(this._self, this._then);

  final _WeeklyWrongCount _self;
  final $Res Function(_WeeklyWrongCount) _then;

/// Create a copy of WeeklyWrongCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weekStartDate = null,Object? remainingWrongCount = null,}) {
  return _then(_WeeklyWrongCount(
weekStartDate: null == weekStartDate ? _self.weekStartDate : weekStartDate // ignore: cast_nullable_to_non_nullable
as String,remainingWrongCount: null == remainingWrongCount ? _self.remainingWrongCount : remainingWrongCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
