// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mock_exam_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MockExamResultResponse {

 String get attemptUuid; String get roundUuid; int get roundNumber; String get title;// 회차 종류 (기출 복원이면 결과 아래 안내, #1079)
@JsonKey(unknownEnumValue: MockExamRoundType.unknown) MockExamRoundType get roundType;@JsonKey(unknownEnumValue: MockExamSubmitReason.unknown) MockExamSubmitReason get submitReason; String get startedAt; String get submittedAt; int get elapsedSeconds; int get totalScore; int get maxScore; int get passScore; int get correctCount; int get questionCount; bool get isPassed;@JsonKey(unknownEnumValue: MockExamFailReason.unknown) MockExamFailReason get failReason;// 합격선 여유 문장 (서버 SqldScoreMargin, 옛 서버면 빈 값, #1111)
 String get passMarginText;// 같은 회차 응시자 중 내 위치 (응시자 10명 미만이면 null, #1041)
 MockExamRanking? get ranking; List<MockExamSubjectResult> get subjects; List<MockExamTopicResult> get topics; List<MockExamQuestionMark> get questionMarks; List<MockExamQuestionReview> get reviews; MockExamNextStep? get nextStep; List<String> get lockedSections;// 마감 뒤에 도착해 반영되지 않은 답의 수 (제출 응답에만)
 int get unappliedAnswerCount;
/// Create a copy of MockExamResultResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamResultResponseCopyWith<MockExamResultResponse> get copyWith => _$MockExamResultResponseCopyWithImpl<MockExamResultResponse>(this as MockExamResultResponse, _$identity);

  /// Serializes this MockExamResultResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamResultResponse&&(identical(other.attemptUuid, attemptUuid) || other.attemptUuid == attemptUuid)&&(identical(other.roundUuid, roundUuid) || other.roundUuid == roundUuid)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.roundType, roundType) || other.roundType == roundType)&&(identical(other.submitReason, submitReason) || other.submitReason == submitReason)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.elapsedSeconds, elapsedSeconds) || other.elapsedSeconds == elapsedSeconds)&&(identical(other.totalScore, totalScore) || other.totalScore == totalScore)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.passScore, passScore) || other.passScore == passScore)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.isPassed, isPassed) || other.isPassed == isPassed)&&(identical(other.failReason, failReason) || other.failReason == failReason)&&(identical(other.passMarginText, passMarginText) || other.passMarginText == passMarginText)&&(identical(other.ranking, ranking) || other.ranking == ranking)&&const DeepCollectionEquality().equals(other.subjects, subjects)&&const DeepCollectionEquality().equals(other.topics, topics)&&const DeepCollectionEquality().equals(other.questionMarks, questionMarks)&&const DeepCollectionEquality().equals(other.reviews, reviews)&&(identical(other.nextStep, nextStep) || other.nextStep == nextStep)&&const DeepCollectionEquality().equals(other.lockedSections, lockedSections)&&(identical(other.unappliedAnswerCount, unappliedAnswerCount) || other.unappliedAnswerCount == unappliedAnswerCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,attemptUuid,roundUuid,roundNumber,title,roundType,submitReason,startedAt,submittedAt,elapsedSeconds,totalScore,maxScore,passScore,correctCount,questionCount,isPassed,failReason,passMarginText,ranking,const DeepCollectionEquality().hash(subjects),const DeepCollectionEquality().hash(topics),const DeepCollectionEquality().hash(questionMarks),const DeepCollectionEquality().hash(reviews),nextStep,const DeepCollectionEquality().hash(lockedSections),unappliedAnswerCount]);

@override
String toString() {
  return 'MockExamResultResponse(attemptUuid: $attemptUuid, roundUuid: $roundUuid, roundNumber: $roundNumber, title: $title, roundType: $roundType, submitReason: $submitReason, startedAt: $startedAt, submittedAt: $submittedAt, elapsedSeconds: $elapsedSeconds, totalScore: $totalScore, maxScore: $maxScore, passScore: $passScore, correctCount: $correctCount, questionCount: $questionCount, isPassed: $isPassed, failReason: $failReason, passMarginText: $passMarginText, ranking: $ranking, subjects: $subjects, topics: $topics, questionMarks: $questionMarks, reviews: $reviews, nextStep: $nextStep, lockedSections: $lockedSections, unappliedAnswerCount: $unappliedAnswerCount)';
}


}

