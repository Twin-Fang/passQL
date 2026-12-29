// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'study_pattern_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudyPatternResponse {

 int get dailyWindowDays; List<HeatmapEntry> get dailyRecords; int get recentAttemptCount; int get recentCorrectCount; int get recentStudyDayCount; int? get accuracyChangePoints; int get patternWindowDays; List<int> get weekdayAttemptCounts; List<int> get hourAttemptCounts; int get patternAttemptCount; int get minimumPatternAttemptCount; int? get busiestWeekdayIndex; int? get busiestHour; int get totalStudyDayCount; int get longestStreakDays;
/// Create a copy of StudyPatternResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudyPatternResponseCopyWith<StudyPatternResponse> get copyWith => _$StudyPatternResponseCopyWithImpl<StudyPatternResponse>(this as StudyPatternResponse, _$identity);

  /// Serializes this StudyPatternResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudyPatternResponse&&(identical(other.dailyWindowDays, dailyWindowDays) || other.dailyWindowDays == dailyWindowDays)&&const DeepCollectionEquality().equals(other.dailyRecords, dailyRecords)&&(identical(other.recentAttemptCount, recentAttemptCount) || other.recentAttemptCount == recentAttemptCount)&&(identical(other.recentCorrectCount, recentCorrectCount) || other.recentCorrectCount == recentCorrectCount)&&(identical(other.recentStudyDayCount, recentStudyDayCount) || other.recentStudyDayCount == recentStudyDayCount)&&(identical(other.accuracyChangePoints, accuracyChangePoints) || other.accuracyChangePoints == accuracyChangePoints)&&(identical(other.patternWindowDays, patternWindowDays) || other.patternWindowDays == patternWindowDays)&&const DeepCollectionEquality().equals(other.weekdayAttemptCounts, weekdayAttemptCounts)&&const DeepCollectionEquality().equals(other.hourAttemptCounts, hourAttemptCounts)&&(identical(other.patternAttemptCount, patternAttemptCount) || other.patternAttemptCount == patternAttemptCount)&&(identical(other.minimumPatternAttemptCount, minimumPatternAttemptCount) || other.minimumPatternAttemptCount == minimumPatternAttemptCount)&&(identical(other.busiestWeekdayIndex, busiestWeekdayIndex) || other.busiestWeekdayIndex == busiestWeekdayIndex)&&(identical(other.busiestHour, busiestHour) || other.busiestHour == busiestHour)&&(identical(other.totalStudyDayCount, totalStudyDayCount) || other.totalStudyDayCount == totalStudyDayCount)&&(identical(other.longestStreakDays, longestStreakDays) || other.longestStreakDays == longestStreakDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dailyWindowDays,const DeepCollectionEquality().hash(dailyRecords),recentAttemptCount,recentCorrectCount,recentStudyDayCount,accuracyChangePoints,patternWindowDays,const DeepCollectionEquality().hash(weekdayAttemptCounts),const DeepCollectionEquality().hash(hourAttemptCounts),patternAttemptCount,minimumPatternAttemptCount,busiestWeekdayIndex,busiestHour,totalStudyDayCount,longestStreakDays);

@override
String toString() {
  return 'StudyPatternResponse(dailyWindowDays: $dailyWindowDays, dailyRecords: $dailyRecords, recentAttemptCount: $recentAttemptCount, recentCorrectCount: $recentCorrectCount, recentStudyDayCount: $recentStudyDayCount, accuracyChangePoints: $accuracyChangePoints, patternWindowDays: $patternWindowDays, weekdayAttemptCounts: $weekdayAttemptCounts, hourAttemptCounts: $hourAttemptCounts, patternAttemptCount: $patternAttemptCount, minimumPatternAttemptCount: $minimumPatternAttemptCount, busiestWeekdayIndex: $busiestWeekdayIndex, busiestHour: $busiestHour, totalStudyDayCount: $totalStudyDayCount, longestStreakDays: $longestStreakDays)';
}


}

