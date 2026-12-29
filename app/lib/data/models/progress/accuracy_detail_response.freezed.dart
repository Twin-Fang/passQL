// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'accuracy_detail_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccuracyDetailResponse {

 List<DifficultyStat> get difficultyStats; int get everWrongQuestionCount; int get clearedWrongQuestionCount; List<WeeklyWrongCount> get remainingWrongTrend;
/// Create a copy of AccuracyDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccuracyDetailResponseCopyWith<AccuracyDetailResponse> get copyWith => _$AccuracyDetailResponseCopyWithImpl<AccuracyDetailResponse>(this as AccuracyDetailResponse, _$identity);

  /// Serializes this AccuracyDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccuracyDetailResponse&&const DeepCollectionEquality().equals(other.difficultyStats, difficultyStats)&&(identical(other.everWrongQuestionCount, everWrongQuestionCount) || other.everWrongQuestionCount == everWrongQuestionCount)&&(identical(other.clearedWrongQuestionCount, clearedWrongQuestionCount) || other.clearedWrongQuestionCount == clearedWrongQuestionCount)&&const DeepCollectionEquality().equals(other.remainingWrongTrend, remainingWrongTrend));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(difficultyStats),everWrongQuestionCount,clearedWrongQuestionCount,const DeepCollectionEquality().hash(remainingWrongTrend));

@override
String toString() {
  return 'AccuracyDetailResponse(difficultyStats: $difficultyStats, everWrongQuestionCount: $everWrongQuestionCount, clearedWrongQuestionCount: $clearedWrongQuestionCount, remainingWrongTrend: $remainingWrongTrend)';
}


}

/// @nodoc
abstract mixin class $AccuracyDetailResponseCopyWith<$Res>  {
  factory $AccuracyDetailResponseCopyWith(AccuracyDetailResponse value, $Res Function(AccuracyDetailResponse) _then) = _$AccuracyDetailResponseCopyWithImpl;
@useResult
$Res call({
 List<DifficultyStat> difficultyStats, int everWrongQuestionCount, int clearedWrongQuestionCount, List<WeeklyWrongCount> remainingWrongTrend
});




}
/// @nodoc
class _$AccuracyDetailResponseCopyWithImpl<$Res>
    implements $AccuracyDetailResponseCopyWith<$Res> {
  _$AccuracyDetailResponseCopyWithImpl(this._self, this._then);

  final AccuracyDetailResponse _self;
  final $Res Function(AccuracyDetailResponse) _then;

/// Create a copy of AccuracyDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? difficultyStats = null,Object? everWrongQuestionCount = null,Object? clearedWrongQuestionCount = null,Object? remainingWrongTrend = null,}) {
  return _then(_self.copyWith(
difficultyStats: null == difficultyStats ? _self.difficultyStats : difficultyStats // ignore: cast_nullable_to_non_nullable
as List<DifficultyStat>,everWrongQuestionCount: null == everWrongQuestionCount ? _self.everWrongQuestionCount : everWrongQuestionCount // ignore: cast_nullable_to_non_nullable
as int,clearedWrongQuestionCount: null == clearedWrongQuestionCount ? _self.clearedWrongQuestionCount : clearedWrongQuestionCount // ignore: cast_nullable_to_non_nullable
as int,remainingWrongTrend: null == remainingWrongTrend ? _self.remainingWrongTrend : remainingWrongTrend // ignore: cast_nullable_to_non_nullable
as List<WeeklyWrongCount>,
  ));
}

}


