// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exam_trend_report_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExamTrendReportResponse {

 String get title; String get basisDescription; String get updatedDate; String get summary; int get latestTrendQuestionCount; List<ExamTrendSubjectShare> get subjectShares; List<ExamTrendPattern> get risingPatterns; List<ExamTrendConcept> get frequentConcepts; List<String> get studyTips; List<LatestTrendTopicCount> get latestTrendTopics;
/// Create a copy of ExamTrendReportResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamTrendReportResponseCopyWith<ExamTrendReportResponse> get copyWith => _$ExamTrendReportResponseCopyWithImpl<ExamTrendReportResponse>(this as ExamTrendReportResponse, _$identity);

  /// Serializes this ExamTrendReportResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamTrendReportResponse&&(identical(other.title, title) || other.title == title)&&(identical(other.basisDescription, basisDescription) || other.basisDescription == basisDescription)&&(identical(other.updatedDate, updatedDate) || other.updatedDate == updatedDate)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.latestTrendQuestionCount, latestTrendQuestionCount) || other.latestTrendQuestionCount == latestTrendQuestionCount)&&const DeepCollectionEquality().equals(other.subjectShares, subjectShares)&&const DeepCollectionEquality().equals(other.risingPatterns, risingPatterns)&&const DeepCollectionEquality().equals(other.frequentConcepts, frequentConcepts)&&const DeepCollectionEquality().equals(other.studyTips, studyTips)&&const DeepCollectionEquality().equals(other.latestTrendTopics, latestTrendTopics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,basisDescription,updatedDate,summary,latestTrendQuestionCount,const DeepCollectionEquality().hash(subjectShares),const DeepCollectionEquality().hash(risingPatterns),const DeepCollectionEquality().hash(frequentConcepts),const DeepCollectionEquality().hash(studyTips),const DeepCollectionEquality().hash(latestTrendTopics));

@override
String toString() {
  return 'ExamTrendReportResponse(title: $title, basisDescription: $basisDescription, updatedDate: $updatedDate, summary: $summary, latestTrendQuestionCount: $latestTrendQuestionCount, subjectShares: $subjectShares, risingPatterns: $risingPatterns, frequentConcepts: $frequentConcepts, studyTips: $studyTips, latestTrendTopics: $latestTrendTopics)';
}


}

