// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sqld_exam_guide.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SqldExamGuide {

 String get oneLineDefinition; String get organizerName; String get certificationNumber; List<String> get recommendedFor; List<SqldExamSubject> get subjects; int get examDurationMinutes; int get passingTotalScore;// 과목 배점 대비 과락 기준 (%, 미만이면 과락)
 int get failingSubjectPercent; int get examFeeWon; String get validityDescription; List<SqldExamFaq> get faqs;// 연도 오름차순
 List<SqldYearlyStatistic> get yearlyStatistics; List<SqldRoundNote> get roundNotes; List<SqldCertificationComparison> get comparisons;// 연도 통계 2건 미만이면 null
 SqldExamInsights? get insights; List<SqldExamSource> get sources;
/// Create a copy of SqldExamGuide
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SqldExamGuideCopyWith<SqldExamGuide> get copyWith => _$SqldExamGuideCopyWithImpl<SqldExamGuide>(this as SqldExamGuide, _$identity);

  /// Serializes this SqldExamGuide to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SqldExamGuide&&(identical(other.oneLineDefinition, oneLineDefinition) || other.oneLineDefinition == oneLineDefinition)&&(identical(other.organizerName, organizerName) || other.organizerName == organizerName)&&(identical(other.certificationNumber, certificationNumber) || other.certificationNumber == certificationNumber)&&const DeepCollectionEquality().equals(other.recommendedFor, recommendedFor)&&const DeepCollectionEquality().equals(other.subjects, subjects)&&(identical(other.examDurationMinutes, examDurationMinutes) || other.examDurationMinutes == examDurationMinutes)&&(identical(other.passingTotalScore, passingTotalScore) || other.passingTotalScore == passingTotalScore)&&(identical(other.failingSubjectPercent, failingSubjectPercent) || other.failingSubjectPercent == failingSubjectPercent)&&(identical(other.examFeeWon, examFeeWon) || other.examFeeWon == examFeeWon)&&(identical(other.validityDescription, validityDescription) || other.validityDescription == validityDescription)&&const DeepCollectionEquality().equals(other.faqs, faqs)&&const DeepCollectionEquality().equals(other.yearlyStatistics, yearlyStatistics)&&const DeepCollectionEquality().equals(other.roundNotes, roundNotes)&&const DeepCollectionEquality().equals(other.comparisons, comparisons)&&(identical(other.insights, insights) || other.insights == insights)&&const DeepCollectionEquality().equals(other.sources, sources));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,oneLineDefinition,organizerName,certificationNumber,const DeepCollectionEquality().hash(recommendedFor),const DeepCollectionEquality().hash(subjects),examDurationMinutes,passingTotalScore,failingSubjectPercent,examFeeWon,validityDescription,const DeepCollectionEquality().hash(faqs),const DeepCollectionEquality().hash(yearlyStatistics),const DeepCollectionEquality().hash(roundNotes),const DeepCollectionEquality().hash(comparisons),insights,const DeepCollectionEquality().hash(sources));

@override
String toString() {
  return 'SqldExamGuide(oneLineDefinition: $oneLineDefinition, organizerName: $organizerName, certificationNumber: $certificationNumber, recommendedFor: $recommendedFor, subjects: $subjects, examDurationMinutes: $examDurationMinutes, passingTotalScore: $passingTotalScore, failingSubjectPercent: $failingSubjectPercent, examFeeWon: $examFeeWon, validityDescription: $validityDescription, faqs: $faqs, yearlyStatistics: $yearlyStatistics, roundNotes: $roundNotes, comparisons: $comparisons, insights: $insights, sources: $sources)';
}


}

/// @nodoc
abstract mixin class $SqldExamGuideCopyWith<$Res>  {
  factory $SqldExamGuideCopyWith(SqldExamGuide value, $Res Function(SqldExamGuide) _then) = _$SqldExamGuideCopyWithImpl;
@useResult
$Res call({
 String oneLineDefinition, String organizerName, String certificationNumber, List<String> recommendedFor, List<SqldExamSubject> subjects, int examDurationMinutes, int passingTotalScore, int failingSubjectPercent, int examFeeWon, String validityDescription, List<SqldExamFaq> faqs, List<SqldYearlyStatistic> yearlyStatistics, List<SqldRoundNote> roundNotes, List<SqldCertificationComparison> comparisons, SqldExamInsights? insights, List<SqldExamSource> sources
});


$SqldExamInsightsCopyWith<$Res>? get insights;

}
/// @nodoc
class _$SqldExamGuideCopyWithImpl<$Res>
    implements $SqldExamGuideCopyWith<$Res> {
  _$SqldExamGuideCopyWithImpl(this._self, this._then);

  final SqldExamGuide _self;
  final $Res Function(SqldExamGuide) _then;

/// Create a copy of SqldExamGuide
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? oneLineDefinition = null,Object? organizerName = null,Object? certificationNumber = null,Object? recommendedFor = null,Object? subjects = null,Object? examDurationMinutes = null,Object? passingTotalScore = null,Object? failingSubjectPercent = null,Object? examFeeWon = null,Object? validityDescription = null,Object? faqs = null,Object? yearlyStatistics = null,Object? roundNotes = null,Object? comparisons = null,Object? insights = freezed,Object? sources = null,}) {
  return _then(_self.copyWith(
oneLineDefinition: null == oneLineDefinition ? _self.oneLineDefinition : oneLineDefinition // ignore: cast_nullable_to_non_nullable
as String,organizerName: null == organizerName ? _self.organizerName : organizerName // ignore: cast_nullable_to_non_nullable
as String,certificationNumber: null == certificationNumber ? _self.certificationNumber : certificationNumber // ignore: cast_nullable_to_non_nullable
as String,recommendedFor: null == recommendedFor ? _self.recommendedFor : recommendedFor // ignore: cast_nullable_to_non_nullable
as List<String>,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<SqldExamSubject>,examDurationMinutes: null == examDurationMinutes ? _self.examDurationMinutes : examDurationMinutes // ignore: cast_nullable_to_non_nullable
as int,passingTotalScore: null == passingTotalScore ? _self.passingTotalScore : passingTotalScore // ignore: cast_nullable_to_non_nullable
as int,failingSubjectPercent: null == failingSubjectPercent ? _self.failingSubjectPercent : failingSubjectPercent // ignore: cast_nullable_to_non_nullable
as int,examFeeWon: null == examFeeWon ? _self.examFeeWon : examFeeWon // ignore: cast_nullable_to_non_nullable
as int,validityDescription: null == validityDescription ? _self.validityDescription : validityDescription // ignore: cast_nullable_to_non_nullable
as String,faqs: null == faqs ? _self.faqs : faqs // ignore: cast_nullable_to_non_nullable
as List<SqldExamFaq>,yearlyStatistics: null == yearlyStatistics ? _self.yearlyStatistics : yearlyStatistics // ignore: cast_nullable_to_non_nullable
as List<SqldYearlyStatistic>,roundNotes: null == roundNotes ? _self.roundNotes : roundNotes // ignore: cast_nullable_to_non_nullable
as List<SqldRoundNote>,comparisons: null == comparisons ? _self.comparisons : comparisons // ignore: cast_nullable_to_non_nullable
as List<SqldCertificationComparison>,insights: freezed == insights ? _self.insights : insights // ignore: cast_nullable_to_non_nullable
as SqldExamInsights?,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<SqldExamSource>,
  ));
}
/// Create a copy of SqldExamGuide
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SqldExamInsightsCopyWith<$Res>? get insights {
    if (_self.insights == null) {
    return null;
  }

  return $SqldExamInsightsCopyWith<$Res>(_self.insights!, (value) {
    return _then(_self.copyWith(insights: value));
  });
}
}


