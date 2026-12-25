// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'difficulty_stat.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DifficultyStat {

 int get difficulty; int get solvedCount; double get correctRate;
/// Create a copy of DifficultyStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DifficultyStatCopyWith<DifficultyStat> get copyWith => _$DifficultyStatCopyWithImpl<DifficultyStat>(this as DifficultyStat, _$identity);

  /// Serializes this DifficultyStat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DifficultyStat&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.solvedCount, solvedCount) || other.solvedCount == solvedCount)&&(identical(other.correctRate, correctRate) || other.correctRate == correctRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,difficulty,solvedCount,correctRate);

@override
String toString() {
  return 'DifficultyStat(difficulty: $difficulty, solvedCount: $solvedCount, correctRate: $correctRate)';
}


}

/// @nodoc
abstract mixin class $DifficultyStatCopyWith<$Res>  {
  factory $DifficultyStatCopyWith(DifficultyStat value, $Res Function(DifficultyStat) _then) = _$DifficultyStatCopyWithImpl;
@useResult
$Res call({
 int difficulty, int solvedCount, double correctRate
});




}
/// @nodoc
class _$DifficultyStatCopyWithImpl<$Res>
    implements $DifficultyStatCopyWith<$Res> {
  _$DifficultyStatCopyWithImpl(this._self, this._then);

  final DifficultyStat _self;
  final $Res Function(DifficultyStat) _then;

/// Create a copy of DifficultyStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? difficulty = null,Object? solvedCount = null,Object? correctRate = null,}) {
  return _then(_self.copyWith(
difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int,solvedCount: null == solvedCount ? _self.solvedCount : solvedCount // ignore: cast_nullable_to_non_nullable
as int,correctRate: null == correctRate ? _self.correctRate : correctRate // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [DifficultyStat].
extension DifficultyStatPatterns on DifficultyStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DifficultyStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DifficultyStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DifficultyStat value)  $default,){
final _that = this;
switch (_that) {
case _DifficultyStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DifficultyStat value)?  $default,){
final _that = this;
switch (_that) {
case _DifficultyStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int difficulty,  int solvedCount,  double correctRate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DifficultyStat() when $default != null:
return $default(_that.difficulty,_that.solvedCount,_that.correctRate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int difficulty,  int solvedCount,  double correctRate)  $default,) {final _that = this;
switch (_that) {
case _DifficultyStat():
return $default(_that.difficulty,_that.solvedCount,_that.correctRate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int difficulty,  int solvedCount,  double correctRate)?  $default,) {final _that = this;
switch (_that) {
case _DifficultyStat() when $default != null:
return $default(_that.difficulty,_that.solvedCount,_that.correctRate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DifficultyStat implements DifficultyStat {
  const _DifficultyStat({required this.difficulty, this.solvedCount = 0, this.correctRate = 0.0});
  factory _DifficultyStat.fromJson(Map<String, dynamic> json) => _$DifficultyStatFromJson(json);

@override final  int difficulty;
@override@JsonKey() final  int solvedCount;
@override@JsonKey() final  double correctRate;

/// Create a copy of DifficultyStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DifficultyStatCopyWith<_DifficultyStat> get copyWith => __$DifficultyStatCopyWithImpl<_DifficultyStat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DifficultyStatToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DifficultyStat&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.solvedCount, solvedCount) || other.solvedCount == solvedCount)&&(identical(other.correctRate, correctRate) || other.correctRate == correctRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,difficulty,solvedCount,correctRate);

@override
String toString() {
  return 'DifficultyStat(difficulty: $difficulty, solvedCount: $solvedCount, correctRate: $correctRate)';
}


}

/// @nodoc
abstract mixin class _$DifficultyStatCopyWith<$Res> implements $DifficultyStatCopyWith<$Res> {
  factory _$DifficultyStatCopyWith(_DifficultyStat value, $Res Function(_DifficultyStat) _then) = __$DifficultyStatCopyWithImpl;
@override @useResult
$Res call({
 int difficulty, int solvedCount, double correctRate
});




}
/// @nodoc
class __$DifficultyStatCopyWithImpl<$Res>
    implements _$DifficultyStatCopyWith<$Res> {
  __$DifficultyStatCopyWithImpl(this._self, this._then);

  final _DifficultyStat _self;
  final $Res Function(_DifficultyStat) _then;

/// Create a copy of DifficultyStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? difficulty = null,Object? solvedCount = null,Object? correctRate = null,}) {
  return _then(_DifficultyStat(
difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int,solvedCount: null == solvedCount ? _self.solvedCount : solvedCount // ignore: cast_nullable_to_non_nullable
as int,correctRate: null == correctRate ? _self.correctRate : correctRate // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