/// @nodoc
abstract mixin class $ExamTrendReportResponseCopyWith<$Res>  {
  factory $ExamTrendReportResponseCopyWith(ExamTrendReportResponse value, $Res Function(ExamTrendReportResponse) _then) = _$ExamTrendReportResponseCopyWithImpl;
@useResult
$Res call({
 String title, String basisDescription, String updatedDate, String summary, int latestTrendQuestionCount, List<ExamTrendSubjectShare> subjectShares, List<ExamTrendPattern> risingPatterns, List<ExamTrendConcept> frequentConcepts, List<String> studyTips, List<LatestTrendTopicCount> latestTrendTopics
});




}
/// @nodoc
class _$ExamTrendReportResponseCopyWithImpl<$Res>
    implements $ExamTrendReportResponseCopyWith<$Res> {
  _$ExamTrendReportResponseCopyWithImpl(this._self, this._then);

  final ExamTrendReportResponse _self;
  final $Res Function(ExamTrendReportResponse) _then;

/// Create a copy of ExamTrendReportResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? basisDescription = null,Object? updatedDate = null,Object? summary = null,Object? latestTrendQuestionCount = null,Object? subjectShares = null,Object? risingPatterns = null,Object? frequentConcepts = null,Object? studyTips = null,Object? latestTrendTopics = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,basisDescription: null == basisDescription ? _self.basisDescription : basisDescription // ignore: cast_nullable_to_non_nullable
as String,updatedDate: null == updatedDate ? _self.updatedDate : updatedDate // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,latestTrendQuestionCount: null == latestTrendQuestionCount ? _self.latestTrendQuestionCount : latestTrendQuestionCount // ignore: cast_nullable_to_non_nullable
as int,subjectShares: null == subjectShares ? _self.subjectShares : subjectShares // ignore: cast_nullable_to_non_nullable
as List<ExamTrendSubjectShare>,risingPatterns: null == risingPatterns ? _self.risingPatterns : risingPatterns // ignore: cast_nullable_to_non_nullable
as List<ExamTrendPattern>,frequentConcepts: null == frequentConcepts ? _self.frequentConcepts : frequentConcepts // ignore: cast_nullable_to_non_nullable
as List<ExamTrendConcept>,studyTips: null == studyTips ? _self.studyTips : studyTips // ignore: cast_nullable_to_non_nullable
as List<String>,latestTrendTopics: null == latestTrendTopics ? _self.latestTrendTopics : latestTrendTopics // ignore: cast_nullable_to_non_nullable
as List<LatestTrendTopicCount>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamTrendReportResponse].
extension ExamTrendReportResponsePatterns on ExamTrendReportResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamTrendReportResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamTrendReportResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamTrendReportResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExamTrendReportResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamTrendReportResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExamTrendReportResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String basisDescription,  String updatedDate,  String summary,  int latestTrendQuestionCount,  List<ExamTrendSubjectShare> subjectShares,  List<ExamTrendPattern> risingPatterns,  List<ExamTrendConcept> frequentConcepts,  List<String> studyTips,  List<LatestTrendTopicCount> latestTrendTopics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamTrendReportResponse() when $default != null:
return $default(_that.title,_that.basisDescription,_that.updatedDate,_that.summary,_that.latestTrendQuestionCount,_that.subjectShares,_that.risingPatterns,_that.frequentConcepts,_that.studyTips,_that.latestTrendTopics);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String basisDescription,  String updatedDate,  String summary,  int latestTrendQuestionCount,  List<ExamTrendSubjectShare> subjectShares,  List<ExamTrendPattern> risingPatterns,  List<ExamTrendConcept> frequentConcepts,  List<String> studyTips,  List<LatestTrendTopicCount> latestTrendTopics)  $default,) {final _that = this;
switch (_that) {
case _ExamTrendReportResponse():
return $default(_that.title,_that.basisDescription,_that.updatedDate,_that.summary,_that.latestTrendQuestionCount,_that.subjectShares,_that.risingPatterns,_that.frequentConcepts,_that.studyTips,_that.latestTrendTopics);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String basisDescription,  String updatedDate,  String summary,  int latestTrendQuestionCount,  List<ExamTrendSubjectShare> subjectShares,  List<ExamTrendPattern> risingPatterns,  List<ExamTrendConcept> frequentConcepts,  List<String> studyTips,  List<LatestTrendTopicCount> latestTrendTopics)?  $default,) {final _that = this;
switch (_that) {
case _ExamTrendReportResponse() when $default != null:
return $default(_that.title,_that.basisDescription,_that.updatedDate,_that.summary,_that.latestTrendQuestionCount,_that.subjectShares,_that.risingPatterns,_that.frequentConcepts,_that.studyTips,_that.latestTrendTopics);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamTrendReportResponse implements ExamTrendReportResponse {
  const _ExamTrendReportResponse({required this.title, required this.basisDescription, required this.updatedDate, required this.summary, this.latestTrendQuestionCount = 0, final  List<ExamTrendSubjectShare> subjectShares = const [], final  List<ExamTrendPattern> risingPatterns = const [], final  List<ExamTrendConcept> frequentConcepts = const [], final  List<String> studyTips = const [], final  List<LatestTrendTopicCount> latestTrendTopics = const []}): _subjectShares = subjectShares,_risingPatterns = risingPatterns,_frequentConcepts = frequentConcepts,_studyTips = studyTips,_latestTrendTopics = latestTrendTopics;
  factory _ExamTrendReportResponse.fromJson(Map<String, dynamic> json) => _$ExamTrendReportResponseFromJson(json);

@override final  String title;
@override final  String basisDescription;
@override final  String updatedDate;
@override final  String summary;
@override@JsonKey() final  int latestTrendQuestionCount;
 final  List<ExamTrendSubjectShare> _subjectShares;
@override@JsonKey() List<ExamTrendSubjectShare> get subjectShares {
  if (_subjectShares is EqualUnmodifiableListView) return _subjectShares;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjectShares);
}

 final  List<ExamTrendPattern> _risingPatterns;
@override@JsonKey() List<ExamTrendPattern> get risingPatterns {
  if (_risingPatterns is EqualUnmodifiableListView) return _risingPatterns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_risingPatterns);
}

 final  List<ExamTrendConcept> _frequentConcepts;
@override@JsonKey() List<ExamTrendConcept> get frequentConcepts {
  if (_frequentConcepts is EqualUnmodifiableListView) return _frequentConcepts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_frequentConcepts);
}

 final  List<String> _studyTips;
@override@JsonKey() List<String> get studyTips {
  if (_studyTips is EqualUnmodifiableListView) return _studyTips;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_studyTips);
}

 final  List<LatestTrendTopicCount> _latestTrendTopics;
@override@JsonKey() List<LatestTrendTopicCount> get latestTrendTopics {
  if (_latestTrendTopics is EqualUnmodifiableListView) return _latestTrendTopics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_latestTrendTopics);
}