/// Adds pattern-matching-related methods to [SqldExamGuide].
extension SqldExamGuidePatterns on SqldExamGuide {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SqldExamGuide value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SqldExamGuide() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SqldExamGuide value)  $default,){
final _that = this;
switch (_that) {
case _SqldExamGuide():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SqldExamGuide value)?  $default,){
final _that = this;
switch (_that) {
case _SqldExamGuide() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String oneLineDefinition,  String organizerName,  String certificationNumber,  List<String> recommendedFor,  List<SqldExamSubject> subjects,  int examDurationMinutes,  int passingTotalScore,  int failingSubjectPercent,  int examFeeWon,  String validityDescription,  List<SqldExamFaq> faqs,  List<SqldYearlyStatistic> yearlyStatistics,  List<SqldRoundNote> roundNotes,  List<SqldCertificationComparison> comparisons,  SqldExamInsights? insights,  List<SqldExamSource> sources)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SqldExamGuide() when $default != null:
return $default(_that.oneLineDefinition,_that.organizerName,_that.certificationNumber,_that.recommendedFor,_that.subjects,_that.examDurationMinutes,_that.passingTotalScore,_that.failingSubjectPercent,_that.examFeeWon,_that.validityDescription,_that.faqs,_that.yearlyStatistics,_that.roundNotes,_that.comparisons,_that.insights,_that.sources);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String oneLineDefinition,  String organizerName,  String certificationNumber,  List<String> recommendedFor,  List<SqldExamSubject> subjects,  int examDurationMinutes,  int passingTotalScore,  int failingSubjectPercent,  int examFeeWon,  String validityDescription,  List<SqldExamFaq> faqs,  List<SqldYearlyStatistic> yearlyStatistics,  List<SqldRoundNote> roundNotes,  List<SqldCertificationComparison> comparisons,  SqldExamInsights? insights,  List<SqldExamSource> sources)  $default,) {final _that = this;
switch (_that) {
case _SqldExamGuide():
return $default(_that.oneLineDefinition,_that.organizerName,_that.certificationNumber,_that.recommendedFor,_that.subjects,_that.examDurationMinutes,_that.passingTotalScore,_that.failingSubjectPercent,_that.examFeeWon,_that.validityDescription,_that.faqs,_that.yearlyStatistics,_that.roundNotes,_that.comparisons,_that.insights,_that.sources);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String oneLineDefinition,  String organizerName,  String certificationNumber,  List<String> recommendedFor,  List<SqldExamSubject> subjects,  int examDurationMinutes,  int passingTotalScore,  int failingSubjectPercent,  int examFeeWon,  String validityDescription,  List<SqldExamFaq> faqs,  List<SqldYearlyStatistic> yearlyStatistics,  List<SqldRoundNote> roundNotes,  List<SqldCertificationComparison> comparisons,  SqldExamInsights? insights,  List<SqldExamSource> sources)?  $default,) {final _that = this;
switch (_that) {
case _SqldExamGuide() when $default != null:
return $default(_that.oneLineDefinition,_that.organizerName,_that.certificationNumber,_that.recommendedFor,_that.subjects,_that.examDurationMinutes,_that.passingTotalScore,_that.failingSubjectPercent,_that.examFeeWon,_that.validityDescription,_that.faqs,_that.yearlyStatistics,_that.roundNotes,_that.comparisons,_that.insights,_that.sources);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SqldExamGuide implements SqldExamGuide {
  const _SqldExamGuide({required this.oneLineDefinition, required this.organizerName, required this.certificationNumber, final  List<String> recommendedFor = const <String>[], final  List<SqldExamSubject> subjects = const <SqldExamSubject>[], required this.examDurationMinutes, required this.passingTotalScore, required this.failingSubjectPercent, required this.examFeeWon, required this.validityDescription, final  List<SqldExamFaq> faqs = const <SqldExamFaq>[], final  List<SqldYearlyStatistic> yearlyStatistics = const <SqldYearlyStatistic>[], final  List<SqldRoundNote> roundNotes = const <SqldRoundNote>[], final  List<SqldCertificationComparison> comparisons = const <SqldCertificationComparison>[], this.insights, final  List<SqldExamSource> sources = const <SqldExamSource>[]}): _recommendedFor = recommendedFor,_subjects = subjects,_faqs = faqs,_yearlyStatistics = yearlyStatistics,_roundNotes = roundNotes,_comparisons = comparisons,_sources = sources;
  factory _SqldExamGuide.fromJson(Map<String, dynamic> json) => _$SqldExamGuideFromJson(json);

@override final  String oneLineDefinition;
@override final  String organizerName;
@override final  String certificationNumber;
 final  List<String> _recommendedFor;
@override@JsonKey() List<String> get recommendedFor {
  if (_recommendedFor is EqualUnmodifiableListView) return _recommendedFor;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recommendedFor);
}

 final  List<SqldExamSubject> _subjects;
@override@JsonKey() List<SqldExamSubject> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}

@override final  int examDurationMinutes;
@override final  int passingTotalScore;
// 과목 배점 대비 과락 기준 (%, 미만이면 과락)
@override final  int failingSubjectPercent;
@override final  int examFeeWon;
@override final  String validityDescription;
 final  List<SqldExamFaq> _faqs;
@override@JsonKey() List<SqldExamFaq> get faqs {
  if (_faqs is EqualUnmodifiableListView) return _faqs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_faqs);
}

// 연도 오름차순
 final  List<SqldYearlyStatistic> _yearlyStatistics;
// 연도 오름차순
@override@JsonKey() List<SqldYearlyStatistic> get yearlyStatistics {
  if (_yearlyStatistics is EqualUnmodifiableListView) return _yearlyStatistics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_yearlyStatistics);
}

 final  List<SqldRoundNote> _roundNotes;
@override@JsonKey() List<SqldRoundNote> get roundNotes {
  if (_roundNotes is EqualUnmodifiableListView) return _roundNotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roundNotes);
}

 final  List<SqldCertificationComparison> _comparisons;
@override@JsonKey() List<SqldCertificationComparison> get comparisons {
  if (_comparisons is EqualUnmodifiableListView) return _comparisons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_comparisons);
}

// 연도 통계 2건 미만이면 null
@override final  SqldExamInsights? insights;
 final  List<SqldExamSource> _sources;
@override@JsonKey() List<SqldExamSource> get sources {
  if (_sources is EqualUnmodifiableListView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sources);
}