/// @nodoc
abstract mixin class $MockExamResultResponseCopyWith<$Res>  {
  factory $MockExamResultResponseCopyWith(MockExamResultResponse value, $Res Function(MockExamResultResponse) _then) = _$MockExamResultResponseCopyWithImpl;
@useResult
$Res call({
 String attemptUuid, String roundUuid, int roundNumber, String title,@JsonKey(unknownEnumValue: MockExamRoundType.unknown) MockExamRoundType roundType,@JsonKey(unknownEnumValue: MockExamSubmitReason.unknown) MockExamSubmitReason submitReason, String startedAt, String submittedAt, int elapsedSeconds, int totalScore, int maxScore, int passScore, int correctCount, int questionCount, bool isPassed,@JsonKey(unknownEnumValue: MockExamFailReason.unknown) MockExamFailReason failReason, String passMarginText, MockExamRanking? ranking, List<MockExamSubjectResult> subjects, List<MockExamTopicResult> topics, List<MockExamQuestionMark> questionMarks, List<MockExamQuestionReview> reviews, MockExamNextStep? nextStep, List<String> lockedSections, int unappliedAnswerCount
});


$MockExamRankingCopyWith<$Res>? get ranking;$MockExamNextStepCopyWith<$Res>? get nextStep;

}
/// @nodoc
class _$MockExamResultResponseCopyWithImpl<$Res>
    implements $MockExamResultResponseCopyWith<$Res> {
  _$MockExamResultResponseCopyWithImpl(this._self, this._then);

  final MockExamResultResponse _self;
  final $Res Function(MockExamResultResponse) _then;

/// Create a copy of MockExamResultResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attemptUuid = null,Object? roundUuid = null,Object? roundNumber = null,Object? title = null,Object? roundType = null,Object? submitReason = null,Object? startedAt = null,Object? submittedAt = null,Object? elapsedSeconds = null,Object? totalScore = null,Object? maxScore = null,Object? passScore = null,Object? correctCount = null,Object? questionCount = null,Object? isPassed = null,Object? failReason = null,Object? passMarginText = null,Object? ranking = freezed,Object? subjects = null,Object? topics = null,Object? questionMarks = null,Object? reviews = null,Object? nextStep = freezed,Object? lockedSections = null,Object? unappliedAnswerCount = null,}) {
  return _then(_self.copyWith(
attemptUuid: null == attemptUuid ? _self.attemptUuid : attemptUuid // ignore: cast_nullable_to_non_nullable
as String,roundUuid: null == roundUuid ? _self.roundUuid : roundUuid // ignore: cast_nullable_to_non_nullable
as String,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,roundType: null == roundType ? _self.roundType : roundType // ignore: cast_nullable_to_non_nullable
as MockExamRoundType,submitReason: null == submitReason ? _self.submitReason : submitReason // ignore: cast_nullable_to_non_nullable
as MockExamSubmitReason,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String,elapsedSeconds: null == elapsedSeconds ? _self.elapsedSeconds : elapsedSeconds // ignore: cast_nullable_to_non_nullable
as int,totalScore: null == totalScore ? _self.totalScore : totalScore // ignore: cast_nullable_to_non_nullable
as int,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as int,passScore: null == passScore ? _self.passScore : passScore // ignore: cast_nullable_to_non_nullable
as int,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,isPassed: null == isPassed ? _self.isPassed : isPassed // ignore: cast_nullable_to_non_nullable
as bool,failReason: null == failReason ? _self.failReason : failReason // ignore: cast_nullable_to_non_nullable
as MockExamFailReason,passMarginText: null == passMarginText ? _self.passMarginText : passMarginText // ignore: cast_nullable_to_non_nullable
as String,ranking: freezed == ranking ? _self.ranking : ranking // ignore: cast_nullable_to_non_nullable
as MockExamRanking?,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<MockExamSubjectResult>,topics: null == topics ? _self.topics : topics // ignore: cast_nullable_to_non_nullable
as List<MockExamTopicResult>,questionMarks: null == questionMarks ? _self.questionMarks : questionMarks // ignore: cast_nullable_to_non_nullable
as List<MockExamQuestionMark>,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as List<MockExamQuestionReview>,nextStep: freezed == nextStep ? _self.nextStep : nextStep // ignore: cast_nullable_to_non_nullable
as MockExamNextStep?,lockedSections: null == lockedSections ? _self.lockedSections : lockedSections // ignore: cast_nullable_to_non_nullable
as List<String>,unappliedAnswerCount: null == unappliedAnswerCount ? _self.unappliedAnswerCount : unappliedAnswerCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of MockExamResultResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MockExamRankingCopyWith<$Res>? get ranking {
    if (_self.ranking == null) {
    return null;
  }

  return $MockExamRankingCopyWith<$Res>(_self.ranking!, (value) {
    return _then(_self.copyWith(ranking: value));
  });
}/// Create a copy of MockExamResultResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MockExamNextStepCopyWith<$Res>? get nextStep {
    if (_self.nextStep == null) {
    return null;
  }

  return $MockExamNextStepCopyWith<$Res>(_self.nextStep!, (value) {
    return _then(_self.copyWith(nextStep: value));
  });
}
}


/// Adds pattern-matching-related methods to [MockExamResultResponse].
extension MockExamResultResponsePatterns on MockExamResultResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamResultResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamResultResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamResultResponse value)  $default,){
final _that = this;
switch (_that) {
case _MockExamResultResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamResultResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamResultResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String attemptUuid,  String roundUuid,  int roundNumber,  String title, @JsonKey(unknownEnumValue: MockExamRoundType.unknown)  MockExamRoundType roundType, @JsonKey(unknownEnumValue: MockExamSubmitReason.unknown)  MockExamSubmitReason submitReason,  String startedAt,  String submittedAt,  int elapsedSeconds,  int totalScore,  int maxScore,  int passScore,  int correctCount,  int questionCount,  bool isPassed, @JsonKey(unknownEnumValue: MockExamFailReason.unknown)  MockExamFailReason failReason,  String passMarginText,  MockExamRanking? ranking,  List<MockExamSubjectResult> subjects,  List<MockExamTopicResult> topics,  List<MockExamQuestionMark> questionMarks,  List<MockExamQuestionReview> reviews,  MockExamNextStep? nextStep,  List<String> lockedSections,  int unappliedAnswerCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamResultResponse() when $default != null:
return $default(_that.attemptUuid,_that.roundUuid,_that.roundNumber,_that.title,_that.roundType,_that.submitReason,_that.startedAt,_that.submittedAt,_that.elapsedSeconds,_that.totalScore,_that.maxScore,_that.passScore,_that.correctCount,_that.questionCount,_that.isPassed,_that.failReason,_that.passMarginText,_that.ranking,_that.subjects,_that.topics,_that.questionMarks,_that.reviews,_that.nextStep,_that.lockedSections,_that.unappliedAnswerCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String attemptUuid,  String roundUuid,  int roundNumber,  String title, @JsonKey(unknownEnumValue: MockExamRoundType.unknown)  MockExamRoundType roundType, @JsonKey(unknownEnumValue: MockExamSubmitReason.unknown)  MockExamSubmitReason submitReason,  String startedAt,  String submittedAt,  int elapsedSeconds,  int totalScore,  int maxScore,  int passScore,  int correctCount,  int questionCount,  bool isPassed, @JsonKey(unknownEnumValue: MockExamFailReason.unknown)  MockExamFailReason failReason,  String passMarginText,  MockExamRanking? ranking,  List<MockExamSubjectResult> subjects,  List<MockExamTopicResult> topics,  List<MockExamQuestionMark> questionMarks,  List<MockExamQuestionReview> reviews,  MockExamNextStep? nextStep,  List<String> lockedSections,  int unappliedAnswerCount)  $default,) {final _that = this;
switch (_that) {
case _MockExamResultResponse():
return $default(_that.attemptUuid,_that.roundUuid,_that.roundNumber,_that.title,_that.roundType,_that.submitReason,_that.startedAt,_that.submittedAt,_that.elapsedSeconds,_that.totalScore,_that.maxScore,_that.passScore,_that.correctCount,_that.questionCount,_that.isPassed,_that.failReason,_that.passMarginText,_that.ranking,_that.subjects,_that.topics,_that.questionMarks,_that.reviews,_that.nextStep,_that.lockedSections,_that.unappliedAnswerCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String attemptUuid,  String roundUuid,  int roundNumber,  String title, @JsonKey(unknownEnumValue: MockExamRoundType.unknown)  MockExamRoundType roundType, @JsonKey(unknownEnumValue: MockExamSubmitReason.unknown)  MockExamSubmitReason submitReason,  String startedAt,  String submittedAt,  int elapsedSeconds,  int totalScore,  int maxScore,  int passScore,  int correctCount,  int questionCount,  bool isPassed, @JsonKey(unknownEnumValue: MockExamFailReason.unknown)  MockExamFailReason failReason,  String passMarginText,  MockExamRanking? ranking,  List<MockExamSubjectResult> subjects,  List<MockExamTopicResult> topics,  List<MockExamQuestionMark> questionMarks,  List<MockExamQuestionReview> reviews,  MockExamNextStep? nextStep,  List<String> lockedSections,  int unappliedAnswerCount)?  $default,) {final _that = this;
switch (_that) {
case _MockExamResultResponse() when $default != null:
return $default(_that.attemptUuid,_that.roundUuid,_that.roundNumber,_that.title,_that.roundType,_that.submitReason,_that.startedAt,_that.submittedAt,_that.elapsedSeconds,_that.totalScore,_that.maxScore,_that.passScore,_that.correctCount,_that.questionCount,_that.isPassed,_that.failReason,_that.passMarginText,_that.ranking,_that.subjects,_that.topics,_that.questionMarks,_that.reviews,_that.nextStep,_that.lockedSections,_that.unappliedAnswerCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamResultResponse implements MockExamResultResponse {
  const _MockExamResultResponse({required this.attemptUuid, required this.roundUuid, required this.roundNumber, required this.title, @JsonKey(unknownEnumValue: MockExamRoundType.unknown) this.roundType = MockExamRoundType.mock, @JsonKey(unknownEnumValue: MockExamSubmitReason.unknown) required this.submitReason, required this.startedAt, required this.submittedAt, required this.elapsedSeconds, required this.totalScore, required this.maxScore, required this.passScore, required this.correctCount, required this.questionCount, required this.isPassed, @JsonKey(unknownEnumValue: MockExamFailReason.unknown) required this.failReason, this.passMarginText = '', this.ranking, final  List<MockExamSubjectResult> subjects = const [], final  List<MockExamTopicResult> topics = const [], final  List<MockExamQuestionMark> questionMarks = const [], final  List<MockExamQuestionReview> reviews = const [], this.nextStep, final  List<String> lockedSections = const [], this.unappliedAnswerCount = 0}): _subjects = subjects,_topics = topics,_questionMarks = questionMarks,_reviews = reviews,_lockedSections = lockedSections;
  factory _MockExamResultResponse.fromJson(Map<String, dynamic> json) => _$MockExamResultResponseFromJson(json);

@override final  String attemptUuid;
@override final  String roundUuid;
@override final  int roundNumber;
@override final  String title;
// 회차 종류 (기출 복원이면 결과 아래 안내, #1079)
@override@JsonKey(unknownEnumValue: MockExamRoundType.unknown) final  MockExamRoundType roundType;
@override@JsonKey(unknownEnumValue: MockExamSubmitReason.unknown) final  MockExamSubmitReason submitReason;
@override final  String startedAt;
@override final  String submittedAt;
@override final  int elapsedSeconds;
@override final  int totalScore;
@override final  int maxScore;
@override final  int passScore;
@override final  int correctCount;
@override final  int questionCount;
@override final  bool isPassed;
@override@JsonKey(unknownEnumValue: MockExamFailReason.unknown) final  MockExamFailReason failReason;
// 합격선 여유 문장 (서버 SqldScoreMargin, 옛 서버면 빈 값, #1111)
@override@JsonKey() final  String passMarginText;
// 같은 회차 응시자 중 내 위치 (응시자 10명 미만이면 null, #1041)
@override final  MockExamRanking? ranking;
 final  List<MockExamSubjectResult> _subjects;
@override@JsonKey() List<MockExamSubjectResult> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}

 final  List<MockExamTopicResult> _topics;
@override@JsonKey() List<MockExamTopicResult> get topics {
  if (_topics is EqualUnmodifiableListView) return _topics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topics);
}

 final  List<MockExamQuestionMark> _questionMarks;
@override@JsonKey() List<MockExamQuestionMark> get questionMarks {
  if (_questionMarks is EqualUnmodifiableListView) return _questionMarks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questionMarks);
}

 final  List<MockExamQuestionReview> _reviews;
@override@JsonKey() List<MockExamQuestionReview> get reviews {
  if (_reviews is EqualUnmodifiableListView) return _reviews;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reviews);
}

@override final  MockExamNextStep? nextStep;
 final  List<String> _lockedSections;
@override@JsonKey() List<String> get lockedSections {
  if (_lockedSections is EqualUnmodifiableListView) return _lockedSections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lockedSections);
}

// 마감 뒤에 도착해 반영되지 않은 답의 수 (제출 응답에만)
@override@JsonKey() final  int unappliedAnswerCount;

/// Create a copy of MockExamResultResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamResultResponseCopyWith<_MockExamResultResponse> get copyWith => __$MockExamResultResponseCopyWithImpl<_MockExamResultResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamResultResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamResultResponse&&(identical(other.attemptUuid, attemptUuid) || other.attemptUuid == attemptUuid)&&(identical(other.roundUuid, roundUuid) || other.roundUuid == roundUuid)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.roundType, roundType) || other.roundType == roundType)&&(identical(other.submitReason, submitReason) || other.submitReason == submitReason)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.elapsedSeconds, elapsedSeconds) || other.elapsedSeconds == elapsedSeconds)&&(identical(other.totalScore, totalScore) || other.totalScore == totalScore)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.passScore, passScore) || other.passScore == passScore)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.isPassed, isPassed) || other.isPassed == isPassed)&&(identical(other.failReason, failReason) || other.failReason == failReason)&&(identical(other.passMarginText, passMarginText) || other.passMarginText == passMarginText)&&(identical(other.ranking, ranking) || other.ranking == ranking)&&const DeepCollectionEquality().equals(other._subjects, _subjects)&&const DeepCollectionEquality().equals(other._topics, _topics)&&const DeepCollectionEquality().equals(other._questionMarks, _questionMarks)&&const DeepCollectionEquality().equals(other._reviews, _reviews)&&(identical(other.nextStep, nextStep) || other.nextStep == nextStep)&&const DeepCollectionEquality().equals(other._lockedSections, _lockedSections)&&(identical(other.unappliedAnswerCount, unappliedAnswerCount) || other.unappliedAnswerCount == unappliedAnswerCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,attemptUuid,roundUuid,roundNumber,title,roundType,submitReason,startedAt,submittedAt,elapsedSeconds,totalScore,maxScore,passScore,correctCount,questionCount,isPassed,failReason,passMarginText,ranking,const DeepCollectionEquality().hash(_subjects),const DeepCollectionEquality().hash(_topics),const DeepCollectionEquality().hash(_questionMarks),const DeepCollectionEquality().hash(_reviews),nextStep,const DeepCollectionEquality().hash(_lockedSections),unappliedAnswerCount]);

@override
String toString() {
  return 'MockExamResultResponse(attemptUuid: $attemptUuid, roundUuid: $roundUuid, roundNumber: $roundNumber, title: $title, roundType: $roundType, submitReason: $submitReason, startedAt: $startedAt, submittedAt: $submittedAt, elapsedSeconds: $elapsedSeconds, totalScore: $totalScore, maxScore: $maxScore, passScore: $passScore, correctCount: $correctCount, questionCount: $questionCount, isPassed: $isPassed, failReason: $failReason, passMarginText: $passMarginText, ranking: $ranking, subjects: $subjects, topics: $topics, questionMarks: $questionMarks, reviews: $reviews, nextStep: $nextStep, lockedSections: $lockedSections, unappliedAnswerCount: $unappliedAnswerCount)';
}


}