/// Create a copy of ExamTrendReportResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamTrendReportResponseCopyWith<_ExamTrendReportResponse> get copyWith => __$ExamTrendReportResponseCopyWithImpl<_ExamTrendReportResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamTrendReportResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamTrendReportResponse&&(identical(other.title, title) || other.title == title)&&(identical(other.basisDescription, basisDescription) || other.basisDescription == basisDescription)&&(identical(other.updatedDate, updatedDate) || other.updatedDate == updatedDate)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.latestTrendQuestionCount, latestTrendQuestionCount) || other.latestTrendQuestionCount == latestTrendQuestionCount)&&const DeepCollectionEquality().equals(other._subjectShares, _subjectShares)&&const DeepCollectionEquality().equals(other._risingPatterns, _risingPatterns)&&const DeepCollectionEquality().equals(other._frequentConcepts, _frequentConcepts)&&const DeepCollectionEquality().equals(other._studyTips, _studyTips)&&const DeepCollectionEquality().equals(other._latestTrendTopics, _latestTrendTopics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,basisDescription,updatedDate,summary,latestTrendQuestionCount,const DeepCollectionEquality().hash(_subjectShares),const DeepCollectionEquality().hash(_risingPatterns),const DeepCollectionEquality().hash(_frequentConcepts),const DeepCollectionEquality().hash(_studyTips),const DeepCollectionEquality().hash(_latestTrendTopics));

@override
String toString() {
  return 'ExamTrendReportResponse(title: $title, basisDescription: $basisDescription, updatedDate: $updatedDate, summary: $summary, latestTrendQuestionCount: $latestTrendQuestionCount, subjectShares: $subjectShares, risingPatterns: $risingPatterns, frequentConcepts: $frequentConcepts, studyTips: $studyTips, latestTrendTopics: $latestTrendTopics)';
}


}

/// @nodoc
abstract mixin class _$ExamTrendReportResponseCopyWith<$Res> implements $ExamTrendReportResponseCopyWith<$Res> {
  factory _$ExamTrendReportResponseCopyWith(_ExamTrendReportResponse value, $Res Function(_ExamTrendReportResponse) _then) = __$ExamTrendReportResponseCopyWithImpl;
@override @useResult
$Res call({
 String title, String basisDescription, String updatedDate, String summary, int latestTrendQuestionCount, List<ExamTrendSubjectShare> subjectShares, List<ExamTrendPattern> risingPatterns, List<ExamTrendConcept> frequentConcepts, List<String> studyTips, List<LatestTrendTopicCount> latestTrendTopics
});




}
/// @nodoc
class __$ExamTrendReportResponseCopyWithImpl<$Res>
    implements _$ExamTrendReportResponseCopyWith<$Res> {
  __$ExamTrendReportResponseCopyWithImpl(this._self, this._then);

  final _ExamTrendReportResponse _self;
  final $Res Function(_ExamTrendReportResponse) _then;

/// Create a copy of ExamTrendReportResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? basisDescription = null,Object? updatedDate = null,Object? summary = null,Object? latestTrendQuestionCount = null,Object? subjectShares = null,Object? risingPatterns = null,Object? frequentConcepts = null,Object? studyTips = null,Object? latestTrendTopics = null,}) {
  return _then(_ExamTrendReportResponse(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,basisDescription: null == basisDescription ? _self.basisDescription : basisDescription // ignore: cast_nullable_to_non_nullable
as String,updatedDate: null == updatedDate ? _self.updatedDate : updatedDate // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,latestTrendQuestionCount: null == latestTrendQuestionCount ? _self.latestTrendQuestionCount : latestTrendQuestionCount // ignore: cast_nullable_to_non_nullable
as int,subjectShares: null == subjectShares ? _self._subjectShares : subjectShares // ignore: cast_nullable_to_non_nullable
as List<ExamTrendSubjectShare>,risingPatterns: null == risingPatterns ? _self._risingPatterns : risingPatterns // ignore: cast_nullable_to_non_nullable
as List<ExamTrendPattern>,frequentConcepts: null == frequentConcepts ? _self._frequentConcepts : frequentConcepts // ignore: cast_nullable_to_non_nullable
as List<ExamTrendConcept>,studyTips: null == studyTips ? _self._studyTips : studyTips // ignore: cast_nullable_to_non_nullable
as List<String>,latestTrendTopics: null == latestTrendTopics ? _self._latestTrendTopics : latestTrendTopics // ignore: cast_nullable_to_non_nullable
as List<LatestTrendTopicCount>,
  ));
}


}