/// @nodoc
abstract mixin class $StudyPatternResponseCopyWith<$Res>  {
  factory $StudyPatternResponseCopyWith(StudyPatternResponse value, $Res Function(StudyPatternResponse) _then) = _$StudyPatternResponseCopyWithImpl;
@useResult
$Res call({
 int dailyWindowDays, List<HeatmapEntry> dailyRecords, int recentAttemptCount, int recentCorrectCount, int recentStudyDayCount, int? accuracyChangePoints, int patternWindowDays, List<int> weekdayAttemptCounts, List<int> hourAttemptCounts, int patternAttemptCount, int minimumPatternAttemptCount, int? busiestWeekdayIndex, int? busiestHour, int totalStudyDayCount, int longestStreakDays
});




}
/// @nodoc
class _$StudyPatternResponseCopyWithImpl<$Res>
    implements $StudyPatternResponseCopyWith<$Res> {
  _$StudyPatternResponseCopyWithImpl(this._self, this._then);

  final StudyPatternResponse _self;
  final $Res Function(StudyPatternResponse) _then;

/// Create a copy of StudyPatternResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dailyWindowDays = null,Object? dailyRecords = null,Object? recentAttemptCount = null,Object? recentCorrectCount = null,Object? recentStudyDayCount = null,Object? accuracyChangePoints = freezed,Object? patternWindowDays = null,Object? weekdayAttemptCounts = null,Object? hourAttemptCounts = null,Object? patternAttemptCount = null,Object? minimumPatternAttemptCount = null,Object? busiestWeekdayIndex = freezed,Object? busiestHour = freezed,Object? totalStudyDayCount = null,Object? longestStreakDays = null,}) {
  return _then(_self.copyWith(
dailyWindowDays: null == dailyWindowDays ? _self.dailyWindowDays : dailyWindowDays // ignore: cast_nullable_to_non_nullable
as int,dailyRecords: null == dailyRecords ? _self.dailyRecords : dailyRecords // ignore: cast_nullable_to_non_nullable
as List<HeatmapEntry>,recentAttemptCount: null == recentAttemptCount ? _self.recentAttemptCount : recentAttemptCount // ignore: cast_nullable_to_non_nullable
as int,recentCorrectCount: null == recentCorrectCount ? _self.recentCorrectCount : recentCorrectCount // ignore: cast_nullable_to_non_nullable
as int,recentStudyDayCount: null == recentStudyDayCount ? _self.recentStudyDayCount : recentStudyDayCount // ignore: cast_nullable_to_non_nullable
as int,accuracyChangePoints: freezed == accuracyChangePoints ? _self.accuracyChangePoints : accuracyChangePoints // ignore: cast_nullable_to_non_nullable
as int?,patternWindowDays: null == patternWindowDays ? _self.patternWindowDays : patternWindowDays // ignore: cast_nullable_to_non_nullable
as int,weekdayAttemptCounts: null == weekdayAttemptCounts ? _self.weekdayAttemptCounts : weekdayAttemptCounts // ignore: cast_nullable_to_non_nullable
as List<int>,hourAttemptCounts: null == hourAttemptCounts ? _self.hourAttemptCounts : hourAttemptCounts // ignore: cast_nullable_to_non_nullable
as List<int>,patternAttemptCount: null == patternAttemptCount ? _self.patternAttemptCount : patternAttemptCount // ignore: cast_nullable_to_non_nullable
as int,minimumPatternAttemptCount: null == minimumPatternAttemptCount ? _self.minimumPatternAttemptCount : minimumPatternAttemptCount // ignore: cast_nullable_to_non_nullable
as int,busiestWeekdayIndex: freezed == busiestWeekdayIndex ? _self.busiestWeekdayIndex : busiestWeekdayIndex // ignore: cast_nullable_to_non_nullable
as int?,busiestHour: freezed == busiestHour ? _self.busiestHour : busiestHour // ignore: cast_nullable_to_non_nullable
as int?,totalStudyDayCount: null == totalStudyDayCount ? _self.totalStudyDayCount : totalStudyDayCount // ignore: cast_nullable_to_non_nullable
as int,longestStreakDays: null == longestStreakDays ? _self.longestStreakDays : longestStreakDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StudyPatternResponse].
extension StudyPatternResponsePatterns on StudyPatternResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudyPatternResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudyPatternResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudyPatternResponse value)  $default,){
final _that = this;
switch (_that) {
case _StudyPatternResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudyPatternResponse value)?  $default,){
final _that = this;
switch (_that) {
case _StudyPatternResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int dailyWindowDays,  List<HeatmapEntry> dailyRecords,  int recentAttemptCount,  int recentCorrectCount,  int recentStudyDayCount,  int? accuracyChangePoints,  int patternWindowDays,  List<int> weekdayAttemptCounts,  List<int> hourAttemptCounts,  int patternAttemptCount,  int minimumPatternAttemptCount,  int? busiestWeekdayIndex,  int? busiestHour,  int totalStudyDayCount,  int longestStreakDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudyPatternResponse() when $default != null:
return $default(_that.dailyWindowDays,_that.dailyRecords,_that.recentAttemptCount,_that.recentCorrectCount,_that.recentStudyDayCount,_that.accuracyChangePoints,_that.patternWindowDays,_that.weekdayAttemptCounts,_that.hourAttemptCounts,_that.patternAttemptCount,_that.minimumPatternAttemptCount,_that.busiestWeekdayIndex,_that.busiestHour,_that.totalStudyDayCount,_that.longestStreakDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int dailyWindowDays,  List<HeatmapEntry> dailyRecords,  int recentAttemptCount,  int recentCorrectCount,  int recentStudyDayCount,  int? accuracyChangePoints,  int patternWindowDays,  List<int> weekdayAttemptCounts,  List<int> hourAttemptCounts,  int patternAttemptCount,  int minimumPatternAttemptCount,  int? busiestWeekdayIndex,  int? busiestHour,  int totalStudyDayCount,  int longestStreakDays)  $default,) {final _that = this;
switch (_that) {
case _StudyPatternResponse():
return $default(_that.dailyWindowDays,_that.dailyRecords,_that.recentAttemptCount,_that.recentCorrectCount,_that.recentStudyDayCount,_that.accuracyChangePoints,_that.patternWindowDays,_that.weekdayAttemptCounts,_that.hourAttemptCounts,_that.patternAttemptCount,_that.minimumPatternAttemptCount,_that.busiestWeekdayIndex,_that.busiestHour,_that.totalStudyDayCount,_that.longestStreakDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int dailyWindowDays,  List<HeatmapEntry> dailyRecords,  int recentAttemptCount,  int recentCorrectCount,  int recentStudyDayCount,  int? accuracyChangePoints,  int patternWindowDays,  List<int> weekdayAttemptCounts,  List<int> hourAttemptCounts,  int patternAttemptCount,  int minimumPatternAttemptCount,  int? busiestWeekdayIndex,  int? busiestHour,  int totalStudyDayCount,  int longestStreakDays)?  $default,) {final _that = this;
switch (_that) {
case _StudyPatternResponse() when $default != null:
return $default(_that.dailyWindowDays,_that.dailyRecords,_that.recentAttemptCount,_that.recentCorrectCount,_that.recentStudyDayCount,_that.accuracyChangePoints,_that.patternWindowDays,_that.weekdayAttemptCounts,_that.hourAttemptCounts,_that.patternAttemptCount,_that.minimumPatternAttemptCount,_that.busiestWeekdayIndex,_that.busiestHour,_that.totalStudyDayCount,_that.longestStreakDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudyPatternResponse implements StudyPatternResponse {
  const _StudyPatternResponse({this.dailyWindowDays = 28, final  List<HeatmapEntry> dailyRecords = const [], this.recentAttemptCount = 0, this.recentCorrectCount = 0, this.recentStudyDayCount = 0, this.accuracyChangePoints, this.patternWindowDays = 84, final  List<int> weekdayAttemptCounts = const [], final  List<int> hourAttemptCounts = const [], this.patternAttemptCount = 0, this.minimumPatternAttemptCount = 10, this.busiestWeekdayIndex, this.busiestHour, this.totalStudyDayCount = 0, this.longestStreakDays = 0}): _dailyRecords = dailyRecords,_weekdayAttemptCounts = weekdayAttemptCounts,_hourAttemptCounts = hourAttemptCounts;
  factory _StudyPatternResponse.fromJson(Map<String, dynamic> json) => _$StudyPatternResponseFromJson(json);

@override@JsonKey() final  int dailyWindowDays;
 final  List<HeatmapEntry> _dailyRecords;
@override@JsonKey() List<HeatmapEntry> get dailyRecords {
  if (_dailyRecords is EqualUnmodifiableListView) return _dailyRecords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dailyRecords);
}

@override@JsonKey() final  int recentAttemptCount;
@override@JsonKey() final  int recentCorrectCount;
@override@JsonKey() final  int recentStudyDayCount;
@override final  int? accuracyChangePoints;
@override@JsonKey() final  int patternWindowDays;
 final  List<int> _weekdayAttemptCounts;
@override@JsonKey() List<int> get weekdayAttemptCounts {
  if (_weekdayAttemptCounts is EqualUnmodifiableListView) return _weekdayAttemptCounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weekdayAttemptCounts);
}

 final  List<int> _hourAttemptCounts;
@override@JsonKey() List<int> get hourAttemptCounts {
  if (_hourAttemptCounts is EqualUnmodifiableListView) return _hourAttemptCounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hourAttemptCounts);
}

@override@JsonKey() final  int patternAttemptCount;
@override@JsonKey() final  int minimumPatternAttemptCount;
@override final  int? busiestWeekdayIndex;
@override final  int? busiestHour;
@override@JsonKey() final  int totalStudyDayCount;
@override@JsonKey() final  int longestStreakDays;

/// Create a copy of StudyPatternResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudyPatternResponseCopyWith<_StudyPatternResponse> get copyWith => __$StudyPatternResponseCopyWithImpl<_StudyPatternResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudyPatternResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudyPatternResponse&&(identical(other.dailyWindowDays, dailyWindowDays) || other.dailyWindowDays == dailyWindowDays)&&const DeepCollectionEquality().equals(other._dailyRecords, _dailyRecords)&&(identical(other.recentAttemptCount, recentAttemptCount) || other.recentAttemptCount == recentAttemptCount)&&(identical(other.recentCorrectCount, recentCorrectCount) || other.recentCorrectCount == recentCorrectCount)&&(identical(other.recentStudyDayCount, recentStudyDayCount) || other.recentStudyDayCount == recentStudyDayCount)&&(identical(other.accuracyChangePoints, accuracyChangePoints) || other.accuracyChangePoints == accuracyChangePoints)&&(identical(other.patternWindowDays, patternWindowDays) || other.patternWindowDays == patternWindowDays)&&const DeepCollectionEquality().equals(other._weekdayAttemptCounts, _weekdayAttemptCounts)&&const DeepCollectionEquality().equals(other._hourAttemptCounts, _hourAttemptCounts)&&(identical(other.patternAttemptCount, patternAttemptCount) || other.patternAttemptCount == patternAttemptCount)&&(identical(other.minimumPatternAttemptCount, minimumPatternAttemptCount) || other.minimumPatternAttemptCount == minimumPatternAttemptCount)&&(identical(other.busiestWeekdayIndex, busiestWeekdayIndex) || other.busiestWeekdayIndex == busiestWeekdayIndex)&&(identical(other.busiestHour, busiestHour) || other.busiestHour == busiestHour)&&(identical(other.totalStudyDayCount, totalStudyDayCount) || other.totalStudyDayCount == totalStudyDayCount)&&(identical(other.longestStreakDays, longestStreakDays) || other.longestStreakDays == longestStreakDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dailyWindowDays,const DeepCollectionEquality().hash(_dailyRecords),recentAttemptCount,recentCorrectCount,recentStudyDayCount,accuracyChangePoints,patternWindowDays,const DeepCollectionEquality().hash(_weekdayAttemptCounts),const DeepCollectionEquality().hash(_hourAttemptCounts),patternAttemptCount,minimumPatternAttemptCount,busiestWeekdayIndex,busiestHour,totalStudyDayCount,longestStreakDays);

@override
String toString() {
  return 'StudyPatternResponse(dailyWindowDays: $dailyWindowDays, dailyRecords: $dailyRecords, recentAttemptCount: $recentAttemptCount, recentCorrectCount: $recentCorrectCount, recentStudyDayCount: $recentStudyDayCount, accuracyChangePoints: $accuracyChangePoints, patternWindowDays: $patternWindowDays, weekdayAttemptCounts: $weekdayAttemptCounts, hourAttemptCounts: $hourAttemptCounts, patternAttemptCount: $patternAttemptCount, minimumPatternAttemptCount: $minimumPatternAttemptCount, busiestWeekdayIndex: $busiestWeekdayIndex, busiestHour: $busiestHour, totalStudyDayCount: $totalStudyDayCount, longestStreakDays: $longestStreakDays)';
}


}

/// @nodoc
abstract mixin class _$StudyPatternResponseCopyWith<$Res> implements $StudyPatternResponseCopyWith<$Res> {
  factory _$StudyPatternResponseCopyWith(_StudyPatternResponse value, $Res Function(_StudyPatternResponse) _then) = __$StudyPatternResponseCopyWithImpl;
@override @useResult
$Res call({
 int dailyWindowDays, List<HeatmapEntry> dailyRecords, int recentAttemptCount, int recentCorrectCount, int recentStudyDayCount, int? accuracyChangePoints, int patternWindowDays, List<int> weekdayAttemptCounts, List<int> hourAttemptCounts, int patternAttemptCount, int minimumPatternAttemptCount, int? busiestWeekdayIndex, int? busiestHour, int totalStudyDayCount, int longestStreakDays
});




}
/// @nodoc
class __$StudyPatternResponseCopyWithImpl<$Res>
    implements _$StudyPatternResponseCopyWith<$Res> {
  __$StudyPatternResponseCopyWithImpl(this._self, this._then);

  final _StudyPatternResponse _self;
  final $Res Function(_StudyPatternResponse) _then;

/// Create a copy of StudyPatternResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dailyWindowDays = null,Object? dailyRecords = null,Object? recentAttemptCount = null,Object? recentCorrectCount = null,Object? recentStudyDayCount = null,Object? accuracyChangePoints = freezed,Object? patternWindowDays = null,Object? weekdayAttemptCounts = null,Object? hourAttemptCounts = null,Object? patternAttemptCount = null,Object? minimumPatternAttemptCount = null,Object? busiestWeekdayIndex = freezed,Object? busiestHour = freezed,Object? totalStudyDayCount = null,Object? longestStreakDays = null,}) {
  return _then(_StudyPatternResponse(
dailyWindowDays: null == dailyWindowDays ? _self.dailyWindowDays : dailyWindowDays // ignore: cast_nullable_to_non_nullable
as int,dailyRecords: null == dailyRecords ? _self._dailyRecords : dailyRecords // ignore: cast_nullable_to_non_nullable
as List<HeatmapEntry>,recentAttemptCount: null == recentAttemptCount ? _self.recentAttemptCount : recentAttemptCount // ignore: cast_nullable_to_non_nullable
as int,recentCorrectCount: null == recentCorrectCount ? _self.recentCorrectCount : recentCorrectCount // ignore: cast_nullable_to_non_nullable
as int,recentStudyDayCount: null == recentStudyDayCount ? _self.recentStudyDayCount : recentStudyDayCount // ignore: cast_nullable_to_non_nullable
as int,accuracyChangePoints: freezed == accuracyChangePoints ? _self.accuracyChangePoints : accuracyChangePoints // ignore: cast_nullable_to_non_nullable
as int?,patternWindowDays: null == patternWindowDays ? _self.patternWindowDays : patternWindowDays // ignore: cast_nullable_to_non_nullable
as int,weekdayAttemptCounts: null == weekdayAttemptCounts ? _self._weekdayAttemptCounts : weekdayAttemptCounts // ignore: cast_nullable_to_non_nullable
as List<int>,hourAttemptCounts: null == hourAttemptCounts ? _self._hourAttemptCounts : hourAttemptCounts // ignore: cast_nullable_to_non_nullable
as List<int>,patternAttemptCount: null == patternAttemptCount ? _self.patternAttemptCount : patternAttemptCount // ignore: cast_nullable_to_non_nullable
as int,minimumPatternAttemptCount: null == minimumPatternAttemptCount ? _self.minimumPatternAttemptCount : minimumPatternAttemptCount // ignore: cast_nullable_to_non_nullable
as int,busiestWeekdayIndex: freezed == busiestWeekdayIndex ? _self.busiestWeekdayIndex : busiestWeekdayIndex // ignore: cast_nullable_to_non_nullable
as int?,busiestHour: freezed == busiestHour ? _self.busiestHour : busiestHour // ignore: cast_nullable_to_non_nullable
as int?,totalStudyDayCount: null == totalStudyDayCount ? _self.totalStudyDayCount : totalStudyDayCount // ignore: cast_nullable_to_non_nullable
as int,longestStreakDays: null == longestStreakDays ? _self.longestStreakDays : longestStreakDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