/// Adds pattern-matching-related methods to [AccuracyDetailResponse].
extension AccuracyDetailResponsePatterns on AccuracyDetailResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccuracyDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccuracyDetailResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccuracyDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _AccuracyDetailResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccuracyDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AccuracyDetailResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DifficultyStat> difficultyStats,  int everWrongQuestionCount,  int clearedWrongQuestionCount,  List<WeeklyWrongCount> remainingWrongTrend)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccuracyDetailResponse() when $default != null:
return $default(_that.difficultyStats,_that.everWrongQuestionCount,_that.clearedWrongQuestionCount,_that.remainingWrongTrend);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DifficultyStat> difficultyStats,  int everWrongQuestionCount,  int clearedWrongQuestionCount,  List<WeeklyWrongCount> remainingWrongTrend)  $default,) {final _that = this;
switch (_that) {
case _AccuracyDetailResponse():
return $default(_that.difficultyStats,_that.everWrongQuestionCount,_that.clearedWrongQuestionCount,_that.remainingWrongTrend);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DifficultyStat> difficultyStats,  int everWrongQuestionCount,  int clearedWrongQuestionCount,  List<WeeklyWrongCount> remainingWrongTrend)?  $default,) {final _that = this;
switch (_that) {
case _AccuracyDetailResponse() when $default != null:
return $default(_that.difficultyStats,_that.everWrongQuestionCount,_that.clearedWrongQuestionCount,_that.remainingWrongTrend);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccuracyDetailResponse implements AccuracyDetailResponse {
  const _AccuracyDetailResponse({final  List<DifficultyStat> difficultyStats = const [], this.everWrongQuestionCount = 0, this.clearedWrongQuestionCount = 0, final  List<WeeklyWrongCount> remainingWrongTrend = const []}): _difficultyStats = difficultyStats,_remainingWrongTrend = remainingWrongTrend;
  factory _AccuracyDetailResponse.fromJson(Map<String, dynamic> json) => _$AccuracyDetailResponseFromJson(json);

 final  List<DifficultyStat> _difficultyStats;
@override@JsonKey() List<DifficultyStat> get difficultyStats {
  if (_difficultyStats is EqualUnmodifiableListView) return _difficultyStats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_difficultyStats);
}

@override@JsonKey() final  int everWrongQuestionCount;
@override@JsonKey() final  int clearedWrongQuestionCount;
 final  List<WeeklyWrongCount> _remainingWrongTrend;
@override@JsonKey() List<WeeklyWrongCount> get remainingWrongTrend {
  if (_remainingWrongTrend is EqualUnmodifiableListView) return _remainingWrongTrend;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_remainingWrongTrend);
}


/// Create a copy of AccuracyDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccuracyDetailResponseCopyWith<_AccuracyDetailResponse> get copyWith => __$AccuracyDetailResponseCopyWithImpl<_AccuracyDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccuracyDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccuracyDetailResponse&&const DeepCollectionEquality().equals(other._difficultyStats, _difficultyStats)&&(identical(other.everWrongQuestionCount, everWrongQuestionCount) || other.everWrongQuestionCount == everWrongQuestionCount)&&(identical(other.clearedWrongQuestionCount, clearedWrongQuestionCount) || other.clearedWrongQuestionCount == clearedWrongQuestionCount)&&const DeepCollectionEquality().equals(other._remainingWrongTrend, _remainingWrongTrend));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_difficultyStats),everWrongQuestionCount,clearedWrongQuestionCount,const DeepCollectionEquality().hash(_remainingWrongTrend));

@override
String toString() {
  return 'AccuracyDetailResponse(difficultyStats: $difficultyStats, everWrongQuestionCount: $everWrongQuestionCount, clearedWrongQuestionCount: $clearedWrongQuestionCount, remainingWrongTrend: $remainingWrongTrend)';
}


}

/// @nodoc
abstract mixin class _$AccuracyDetailResponseCopyWith<$Res> implements $AccuracyDetailResponseCopyWith<$Res> {
  factory _$AccuracyDetailResponseCopyWith(_AccuracyDetailResponse value, $Res Function(_AccuracyDetailResponse) _then) = __$AccuracyDetailResponseCopyWithImpl;
@override @useResult
$Res call({
 List<DifficultyStat> difficultyStats, int everWrongQuestionCount, int clearedWrongQuestionCount, List<WeeklyWrongCount> remainingWrongTrend
});




}
/// @nodoc
class __$AccuracyDetailResponseCopyWithImpl<$Res>
    implements _$AccuracyDetailResponseCopyWith<$Res> {
  __$AccuracyDetailResponseCopyWithImpl(this._self, this._then);

  final _AccuracyDetailResponse _self;
  final $Res Function(_AccuracyDetailResponse) _then;

/// Create a copy of AccuracyDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? difficultyStats = null,Object? everWrongQuestionCount = null,Object? clearedWrongQuestionCount = null,Object? remainingWrongTrend = null,}) {
  return _then(_AccuracyDetailResponse(
difficultyStats: null == difficultyStats ? _self._difficultyStats : difficultyStats // ignore: cast_nullable_to_non_nullable
as List<DifficultyStat>,everWrongQuestionCount: null == everWrongQuestionCount ? _self.everWrongQuestionCount : everWrongQuestionCount // ignore: cast_nullable_to_non_nullable
as int,clearedWrongQuestionCount: null == clearedWrongQuestionCount ? _self.clearedWrongQuestionCount : clearedWrongQuestionCount // ignore: cast_nullable_to_non_nullable
as int,remainingWrongTrend: null == remainingWrongTrend ? _self._remainingWrongTrend : remainingWrongTrend // ignore: cast_nullable_to_non_nullable
as List<WeeklyWrongCount>,
  ));
}


}

// dart format on