/// @nodoc
mixin _$ExamTrendSubjectShare {

 String get subjectName; int get questionCount; int get percent; String get description;
/// Create a copy of ExamTrendSubjectShare
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamTrendSubjectShareCopyWith<ExamTrendSubjectShare> get copyWith => _$ExamTrendSubjectShareCopyWithImpl<ExamTrendSubjectShare>(this as ExamTrendSubjectShare, _$identity);

  /// Serializes this ExamTrendSubjectShare to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamTrendSubjectShare&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subjectName,questionCount,percent,description);

@override
String toString() {
  return 'ExamTrendSubjectShare(subjectName: $subjectName, questionCount: $questionCount, percent: $percent, description: $description)';
}


}

/// @nodoc
abstract mixin class $ExamTrendSubjectShareCopyWith<$Res>  {
  factory $ExamTrendSubjectShareCopyWith(ExamTrendSubjectShare value, $Res Function(ExamTrendSubjectShare) _then) = _$ExamTrendSubjectShareCopyWithImpl;
@useResult
$Res call({
 String subjectName, int questionCount, int percent, String description
});




}
/// @nodoc
class _$ExamTrendSubjectShareCopyWithImpl<$Res>
    implements $ExamTrendSubjectShareCopyWith<$Res> {
  _$ExamTrendSubjectShareCopyWithImpl(this._self, this._then);

  final ExamTrendSubjectShare _self;
  final $Res Function(ExamTrendSubjectShare) _then;

/// Create a copy of ExamTrendSubjectShare
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subjectName = null,Object? questionCount = null,Object? percent = null,Object? description = null,}) {
  return _then(_self.copyWith(
subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,percent: null == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamTrendSubjectShare].
extension ExamTrendSubjectSharePatterns on ExamTrendSubjectShare {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamTrendSubjectShare value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamTrendSubjectShare() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamTrendSubjectShare value)  $default,){
final _that = this;
switch (_that) {
case _ExamTrendSubjectShare():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamTrendSubjectShare value)?  $default,){
final _that = this;
switch (_that) {
case _ExamTrendSubjectShare() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String subjectName,  int questionCount,  int percent,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamTrendSubjectShare() when $default != null:
return $default(_that.subjectName,_that.questionCount,_that.percent,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String subjectName,  int questionCount,  int percent,  String description)  $default,) {final _that = this;
switch (_that) {
case _ExamTrendSubjectShare():
return $default(_that.subjectName,_that.questionCount,_that.percent,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String subjectName,  int questionCount,  int percent,  String description)?  $default,) {final _that = this;
switch (_that) {
case _ExamTrendSubjectShare() when $default != null:
return $default(_that.subjectName,_that.questionCount,_that.percent,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamTrendSubjectShare implements ExamTrendSubjectShare {
  const _ExamTrendSubjectShare({required this.subjectName, required this.questionCount, required this.percent, required this.description});
  factory _ExamTrendSubjectShare.fromJson(Map<String, dynamic> json) => _$ExamTrendSubjectShareFromJson(json);

@override final  String subjectName;
@override final  int questionCount;
@override final  int percent;
@override final  String description;

/// Create a copy of ExamTrendSubjectShare
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamTrendSubjectShareCopyWith<_ExamTrendSubjectShare> get copyWith => __$ExamTrendSubjectShareCopyWithImpl<_ExamTrendSubjectShare>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamTrendSubjectShareToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamTrendSubjectShare&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subjectName,questionCount,percent,description);

@override
String toString() {
  return 'ExamTrendSubjectShare(subjectName: $subjectName, questionCount: $questionCount, percent: $percent, description: $description)';
}


}

/// @nodoc
abstract mixin class _$ExamTrendSubjectShareCopyWith<$Res> implements $ExamTrendSubjectShareCopyWith<$Res> {
  factory _$ExamTrendSubjectShareCopyWith(_ExamTrendSubjectShare value, $Res Function(_ExamTrendSubjectShare) _then) = __$ExamTrendSubjectShareCopyWithImpl;
@override @useResult
$Res call({
 String subjectName, int questionCount, int percent, String description
});




}
/// @nodoc
class __$ExamTrendSubjectShareCopyWithImpl<$Res>
    implements _$ExamTrendSubjectShareCopyWith<$Res> {
  __$ExamTrendSubjectShareCopyWithImpl(this._self, this._then);

  final _ExamTrendSubjectShare _self;
  final $Res Function(_ExamTrendSubjectShare) _then;

/// Create a copy of ExamTrendSubjectShare
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subjectName = null,Object? questionCount = null,Object? percent = null,Object? description = null,}) {
  return _then(_ExamTrendSubjectShare(
subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,percent: null == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ExamTrendPattern {

 String get title; String get description; String get examRoundsText; String get topicCode;// 최신 경향 문제 없는 토픽이면 null
 String? get topicName; int get latestTrendQuestionCount;
/// Create a copy of ExamTrendPattern
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamTrendPatternCopyWith<ExamTrendPattern> get copyWith => _$ExamTrendPatternCopyWithImpl<ExamTrendPattern>(this as ExamTrendPattern, _$identity);

  /// Serializes this ExamTrendPattern to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamTrendPattern&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.examRoundsText, examRoundsText) || other.examRoundsText == examRoundsText)&&(identical(other.topicCode, topicCode) || other.topicCode == topicCode)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.latestTrendQuestionCount, latestTrendQuestionCount) || other.latestTrendQuestionCount == latestTrendQuestionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description,examRoundsText,topicCode,topicName,latestTrendQuestionCount);

@override
String toString() {
  return 'ExamTrendPattern(title: $title, description: $description, examRoundsText: $examRoundsText, topicCode: $topicCode, topicName: $topicName, latestTrendQuestionCount: $latestTrendQuestionCount)';
}


}

/// @nodoc
abstract mixin class $ExamTrendPatternCopyWith<$Res>  {
  factory $ExamTrendPatternCopyWith(ExamTrendPattern value, $Res Function(ExamTrendPattern) _then) = _$ExamTrendPatternCopyWithImpl;
@useResult
$Res call({
 String title, String description, String examRoundsText, String topicCode, String? topicName, int latestTrendQuestionCount
});




}
/// @nodoc
class _$ExamTrendPatternCopyWithImpl<$Res>
    implements $ExamTrendPatternCopyWith<$Res> {
  _$ExamTrendPatternCopyWithImpl(this._self, this._then);

  final ExamTrendPattern _self;
  final $Res Function(ExamTrendPattern) _then;

/// Create a copy of ExamTrendPattern
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? description = null,Object? examRoundsText = null,Object? topicCode = null,Object? topicName = freezed,Object? latestTrendQuestionCount = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,examRoundsText: null == examRoundsText ? _self.examRoundsText : examRoundsText // ignore: cast_nullable_to_non_nullable
as String,topicCode: null == topicCode ? _self.topicCode : topicCode // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,latestTrendQuestionCount: null == latestTrendQuestionCount ? _self.latestTrendQuestionCount : latestTrendQuestionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamTrendPattern].
extension ExamTrendPatternPatterns on ExamTrendPattern {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamTrendPattern value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamTrendPattern() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamTrendPattern value)  $default,){
final _that = this;
switch (_that) {
case _ExamTrendPattern():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamTrendPattern value)?  $default,){
final _that = this;
switch (_that) {
case _ExamTrendPattern() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String description,  String examRoundsText,  String topicCode,  String? topicName,  int latestTrendQuestionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamTrendPattern() when $default != null:
return $default(_that.title,_that.description,_that.examRoundsText,_that.topicCode,_that.topicName,_that.latestTrendQuestionCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String description,  String examRoundsText,  String topicCode,  String? topicName,  int latestTrendQuestionCount)  $default,) {final _that = this;
switch (_that) {
case _ExamTrendPattern():
return $default(_that.title,_that.description,_that.examRoundsText,_that.topicCode,_that.topicName,_that.latestTrendQuestionCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String description,  String examRoundsText,  String topicCode,  String? topicName,  int latestTrendQuestionCount)?  $default,) {final _that = this;
switch (_that) {
case _ExamTrendPattern() when $default != null:
return $default(_that.title,_that.description,_that.examRoundsText,_that.topicCode,_that.topicName,_that.latestTrendQuestionCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamTrendPattern implements ExamTrendPattern {
  const _ExamTrendPattern({required this.title, required this.description, required this.examRoundsText, required this.topicCode, this.topicName, this.latestTrendQuestionCount = 0});
  factory _ExamTrendPattern.fromJson(Map<String, dynamic> json) => _$ExamTrendPatternFromJson(json);

@override final  String title;
@override final  String description;
@override final  String examRoundsText;
@override final  String topicCode;
// 최신 경향 문제 없는 토픽이면 null
@override final  String? topicName;
@override@JsonKey() final  int latestTrendQuestionCount;

/// Create a copy of ExamTrendPattern
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamTrendPatternCopyWith<_ExamTrendPattern> get copyWith => __$ExamTrendPatternCopyWithImpl<_ExamTrendPattern>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamTrendPatternToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamTrendPattern&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.examRoundsText, examRoundsText) || other.examRoundsText == examRoundsText)&&(identical(other.topicCode, topicCode) || other.topicCode == topicCode)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.latestTrendQuestionCount, latestTrendQuestionCount) || other.latestTrendQuestionCount == latestTrendQuestionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description,examRoundsText,topicCode,topicName,latestTrendQuestionCount);

@override
String toString() {
  return 'ExamTrendPattern(title: $title, description: $description, examRoundsText: $examRoundsText, topicCode: $topicCode, topicName: $topicName, latestTrendQuestionCount: $latestTrendQuestionCount)';
}


}

/// @nodoc
abstract mixin class _$ExamTrendPatternCopyWith<$Res> implements $ExamTrendPatternCopyWith<$Res> {
  factory _$ExamTrendPatternCopyWith(_ExamTrendPattern value, $Res Function(_ExamTrendPattern) _then) = __$ExamTrendPatternCopyWithImpl;
@override @useResult
$Res call({
 String title, String description, String examRoundsText, String topicCode, String? topicName, int latestTrendQuestionCount
});




}
/// @nodoc
class __$ExamTrendPatternCopyWithImpl<$Res>
    implements _$ExamTrendPatternCopyWith<$Res> {
  __$ExamTrendPatternCopyWithImpl(this._self, this._then);

  final _ExamTrendPattern _self;
  final $Res Function(_ExamTrendPattern) _then;

/// Create a copy of ExamTrendPattern
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? description = null,Object? examRoundsText = null,Object? topicCode = null,Object? topicName = freezed,Object? latestTrendQuestionCount = null,}) {
  return _then(_ExamTrendPattern(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,examRoundsText: null == examRoundsText ? _self.examRoundsText : examRoundsText // ignore: cast_nullable_to_non_nullable
as String,topicCode: null == topicCode ? _self.topicCode : topicCode // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,latestTrendQuestionCount: null == latestTrendQuestionCount ? _self.latestTrendQuestionCount : latestTrendQuestionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ExamTrendConcept {

 int get rank; String get name; String get description; String get frequencyText; String get topicCode;// 최신 경향 문제 없는 토픽이면 null
 String? get topicName; int get latestTrendQuestionCount;
/// Create a copy of ExamTrendConcept
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamTrendConceptCopyWith<ExamTrendConcept> get copyWith => _$ExamTrendConceptCopyWithImpl<ExamTrendConcept>(this as ExamTrendConcept, _$identity);

  /// Serializes this ExamTrendConcept to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamTrendConcept&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.frequencyText, frequencyText) || other.frequencyText == frequencyText)&&(identical(other.topicCode, topicCode) || other.topicCode == topicCode)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.latestTrendQuestionCount, latestTrendQuestionCount) || other.latestTrendQuestionCount == latestTrendQuestionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rank,name,description,frequencyText,topicCode,topicName,latestTrendQuestionCount);

@override
String toString() {
  return 'ExamTrendConcept(rank: $rank, name: $name, description: $description, frequencyText: $frequencyText, topicCode: $topicCode, topicName: $topicName, latestTrendQuestionCount: $latestTrendQuestionCount)';
}


}

/// @nodoc
abstract mixin class $ExamTrendConceptCopyWith<$Res>  {
  factory $ExamTrendConceptCopyWith(ExamTrendConcept value, $Res Function(ExamTrendConcept) _then) = _$ExamTrendConceptCopyWithImpl;
@useResult
$Res call({
 int rank, String name, String description, String frequencyText, String topicCode, String? topicName, int latestTrendQuestionCount
});




}
/// @nodoc
class _$ExamTrendConceptCopyWithImpl<$Res>
    implements $ExamTrendConceptCopyWith<$Res> {
  _$ExamTrendConceptCopyWithImpl(this._self, this._then);

  final ExamTrendConcept _self;
  final $Res Function(ExamTrendConcept) _then;

/// Create a copy of ExamTrendConcept
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rank = null,Object? name = null,Object? description = null,Object? frequencyText = null,Object? topicCode = null,Object? topicName = freezed,Object? latestTrendQuestionCount = null,}) {
  return _then(_self.copyWith(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,frequencyText: null == frequencyText ? _self.frequencyText : frequencyText // ignore: cast_nullable_to_non_nullable
as String,topicCode: null == topicCode ? _self.topicCode : topicCode // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,latestTrendQuestionCount: null == latestTrendQuestionCount ? _self.latestTrendQuestionCount : latestTrendQuestionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamTrendConcept].
extension ExamTrendConceptPatterns on ExamTrendConcept {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamTrendConcept value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamTrendConcept() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamTrendConcept value)  $default,){
final _that = this;
switch (_that) {
case _ExamTrendConcept():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamTrendConcept value)?  $default,){
final _that = this;
switch (_that) {
case _ExamTrendConcept() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int rank,  String name,  String description,  String frequencyText,  String topicCode,  String? topicName,  int latestTrendQuestionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamTrendConcept() when $default != null:
return $default(_that.rank,_that.name,_that.description,_that.frequencyText,_that.topicCode,_that.topicName,_that.latestTrendQuestionCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int rank,  String name,  String description,  String frequencyText,  String topicCode,  String? topicName,  int latestTrendQuestionCount)  $default,) {final _that = this;
switch (_that) {
case _ExamTrendConcept():
return $default(_that.rank,_that.name,_that.description,_that.frequencyText,_that.topicCode,_that.topicName,_that.latestTrendQuestionCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int rank,  String name,  String description,  String frequencyText,  String topicCode,  String? topicName,  int latestTrendQuestionCount)?  $default,) {final _that = this;
switch (_that) {
case _ExamTrendConcept() when $default != null:
return $default(_that.rank,_that.name,_that.description,_that.frequencyText,_that.topicCode,_that.topicName,_that.latestTrendQuestionCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamTrendConcept implements ExamTrendConcept {
  const _ExamTrendConcept({required this.rank, required this.name, required this.description, required this.frequencyText, required this.topicCode, this.topicName, this.latestTrendQuestionCount = 0});
  factory _ExamTrendConcept.fromJson(Map<String, dynamic> json) => _$ExamTrendConceptFromJson(json);

@override final  int rank;
@override final  String name;
@override final  String description;
@override final  String frequencyText;
@override final  String topicCode;
// 최신 경향 문제 없는 토픽이면 null
@override final  String? topicName;
@override@JsonKey() final  int latestTrendQuestionCount;

/// Create a copy of ExamTrendConcept
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamTrendConceptCopyWith<_ExamTrendConcept> get copyWith => __$ExamTrendConceptCopyWithImpl<_ExamTrendConcept>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamTrendConceptToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamTrendConcept&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.frequencyText, frequencyText) || other.frequencyText == frequencyText)&&(identical(other.topicCode, topicCode) || other.topicCode == topicCode)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.latestTrendQuestionCount, latestTrendQuestionCount) || other.latestTrendQuestionCount == latestTrendQuestionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rank,name,description,frequencyText,topicCode,topicName,latestTrendQuestionCount);

@override
String toString() {
  return 'ExamTrendConcept(rank: $rank, name: $name, description: $description, frequencyText: $frequencyText, topicCode: $topicCode, topicName: $topicName, latestTrendQuestionCount: $latestTrendQuestionCount)';
}


}

/// @nodoc
abstract mixin class _$ExamTrendConceptCopyWith<$Res> implements $ExamTrendConceptCopyWith<$Res> {
  factory _$ExamTrendConceptCopyWith(_ExamTrendConcept value, $Res Function(_ExamTrendConcept) _then) = __$ExamTrendConceptCopyWithImpl;
@override @useResult
$Res call({
 int rank, String name, String description, String frequencyText, String topicCode, String? topicName, int latestTrendQuestionCount
});




}
/// @nodoc
class __$ExamTrendConceptCopyWithImpl<$Res>
    implements _$ExamTrendConceptCopyWith<$Res> {
  __$ExamTrendConceptCopyWithImpl(this._self, this._then);

  final _ExamTrendConcept _self;
  final $Res Function(_ExamTrendConcept) _then;

/// Create a copy of ExamTrendConcept
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rank = null,Object? name = null,Object? description = null,Object? frequencyText = null,Object? topicCode = null,Object? topicName = freezed,Object? latestTrendQuestionCount = null,}) {
  return _then(_ExamTrendConcept(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,frequencyText: null == frequencyText ? _self.frequencyText : frequencyText // ignore: cast_nullable_to_non_nullable
as String,topicCode: null == topicCode ? _self.topicCode : topicCode // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,latestTrendQuestionCount: null == latestTrendQuestionCount ? _self.latestTrendQuestionCount : latestTrendQuestionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$LatestTrendTopicCount {

 String get topicCode; String get topicName; int get latestTrendQuestionCount;
/// Create a copy of LatestTrendTopicCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LatestTrendTopicCountCopyWith<LatestTrendTopicCount> get copyWith => _$LatestTrendTopicCountCopyWithImpl<LatestTrendTopicCount>(this as LatestTrendTopicCount, _$identity);

  /// Serializes this LatestTrendTopicCount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LatestTrendTopicCount&&(identical(other.topicCode, topicCode) || other.topicCode == topicCode)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.latestTrendQuestionCount, latestTrendQuestionCount) || other.latestTrendQuestionCount == latestTrendQuestionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicCode,topicName,latestTrendQuestionCount);

@override
String toString() {
  return 'LatestTrendTopicCount(topicCode: $topicCode, topicName: $topicName, latestTrendQuestionCount: $latestTrendQuestionCount)';
}


}

/// @nodoc
abstract mixin class $LatestTrendTopicCountCopyWith<$Res>  {
  factory $LatestTrendTopicCountCopyWith(LatestTrendTopicCount value, $Res Function(LatestTrendTopicCount) _then) = _$LatestTrendTopicCountCopyWithImpl;
@useResult
$Res call({
 String topicCode, String topicName, int latestTrendQuestionCount
});




}
/// @nodoc
class _$LatestTrendTopicCountCopyWithImpl<$Res>
    implements $LatestTrendTopicCountCopyWith<$Res> {
  _$LatestTrendTopicCountCopyWithImpl(this._self, this._then);

  final LatestTrendTopicCount _self;
  final $Res Function(LatestTrendTopicCount) _then;

/// Create a copy of LatestTrendTopicCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topicCode = null,Object? topicName = null,Object? latestTrendQuestionCount = null,}) {
  return _then(_self.copyWith(
topicCode: null == topicCode ? _self.topicCode : topicCode // ignore: cast_nullable_to_non_nullable
as String,topicName: null == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String,latestTrendQuestionCount: null == latestTrendQuestionCount ? _self.latestTrendQuestionCount : latestTrendQuestionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LatestTrendTopicCount].
extension LatestTrendTopicCountPatterns on LatestTrendTopicCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LatestTrendTopicCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LatestTrendTopicCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LatestTrendTopicCount value)  $default,){
final _that = this;
switch (_that) {
case _LatestTrendTopicCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LatestTrendTopicCount value)?  $default,){
final _that = this;
switch (_that) {
case _LatestTrendTopicCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String topicCode,  String topicName,  int latestTrendQuestionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LatestTrendTopicCount() when $default != null:
return $default(_that.topicCode,_that.topicName,_that.latestTrendQuestionCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String topicCode,  String topicName,  int latestTrendQuestionCount)  $default,) {final _that = this;
switch (_that) {
case _LatestTrendTopicCount():
return $default(_that.topicCode,_that.topicName,_that.latestTrendQuestionCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String topicCode,  String topicName,  int latestTrendQuestionCount)?  $default,) {final _that = this;
switch (_that) {
case _LatestTrendTopicCount() when $default != null:
return $default(_that.topicCode,_that.topicName,_that.latestTrendQuestionCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LatestTrendTopicCount implements LatestTrendTopicCount {
  const _LatestTrendTopicCount({required this.topicCode, required this.topicName, this.latestTrendQuestionCount = 0});
  factory _LatestTrendTopicCount.fromJson(Map<String, dynamic> json) => _$LatestTrendTopicCountFromJson(json);

@override final  String topicCode;
@override final  String topicName;
@override@JsonKey() final  int latestTrendQuestionCount;

/// Create a copy of LatestTrendTopicCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LatestTrendTopicCountCopyWith<_LatestTrendTopicCount> get copyWith => __$LatestTrendTopicCountCopyWithImpl<_LatestTrendTopicCount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LatestTrendTopicCountToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LatestTrendTopicCount&&(identical(other.topicCode, topicCode) || other.topicCode == topicCode)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.latestTrendQuestionCount, latestTrendQuestionCount) || other.latestTrendQuestionCount == latestTrendQuestionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicCode,topicName,latestTrendQuestionCount);

@override
String toString() {
  return 'LatestTrendTopicCount(topicCode: $topicCode, topicName: $topicName, latestTrendQuestionCount: $latestTrendQuestionCount)';
}


}

/// @nodoc
abstract mixin class _$LatestTrendTopicCountCopyWith<$Res> implements $LatestTrendTopicCountCopyWith<$Res> {
  factory _$LatestTrendTopicCountCopyWith(_LatestTrendTopicCount value, $Res Function(_LatestTrendTopicCount) _then) = __$LatestTrendTopicCountCopyWithImpl;
@override @useResult
$Res call({
 String topicCode, String topicName, int latestTrendQuestionCount
});




}
/// @nodoc
class __$LatestTrendTopicCountCopyWithImpl<$Res>
    implements _$LatestTrendTopicCountCopyWith<$Res> {
  __$LatestTrendTopicCountCopyWithImpl(this._self, this._then);

  final _LatestTrendTopicCount _self;
  final $Res Function(_LatestTrendTopicCount) _then;

/// Create a copy of LatestTrendTopicCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topicCode = null,Object? topicName = null,Object? latestTrendQuestionCount = null,}) {
  return _then(_LatestTrendTopicCount(
topicCode: null == topicCode ? _self.topicCode : topicCode // ignore: cast_nullable_to_non_nullable
as String,topicName: null == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String,latestTrendQuestionCount: null == latestTrendQuestionCount ? _self.latestTrendQuestionCount : latestTrendQuestionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