/// @nodoc
abstract mixin class _$MockExamResultResponseCopyWith<$Res> implements $MockExamResultResponseCopyWith<$Res> {
  factory _$MockExamResultResponseCopyWith(_MockExamResultResponse value, $Res Function(_MockExamResultResponse) _then) = __$MockExamResultResponseCopyWithImpl;
@override @useResult
$Res call({
 String attemptUuid, String roundUuid, int roundNumber, String title,@JsonKey(unknownEnumValue: MockExamRoundType.unknown) MockExamRoundType roundType,@JsonKey(unknownEnumValue: MockExamSubmitReason.unknown) MockExamSubmitReason submitReason, String startedAt, String submittedAt, int elapsedSeconds, int totalScore, int maxScore, int passScore, int correctCount, int questionCount, bool isPassed,@JsonKey(unknownEnumValue: MockExamFailReason.unknown) MockExamFailReason failReason, String passMarginText, MockExamRanking? ranking, List<MockExamSubjectResult> subjects, List<MockExamTopicResult> topics, List<MockExamQuestionMark> questionMarks, List<MockExamQuestionReview> reviews, MockExamNextStep? nextStep, List<String> lockedSections, int unappliedAnswerCount
});


@override $MockExamRankingCopyWith<$Res>? get ranking;@override $MockExamNextStepCopyWith<$Res>? get nextStep;

}
/// @nodoc
class __$MockExamResultResponseCopyWithImpl<$Res>
    implements _$MockExamResultResponseCopyWith<$Res> {
  __$MockExamResultResponseCopyWithImpl(this._self, this._then);

  final _MockExamResultResponse _self;
  final $Res Function(_MockExamResultResponse) _then;

/// Create a copy of MockExamResultResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attemptUuid = null,Object? roundUuid = null,Object? roundNumber = null,Object? title = null,Object? roundType = null,Object? submitReason = null,Object? startedAt = null,Object? submittedAt = null,Object? elapsedSeconds = null,Object? totalScore = null,Object? maxScore = null,Object? passScore = null,Object? correctCount = null,Object? questionCount = null,Object? isPassed = null,Object? failReason = null,Object? passMarginText = null,Object? ranking = freezed,Object? subjects = null,Object? topics = null,Object? questionMarks = null,Object? reviews = null,Object? nextStep = freezed,Object? lockedSections = null,Object? unappliedAnswerCount = null,}) {
  return _then(_MockExamResultResponse(
attemptUuid: null == attemptUuid ? _self.attemptUuid : attemptUuid // ignore: cast_nullable_to_non_nullable
as String,roundUuid: null == roundUuid ? _self.roundUuid : roundUuid // ignore: cast_nullable_to_non_nullable
as String,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,roundType: null == roundType ? _self.roundType : roundType // ignore: cast_nullable_to_non_nullable
as MockExamRoundType,submitReason: null == submitReason ? _self.submitReason : submitReason // ignore: cast_nullable_to_non_nullable
as MockExamSubmitReason,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as String,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String,elapsedSeconds: null == elapsedSeconds ? _self.elapsedSeconds : elapsedSeconds // ignore: cast_nullable_to_non_nullable
as int,totalScore: null == totalScore ? _self.totalScore : totalScore // ignore: cast_nullable_to_non_nullable
as int,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as int,passScore: null == passScore ? _self.passScore : passScore // ignore: cast_nullable_to_non_nullable
as int,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,isPassed: null == isPassed ? _self.isPassed : isPassed // ignore: cast_nullable_to_non_nullable
as bool,failReason: null == failReason ? _self.failReason : failReason // ignore: cast_nullable_to_non_nullable
as MockExamFailReason,passMarginText: null == passMarginText ? _self.passMarginText : passMarginText // ignore: cast_nullable_to_non_nullable
as String,ranking: freezed == ranking ? _self.ranking : ranking // ignore: cast_nullable_to_non_nullable
as MockExamRanking?,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<MockExamSubjectResult>,topics: null == topics ? _self._topics : topics // ignore: cast_nullable_to_non_nullable
as List<MockExamTopicResult>,questionMarks: null == questionMarks ? _self._questionMarks : questionMarks // ignore: cast_nullable_to_non_nullable
as List<MockExamQuestionMark>,reviews: null == reviews ? _self._reviews : reviews // ignore: cast_nullable_to_non_nullable
as List<MockExamQuestionReview>,nextStep: freezed == nextStep ? _self.nextStep : nextStep // ignore: cast_nullable_to_non_nullable
as MockExamNextStep?,lockedSections: null == lockedSections ? _self._lockedSections : lockedSections // ignore: cast_nullable_to_non_nullable
as List<String>,unappliedAnswerCount: null == unappliedAnswerCount ? _self.unappliedAnswerCount : unappliedAnswerCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of MockExamResultResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MockExamRankingCopyWith<$Res>? get ranking {
    if (_self.ranking == null) {
    return null;
  }

  return $MockExamRankingCopyWith<$Res>(_self.ranking!, (value) {
    return _then(_self.copyWith(ranking: value));
  });
}/// Create a copy of MockExamResultResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MockExamNextStepCopyWith<$Res>? get nextStep {
    if (_self.nextStep == null) {
    return null;
  }

  return $MockExamNextStepCopyWith<$Res>(_self.nextStep!, (value) {
    return _then(_self.copyWith(nextStep: value));
  });
}
}


/// @nodoc
mixin _$MockExamRanking {

// 내 순위 (1부터, 동점은 같은 순위)
 int get rankPosition;// 순위 계산에 든 응시자 수
 int get takerCount;// 상위 퍼센트 (1~100)
 int get topPercent;
/// Create a copy of MockExamRanking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamRankingCopyWith<MockExamRanking> get copyWith => _$MockExamRankingCopyWithImpl<MockExamRanking>(this as MockExamRanking, _$identity);

  /// Serializes this MockExamRanking to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamRanking&&(identical(other.rankPosition, rankPosition) || other.rankPosition == rankPosition)&&(identical(other.takerCount, takerCount) || other.takerCount == takerCount)&&(identical(other.topPercent, topPercent) || other.topPercent == topPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rankPosition,takerCount,topPercent);

@override
String toString() {
  return 'MockExamRanking(rankPosition: $rankPosition, takerCount: $takerCount, topPercent: $topPercent)';
}


}

/// @nodoc
abstract mixin class $MockExamRankingCopyWith<$Res>  {
  factory $MockExamRankingCopyWith(MockExamRanking value, $Res Function(MockExamRanking) _then) = _$MockExamRankingCopyWithImpl;
@useResult
$Res call({
 int rankPosition, int takerCount, int topPercent
});




}
/// @nodoc
class _$MockExamRankingCopyWithImpl<$Res>
    implements $MockExamRankingCopyWith<$Res> {
  _$MockExamRankingCopyWithImpl(this._self, this._then);

  final MockExamRanking _self;
  final $Res Function(MockExamRanking) _then;

/// Create a copy of MockExamRanking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rankPosition = null,Object? takerCount = null,Object? topPercent = null,}) {
  return _then(_self.copyWith(
rankPosition: null == rankPosition ? _self.rankPosition : rankPosition // ignore: cast_nullable_to_non_nullable
as int,takerCount: null == takerCount ? _self.takerCount : takerCount // ignore: cast_nullable_to_non_nullable
as int,topPercent: null == topPercent ? _self.topPercent : topPercent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamRanking].
extension MockExamRankingPatterns on MockExamRanking {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamRanking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamRanking() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamRanking value)  $default,){
final _that = this;
switch (_that) {
case _MockExamRanking():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamRanking value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamRanking() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int rankPosition,  int takerCount,  int topPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamRanking() when $default != null:
return $default(_that.rankPosition,_that.takerCount,_that.topPercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int rankPosition,  int takerCount,  int topPercent)  $default,) {final _that = this;
switch (_that) {
case _MockExamRanking():
return $default(_that.rankPosition,_that.takerCount,_that.topPercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int rankPosition,  int takerCount,  int topPercent)?  $default,) {final _that = this;
switch (_that) {
case _MockExamRanking() when $default != null:
return $default(_that.rankPosition,_that.takerCount,_that.topPercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamRanking implements MockExamRanking {
  const _MockExamRanking({required this.rankPosition, required this.takerCount, required this.topPercent});
  factory _MockExamRanking.fromJson(Map<String, dynamic> json) => _$MockExamRankingFromJson(json);

// 내 순위 (1부터, 동점은 같은 순위)
@override final  int rankPosition;
// 순위 계산에 든 응시자 수
@override final  int takerCount;
// 상위 퍼센트 (1~100)
@override final  int topPercent;

/// Create a copy of MockExamRanking
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamRankingCopyWith<_MockExamRanking> get copyWith => __$MockExamRankingCopyWithImpl<_MockExamRanking>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamRankingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamRanking&&(identical(other.rankPosition, rankPosition) || other.rankPosition == rankPosition)&&(identical(other.takerCount, takerCount) || other.takerCount == takerCount)&&(identical(other.topPercent, topPercent) || other.topPercent == topPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rankPosition,takerCount,topPercent);

@override
String toString() {
  return 'MockExamRanking(rankPosition: $rankPosition, takerCount: $takerCount, topPercent: $topPercent)';
}


}

/// @nodoc
abstract mixin class _$MockExamRankingCopyWith<$Res> implements $MockExamRankingCopyWith<$Res> {
  factory _$MockExamRankingCopyWith(_MockExamRanking value, $Res Function(_MockExamRanking) _then) = __$MockExamRankingCopyWithImpl;
@override @useResult
$Res call({
 int rankPosition, int takerCount, int topPercent
});




}
/// @nodoc
class __$MockExamRankingCopyWithImpl<$Res>
    implements _$MockExamRankingCopyWith<$Res> {
  __$MockExamRankingCopyWithImpl(this._self, this._then);

  final _MockExamRanking _self;
  final $Res Function(_MockExamRanking) _then;

/// Create a copy of MockExamRanking
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rankPosition = null,Object? takerCount = null,Object? topPercent = null,}) {
  return _then(_MockExamRanking(
rankPosition: null == rankPosition ? _self.rankPosition : rankPosition // ignore: cast_nullable_to_non_nullable
as int,takerCount: null == takerCount ? _self.takerCount : takerCount // ignore: cast_nullable_to_non_nullable
as int,topPercent: null == topPercent ? _self.topPercent : topPercent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MockExamSubjectResult {

@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject get subject; String get name; int get correctCount; int get questionCount; int get score; int get maxScore; int get failBelowScore; bool get isFailed;// 과락 여유 (예: 과락까지 여유 2문제, 옛 서버면 빈 값, #1111)
 String get failMarginText;
/// Create a copy of MockExamSubjectResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamSubjectResultCopyWith<MockExamSubjectResult> get copyWith => _$MockExamSubjectResultCopyWithImpl<MockExamSubjectResult>(this as MockExamSubjectResult, _$identity);

  /// Serializes this MockExamSubjectResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamSubjectResult&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.name, name) || other.name == name)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.score, score) || other.score == score)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.failBelowScore, failBelowScore) || other.failBelowScore == failBelowScore)&&(identical(other.isFailed, isFailed) || other.isFailed == isFailed)&&(identical(other.failMarginText, failMarginText) || other.failMarginText == failMarginText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subject,name,correctCount,questionCount,score,maxScore,failBelowScore,isFailed,failMarginText);

@override
String toString() {
  return 'MockExamSubjectResult(subject: $subject, name: $name, correctCount: $correctCount, questionCount: $questionCount, score: $score, maxScore: $maxScore, failBelowScore: $failBelowScore, isFailed: $isFailed, failMarginText: $failMarginText)';
}


}

/// @nodoc
abstract mixin class $MockExamSubjectResultCopyWith<$Res>  {
  factory $MockExamSubjectResultCopyWith(MockExamSubjectResult value, $Res Function(MockExamSubjectResult) _then) = _$MockExamSubjectResultCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, String name, int correctCount, int questionCount, int score, int maxScore, int failBelowScore, bool isFailed, String failMarginText
});




}
/// @nodoc
class _$MockExamSubjectResultCopyWithImpl<$Res>
    implements $MockExamSubjectResultCopyWith<$Res> {
  _$MockExamSubjectResultCopyWithImpl(this._self, this._then);

  final MockExamSubjectResult _self;
  final $Res Function(MockExamSubjectResult) _then;

/// Create a copy of MockExamSubjectResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subject = null,Object? name = null,Object? correctCount = null,Object? questionCount = null,Object? score = null,Object? maxScore = null,Object? failBelowScore = null,Object? isFailed = null,Object? failMarginText = null,}) {
  return _then(_self.copyWith(
subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as int,failBelowScore: null == failBelowScore ? _self.failBelowScore : failBelowScore // ignore: cast_nullable_to_non_nullable
as int,isFailed: null == isFailed ? _self.isFailed : isFailed // ignore: cast_nullable_to_non_nullable
as bool,failMarginText: null == failMarginText ? _self.failMarginText : failMarginText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamSubjectResult].
extension MockExamSubjectResultPatterns on MockExamSubjectResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamSubjectResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamSubjectResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamSubjectResult value)  $default,){
final _that = this;
switch (_that) {
case _MockExamSubjectResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamSubjectResult value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamSubjectResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String name,  int correctCount,  int questionCount,  int score,  int maxScore,  int failBelowScore,  bool isFailed,  String failMarginText)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamSubjectResult() when $default != null:
return $default(_that.subject,_that.name,_that.correctCount,_that.questionCount,_that.score,_that.maxScore,_that.failBelowScore,_that.isFailed,_that.failMarginText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String name,  int correctCount,  int questionCount,  int score,  int maxScore,  int failBelowScore,  bool isFailed,  String failMarginText)  $default,) {final _that = this;
switch (_that) {
case _MockExamSubjectResult():
return $default(_that.subject,_that.name,_that.correctCount,_that.questionCount,_that.score,_that.maxScore,_that.failBelowScore,_that.isFailed,_that.failMarginText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String name,  int correctCount,  int questionCount,  int score,  int maxScore,  int failBelowScore,  bool isFailed,  String failMarginText)?  $default,) {final _that = this;
switch (_that) {
case _MockExamSubjectResult() when $default != null:
return $default(_that.subject,_that.name,_that.correctCount,_that.questionCount,_that.score,_that.maxScore,_that.failBelowScore,_that.isFailed,_that.failMarginText);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamSubjectResult implements MockExamSubjectResult {
  const _MockExamSubjectResult({@JsonKey(unknownEnumValue: MockExamSubject.unknown) required this.subject, required this.name, required this.correctCount, required this.questionCount, required this.score, required this.maxScore, required this.failBelowScore, required this.isFailed, this.failMarginText = ''});
  factory _MockExamSubjectResult.fromJson(Map<String, dynamic> json) => _$MockExamSubjectResultFromJson(json);

@override@JsonKey(unknownEnumValue: MockExamSubject.unknown) final  MockExamSubject subject;
@override final  String name;
@override final  int correctCount;
@override final  int questionCount;
@override final  int score;
@override final  int maxScore;
@override final  int failBelowScore;
@override final  bool isFailed;
// 과락 여유 (예: 과락까지 여유 2문제, 옛 서버면 빈 값, #1111)
@override@JsonKey() final  String failMarginText;

/// Create a copy of MockExamSubjectResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamSubjectResultCopyWith<_MockExamSubjectResult> get copyWith => __$MockExamSubjectResultCopyWithImpl<_MockExamSubjectResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamSubjectResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamSubjectResult&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.name, name) || other.name == name)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.score, score) || other.score == score)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.failBelowScore, failBelowScore) || other.failBelowScore == failBelowScore)&&(identical(other.isFailed, isFailed) || other.isFailed == isFailed)&&(identical(other.failMarginText, failMarginText) || other.failMarginText == failMarginText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subject,name,correctCount,questionCount,score,maxScore,failBelowScore,isFailed,failMarginText);

@override
String toString() {
  return 'MockExamSubjectResult(subject: $subject, name: $name, correctCount: $correctCount, questionCount: $questionCount, score: $score, maxScore: $maxScore, failBelowScore: $failBelowScore, isFailed: $isFailed, failMarginText: $failMarginText)';
}


}

/// @nodoc
abstract mixin class _$MockExamSubjectResultCopyWith<$Res> implements $MockExamSubjectResultCopyWith<$Res> {
  factory _$MockExamSubjectResultCopyWith(_MockExamSubjectResult value, $Res Function(_MockExamSubjectResult) _then) = __$MockExamSubjectResultCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, String name, int correctCount, int questionCount, int score, int maxScore, int failBelowScore, bool isFailed, String failMarginText
});




}
/// @nodoc
class __$MockExamSubjectResultCopyWithImpl<$Res>
    implements _$MockExamSubjectResultCopyWith<$Res> {
  __$MockExamSubjectResultCopyWithImpl(this._self, this._then);

  final _MockExamSubjectResult _self;
  final $Res Function(_MockExamSubjectResult) _then;

/// Create a copy of MockExamSubjectResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subject = null,Object? name = null,Object? correctCount = null,Object? questionCount = null,Object? score = null,Object? maxScore = null,Object? failBelowScore = null,Object? isFailed = null,Object? failMarginText = null,}) {
  return _then(_MockExamSubjectResult(
subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as int,failBelowScore: null == failBelowScore ? _self.failBelowScore : failBelowScore // ignore: cast_nullable_to_non_nullable
as int,isFailed: null == isFailed ? _self.isFailed : isFailed // ignore: cast_nullable_to_non_nullable
as bool,failMarginText: null == failMarginText ? _self.failMarginText : failMarginText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MockExamTopicResult {

 String get topicUuid; String? get topicName;@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject get subject; int get correctCount; int get questionCount;
/// Create a copy of MockExamTopicResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamTopicResultCopyWith<MockExamTopicResult> get copyWith => _$MockExamTopicResultCopyWithImpl<MockExamTopicResult>(this as MockExamTopicResult, _$identity);

  /// Serializes this MockExamTopicResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamTopicResult&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,topicName,subject,correctCount,questionCount);

@override
String toString() {
  return 'MockExamTopicResult(topicUuid: $topicUuid, topicName: $topicName, subject: $subject, correctCount: $correctCount, questionCount: $questionCount)';
}


}

/// @nodoc
abstract mixin class $MockExamTopicResultCopyWith<$Res>  {
  factory $MockExamTopicResultCopyWith(MockExamTopicResult value, $Res Function(MockExamTopicResult) _then) = _$MockExamTopicResultCopyWithImpl;
@useResult
$Res call({
 String topicUuid, String? topicName,@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, int correctCount, int questionCount
});




}
/// @nodoc
class _$MockExamTopicResultCopyWithImpl<$Res>
    implements $MockExamTopicResultCopyWith<$Res> {
  _$MockExamTopicResultCopyWithImpl(this._self, this._then);

  final MockExamTopicResult _self;
  final $Res Function(MockExamTopicResult) _then;

/// Create a copy of MockExamTopicResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topicUuid = null,Object? topicName = freezed,Object? subject = null,Object? correctCount = null,Object? questionCount = null,}) {
  return _then(_self.copyWith(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamTopicResult].
extension MockExamTopicResultPatterns on MockExamTopicResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamTopicResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamTopicResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamTopicResult value)  $default,){
final _that = this;
switch (_that) {
case _MockExamTopicResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamTopicResult value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamTopicResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String topicUuid,  String? topicName, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  int correctCount,  int questionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamTopicResult() when $default != null:
return $default(_that.topicUuid,_that.topicName,_that.subject,_that.correctCount,_that.questionCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String topicUuid,  String? topicName, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  int correctCount,  int questionCount)  $default,) {final _that = this;
switch (_that) {
case _MockExamTopicResult():
return $default(_that.topicUuid,_that.topicName,_that.subject,_that.correctCount,_that.questionCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String topicUuid,  String? topicName, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  int correctCount,  int questionCount)?  $default,) {final _that = this;
switch (_that) {
case _MockExamTopicResult() when $default != null:
return $default(_that.topicUuid,_that.topicName,_that.subject,_that.correctCount,_that.questionCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamTopicResult implements MockExamTopicResult {
  const _MockExamTopicResult({required this.topicUuid, this.topicName, @JsonKey(unknownEnumValue: MockExamSubject.unknown) required this.subject, required this.correctCount, required this.questionCount});
  factory _MockExamTopicResult.fromJson(Map<String, dynamic> json) => _$MockExamTopicResultFromJson(json);

@override final  String topicUuid;
@override final  String? topicName;
@override@JsonKey(unknownEnumValue: MockExamSubject.unknown) final  MockExamSubject subject;
@override final  int correctCount;
@override final  int questionCount;

/// Create a copy of MockExamTopicResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamTopicResultCopyWith<_MockExamTopicResult> get copyWith => __$MockExamTopicResultCopyWithImpl<_MockExamTopicResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamTopicResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamTopicResult&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,topicUuid,topicName,subject,correctCount,questionCount);

@override
String toString() {
  return 'MockExamTopicResult(topicUuid: $topicUuid, topicName: $topicName, subject: $subject, correctCount: $correctCount, questionCount: $questionCount)';
}


}

/// @nodoc
abstract mixin class _$MockExamTopicResultCopyWith<$Res> implements $MockExamTopicResultCopyWith<$Res> {
  factory _$MockExamTopicResultCopyWith(_MockExamTopicResult value, $Res Function(_MockExamTopicResult) _then) = __$MockExamTopicResultCopyWithImpl;
@override @useResult
$Res call({
 String topicUuid, String? topicName,@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, int correctCount, int questionCount
});




}
/// @nodoc
class __$MockExamTopicResultCopyWithImpl<$Res>
    implements _$MockExamTopicResultCopyWith<$Res> {
  __$MockExamTopicResultCopyWithImpl(this._self, this._then);

  final _MockExamTopicResult _self;
  final $Res Function(_MockExamTopicResult) _then;

/// Create a copy of MockExamTopicResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topicUuid = null,Object? topicName = freezed,Object? subject = null,Object? correctCount = null,Object? questionCount = null,}) {
  return _then(_MockExamTopicResult(
topicUuid: null == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MockExamQuestionMark {

 int get questionNumber;@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject get subject; bool get isAnswered; bool get isCorrect; bool get isFlagged;
/// Create a copy of MockExamQuestionMark
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamQuestionMarkCopyWith<MockExamQuestionMark> get copyWith => _$MockExamQuestionMarkCopyWithImpl<MockExamQuestionMark>(this as MockExamQuestionMark, _$identity);

  /// Serializes this MockExamQuestionMark to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamQuestionMark&&(identical(other.questionNumber, questionNumber) || other.questionNumber == questionNumber)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.isAnswered, isAnswered) || other.isAnswered == isAnswered)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.isFlagged, isFlagged) || other.isFlagged == isFlagged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionNumber,subject,isAnswered,isCorrect,isFlagged);

@override
String toString() {
  return 'MockExamQuestionMark(questionNumber: $questionNumber, subject: $subject, isAnswered: $isAnswered, isCorrect: $isCorrect, isFlagged: $isFlagged)';
}


}

/// @nodoc
abstract mixin class $MockExamQuestionMarkCopyWith<$Res>  {
  factory $MockExamQuestionMarkCopyWith(MockExamQuestionMark value, $Res Function(MockExamQuestionMark) _then) = _$MockExamQuestionMarkCopyWithImpl;
@useResult
$Res call({
 int questionNumber,@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, bool isAnswered, bool isCorrect, bool isFlagged
});




}
/// @nodoc
class _$MockExamQuestionMarkCopyWithImpl<$Res>
    implements $MockExamQuestionMarkCopyWith<$Res> {
  _$MockExamQuestionMarkCopyWithImpl(this._self, this._then);

  final MockExamQuestionMark _self;
  final $Res Function(MockExamQuestionMark) _then;

/// Create a copy of MockExamQuestionMark
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionNumber = null,Object? subject = null,Object? isAnswered = null,Object? isCorrect = null,Object? isFlagged = null,}) {
  return _then(_self.copyWith(
questionNumber: null == questionNumber ? _self.questionNumber : questionNumber // ignore: cast_nullable_to_non_nullable
as int,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,isAnswered: null == isAnswered ? _self.isAnswered : isAnswered // ignore: cast_nullable_to_non_nullable
as bool,isCorrect: null == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool,isFlagged: null == isFlagged ? _self.isFlagged : isFlagged // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamQuestionMark].
extension MockExamQuestionMarkPatterns on MockExamQuestionMark {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamQuestionMark value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamQuestionMark() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamQuestionMark value)  $default,){
final _that = this;
switch (_that) {
case _MockExamQuestionMark():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamQuestionMark value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamQuestionMark() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int questionNumber, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  bool isAnswered,  bool isCorrect,  bool isFlagged)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamQuestionMark() when $default != null:
return $default(_that.questionNumber,_that.subject,_that.isAnswered,_that.isCorrect,_that.isFlagged);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int questionNumber, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  bool isAnswered,  bool isCorrect,  bool isFlagged)  $default,) {final _that = this;
switch (_that) {
case _MockExamQuestionMark():
return $default(_that.questionNumber,_that.subject,_that.isAnswered,_that.isCorrect,_that.isFlagged);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int questionNumber, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  bool isAnswered,  bool isCorrect,  bool isFlagged)?  $default,) {final _that = this;
switch (_that) {
case _MockExamQuestionMark() when $default != null:
return $default(_that.questionNumber,_that.subject,_that.isAnswered,_that.isCorrect,_that.isFlagged);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamQuestionMark implements MockExamQuestionMark {
  const _MockExamQuestionMark({required this.questionNumber, @JsonKey(unknownEnumValue: MockExamSubject.unknown) required this.subject, required this.isAnswered, required this.isCorrect, required this.isFlagged});
  factory _MockExamQuestionMark.fromJson(Map<String, dynamic> json) => _$MockExamQuestionMarkFromJson(json);

@override final  int questionNumber;
@override@JsonKey(unknownEnumValue: MockExamSubject.unknown) final  MockExamSubject subject;
@override final  bool isAnswered;
@override final  bool isCorrect;
@override final  bool isFlagged;

/// Create a copy of MockExamQuestionMark
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamQuestionMarkCopyWith<_MockExamQuestionMark> get copyWith => __$MockExamQuestionMarkCopyWithImpl<_MockExamQuestionMark>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamQuestionMarkToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamQuestionMark&&(identical(other.questionNumber, questionNumber) || other.questionNumber == questionNumber)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.isAnswered, isAnswered) || other.isAnswered == isAnswered)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.isFlagged, isFlagged) || other.isFlagged == isFlagged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionNumber,subject,isAnswered,isCorrect,isFlagged);

@override
String toString() {
  return 'MockExamQuestionMark(questionNumber: $questionNumber, subject: $subject, isAnswered: $isAnswered, isCorrect: $isCorrect, isFlagged: $isFlagged)';
}


}

/// @nodoc
abstract mixin class _$MockExamQuestionMarkCopyWith<$Res> implements $MockExamQuestionMarkCopyWith<$Res> {
  factory _$MockExamQuestionMarkCopyWith(_MockExamQuestionMark value, $Res Function(_MockExamQuestionMark) _then) = __$MockExamQuestionMarkCopyWithImpl;
@override @useResult
$Res call({
 int questionNumber,@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, bool isAnswered, bool isCorrect, bool isFlagged
});




}
/// @nodoc
class __$MockExamQuestionMarkCopyWithImpl<$Res>
    implements _$MockExamQuestionMarkCopyWith<$Res> {
  __$MockExamQuestionMarkCopyWithImpl(this._self, this._then);

  final _MockExamQuestionMark _self;
  final $Res Function(_MockExamQuestionMark) _then;

/// Create a copy of MockExamQuestionMark
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionNumber = null,Object? subject = null,Object? isAnswered = null,Object? isCorrect = null,Object? isFlagged = null,}) {
  return _then(_MockExamQuestionMark(
questionNumber: null == questionNumber ? _self.questionNumber : questionNumber // ignore: cast_nullable_to_non_nullable
as int,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,isAnswered: null == isAnswered ? _self.isAnswered : isAnswered // ignore: cast_nullable_to_non_nullable
as bool,isCorrect: null == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool,isFlagged: null == isFlagged ? _self.isFlagged : isFlagged // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MockExamQuestionReview {

 int get questionNumber;@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject get subject; String get questionUuid; String? get topicName;// 토픽 UUID (개념 학습·토픽 풀기 링크, 구버전 서버면 null, #1184)
 String? get topicUuid; String get stem;// 지문 아래 그림 SVG (ERD 등, 없으면 null, #1132)
 String? get figureSvg; String? get schemaDisplay; List<QuestionSchemaTable> get schemaTables; List<MockExamChoice> get choices; String? get selectedChoiceKey; String get correctChoiceKey; bool get isCorrect; String? get explanationSummary;
/// Create a copy of MockExamQuestionReview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamQuestionReviewCopyWith<MockExamQuestionReview> get copyWith => _$MockExamQuestionReviewCopyWithImpl<MockExamQuestionReview>(this as MockExamQuestionReview, _$identity);

  /// Serializes this MockExamQuestionReview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamQuestionReview&&(identical(other.questionNumber, questionNumber) || other.questionNumber == questionNumber)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.stem, stem) || other.stem == stem)&&(identical(other.figureSvg, figureSvg) || other.figureSvg == figureSvg)&&(identical(other.schemaDisplay, schemaDisplay) || other.schemaDisplay == schemaDisplay)&&const DeepCollectionEquality().equals(other.schemaTables, schemaTables)&&const DeepCollectionEquality().equals(other.choices, choices)&&(identical(other.selectedChoiceKey, selectedChoiceKey) || other.selectedChoiceKey == selectedChoiceKey)&&(identical(other.correctChoiceKey, correctChoiceKey) || other.correctChoiceKey == correctChoiceKey)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.explanationSummary, explanationSummary) || other.explanationSummary == explanationSummary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionNumber,subject,questionUuid,topicName,topicUuid,stem,figureSvg,schemaDisplay,const DeepCollectionEquality().hash(schemaTables),const DeepCollectionEquality().hash(choices),selectedChoiceKey,correctChoiceKey,isCorrect,explanationSummary);

@override
String toString() {
  return 'MockExamQuestionReview(questionNumber: $questionNumber, subject: $subject, questionUuid: $questionUuid, topicName: $topicName, topicUuid: $topicUuid, stem: $stem, figureSvg: $figureSvg, schemaDisplay: $schemaDisplay, schemaTables: $schemaTables, choices: $choices, selectedChoiceKey: $selectedChoiceKey, correctChoiceKey: $correctChoiceKey, isCorrect: $isCorrect, explanationSummary: $explanationSummary)';
}


}

/// @nodoc
abstract mixin class $MockExamQuestionReviewCopyWith<$Res>  {
  factory $MockExamQuestionReviewCopyWith(MockExamQuestionReview value, $Res Function(MockExamQuestionReview) _then) = _$MockExamQuestionReviewCopyWithImpl;
@useResult
$Res call({
 int questionNumber,@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, String questionUuid, String? topicName, String? topicUuid, String stem, String? figureSvg, String? schemaDisplay, List<QuestionSchemaTable> schemaTables, List<MockExamChoice> choices, String? selectedChoiceKey, String correctChoiceKey, bool isCorrect, String? explanationSummary
});




}
/// @nodoc
class _$MockExamQuestionReviewCopyWithImpl<$Res>
    implements $MockExamQuestionReviewCopyWith<$Res> {
  _$MockExamQuestionReviewCopyWithImpl(this._self, this._then);

  final MockExamQuestionReview _self;
  final $Res Function(MockExamQuestionReview) _then;

/// Create a copy of MockExamQuestionReview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionNumber = null,Object? subject = null,Object? questionUuid = null,Object? topicName = freezed,Object? topicUuid = freezed,Object? stem = null,Object? figureSvg = freezed,Object? schemaDisplay = freezed,Object? schemaTables = null,Object? choices = null,Object? selectedChoiceKey = freezed,Object? correctChoiceKey = null,Object? isCorrect = null,Object? explanationSummary = freezed,}) {
  return _then(_self.copyWith(
questionNumber: null == questionNumber ? _self.questionNumber : questionNumber // ignore: cast_nullable_to_non_nullable
as int,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,topicUuid: freezed == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String?,stem: null == stem ? _self.stem : stem // ignore: cast_nullable_to_non_nullable
as String,figureSvg: freezed == figureSvg ? _self.figureSvg : figureSvg // ignore: cast_nullable_to_non_nullable
as String?,schemaDisplay: freezed == schemaDisplay ? _self.schemaDisplay : schemaDisplay // ignore: cast_nullable_to_non_nullable
as String?,schemaTables: null == schemaTables ? _self.schemaTables : schemaTables // ignore: cast_nullable_to_non_nullable
as List<QuestionSchemaTable>,choices: null == choices ? _self.choices : choices // ignore: cast_nullable_to_non_nullable
as List<MockExamChoice>,selectedChoiceKey: freezed == selectedChoiceKey ? _self.selectedChoiceKey : selectedChoiceKey // ignore: cast_nullable_to_non_nullable
as String?,correctChoiceKey: null == correctChoiceKey ? _self.correctChoiceKey : correctChoiceKey // ignore: cast_nullable_to_non_nullable
as String,isCorrect: null == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool,explanationSummary: freezed == explanationSummary ? _self.explanationSummary : explanationSummary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamQuestionReview].
extension MockExamQuestionReviewPatterns on MockExamQuestionReview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamQuestionReview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamQuestionReview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamQuestionReview value)  $default,){
final _that = this;
switch (_that) {
case _MockExamQuestionReview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamQuestionReview value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamQuestionReview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int questionNumber, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String questionUuid,  String? topicName,  String? topicUuid,  String stem,  String? figureSvg,  String? schemaDisplay,  List<QuestionSchemaTable> schemaTables,  List<MockExamChoice> choices,  String? selectedChoiceKey,  String correctChoiceKey,  bool isCorrect,  String? explanationSummary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamQuestionReview() when $default != null:
return $default(_that.questionNumber,_that.subject,_that.questionUuid,_that.topicName,_that.topicUuid,_that.stem,_that.figureSvg,_that.schemaDisplay,_that.schemaTables,_that.choices,_that.selectedChoiceKey,_that.correctChoiceKey,_that.isCorrect,_that.explanationSummary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int questionNumber, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String questionUuid,  String? topicName,  String? topicUuid,  String stem,  String? figureSvg,  String? schemaDisplay,  List<QuestionSchemaTable> schemaTables,  List<MockExamChoice> choices,  String? selectedChoiceKey,  String correctChoiceKey,  bool isCorrect,  String? explanationSummary)  $default,) {final _that = this;
switch (_that) {
case _MockExamQuestionReview():
return $default(_that.questionNumber,_that.subject,_that.questionUuid,_that.topicName,_that.topicUuid,_that.stem,_that.figureSvg,_that.schemaDisplay,_that.schemaTables,_that.choices,_that.selectedChoiceKey,_that.correctChoiceKey,_that.isCorrect,_that.explanationSummary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int questionNumber, @JsonKey(unknownEnumValue: MockExamSubject.unknown)  MockExamSubject subject,  String questionUuid,  String? topicName,  String? topicUuid,  String stem,  String? figureSvg,  String? schemaDisplay,  List<QuestionSchemaTable> schemaTables,  List<MockExamChoice> choices,  String? selectedChoiceKey,  String correctChoiceKey,  bool isCorrect,  String? explanationSummary)?  $default,) {final _that = this;
switch (_that) {
case _MockExamQuestionReview() when $default != null:
return $default(_that.questionNumber,_that.subject,_that.questionUuid,_that.topicName,_that.topicUuid,_that.stem,_that.figureSvg,_that.schemaDisplay,_that.schemaTables,_that.choices,_that.selectedChoiceKey,_that.correctChoiceKey,_that.isCorrect,_that.explanationSummary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamQuestionReview implements MockExamQuestionReview {
  const _MockExamQuestionReview({required this.questionNumber, @JsonKey(unknownEnumValue: MockExamSubject.unknown) required this.subject, required this.questionUuid, this.topicName, this.topicUuid, required this.stem, this.figureSvg, this.schemaDisplay, final  List<QuestionSchemaTable> schemaTables = const [], final  List<MockExamChoice> choices = const [], this.selectedChoiceKey, required this.correctChoiceKey, required this.isCorrect, this.explanationSummary}): _schemaTables = schemaTables,_choices = choices;
  factory _MockExamQuestionReview.fromJson(Map<String, dynamic> json) => _$MockExamQuestionReviewFromJson(json);

@override final  int questionNumber;
@override@JsonKey(unknownEnumValue: MockExamSubject.unknown) final  MockExamSubject subject;
@override final  String questionUuid;
@override final  String? topicName;
// 토픽 UUID (개념 학습·토픽 풀기 링크, 구버전 서버면 null, #1184)
@override final  String? topicUuid;
@override final  String stem;
// 지문 아래 그림 SVG (ERD 등, 없으면 null, #1132)
@override final  String? figureSvg;
@override final  String? schemaDisplay;
 final  List<QuestionSchemaTable> _schemaTables;
@override@JsonKey() List<QuestionSchemaTable> get schemaTables {
  if (_schemaTables is EqualUnmodifiableListView) return _schemaTables;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_schemaTables);
}

 final  List<MockExamChoice> _choices;
@override@JsonKey() List<MockExamChoice> get choices {
  if (_choices is EqualUnmodifiableListView) return _choices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choices);
}

@override final  String? selectedChoiceKey;
@override final  String correctChoiceKey;
@override final  bool isCorrect;
@override final  String? explanationSummary;

/// Create a copy of MockExamQuestionReview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamQuestionReviewCopyWith<_MockExamQuestionReview> get copyWith => __$MockExamQuestionReviewCopyWithImpl<_MockExamQuestionReview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamQuestionReviewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamQuestionReview&&(identical(other.questionNumber, questionNumber) || other.questionNumber == questionNumber)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.questionUuid, questionUuid) || other.questionUuid == questionUuid)&&(identical(other.topicName, topicName) || other.topicName == topicName)&&(identical(other.topicUuid, topicUuid) || other.topicUuid == topicUuid)&&(identical(other.stem, stem) || other.stem == stem)&&(identical(other.figureSvg, figureSvg) || other.figureSvg == figureSvg)&&(identical(other.schemaDisplay, schemaDisplay) || other.schemaDisplay == schemaDisplay)&&const DeepCollectionEquality().equals(other._schemaTables, _schemaTables)&&const DeepCollectionEquality().equals(other._choices, _choices)&&(identical(other.selectedChoiceKey, selectedChoiceKey) || other.selectedChoiceKey == selectedChoiceKey)&&(identical(other.correctChoiceKey, correctChoiceKey) || other.correctChoiceKey == correctChoiceKey)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&(identical(other.explanationSummary, explanationSummary) || other.explanationSummary == explanationSummary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,questionNumber,subject,questionUuid,topicName,topicUuid,stem,figureSvg,schemaDisplay,const DeepCollectionEquality().hash(_schemaTables),const DeepCollectionEquality().hash(_choices),selectedChoiceKey,correctChoiceKey,isCorrect,explanationSummary);

@override
String toString() {
  return 'MockExamQuestionReview(questionNumber: $questionNumber, subject: $subject, questionUuid: $questionUuid, topicName: $topicName, topicUuid: $topicUuid, stem: $stem, figureSvg: $figureSvg, schemaDisplay: $schemaDisplay, schemaTables: $schemaTables, choices: $choices, selectedChoiceKey: $selectedChoiceKey, correctChoiceKey: $correctChoiceKey, isCorrect: $isCorrect, explanationSummary: $explanationSummary)';
}


}

/// @nodoc
abstract mixin class _$MockExamQuestionReviewCopyWith<$Res> implements $MockExamQuestionReviewCopyWith<$Res> {
  factory _$MockExamQuestionReviewCopyWith(_MockExamQuestionReview value, $Res Function(_MockExamQuestionReview) _then) = __$MockExamQuestionReviewCopyWithImpl;
@override @useResult
$Res call({
 int questionNumber,@JsonKey(unknownEnumValue: MockExamSubject.unknown) MockExamSubject subject, String questionUuid, String? topicName, String? topicUuid, String stem, String? figureSvg, String? schemaDisplay, List<QuestionSchemaTable> schemaTables, List<MockExamChoice> choices, String? selectedChoiceKey, String correctChoiceKey, bool isCorrect, String? explanationSummary
});




}
/// @nodoc
class __$MockExamQuestionReviewCopyWithImpl<$Res>
    implements _$MockExamQuestionReviewCopyWith<$Res> {
  __$MockExamQuestionReviewCopyWithImpl(this._self, this._then);

  final _MockExamQuestionReview _self;
  final $Res Function(_MockExamQuestionReview) _then;

/// Create a copy of MockExamQuestionReview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionNumber = null,Object? subject = null,Object? questionUuid = null,Object? topicName = freezed,Object? topicUuid = freezed,Object? stem = null,Object? figureSvg = freezed,Object? schemaDisplay = freezed,Object? schemaTables = null,Object? choices = null,Object? selectedChoiceKey = freezed,Object? correctChoiceKey = null,Object? isCorrect = null,Object? explanationSummary = freezed,}) {
  return _then(_MockExamQuestionReview(
questionNumber: null == questionNumber ? _self.questionNumber : questionNumber // ignore: cast_nullable_to_non_nullable
as int,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as MockExamSubject,questionUuid: null == questionUuid ? _self.questionUuid : questionUuid // ignore: cast_nullable_to_non_nullable
as String,topicName: freezed == topicName ? _self.topicName : topicName // ignore: cast_nullable_to_non_nullable
as String?,topicUuid: freezed == topicUuid ? _self.topicUuid : topicUuid // ignore: cast_nullable_to_non_nullable
as String?,stem: null == stem ? _self.stem : stem // ignore: cast_nullable_to_non_nullable
as String,figureSvg: freezed == figureSvg ? _self.figureSvg : figureSvg // ignore: cast_nullable_to_non_nullable
as String?,schemaDisplay: freezed == schemaDisplay ? _self.schemaDisplay : schemaDisplay // ignore: cast_nullable_to_non_nullable
as String?,schemaTables: null == schemaTables ? _self._schemaTables : schemaTables // ignore: cast_nullable_to_non_nullable
as List<QuestionSchemaTable>,choices: null == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as List<MockExamChoice>,selectedChoiceKey: freezed == selectedChoiceKey ? _self.selectedChoiceKey : selectedChoiceKey // ignore: cast_nullable_to_non_nullable
as String?,correctChoiceKey: null == correctChoiceKey ? _self.correctChoiceKey : correctChoiceKey // ignore: cast_nullable_to_non_nullable
as String,isCorrect: null == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool,explanationSummary: freezed == explanationSummary ? _self.explanationSummary : explanationSummary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MockExamNextStep {

 String get headline; String get message; List<AiAnalysisAction> get actions;
/// Create a copy of MockExamNextStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamNextStepCopyWith<MockExamNextStep> get copyWith => _$MockExamNextStepCopyWithImpl<MockExamNextStep>(this as MockExamNextStep, _$identity);

  /// Serializes this MockExamNextStep to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamNextStep&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.actions, actions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,headline,message,const DeepCollectionEquality().hash(actions));

@override
String toString() {
  return 'MockExamNextStep(headline: $headline, message: $message, actions: $actions)';
}


}

/// @nodoc
abstract mixin class $MockExamNextStepCopyWith<$Res>  {
  factory $MockExamNextStepCopyWith(MockExamNextStep value, $Res Function(MockExamNextStep) _then) = _$MockExamNextStepCopyWithImpl;
@useResult
$Res call({
 String headline, String message, List<AiAnalysisAction> actions
});




}
/// @nodoc
class _$MockExamNextStepCopyWithImpl<$Res>
    implements $MockExamNextStepCopyWith<$Res> {
  _$MockExamNextStepCopyWithImpl(this._self, this._then);

  final MockExamNextStep _self;
  final $Res Function(MockExamNextStep) _then;

/// Create a copy of MockExamNextStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? headline = null,Object? message = null,Object? actions = null,}) {
  return _then(_self.copyWith(
headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as List<AiAnalysisAction>,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamNextStep].
extension MockExamNextStepPatterns on MockExamNextStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamNextStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamNextStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamNextStep value)  $default,){
final _that = this;
switch (_that) {
case _MockExamNextStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamNextStep value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamNextStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String headline,  String message,  List<AiAnalysisAction> actions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamNextStep() when $default != null:
return $default(_that.headline,_that.message,_that.actions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String headline,  String message,  List<AiAnalysisAction> actions)  $default,) {final _that = this;
switch (_that) {
case _MockExamNextStep():
return $default(_that.headline,_that.message,_that.actions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String headline,  String message,  List<AiAnalysisAction> actions)?  $default,) {final _that = this;
switch (_that) {
case _MockExamNextStep() when $default != null:
return $default(_that.headline,_that.message,_that.actions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamNextStep implements MockExamNextStep {
  const _MockExamNextStep({required this.headline, required this.message, final  List<AiAnalysisAction> actions = const []}): _actions = actions;
  factory _MockExamNextStep.fromJson(Map<String, dynamic> json) => _$MockExamNextStepFromJson(json);

@override final  String headline;
@override final  String message;
 final  List<AiAnalysisAction> _actions;
@override@JsonKey() List<AiAnalysisAction> get actions {
  if (_actions is EqualUnmodifiableListView) return _actions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_actions);
}


/// Create a copy of MockExamNextStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamNextStepCopyWith<_MockExamNextStep> get copyWith => __$MockExamNextStepCopyWithImpl<_MockExamNextStep>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamNextStepToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamNextStep&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._actions, _actions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,headline,message,const DeepCollectionEquality().hash(_actions));

@override
String toString() {
  return 'MockExamNextStep(headline: $headline, message: $message, actions: $actions)';
}


}

/// @nodoc
abstract mixin class _$MockExamNextStepCopyWith<$Res> implements $MockExamNextStepCopyWith<$Res> {
  factory _$MockExamNextStepCopyWith(_MockExamNextStep value, $Res Function(_MockExamNextStep) _then) = __$MockExamNextStepCopyWithImpl;
@override @useResult
$Res call({
 String headline, String message, List<AiAnalysisAction> actions
});




}
/// @nodoc
class __$MockExamNextStepCopyWithImpl<$Res>
    implements _$MockExamNextStepCopyWith<$Res> {
  __$MockExamNextStepCopyWithImpl(this._self, this._then);

  final _MockExamNextStep _self;
  final $Res Function(_MockExamNextStep) _then;

/// Create a copy of MockExamNextStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? headline = null,Object? message = null,Object? actions = null,}) {
  return _then(_MockExamNextStep(
headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,actions: null == actions ? _self._actions : actions // ignore: cast_nullable_to_non_nullable
as List<AiAnalysisAction>,
  ));
}


}


/// @nodoc
mixin _$MockExamHistoryResponse {

 int get passScore; List<MockExamHistoryEntry> get attempts;
/// Create a copy of MockExamHistoryResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamHistoryResponseCopyWith<MockExamHistoryResponse> get copyWith => _$MockExamHistoryResponseCopyWithImpl<MockExamHistoryResponse>(this as MockExamHistoryResponse, _$identity);

  /// Serializes this MockExamHistoryResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamHistoryResponse&&(identical(other.passScore, passScore) || other.passScore == passScore)&&const DeepCollectionEquality().equals(other.attempts, attempts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,passScore,const DeepCollectionEquality().hash(attempts));

@override
String toString() {
  return 'MockExamHistoryResponse(passScore: $passScore, attempts: $attempts)';
}


}

/// @nodoc
abstract mixin class $MockExamHistoryResponseCopyWith<$Res>  {
  factory $MockExamHistoryResponseCopyWith(MockExamHistoryResponse value, $Res Function(MockExamHistoryResponse) _then) = _$MockExamHistoryResponseCopyWithImpl;
@useResult
$Res call({
 int passScore, List<MockExamHistoryEntry> attempts
});




}
/// @nodoc
class _$MockExamHistoryResponseCopyWithImpl<$Res>
    implements $MockExamHistoryResponseCopyWith<$Res> {
  _$MockExamHistoryResponseCopyWithImpl(this._self, this._then);

  final MockExamHistoryResponse _self;
  final $Res Function(MockExamHistoryResponse) _then;

/// Create a copy of MockExamHistoryResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? passScore = null,Object? attempts = null,}) {
  return _then(_self.copyWith(
passScore: null == passScore ? _self.passScore : passScore // ignore: cast_nullable_to_non_nullable
as int,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as List<MockExamHistoryEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamHistoryResponse].
extension MockExamHistoryResponsePatterns on MockExamHistoryResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamHistoryResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamHistoryResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamHistoryResponse value)  $default,){
final _that = this;
switch (_that) {
case _MockExamHistoryResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamHistoryResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamHistoryResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int passScore,  List<MockExamHistoryEntry> attempts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamHistoryResponse() when $default != null:
return $default(_that.passScore,_that.attempts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int passScore,  List<MockExamHistoryEntry> attempts)  $default,) {final _that = this;
switch (_that) {
case _MockExamHistoryResponse():
return $default(_that.passScore,_that.attempts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int passScore,  List<MockExamHistoryEntry> attempts)?  $default,) {final _that = this;
switch (_that) {
case _MockExamHistoryResponse() when $default != null:
return $default(_that.passScore,_that.attempts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamHistoryResponse implements MockExamHistoryResponse {
  const _MockExamHistoryResponse({required this.passScore, final  List<MockExamHistoryEntry> attempts = const []}): _attempts = attempts;
  factory _MockExamHistoryResponse.fromJson(Map<String, dynamic> json) => _$MockExamHistoryResponseFromJson(json);

@override final  int passScore;
 final  List<MockExamHistoryEntry> _attempts;
@override@JsonKey() List<MockExamHistoryEntry> get attempts {
  if (_attempts is EqualUnmodifiableListView) return _attempts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attempts);
}


/// Create a copy of MockExamHistoryResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamHistoryResponseCopyWith<_MockExamHistoryResponse> get copyWith => __$MockExamHistoryResponseCopyWithImpl<_MockExamHistoryResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamHistoryResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamHistoryResponse&&(identical(other.passScore, passScore) || other.passScore == passScore)&&const DeepCollectionEquality().equals(other._attempts, _attempts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,passScore,const DeepCollectionEquality().hash(_attempts));

@override
String toString() {
  return 'MockExamHistoryResponse(passScore: $passScore, attempts: $attempts)';
}


}

/// @nodoc
abstract mixin class _$MockExamHistoryResponseCopyWith<$Res> implements $MockExamHistoryResponseCopyWith<$Res> {
  factory _$MockExamHistoryResponseCopyWith(_MockExamHistoryResponse value, $Res Function(_MockExamHistoryResponse) _then) = __$MockExamHistoryResponseCopyWithImpl;
@override @useResult
$Res call({
 int passScore, List<MockExamHistoryEntry> attempts
});




}
/// @nodoc
class __$MockExamHistoryResponseCopyWithImpl<$Res>
    implements _$MockExamHistoryResponseCopyWith<$Res> {
  __$MockExamHistoryResponseCopyWithImpl(this._self, this._then);

  final _MockExamHistoryResponse _self;
  final $Res Function(_MockExamHistoryResponse) _then;

/// Create a copy of MockExamHistoryResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? passScore = null,Object? attempts = null,}) {
  return _then(_MockExamHistoryResponse(
passScore: null == passScore ? _self.passScore : passScore // ignore: cast_nullable_to_non_nullable
as int,attempts: null == attempts ? _self._attempts : attempts // ignore: cast_nullable_to_non_nullable
as List<MockExamHistoryEntry>,
  ));
}


}


/// @nodoc
mixin _$MockExamHistoryEntry {

 String get attemptUuid; int get roundNumber; String get title; String get submittedAt; int get totalScore; int get subjectOneScore; int get subjectTwoScore; bool get isPassed;@JsonKey(unknownEnumValue: MockExamFailReason.unknown) MockExamFailReason get failReason;
/// Create a copy of MockExamHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockExamHistoryEntryCopyWith<MockExamHistoryEntry> get copyWith => _$MockExamHistoryEntryCopyWithImpl<MockExamHistoryEntry>(this as MockExamHistoryEntry, _$identity);

  /// Serializes this MockExamHistoryEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockExamHistoryEntry&&(identical(other.attemptUuid, attemptUuid) || other.attemptUuid == attemptUuid)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.totalScore, totalScore) || other.totalScore == totalScore)&&(identical(other.subjectOneScore, subjectOneScore) || other.subjectOneScore == subjectOneScore)&&(identical(other.subjectTwoScore, subjectTwoScore) || other.subjectTwoScore == subjectTwoScore)&&(identical(other.isPassed, isPassed) || other.isPassed == isPassed)&&(identical(other.failReason, failReason) || other.failReason == failReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attemptUuid,roundNumber,title,submittedAt,totalScore,subjectOneScore,subjectTwoScore,isPassed,failReason);

@override
String toString() {
  return 'MockExamHistoryEntry(attemptUuid: $attemptUuid, roundNumber: $roundNumber, title: $title, submittedAt: $submittedAt, totalScore: $totalScore, subjectOneScore: $subjectOneScore, subjectTwoScore: $subjectTwoScore, isPassed: $isPassed, failReason: $failReason)';
}


}

/// @nodoc
abstract mixin class $MockExamHistoryEntryCopyWith<$Res>  {
  factory $MockExamHistoryEntryCopyWith(MockExamHistoryEntry value, $Res Function(MockExamHistoryEntry) _then) = _$MockExamHistoryEntryCopyWithImpl;
@useResult
$Res call({
 String attemptUuid, int roundNumber, String title, String submittedAt, int totalScore, int subjectOneScore, int subjectTwoScore, bool isPassed,@JsonKey(unknownEnumValue: MockExamFailReason.unknown) MockExamFailReason failReason
});




}
/// @nodoc
class _$MockExamHistoryEntryCopyWithImpl<$Res>
    implements $MockExamHistoryEntryCopyWith<$Res> {
  _$MockExamHistoryEntryCopyWithImpl(this._self, this._then);

  final MockExamHistoryEntry _self;
  final $Res Function(MockExamHistoryEntry) _then;

/// Create a copy of MockExamHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attemptUuid = null,Object? roundNumber = null,Object? title = null,Object? submittedAt = null,Object? totalScore = null,Object? subjectOneScore = null,Object? subjectTwoScore = null,Object? isPassed = null,Object? failReason = null,}) {
  return _then(_self.copyWith(
attemptUuid: null == attemptUuid ? _self.attemptUuid : attemptUuid // ignore: cast_nullable_to_non_nullable
as String,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String,totalScore: null == totalScore ? _self.totalScore : totalScore // ignore: cast_nullable_to_non_nullable
as int,subjectOneScore: null == subjectOneScore ? _self.subjectOneScore : subjectOneScore // ignore: cast_nullable_to_non_nullable
as int,subjectTwoScore: null == subjectTwoScore ? _self.subjectTwoScore : subjectTwoScore // ignore: cast_nullable_to_non_nullable
as int,isPassed: null == isPassed ? _self.isPassed : isPassed // ignore: cast_nullable_to_non_nullable
as bool,failReason: null == failReason ? _self.failReason : failReason // ignore: cast_nullable_to_non_nullable
as MockExamFailReason,
  ));
}

}


/// Adds pattern-matching-related methods to [MockExamHistoryEntry].
extension MockExamHistoryEntryPatterns on MockExamHistoryEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockExamHistoryEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockExamHistoryEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockExamHistoryEntry value)  $default,){
final _that = this;
switch (_that) {
case _MockExamHistoryEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockExamHistoryEntry value)?  $default,){
final _that = this;
switch (_that) {
case _MockExamHistoryEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String attemptUuid,  int roundNumber,  String title,  String submittedAt,  int totalScore,  int subjectOneScore,  int subjectTwoScore,  bool isPassed, @JsonKey(unknownEnumValue: MockExamFailReason.unknown)  MockExamFailReason failReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockExamHistoryEntry() when $default != null:
return $default(_that.attemptUuid,_that.roundNumber,_that.title,_that.submittedAt,_that.totalScore,_that.subjectOneScore,_that.subjectTwoScore,_that.isPassed,_that.failReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String attemptUuid,  int roundNumber,  String title,  String submittedAt,  int totalScore,  int subjectOneScore,  int subjectTwoScore,  bool isPassed, @JsonKey(unknownEnumValue: MockExamFailReason.unknown)  MockExamFailReason failReason)  $default,) {final _that = this;
switch (_that) {
case _MockExamHistoryEntry():
return $default(_that.attemptUuid,_that.roundNumber,_that.title,_that.submittedAt,_that.totalScore,_that.subjectOneScore,_that.subjectTwoScore,_that.isPassed,_that.failReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String attemptUuid,  int roundNumber,  String title,  String submittedAt,  int totalScore,  int subjectOneScore,  int subjectTwoScore,  bool isPassed, @JsonKey(unknownEnumValue: MockExamFailReason.unknown)  MockExamFailReason failReason)?  $default,) {final _that = this;
switch (_that) {
case _MockExamHistoryEntry() when $default != null:
return $default(_that.attemptUuid,_that.roundNumber,_that.title,_that.submittedAt,_that.totalScore,_that.subjectOneScore,_that.subjectTwoScore,_that.isPassed,_that.failReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MockExamHistoryEntry implements MockExamHistoryEntry {
  const _MockExamHistoryEntry({required this.attemptUuid, required this.roundNumber, required this.title, required this.submittedAt, required this.totalScore, required this.subjectOneScore, required this.subjectTwoScore, required this.isPassed, @JsonKey(unknownEnumValue: MockExamFailReason.unknown) required this.failReason});
  factory _MockExamHistoryEntry.fromJson(Map<String, dynamic> json) => _$MockExamHistoryEntryFromJson(json);

@override final  String attemptUuid;
@override final  int roundNumber;
@override final  String title;
@override final  String submittedAt;
@override final  int totalScore;
@override final  int subjectOneScore;
@override final  int subjectTwoScore;
@override final  bool isPassed;
@override@JsonKey(unknownEnumValue: MockExamFailReason.unknown) final  MockExamFailReason failReason;

/// Create a copy of MockExamHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockExamHistoryEntryCopyWith<_MockExamHistoryEntry> get copyWith => __$MockExamHistoryEntryCopyWithImpl<_MockExamHistoryEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MockExamHistoryEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockExamHistoryEntry&&(identical(other.attemptUuid, attemptUuid) || other.attemptUuid == attemptUuid)&&(identical(other.roundNumber, roundNumber) || other.roundNumber == roundNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.totalScore, totalScore) || other.totalScore == totalScore)&&(identical(other.subjectOneScore, subjectOneScore) || other.subjectOneScore == subjectOneScore)&&(identical(other.subjectTwoScore, subjectTwoScore) || other.subjectTwoScore == subjectTwoScore)&&(identical(other.isPassed, isPassed) || other.isPassed == isPassed)&&(identical(other.failReason, failReason) || other.failReason == failReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attemptUuid,roundNumber,title,submittedAt,totalScore,subjectOneScore,subjectTwoScore,isPassed,failReason);

@override
String toString() {
  return 'MockExamHistoryEntry(attemptUuid: $attemptUuid, roundNumber: $roundNumber, title: $title, submittedAt: $submittedAt, totalScore: $totalScore, subjectOneScore: $subjectOneScore, subjectTwoScore: $subjectTwoScore, isPassed: $isPassed, failReason: $failReason)';
}


}

/// @nodoc
abstract mixin class _$MockExamHistoryEntryCopyWith<$Res> implements $MockExamHistoryEntryCopyWith<$Res> {
  factory _$MockExamHistoryEntryCopyWith(_MockExamHistoryEntry value, $Res Function(_MockExamHistoryEntry) _then) = __$MockExamHistoryEntryCopyWithImpl;
@override @useResult
$Res call({
 String attemptUuid, int roundNumber, String title, String submittedAt, int totalScore, int subjectOneScore, int subjectTwoScore, bool isPassed,@JsonKey(unknownEnumValue: MockExamFailReason.unknown) MockExamFailReason failReason
});




}
/// @nodoc
class __$MockExamHistoryEntryCopyWithImpl<$Res>
    implements _$MockExamHistoryEntryCopyWith<$Res> {
  __$MockExamHistoryEntryCopyWithImpl(this._self, this._then);

  final _MockExamHistoryEntry _self;
  final $Res Function(_MockExamHistoryEntry) _then;

/// Create a copy of MockExamHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attemptUuid = null,Object? roundNumber = null,Object? title = null,Object? submittedAt = null,Object? totalScore = null,Object? subjectOneScore = null,Object? subjectTwoScore = null,Object? isPassed = null,Object? failReason = null,}) {
  return _then(_MockExamHistoryEntry(
attemptUuid: null == attemptUuid ? _self.attemptUuid : attemptUuid // ignore: cast_nullable_to_non_nullable
as String,roundNumber: null == roundNumber ? _self.roundNumber : roundNumber // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String,totalScore: null == totalScore ? _self.totalScore : totalScore // ignore: cast_nullable_to_non_nullable
as int,subjectOneScore: null == subjectOneScore ? _self.subjectOneScore : subjectOneScore // ignore: cast_nullable_to_non_nullable
as int,subjectTwoScore: null == subjectTwoScore ? _self.subjectTwoScore : subjectTwoScore // ignore: cast_nullable_to_non_nullable
as int,isPassed: null == isPassed ? _self.isPassed : isPassed // ignore: cast_nullable_to_non_nullable
as bool,failReason: null == failReason ? _self.failReason : failReason // ignore: cast_nullable_to_non_nullable
as MockExamFailReason,
  ));
}


}

// dart format on
