// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mock_exam_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MockExamResultResponse _$MockExamResultResponseFromJson(
  Map<String, dynamic> json,
) => _MockExamResultResponse(
  attemptUuid: json['attemptUuid'] as String,
  roundUuid: json['roundUuid'] as String,
  roundNumber: (json['roundNumber'] as num).toInt(),
  title: json['title'] as String,
  roundType:
      $enumDecodeNullable(
        _$MockExamRoundTypeEnumMap,
        json['roundType'],
        unknownValue: MockExamRoundType.unknown,
      ) ??
      MockExamRoundType.mock,
  submitReason: $enumDecode(
    _$MockExamSubmitReasonEnumMap,
    json['submitReason'],
    unknownValue: MockExamSubmitReason.unknown,
  ),
  startedAt: json['startedAt'] as String,
  submittedAt: json['submittedAt'] as String,
  elapsedSeconds: (json['elapsedSeconds'] as num).toInt(),
  totalScore: (json['totalScore'] as num).toInt(),
  maxScore: (json['maxScore'] as num).toInt(),
  passScore: (json['passScore'] as num).toInt(),
  correctCount: (json['correctCount'] as num).toInt(),
  questionCount: (json['questionCount'] as num).toInt(),
  isPassed: json['isPassed'] as bool,
  failReason: $enumDecode(
    _$MockExamFailReasonEnumMap,
    json['failReason'],
    unknownValue: MockExamFailReason.unknown,
  ),
  passMarginText: json['passMarginText'] as String? ?? '',
  ranking: json['ranking'] == null
      ? null
      : MockExamRanking.fromJson(json['ranking'] as Map<String, dynamic>),
  subjects:
      (json['subjects'] as List<dynamic>?)
          ?.map(
            (e) => MockExamSubjectResult.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  topics:
      (json['topics'] as List<dynamic>?)
          ?.map((e) => MockExamTopicResult.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  questionMarks:
      (json['questionMarks'] as List<dynamic>?)
          ?.map((e) => MockExamQuestionMark.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  reviews:
      (json['reviews'] as List<dynamic>?)
          ?.map(
            (e) => MockExamQuestionReview.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  nextStep: json['nextStep'] == null
      ? null
      : MockExamNextStep.fromJson(json['nextStep'] as Map<String, dynamic>),
  lockedSections:
      (json['lockedSections'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  unappliedAnswerCount: (json['unappliedAnswerCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$MockExamResultResponseToJson(
  _MockExamResultResponse instance,
) => <String, dynamic>{
  'attemptUuid': instance.attemptUuid,
  'roundUuid': instance.roundUuid,
  'roundNumber': instance.roundNumber,
  'title': instance.title,
  'roundType': _$MockExamRoundTypeEnumMap[instance.roundType]!,
  'submitReason': _$MockExamSubmitReasonEnumMap[instance.submitReason]!,
  'startedAt': instance.startedAt,
  'submittedAt': instance.submittedAt,
  'elapsedSeconds': instance.elapsedSeconds,
  'totalScore': instance.totalScore,
  'maxScore': instance.maxScore,
  'passScore': instance.passScore,
  'correctCount': instance.correctCount,
  'questionCount': instance.questionCount,
  'isPassed': instance.isPassed,
  'failReason': _$MockExamFailReasonEnumMap[instance.failReason]!,
  'passMarginText': instance.passMarginText,
  'ranking': instance.ranking,
  'subjects': instance.subjects,
  'topics': instance.topics,
  'questionMarks': instance.questionMarks,
  'reviews': instance.reviews,
  'nextStep': instance.nextStep,
  'lockedSections': instance.lockedSections,
  'unappliedAnswerCount': instance.unappliedAnswerCount,
};

const _$MockExamRoundTypeEnumMap = {
  MockExamRoundType.mock: 'MOCK',
  MockExamRoundType.pastExam: 'PAST_EXAM',
  MockExamRoundType.finalRound: 'FINAL',
  MockExamRoundType.unknown: 'unknown',
};

const _$MockExamSubmitReasonEnumMap = {
  MockExamSubmitReason.member: 'MEMBER',
  MockExamSubmitReason.timeUp: 'TIME_UP',
  MockExamSubmitReason.unknown: 'unknown',
};

const _$MockExamFailReasonEnumMap = {
  MockExamFailReason.none: 'NONE',
  MockExamFailReason.subjectFail: 'SUBJECT_FAIL',
  MockExamFailReason.totalScoreBelow: 'TOTAL_SCORE_BELOW',
  MockExamFailReason.unknown: 'unknown',
};

_MockExamRanking _$MockExamRankingFromJson(Map<String, dynamic> json) =>
    _MockExamRanking(
      rankPosition: (json['rankPosition'] as num).toInt(),
      takerCount: (json['takerCount'] as num).toInt(),
      topPercent: (json['topPercent'] as num).toInt(),
    );

Map<String, dynamic> _$MockExamRankingToJson(_MockExamRanking instance) =>
    <String, dynamic>{
      'rankPosition': instance.rankPosition,
      'takerCount': instance.takerCount,
      'topPercent': instance.topPercent,
    };

_MockExamSubjectResult _$MockExamSubjectResultFromJson(
  Map<String, dynamic> json,
) => _MockExamSubjectResult(
  subject: $enumDecode(
    _$MockExamSubjectEnumMap,
    json['subject'],
    unknownValue: MockExamSubject.unknown,
  ),
  name: json['name'] as String,
  correctCount: (json['correctCount'] as num).toInt(),
  questionCount: (json['questionCount'] as num).toInt(),
  score: (json['score'] as num).toInt(),
  maxScore: (json['maxScore'] as num).toInt(),
  failBelowScore: (json['failBelowScore'] as num).toInt(),
  isFailed: json['isFailed'] as bool,
  failMarginText: json['failMarginText'] as String? ?? '',
);

Map<String, dynamic> _$MockExamSubjectResultToJson(
  _MockExamSubjectResult instance,
) => <String, dynamic>{
  'subject': _$MockExamSubjectEnumMap[instance.subject]!,
  'name': instance.name,
  'correctCount': instance.correctCount,
  'questionCount': instance.questionCount,
  'score': instance.score,
  'maxScore': instance.maxScore,
  'failBelowScore': instance.failBelowScore,
  'isFailed': instance.isFailed,
  'failMarginText': instance.failMarginText,
};

const _$MockExamSubjectEnumMap = {
  MockExamSubject.subjectOne: 'SUBJECT_ONE',
  MockExamSubject.subjectTwo: 'SUBJECT_TWO',
  MockExamSubject.unknown: 'unknown',
};

_MockExamTopicResult _$MockExamTopicResultFromJson(Map<String, dynamic> json) =>
    _MockExamTopicResult(
      topicUuid: json['topicUuid'] as String,
      topicName: json['topicName'] as String?,
      subject: $enumDecode(
        _$MockExamSubjectEnumMap,
        json['subject'],
        unknownValue: MockExamSubject.unknown,
      ),
      correctCount: (json['correctCount'] as num).toInt(),
      questionCount: (json['questionCount'] as num).toInt(),
    );

Map<String, dynamic> _$MockExamTopicResultToJson(
  _MockExamTopicResult instance,
) => <String, dynamic>{
  'topicUuid': instance.topicUuid,
  'topicName': instance.topicName,
  'subject': _$MockExamSubjectEnumMap[instance.subject]!,
  'correctCount': instance.correctCount,
  'questionCount': instance.questionCount,
};

_MockExamQuestionMark _$MockExamQuestionMarkFromJson(
  Map<String, dynamic> json,
) => _MockExamQuestionMark(
  questionNumber: (json['questionNumber'] as num).toInt(),
  subject: $enumDecode(
    _$MockExamSubjectEnumMap,
    json['subject'],
    unknownValue: MockExamSubject.unknown,
  ),
  isAnswered: json['isAnswered'] as bool,
  isCorrect: json['isCorrect'] as bool,
  isFlagged: json['isFlagged'] as bool,
);

Map<String, dynamic> _$MockExamQuestionMarkToJson(
  _MockExamQuestionMark instance,
) => <String, dynamic>{
  'questionNumber': instance.questionNumber,
  'subject': _$MockExamSubjectEnumMap[instance.subject]!,
  'isAnswered': instance.isAnswered,
  'isCorrect': instance.isCorrect,
  'isFlagged': instance.isFlagged,
};

_MockExamQuestionReview _$MockExamQuestionReviewFromJson(
  Map<String, dynamic> json,
) => _MockExamQuestionReview(
  questionNumber: (json['questionNumber'] as num).toInt(),
  subject: $enumDecode(
    _$MockExamSubjectEnumMap,
    json['subject'],
    unknownValue: MockExamSubject.unknown,
  ),
  questionUuid: json['questionUuid'] as String,
  topicName: json['topicName'] as String?,
  topicUuid: json['topicUuid'] as String?,
  stem: json['stem'] as String,
  figureSvg: json['figureSvg'] as String?,
  schemaDisplay: json['schemaDisplay'] as String?,
  schemaTables:
      (json['schemaTables'] as List<dynamic>?)
          ?.map((e) => QuestionSchemaTable.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  choices:
      (json['choices'] as List<dynamic>?)
          ?.map((e) => MockExamChoice.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  selectedChoiceKey: json['selectedChoiceKey'] as String?,
  correctChoiceKey: json['correctChoiceKey'] as String,
  isCorrect: json['isCorrect'] as bool,
  explanationSummary: json['explanationSummary'] as String?,
);

Map<String, dynamic> _$MockExamQuestionReviewToJson(
  _MockExamQuestionReview instance,
) => <String, dynamic>{
  'questionNumber': instance.questionNumber,
  'subject': _$MockExamSubjectEnumMap[instance.subject]!,
  'questionUuid': instance.questionUuid,
  'topicName': instance.topicName,
  'topicUuid': instance.topicUuid,
  'stem': instance.stem,
  'figureSvg': instance.figureSvg,
  'schemaDisplay': instance.schemaDisplay,
  'schemaTables': instance.schemaTables,
  'choices': instance.choices,
  'selectedChoiceKey': instance.selectedChoiceKey,
  'correctChoiceKey': instance.correctChoiceKey,
  'isCorrect': instance.isCorrect,
  'explanationSummary': instance.explanationSummary,
};

_MockExamNextStep _$MockExamNextStepFromJson(Map<String, dynamic> json) =>
    _MockExamNextStep(
      headline: json['headline'] as String,
      message: json['message'] as String,
      actions:
          (json['actions'] as List<dynamic>?)
              ?.map((e) => AiAnalysisAction.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$MockExamNextStepToJson(_MockExamNextStep instance) =>
    <String, dynamic>{
      'headline': instance.headline,
      'message': instance.message,
      'actions': instance.actions,
    };

_MockExamHistoryResponse _$MockExamHistoryResponseFromJson(
  Map<String, dynamic> json,
) => _MockExamHistoryResponse(
  passScore: (json['passScore'] as num).toInt(),
  attempts:
      (json['attempts'] as List<dynamic>?)
          ?.map((e) => MockExamHistoryEntry.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$MockExamHistoryResponseToJson(
  _MockExamHistoryResponse instance,
) => <String, dynamic>{
  'passScore': instance.passScore,
  'attempts': instance.attempts,
};

_MockExamHistoryEntry _$MockExamHistoryEntryFromJson(
  Map<String, dynamic> json,
) => _MockExamHistoryEntry(
  attemptUuid: json['attemptUuid'] as String,
  roundNumber: (json['roundNumber'] as num).toInt(),
  title: json['title'] as String,
  submittedAt: json['submittedAt'] as String,
  totalScore: (json['totalScore'] as num).toInt(),
  subjectOneScore: (json['subjectOneScore'] as num).toInt(),
  subjectTwoScore: (json['subjectTwoScore'] as num).toInt(),
  isPassed: json['isPassed'] as bool,
  failReason: $enumDecode(
    _$MockExamFailReasonEnumMap,
    json['failReason'],
    unknownValue: MockExamFailReason.unknown,
  ),
);

Map<String, dynamic> _$MockExamHistoryEntryToJson(
  _MockExamHistoryEntry instance,
) => <String, dynamic>{
  'attemptUuid': instance.attemptUuid,
  'roundNumber': instance.roundNumber,
  'title': instance.title,
  'submittedAt': instance.submittedAt,
  'totalScore': instance.totalScore,
  'subjectOneScore': instance.subjectOneScore,
  'subjectTwoScore': instance.subjectTwoScore,
  'isPassed': instance.isPassed,
  'failReason': _$MockExamFailReasonEnumMap[instance.failReason]!,
};