/// Create a copy of SqldExamGuide
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SqldExamGuideCopyWith<_SqldExamGuide> get copyWith => __$SqldExamGuideCopyWithImpl<_SqldExamGuide>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SqldExamGuideToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SqldExamGuide&&(identical(other.oneLineDefinition, oneLineDefinition) || other.oneLineDefinition == oneLineDefinition)&&(identical(other.organizerName, organizerName) || other.organizerName == organizerName)&&(identical(other.certificationNumber, certificationNumber) || other.certificationNumber == certificationNumber)&&const DeepCollectionEquality().equals(other._recommendedFor, _recommendedFor)&&const DeepCollectionEquality().equals(other._subjects, _subjects)&&(identical(other.examDurationMinutes, examDurationMinutes) || other.examDurationMinutes == examDurationMinutes)&&(identical(other.passingTotalScore, passingTotalScore) || other.passingTotalScore == passingTotalScore)&&(identical(other.failingSubjectPercent, failingSubjectPercent) || other.failingSubjectPercent == failingSubjectPercent)&&(identical(other.examFeeWon, examFeeWon) || other.examFeeWon == examFeeWon)&&(identical(other.validityDescription, validityDescription) || other.validityDescription == validityDescription)&&const DeepCollectionEquality().equals(other._faqs, _faqs)&&const DeepCollectionEquality().equals(other._yearlyStatistics, _yearlyStatistics)&&const DeepCollectionEquality().equals(other._roundNotes, _roundNotes)&&const DeepCollectionEquality().equals(other._comparisons, _comparisons)&&(identical(other.insights, insights) || other.insights == insights)&&const DeepCollectionEquality().equals(other._sources, _sources));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,oneLineDefinition,organizerName,certificationNumber,const DeepCollectionEquality().hash(_recommendedFor),const DeepCollectionEquality().hash(_subjects),examDurationMinutes,passingTotalScore,failingSubjectPercent,examFeeWon,validityDescription,const DeepCollectionEquality().hash(_faqs),const DeepCollectionEquality().hash(_yearlyStatistics),const DeepCollectionEquality().hash(_roundNotes),const DeepCollectionEquality().hash(_comparisons),insights,const DeepCollectionEquality().hash(_sources));

@override
String toString() {
  return 'SqldExamGuide(oneLineDefinition: $oneLineDefinition, organizerName: $organizerName, certificationNumber: $certificationNumber, recommendedFor: $recommendedFor, subjects: $subjects, examDurationMinutes: $examDurationMinutes, passingTotalScore: $passingTotalScore, failingSubjectPercent: $failingSubjectPercent, examFeeWon: $examFeeWon, validityDescription: $validityDescription, faqs: $faqs, yearlyStatistics: $yearlyStatistics, roundNotes: $roundNotes, comparisons: $comparisons, insights: $insights, sources: $sources)';
}


}

/// @nodoc
abstract mixin class _$SqldExamGuideCopyWith<$Res> implements $SqldExamGuideCopyWith<$Res> {
  factory _$SqldExamGuideCopyWith(_SqldExamGuide value, $Res Function(_SqldExamGuide) _then) = __$SqldExamGuideCopyWithImpl;
@override @useResult
$Res call({
 String oneLineDefinition, String organizerName, String certificationNumber, List<String> recommendedFor, List<SqldExamSubject> subjects, int examDurationMinutes, int passingTotalScore, int failingSubjectPercent, int examFeeWon, String validityDescription, List<SqldExamFaq> faqs, List<SqldYearlyStatistic> yearlyStatistics, List<SqldRoundNote> roundNotes, List<SqldCertificationComparison> comparisons, SqldExamInsights? insights, List<SqldExamSource> sources
});


@override $SqldExamInsightsCopyWith<$Res>? get insights;

}
/// @nodoc
class __$SqldExamGuideCopyWithImpl<$Res>
    implements _$SqldExamGuideCopyWith<$Res> {
  __$SqldExamGuideCopyWithImpl(this._self, this._then);

  final _SqldExamGuide _self;
  final $Res Function(_SqldExamGuide) _then;

/// Create a copy of SqldExamGuide
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? oneLineDefinition = null,Object? organizerName = null,Object? certificationNumber = null,Object? recommendedFor = null,Object? subjects = null,Object? examDurationMinutes = null,Object? passingTotalScore = null,Object? failingSubjectPercent = null,Object? examFeeWon = null,Object? validityDescription = null,Object? faqs = null,Object? yearlyStatistics = null,Object? roundNotes = null,Object? comparisons = null,Object? insights = freezed,Object? sources = null,}) {
  return _then(_SqldExamGuide(
oneLineDefinition: null == oneLineDefinition ? _self.oneLineDefinition : oneLineDefinition // ignore: cast_nullable_to_non_nullable
as String,organizerName: null == organizerName ? _self.organizerName : organizerName // ignore: cast_nullable_to_non_nullable
as String,certificationNumber: null == certificationNumber ? _self.certificationNumber : certificationNumber // ignore: cast_nullable_to_non_nullable
as String,recommendedFor: null == recommendedFor ? _self._recommendedFor : recommendedFor // ignore: cast_nullable_to_non_nullable
as List<String>,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<SqldExamSubject>,examDurationMinutes: null == examDurationMinutes ? _self.examDurationMinutes : examDurationMinutes // ignore: cast_nullable_to_non_nullable
as int,passingTotalScore: null == passingTotalScore ? _self.passingTotalScore : passingTotalScore // ignore: cast_nullable_to_non_nullable
as int,failingSubjectPercent: null == failingSubjectPercent ? _self.failingSubjectPercent : failingSubjectPercent // ignore: cast_nullable_to_non_nullable
as int,examFeeWon: null == examFeeWon ? _self.examFeeWon : examFeeWon // ignore: cast_nullable_to_non_nullable
as int,validityDescription: null == validityDescription ? _self.validityDescription : validityDescription // ignore: cast_nullable_to_non_nullable
as String,faqs: null == faqs ? _self._faqs : faqs // ignore: cast_nullable_to_non_nullable
as List<SqldExamFaq>,yearlyStatistics: null == yearlyStatistics ? _self._yearlyStatistics : yearlyStatistics // ignore: cast_nullable_to_non_nullable
as List<SqldYearlyStatistic>,roundNotes: null == roundNotes ? _self._roundNotes : roundNotes // ignore: cast_nullable_to_non_nullable
as List<SqldRoundNote>,comparisons: null == comparisons ? _self._comparisons : comparisons // ignore: cast_nullable_to_non_nullable
as List<SqldCertificationComparison>,insights: freezed == insights ? _self.insights : insights // ignore: cast_nullable_to_non_nullable
as SqldExamInsights?,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<SqldExamSource>,
  ));
}

/// Create a copy of SqldExamGuide
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SqldExamInsightsCopyWith<$Res>? get insights {
    if (_self.insights == null) {
    return null;
  }

  return $SqldExamInsightsCopyWith<$Res>(_self.insights!, (value) {
    return _then(_self.copyWith(insights: value));
  });
}
}


/// @nodoc
mixin _$SqldExamSubject {

 String get name; int get questionCount; int get points;
/// Create a copy of SqldExamSubject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SqldExamSubjectCopyWith<SqldExamSubject> get copyWith => _$SqldExamSubjectCopyWithImpl<SqldExamSubject>(this as SqldExamSubject, _$identity);

  /// Serializes this SqldExamSubject to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SqldExamSubject&&(identical(other.name, name) || other.name == name)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.points, points) || other.points == points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,questionCount,points);

@override
String toString() {
  return 'SqldExamSubject(name: $name, questionCount: $questionCount, points: $points)';
}


}

/// @nodoc
abstract mixin class $SqldExamSubjectCopyWith<$Res>  {
  factory $SqldExamSubjectCopyWith(SqldExamSubject value, $Res Function(SqldExamSubject) _then) = _$SqldExamSubjectCopyWithImpl;
@useResult
$Res call({
 String name, int questionCount, int points
});




}
/// @nodoc
class _$SqldExamSubjectCopyWithImpl<$Res>
    implements $SqldExamSubjectCopyWith<$Res> {
  _$SqldExamSubjectCopyWithImpl(this._self, this._then);

  final SqldExamSubject _self;
  final $Res Function(SqldExamSubject) _then;

/// Create a copy of SqldExamSubject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? questionCount = null,Object? points = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SqldExamSubject].
extension SqldExamSubjectPatterns on SqldExamSubject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SqldExamSubject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SqldExamSubject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SqldExamSubject value)  $default,){
final _that = this;
switch (_that) {
case _SqldExamSubject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SqldExamSubject value)?  $default,){
final _that = this;
switch (_that) {
case _SqldExamSubject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int questionCount,  int points)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SqldExamSubject() when $default != null:
return $default(_that.name,_that.questionCount,_that.points);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int questionCount,  int points)  $default,) {final _that = this;
switch (_that) {
case _SqldExamSubject():
return $default(_that.name,_that.questionCount,_that.points);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int questionCount,  int points)?  $default,) {final _that = this;
switch (_that) {
case _SqldExamSubject() when $default != null:
return $default(_that.name,_that.questionCount,_that.points);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SqldExamSubject implements SqldExamSubject {
  const _SqldExamSubject({required this.name, required this.questionCount, required this.points});
  factory _SqldExamSubject.fromJson(Map<String, dynamic> json) => _$SqldExamSubjectFromJson(json);

@override final  String name;
@override final  int questionCount;
@override final  int points;

/// Create a copy of SqldExamSubject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SqldExamSubjectCopyWith<_SqldExamSubject> get copyWith => __$SqldExamSubjectCopyWithImpl<_SqldExamSubject>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SqldExamSubjectToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SqldExamSubject&&(identical(other.name, name) || other.name == name)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.points, points) || other.points == points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,questionCount,points);

@override
String toString() {
  return 'SqldExamSubject(name: $name, questionCount: $questionCount, points: $points)';
}


}

/// @nodoc
abstract mixin class _$SqldExamSubjectCopyWith<$Res> implements $SqldExamSubjectCopyWith<$Res> {
  factory _$SqldExamSubjectCopyWith(_SqldExamSubject value, $Res Function(_SqldExamSubject) _then) = __$SqldExamSubjectCopyWithImpl;
@override @useResult
$Res call({
 String name, int questionCount, int points
});




}
/// @nodoc
class __$SqldExamSubjectCopyWithImpl<$Res>
    implements _$SqldExamSubjectCopyWith<$Res> {
  __$SqldExamSubjectCopyWithImpl(this._self, this._then);

  final _SqldExamSubject _self;
  final $Res Function(_SqldExamSubject) _then;

/// Create a copy of SqldExamSubject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? questionCount = null,Object? points = null,}) {
  return _then(_SqldExamSubject(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SqldExamFaq {

 String get question; String get answer;
/// Create a copy of SqldExamFaq
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SqldExamFaqCopyWith<SqldExamFaq> get copyWith => _$SqldExamFaqCopyWithImpl<SqldExamFaq>(this as SqldExamFaq, _$identity);

  /// Serializes this SqldExamFaq to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SqldExamFaq&&(identical(other.question, question) || other.question == question)&&(identical(other.answer, answer) || other.answer == answer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,question,answer);

@override
String toString() {
  return 'SqldExamFaq(question: $question, answer: $answer)';
}


}

/// @nodoc
abstract mixin class $SqldExamFaqCopyWith<$Res>  {
  factory $SqldExamFaqCopyWith(SqldExamFaq value, $Res Function(SqldExamFaq) _then) = _$SqldExamFaqCopyWithImpl;
@useResult
$Res call({
 String question, String answer
});




}
/// @nodoc
class _$SqldExamFaqCopyWithImpl<$Res>
    implements $SqldExamFaqCopyWith<$Res> {
  _$SqldExamFaqCopyWithImpl(this._self, this._then);

  final SqldExamFaq _self;
  final $Res Function(SqldExamFaq) _then;

/// Create a copy of SqldExamFaq
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? question = null,Object? answer = null,}) {
  return _then(_self.copyWith(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SqldExamFaq].
extension SqldExamFaqPatterns on SqldExamFaq {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SqldExamFaq value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SqldExamFaq() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SqldExamFaq value)  $default,){
final _that = this;
switch (_that) {
case _SqldExamFaq():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SqldExamFaq value)?  $default,){
final _that = this;
switch (_that) {
case _SqldExamFaq() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String question,  String answer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SqldExamFaq() when $default != null:
return $default(_that.question,_that.answer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String question,  String answer)  $default,) {final _that = this;
switch (_that) {
case _SqldExamFaq():
return $default(_that.question,_that.answer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String question,  String answer)?  $default,) {final _that = this;
switch (_that) {
case _SqldExamFaq() when $default != null:
return $default(_that.question,_that.answer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SqldExamFaq implements SqldExamFaq {
  const _SqldExamFaq({required this.question, required this.answer});
  factory _SqldExamFaq.fromJson(Map<String, dynamic> json) => _$SqldExamFaqFromJson(json);

@override final  String question;
@override final  String answer;

/// Create a copy of SqldExamFaq
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SqldExamFaqCopyWith<_SqldExamFaq> get copyWith => __$SqldExamFaqCopyWithImpl<_SqldExamFaq>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SqldExamFaqToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SqldExamFaq&&(identical(other.question, question) || other.question == question)&&(identical(other.answer, answer) || other.answer == answer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,question,answer);

@override
String toString() {
  return 'SqldExamFaq(question: $question, answer: $answer)';
}


}

/// @nodoc
abstract mixin class _$SqldExamFaqCopyWith<$Res> implements $SqldExamFaqCopyWith<$Res> {
  factory _$SqldExamFaqCopyWith(_SqldExamFaq value, $Res Function(_SqldExamFaq) _then) = __$SqldExamFaqCopyWithImpl;
@override @useResult
$Res call({
 String question, String answer
});




}
/// @nodoc
class __$SqldExamFaqCopyWithImpl<$Res>
    implements _$SqldExamFaqCopyWith<$Res> {
  __$SqldExamFaqCopyWithImpl(this._self, this._then);

  final _SqldExamFaq _self;
  final $Res Function(_SqldExamFaq) _then;

/// Create a copy of SqldExamFaq
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? question = null,Object? answer = null,}) {
  return _then(_SqldExamFaq(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SqldYearlyStatistic {

 int get year; int get applicantCount; int get examineeCount; int get passerCount; double get passRatePercent;
/// Create a copy of SqldYearlyStatistic
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SqldYearlyStatisticCopyWith<SqldYearlyStatistic> get copyWith => _$SqldYearlyStatisticCopyWithImpl<SqldYearlyStatistic>(this as SqldYearlyStatistic, _$identity);

  /// Serializes this SqldYearlyStatistic to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SqldYearlyStatistic&&(identical(other.year, year) || other.year == year)&&(identical(other.applicantCount, applicantCount) || other.applicantCount == applicantCount)&&(identical(other.examineeCount, examineeCount) || other.examineeCount == examineeCount)&&(identical(other.passerCount, passerCount) || other.passerCount == passerCount)&&(identical(other.passRatePercent, passRatePercent) || other.passRatePercent == passRatePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,applicantCount,examineeCount,passerCount,passRatePercent);

@override
String toString() {
  return 'SqldYearlyStatistic(year: $year, applicantCount: $applicantCount, examineeCount: $examineeCount, passerCount: $passerCount, passRatePercent: $passRatePercent)';
}


}

/// @nodoc
abstract mixin class $SqldYearlyStatisticCopyWith<$Res>  {
  factory $SqldYearlyStatisticCopyWith(SqldYearlyStatistic value, $Res Function(SqldYearlyStatistic) _then) = _$SqldYearlyStatisticCopyWithImpl;
@useResult
$Res call({
 int year, int applicantCount, int examineeCount, int passerCount, double passRatePercent
});




}
/// @nodoc
class _$SqldYearlyStatisticCopyWithImpl<$Res>
    implements $SqldYearlyStatisticCopyWith<$Res> {
  _$SqldYearlyStatisticCopyWithImpl(this._self, this._then);

  final SqldYearlyStatistic _self;
  final $Res Function(SqldYearlyStatistic) _then;

/// Create a copy of SqldYearlyStatistic
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? applicantCount = null,Object? examineeCount = null,Object? passerCount = null,Object? passRatePercent = null,}) {
  return _then(_self.copyWith(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,applicantCount: null == applicantCount ? _self.applicantCount : applicantCount // ignore: cast_nullable_to_non_nullable
as int,examineeCount: null == examineeCount ? _self.examineeCount : examineeCount // ignore: cast_nullable_to_non_nullable
as int,passerCount: null == passerCount ? _self.passerCount : passerCount // ignore: cast_nullable_to_non_nullable
as int,passRatePercent: null == passRatePercent ? _self.passRatePercent : passRatePercent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SqldYearlyStatistic].
extension SqldYearlyStatisticPatterns on SqldYearlyStatistic {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SqldYearlyStatistic value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SqldYearlyStatistic() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SqldYearlyStatistic value)  $default,){
final _that = this;
switch (_that) {
case _SqldYearlyStatistic():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SqldYearlyStatistic value)?  $default,){
final _that = this;
switch (_that) {
case _SqldYearlyStatistic() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  int applicantCount,  int examineeCount,  int passerCount,  double passRatePercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SqldYearlyStatistic() when $default != null:
return $default(_that.year,_that.applicantCount,_that.examineeCount,_that.passerCount,_that.passRatePercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  int applicantCount,  int examineeCount,  int passerCount,  double passRatePercent)  $default,) {final _that = this;
switch (_that) {
case _SqldYearlyStatistic():
return $default(_that.year,_that.applicantCount,_that.examineeCount,_that.passerCount,_that.passRatePercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  int applicantCount,  int examineeCount,  int passerCount,  double passRatePercent)?  $default,) {final _that = this;
switch (_that) {
case _SqldYearlyStatistic() when $default != null:
return $default(_that.year,_that.applicantCount,_that.examineeCount,_that.passerCount,_that.passRatePercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SqldYearlyStatistic implements SqldYearlyStatistic {
  const _SqldYearlyStatistic({required this.year, required this.applicantCount, required this.examineeCount, required this.passerCount, required this.passRatePercent});
  factory _SqldYearlyStatistic.fromJson(Map<String, dynamic> json) => _$SqldYearlyStatisticFromJson(json);

@override final  int year;
@override final  int applicantCount;
@override final  int examineeCount;
@override final  int passerCount;
@override final  double passRatePercent;

/// Create a copy of SqldYearlyStatistic
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SqldYearlyStatisticCopyWith<_SqldYearlyStatistic> get copyWith => __$SqldYearlyStatisticCopyWithImpl<_SqldYearlyStatistic>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SqldYearlyStatisticToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SqldYearlyStatistic&&(identical(other.year, year) || other.year == year)&&(identical(other.applicantCount, applicantCount) || other.applicantCount == applicantCount)&&(identical(other.examineeCount, examineeCount) || other.examineeCount == examineeCount)&&(identical(other.passerCount, passerCount) || other.passerCount == passerCount)&&(identical(other.passRatePercent, passRatePercent) || other.passRatePercent == passRatePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,applicantCount,examineeCount,passerCount,passRatePercent);

@override
String toString() {
  return 'SqldYearlyStatistic(year: $year, applicantCount: $applicantCount, examineeCount: $examineeCount, passerCount: $passerCount, passRatePercent: $passRatePercent)';
}


}

/// @nodoc
abstract mixin class _$SqldYearlyStatisticCopyWith<$Res> implements $SqldYearlyStatisticCopyWith<$Res> {
  factory _$SqldYearlyStatisticCopyWith(_SqldYearlyStatistic value, $Res Function(_SqldYearlyStatistic) _then) = __$SqldYearlyStatisticCopyWithImpl;
@override @useResult
$Res call({
 int year, int applicantCount, int examineeCount, int passerCount, double passRatePercent
});




}
/// @nodoc
class __$SqldYearlyStatisticCopyWithImpl<$Res>
    implements _$SqldYearlyStatisticCopyWith<$Res> {
  __$SqldYearlyStatisticCopyWithImpl(this._self, this._then);

  final _SqldYearlyStatistic _self;
  final $Res Function(_SqldYearlyStatistic) _then;

/// Create a copy of SqldYearlyStatistic
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? applicantCount = null,Object? examineeCount = null,Object? passerCount = null,Object? passRatePercent = null,}) {
  return _then(_SqldYearlyStatistic(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,applicantCount: null == applicantCount ? _self.applicantCount : applicantCount // ignore: cast_nullable_to_non_nullable
as int,examineeCount: null == examineeCount ? _self.examineeCount : examineeCount // ignore: cast_nullable_to_non_nullable
as int,passerCount: null == passerCount ? _self.passerCount : passerCount // ignore: cast_nullable_to_non_nullable
as int,passRatePercent: null == passRatePercent ? _self.passRatePercent : passRatePercent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$SqldRoundNote {

 int get round; String get examDate; String get difficultyNote;// 체감 난이도 단계: 1 쉬움, 2 보통, 3 어려움 (0: 값 없음 > 아이콘 숨김, #1158)
 int get difficultyLevel;// 알려진 합격률 (없으면 null)
 double? get passRatePercent;// false: 수험생 전언·후기 (화면에 비공식 배지)
 bool get isOfficial;
/// Create a copy of SqldRoundNote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SqldRoundNoteCopyWith<SqldRoundNote> get copyWith => _$SqldRoundNoteCopyWithImpl<SqldRoundNote>(this as SqldRoundNote, _$identity);

  /// Serializes this SqldRoundNote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SqldRoundNote&&(identical(other.round, round) || other.round == round)&&(identical(other.examDate, examDate) || other.examDate == examDate)&&(identical(other.difficultyNote, difficultyNote) || other.difficultyNote == difficultyNote)&&(identical(other.difficultyLevel, difficultyLevel) || other.difficultyLevel == difficultyLevel)&&(identical(other.passRatePercent, passRatePercent) || other.passRatePercent == passRatePercent)&&(identical(other.isOfficial, isOfficial) || other.isOfficial == isOfficial));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,round,examDate,difficultyNote,difficultyLevel,passRatePercent,isOfficial);

@override
String toString() {
  return 'SqldRoundNote(round: $round, examDate: $examDate, difficultyNote: $difficultyNote, difficultyLevel: $difficultyLevel, passRatePercent: $passRatePercent, isOfficial: $isOfficial)';
}


}

/// @nodoc
abstract mixin class $SqldRoundNoteCopyWith<$Res>  {
  factory $SqldRoundNoteCopyWith(SqldRoundNote value, $Res Function(SqldRoundNote) _then) = _$SqldRoundNoteCopyWithImpl;
@useResult
$Res call({
 int round, String examDate, String difficultyNote, int difficultyLevel, double? passRatePercent, bool isOfficial
});




}
/// @nodoc
class _$SqldRoundNoteCopyWithImpl<$Res>
    implements $SqldRoundNoteCopyWith<$Res> {
  _$SqldRoundNoteCopyWithImpl(this._self, this._then);

  final SqldRoundNote _self;
  final $Res Function(SqldRoundNote) _then;

/// Create a copy of SqldRoundNote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? round = null,Object? examDate = null,Object? difficultyNote = null,Object? difficultyLevel = null,Object? passRatePercent = freezed,Object? isOfficial = null,}) {
  return _then(_self.copyWith(
round: null == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as int,examDate: null == examDate ? _self.examDate : examDate // ignore: cast_nullable_to_non_nullable
as String,difficultyNote: null == difficultyNote ? _self.difficultyNote : difficultyNote // ignore: cast_nullable_to_non_nullable
as String,difficultyLevel: null == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as int,passRatePercent: freezed == passRatePercent ? _self.passRatePercent : passRatePercent // ignore: cast_nullable_to_non_nullable
as double?,isOfficial: null == isOfficial ? _self.isOfficial : isOfficial // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SqldRoundNote].
extension SqldRoundNotePatterns on SqldRoundNote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SqldRoundNote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SqldRoundNote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SqldRoundNote value)  $default,){
final _that = this;
switch (_that) {
case _SqldRoundNote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SqldRoundNote value)?  $default,){
final _that = this;
switch (_that) {
case _SqldRoundNote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int round,  String examDate,  String difficultyNote,  int difficultyLevel,  double? passRatePercent,  bool isOfficial)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SqldRoundNote() when $default != null:
return $default(_that.round,_that.examDate,_that.difficultyNote,_that.difficultyLevel,_that.passRatePercent,_that.isOfficial);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int round,  String examDate,  String difficultyNote,  int difficultyLevel,  double? passRatePercent,  bool isOfficial)  $default,) {final _that = this;
switch (_that) {
case _SqldRoundNote():
return $default(_that.round,_that.examDate,_that.difficultyNote,_that.difficultyLevel,_that.passRatePercent,_that.isOfficial);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int round,  String examDate,  String difficultyNote,  int difficultyLevel,  double? passRatePercent,  bool isOfficial)?  $default,) {final _that = this;
switch (_that) {
case _SqldRoundNote() when $default != null:
return $default(_that.round,_that.examDate,_that.difficultyNote,_that.difficultyLevel,_that.passRatePercent,_that.isOfficial);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SqldRoundNote implements SqldRoundNote {
  const _SqldRoundNote({required this.round, required this.examDate, required this.difficultyNote, this.difficultyLevel = 0, this.passRatePercent, this.isOfficial = false});
  factory _SqldRoundNote.fromJson(Map<String, dynamic> json) => _$SqldRoundNoteFromJson(json);

@override final  int round;
@override final  String examDate;
@override final  String difficultyNote;
// 체감 난이도 단계: 1 쉬움, 2 보통, 3 어려움 (0: 값 없음 > 아이콘 숨김, #1158)
@override@JsonKey() final  int difficultyLevel;
// 알려진 합격률 (없으면 null)
@override final  double? passRatePercent;
// false: 수험생 전언·후기 (화면에 비공식 배지)
@override@JsonKey() final  bool isOfficial;

/// Create a copy of SqldRoundNote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SqldRoundNoteCopyWith<_SqldRoundNote> get copyWith => __$SqldRoundNoteCopyWithImpl<_SqldRoundNote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SqldRoundNoteToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SqldRoundNote&&(identical(other.round, round) || other.round == round)&&(identical(other.examDate, examDate) || other.examDate == examDate)&&(identical(other.difficultyNote, difficultyNote) || other.difficultyNote == difficultyNote)&&(identical(other.difficultyLevel, difficultyLevel) || other.difficultyLevel == difficultyLevel)&&(identical(other.passRatePercent, passRatePercent) || other.passRatePercent == passRatePercent)&&(identical(other.isOfficial, isOfficial) || other.isOfficial == isOfficial));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,round,examDate,difficultyNote,difficultyLevel,passRatePercent,isOfficial);

@override
String toString() {
  return 'SqldRoundNote(round: $round, examDate: $examDate, difficultyNote: $difficultyNote, difficultyLevel: $difficultyLevel, passRatePercent: $passRatePercent, isOfficial: $isOfficial)';
}


}

/// @nodoc
abstract mixin class _$SqldRoundNoteCopyWith<$Res> implements $SqldRoundNoteCopyWith<$Res> {
  factory _$SqldRoundNoteCopyWith(_SqldRoundNote value, $Res Function(_SqldRoundNote) _then) = __$SqldRoundNoteCopyWithImpl;
@override @useResult
$Res call({
 int round, String examDate, String difficultyNote, int difficultyLevel, double? passRatePercent, bool isOfficial
});




}
/// @nodoc
class __$SqldRoundNoteCopyWithImpl<$Res>
    implements _$SqldRoundNoteCopyWith<$Res> {
  __$SqldRoundNoteCopyWithImpl(this._self, this._then);

  final _SqldRoundNote _self;
  final $Res Function(_SqldRoundNote) _then;

/// Create a copy of SqldRoundNote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? round = null,Object? examDate = null,Object? difficultyNote = null,Object? difficultyLevel = null,Object? passRatePercent = freezed,Object? isOfficial = null,}) {
  return _then(_SqldRoundNote(
round: null == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as int,examDate: null == examDate ? _self.examDate : examDate // ignore: cast_nullable_to_non_nullable
as String,difficultyNote: null == difficultyNote ? _self.difficultyNote : difficultyNote // ignore: cast_nullable_to_non_nullable
as String,difficultyLevel: null == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as int,passRatePercent: freezed == passRatePercent ? _self.passRatePercent : passRatePercent // ignore: cast_nullable_to_non_nullable
as double?,isOfficial: null == isOfficial ? _self.isOfficial : isOfficial // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SqldCertificationComparison {

 String get certificationName; int get year; double get passRatePercent;
/// Create a copy of SqldCertificationComparison
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SqldCertificationComparisonCopyWith<SqldCertificationComparison> get copyWith => _$SqldCertificationComparisonCopyWithImpl<SqldCertificationComparison>(this as SqldCertificationComparison, _$identity);

  /// Serializes this SqldCertificationComparison to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SqldCertificationComparison&&(identical(other.certificationName, certificationName) || other.certificationName == certificationName)&&(identical(other.year, year) || other.year == year)&&(identical(other.passRatePercent, passRatePercent) || other.passRatePercent == passRatePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,certificationName,year,passRatePercent);

@override
String toString() {
  return 'SqldCertificationComparison(certificationName: $certificationName, year: $year, passRatePercent: $passRatePercent)';
}


}

/// @nodoc
abstract mixin class $SqldCertificationComparisonCopyWith<$Res>  {
  factory $SqldCertificationComparisonCopyWith(SqldCertificationComparison value, $Res Function(SqldCertificationComparison) _then) = _$SqldCertificationComparisonCopyWithImpl;
@useResult
$Res call({
 String certificationName, int year, double passRatePercent
});




}
/// @nodoc
class _$SqldCertificationComparisonCopyWithImpl<$Res>
    implements $SqldCertificationComparisonCopyWith<$Res> {
  _$SqldCertificationComparisonCopyWithImpl(this._self, this._then);

  final SqldCertificationComparison _self;
  final $Res Function(SqldCertificationComparison) _then;

/// Create a copy of SqldCertificationComparison
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? certificationName = null,Object? year = null,Object? passRatePercent = null,}) {
  return _then(_self.copyWith(
certificationName: null == certificationName ? _self.certificationName : certificationName // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,passRatePercent: null == passRatePercent ? _self.passRatePercent : passRatePercent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SqldCertificationComparison].
extension SqldCertificationComparisonPatterns on SqldCertificationComparison {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SqldCertificationComparison value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SqldCertificationComparison() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SqldCertificationComparison value)  $default,){
final _that = this;
switch (_that) {
case _SqldCertificationComparison():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SqldCertificationComparison value)?  $default,){
final _that = this;
switch (_that) {
case _SqldCertificationComparison() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String certificationName,  int year,  double passRatePercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SqldCertificationComparison() when $default != null:
return $default(_that.certificationName,_that.year,_that.passRatePercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String certificationName,  int year,  double passRatePercent)  $default,) {final _that = this;
switch (_that) {
case _SqldCertificationComparison():
return $default(_that.certificationName,_that.year,_that.passRatePercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String certificationName,  int year,  double passRatePercent)?  $default,) {final _that = this;
switch (_that) {
case _SqldCertificationComparison() when $default != null:
return $default(_that.certificationName,_that.year,_that.passRatePercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SqldCertificationComparison implements SqldCertificationComparison {
  const _SqldCertificationComparison({required this.certificationName, required this.year, required this.passRatePercent});
  factory _SqldCertificationComparison.fromJson(Map<String, dynamic> json) => _$SqldCertificationComparisonFromJson(json);

@override final  String certificationName;
@override final  int year;
@override final  double passRatePercent;

/// Create a copy of SqldCertificationComparison
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SqldCertificationComparisonCopyWith<_SqldCertificationComparison> get copyWith => __$SqldCertificationComparisonCopyWithImpl<_SqldCertificationComparison>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SqldCertificationComparisonToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SqldCertificationComparison&&(identical(other.certificationName, certificationName) || other.certificationName == certificationName)&&(identical(other.year, year) || other.year == year)&&(identical(other.passRatePercent, passRatePercent) || other.passRatePercent == passRatePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,certificationName,year,passRatePercent);

@override
String toString() {
  return 'SqldCertificationComparison(certificationName: $certificationName, year: $year, passRatePercent: $passRatePercent)';
}


}

/// @nodoc
abstract mixin class _$SqldCertificationComparisonCopyWith<$Res> implements $SqldCertificationComparisonCopyWith<$Res> {
  factory _$SqldCertificationComparisonCopyWith(_SqldCertificationComparison value, $Res Function(_SqldCertificationComparison) _then) = __$SqldCertificationComparisonCopyWithImpl;
@override @useResult
$Res call({
 String certificationName, int year, double passRatePercent
});




}
/// @nodoc
class __$SqldCertificationComparisonCopyWithImpl<$Res>
    implements _$SqldCertificationComparisonCopyWith<$Res> {
  __$SqldCertificationComparisonCopyWithImpl(this._self, this._then);

  final _SqldCertificationComparison _self;
  final $Res Function(_SqldCertificationComparison) _then;

/// Create a copy of SqldCertificationComparison
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? certificationName = null,Object? year = null,Object? passRatePercent = null,}) {
  return _then(_SqldCertificationComparison(
certificationName: null == certificationName ? _self.certificationName : certificationName // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,passRatePercent: null == passRatePercent ? _self.passRatePercent : passRatePercent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$SqldExamInsights {

 int get latestYear; int get previousYear; int get growthBaseYear; double get examineeGrowthMultiple; double get passRateChangePoints;
/// Create a copy of SqldExamInsights
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SqldExamInsightsCopyWith<SqldExamInsights> get copyWith => _$SqldExamInsightsCopyWithImpl<SqldExamInsights>(this as SqldExamInsights, _$identity);

  /// Serializes this SqldExamInsights to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SqldExamInsights&&(identical(other.latestYear, latestYear) || other.latestYear == latestYear)&&(identical(other.previousYear, previousYear) || other.previousYear == previousYear)&&(identical(other.growthBaseYear, growthBaseYear) || other.growthBaseYear == growthBaseYear)&&(identical(other.examineeGrowthMultiple, examineeGrowthMultiple) || other.examineeGrowthMultiple == examineeGrowthMultiple)&&(identical(other.passRateChangePoints, passRateChangePoints) || other.passRateChangePoints == passRateChangePoints));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latestYear,previousYear,growthBaseYear,examineeGrowthMultiple,passRateChangePoints);

@override
String toString() {
  return 'SqldExamInsights(latestYear: $latestYear, previousYear: $previousYear, growthBaseYear: $growthBaseYear, examineeGrowthMultiple: $examineeGrowthMultiple, passRateChangePoints: $passRateChangePoints)';
}


}

/// @nodoc
abstract mixin class $SqldExamInsightsCopyWith<$Res>  {
  factory $SqldExamInsightsCopyWith(SqldExamInsights value, $Res Function(SqldExamInsights) _then) = _$SqldExamInsightsCopyWithImpl;
@useResult
$Res call({
 int latestYear, int previousYear, int growthBaseYear, double examineeGrowthMultiple, double passRateChangePoints
});




}
/// @nodoc
class _$SqldExamInsightsCopyWithImpl<$Res>
    implements $SqldExamInsightsCopyWith<$Res> {
  _$SqldExamInsightsCopyWithImpl(this._self, this._then);

  final SqldExamInsights _self;
  final $Res Function(SqldExamInsights) _then;

/// Create a copy of SqldExamInsights
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latestYear = null,Object? previousYear = null,Object? growthBaseYear = null,Object? examineeGrowthMultiple = null,Object? passRateChangePoints = null,}) {
  return _then(_self.copyWith(
latestYear: null == latestYear ? _self.latestYear : latestYear // ignore: cast_nullable_to_non_nullable
as int,previousYear: null == previousYear ? _self.previousYear : previousYear // ignore: cast_nullable_to_non_nullable
as int,growthBaseYear: null == growthBaseYear ? _self.growthBaseYear : growthBaseYear // ignore: cast_nullable_to_non_nullable
as int,examineeGrowthMultiple: null == examineeGrowthMultiple ? _self.examineeGrowthMultiple : examineeGrowthMultiple // ignore: cast_nullable_to_non_nullable
as double,passRateChangePoints: null == passRateChangePoints ? _self.passRateChangePoints : passRateChangePoints // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SqldExamInsights].
extension SqldExamInsightsPatterns on SqldExamInsights {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SqldExamInsights value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SqldExamInsights() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SqldExamInsights value)  $default,){
final _that = this;
switch (_that) {
case _SqldExamInsights():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SqldExamInsights value)?  $default,){
final _that = this;
switch (_that) {
case _SqldExamInsights() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int latestYear,  int previousYear,  int growthBaseYear,  double examineeGrowthMultiple,  double passRateChangePoints)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SqldExamInsights() when $default != null:
return $default(_that.latestYear,_that.previousYear,_that.growthBaseYear,_that.examineeGrowthMultiple,_that.passRateChangePoints);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int latestYear,  int previousYear,  int growthBaseYear,  double examineeGrowthMultiple,  double passRateChangePoints)  $default,) {final _that = this;
switch (_that) {
case _SqldExamInsights():
return $default(_that.latestYear,_that.previousYear,_that.growthBaseYear,_that.examineeGrowthMultiple,_that.passRateChangePoints);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int latestYear,  int previousYear,  int growthBaseYear,  double examineeGrowthMultiple,  double passRateChangePoints)?  $default,) {final _that = this;
switch (_that) {
case _SqldExamInsights() when $default != null:
return $default(_that.latestYear,_that.previousYear,_that.growthBaseYear,_that.examineeGrowthMultiple,_that.passRateChangePoints);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SqldExamInsights implements SqldExamInsights {
  const _SqldExamInsights({required this.latestYear, required this.previousYear, required this.growthBaseYear, required this.examineeGrowthMultiple, required this.passRateChangePoints});
  factory _SqldExamInsights.fromJson(Map<String, dynamic> json) => _$SqldExamInsightsFromJson(json);

@override final  int latestYear;
@override final  int previousYear;
@override final  int growthBaseYear;
@override final  double examineeGrowthMultiple;
@override final  double passRateChangePoints;

/// Create a copy of SqldExamInsights
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SqldExamInsightsCopyWith<_SqldExamInsights> get copyWith => __$SqldExamInsightsCopyWithImpl<_SqldExamInsights>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SqldExamInsightsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SqldExamInsights&&(identical(other.latestYear, latestYear) || other.latestYear == latestYear)&&(identical(other.previousYear, previousYear) || other.previousYear == previousYear)&&(identical(other.growthBaseYear, growthBaseYear) || other.growthBaseYear == growthBaseYear)&&(identical(other.examineeGrowthMultiple, examineeGrowthMultiple) || other.examineeGrowthMultiple == examineeGrowthMultiple)&&(identical(other.passRateChangePoints, passRateChangePoints) || other.passRateChangePoints == passRateChangePoints));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latestYear,previousYear,growthBaseYear,examineeGrowthMultiple,passRateChangePoints);

@override
String toString() {
  return 'SqldExamInsights(latestYear: $latestYear, previousYear: $previousYear, growthBaseYear: $growthBaseYear, examineeGrowthMultiple: $examineeGrowthMultiple, passRateChangePoints: $passRateChangePoints)';
}


}

/// @nodoc
abstract mixin class _$SqldExamInsightsCopyWith<$Res> implements $SqldExamInsightsCopyWith<$Res> {
  factory _$SqldExamInsightsCopyWith(_SqldExamInsights value, $Res Function(_SqldExamInsights) _then) = __$SqldExamInsightsCopyWithImpl;
@override @useResult
$Res call({
 int latestYear, int previousYear, int growthBaseYear, double examineeGrowthMultiple, double passRateChangePoints
});




}
/// @nodoc
class __$SqldExamInsightsCopyWithImpl<$Res>
    implements _$SqldExamInsightsCopyWith<$Res> {
  __$SqldExamInsightsCopyWithImpl(this._self, this._then);

  final _SqldExamInsights _self;
  final $Res Function(_SqldExamInsights) _then;

/// Create a copy of SqldExamInsights
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latestYear = null,Object? previousYear = null,Object? growthBaseYear = null,Object? examineeGrowthMultiple = null,Object? passRateChangePoints = null,}) {
  return _then(_SqldExamInsights(
latestYear: null == latestYear ? _self.latestYear : latestYear // ignore: cast_nullable_to_non_nullable
as int,previousYear: null == previousYear ? _self.previousYear : previousYear // ignore: cast_nullable_to_non_nullable
as int,growthBaseYear: null == growthBaseYear ? _self.growthBaseYear : growthBaseYear // ignore: cast_nullable_to_non_nullable
as int,examineeGrowthMultiple: null == examineeGrowthMultiple ? _self.examineeGrowthMultiple : examineeGrowthMultiple // ignore: cast_nullable_to_non_nullable
as double,passRateChangePoints: null == passRateChangePoints ? _self.passRateChangePoints : passRateChangePoints // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$SqldExamSource {

 String get name; String? get url; String get checkedDate;
/// Create a copy of SqldExamSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SqldExamSourceCopyWith<SqldExamSource> get copyWith => _$SqldExamSourceCopyWithImpl<SqldExamSource>(this as SqldExamSource, _$identity);

  /// Serializes this SqldExamSource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SqldExamSource&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&(identical(other.checkedDate, checkedDate) || other.checkedDate == checkedDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,url,checkedDate);

@override
String toString() {
  return 'SqldExamSource(name: $name, url: $url, checkedDate: $checkedDate)';
}


}

/// @nodoc
abstract mixin class $SqldExamSourceCopyWith<$Res>  {
  factory $SqldExamSourceCopyWith(SqldExamSource value, $Res Function(SqldExamSource) _then) = _$SqldExamSourceCopyWithImpl;
@useResult
$Res call({
 String name, String? url, String checkedDate
});




}
/// @nodoc
class _$SqldExamSourceCopyWithImpl<$Res>
    implements $SqldExamSourceCopyWith<$Res> {
  _$SqldExamSourceCopyWithImpl(this._self, this._then);

  final SqldExamSource _self;
  final $Res Function(SqldExamSource) _then;

/// Create a copy of SqldExamSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? url = freezed,Object? checkedDate = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,checkedDate: null == checkedDate ? _self.checkedDate : checkedDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SqldExamSource].
extension SqldExamSourcePatterns on SqldExamSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SqldExamSource value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SqldExamSource() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SqldExamSource value)  $default,){
final _that = this;
switch (_that) {
case _SqldExamSource():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SqldExamSource value)?  $default,){
final _that = this;
switch (_that) {
case _SqldExamSource() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? url,  String checkedDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SqldExamSource() when $default != null:
return $default(_that.name,_that.url,_that.checkedDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? url,  String checkedDate)  $default,) {final _that = this;
switch (_that) {
case _SqldExamSource():
return $default(_that.name,_that.url,_that.checkedDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? url,  String checkedDate)?  $default,) {final _that = this;
switch (_that) {
case _SqldExamSource() when $default != null:
return $default(_that.name,_that.url,_that.checkedDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SqldExamSource implements SqldExamSource {
  const _SqldExamSource({required this.name, this.url, required this.checkedDate});
  factory _SqldExamSource.fromJson(Map<String, dynamic> json) => _$SqldExamSourceFromJson(json);

@override final  String name;
@override final  String? url;
@override final  String checkedDate;

/// Create a copy of SqldExamSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SqldExamSourceCopyWith<_SqldExamSource> get copyWith => __$SqldExamSourceCopyWithImpl<_SqldExamSource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SqldExamSourceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SqldExamSource&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&(identical(other.checkedDate, checkedDate) || other.checkedDate == checkedDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,url,checkedDate);

@override
String toString() {
  return 'SqldExamSource(name: $name, url: $url, checkedDate: $checkedDate)';
}


}

/// @nodoc
abstract mixin class _$SqldExamSourceCopyWith<$Res> implements $SqldExamSourceCopyWith<$Res> {
  factory _$SqldExamSourceCopyWith(_SqldExamSource value, $Res Function(_SqldExamSource) _then) = __$SqldExamSourceCopyWithImpl;
@override @useResult
$Res call({
 String name, String? url, String checkedDate
});




}
/// @nodoc
class __$SqldExamSourceCopyWithImpl<$Res>
    implements _$SqldExamSourceCopyWith<$Res> {
  __$SqldExamSourceCopyWithImpl(this._self, this._then);

  final _SqldExamSource _self;
  final $Res Function(_SqldExamSource) _then;

/// Create a copy of SqldExamSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? url = freezed,Object? checkedDate = null,}) {
  return _then(_SqldExamSource(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,checkedDate: null == checkedDate ? _self.checkedDate : checkedDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
