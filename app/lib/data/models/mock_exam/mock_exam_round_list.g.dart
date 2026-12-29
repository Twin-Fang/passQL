// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mock_exam_round_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MockExamRoundListResponse _$MockExamRoundListResponseFromJson(
  Map<String, dynamic> json,
) => _MockExamRoundListResponse(
  examRule: MockExamRule.fromJson(json['examRule'] as Map<String, dynamic>),
  inProgressAttempt: json['inProgressAttempt'] == null
      ? null
      : MockExamInProgressAttempt.fromJson(
          json['inProgressAttempt'] as Map<String, dynamic>,
        ),
  rounds:
      (json['rounds'] as List<dynamic>?)
          ?.map((e) => MockExamRoundSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$MockExamRoundListResponseToJson(
  _MockExamRoundListResponse instance,
) => <String, dynamic>{
  'examRule': instance.examRule,
  'inProgressAttempt': instance.inProgressAttempt,
  'rounds': instance.rounds,
};

_MockExamRule _$MockExamRuleFromJson(Map<String, dynamic> json) =>
    _MockExamRule(
      questionCount: (json['questionCount'] as num).toInt(),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      maxScore: (json['maxScore'] as num).toInt(),
      passScore: (json['passScore'] as num).toInt(),
      pointsPerQuestion: (json['pointsPerQuestion'] as num).toInt(),
      subjects:
          (json['subjects'] as List<dynamic>?)
              ?.map(
                (e) => MockExamSubjectRule.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$MockExamRuleToJson(_MockExamRule instance) =>
    <String, dynamic>{
      'questionCount': instance.questionCount,
      'durationMinutes': instance.durationMinutes,
      'maxScore': instance.maxScore,
      'passScore': instance.passScore,
      'pointsPerQuestion': instance.pointsPerQuestion,
      'subjects': instance.subjects,
    };

_MockExamSubjectRule _$MockExamSubjectRuleFromJson(Map<String, dynamic> json) =>
    _MockExamSubjectRule(
      subject: $enumDecode(
        _$MockExamSubjectEnumMap,
        json['subject'],
        unknownValue: MockExamSubject.unknown,
      ),
      name: json['name'] as String,
      questionCount: (json['questionCount'] as num).toInt(),
      maxScore: (json['maxScore'] as num).toInt(),
      failBelowScore: (json['failBelowScore'] as num).toInt(),
    );

Map<String, dynamic> _$MockExamSubjectRuleToJson(
  _MockExamSubjectRule instance,
) => <String, dynamic>{
  'subject': _$MockExamSubjectEnumMap[instance.subject]!,
  'name': instance.name,
  'questionCount': instance.questionCount,
  'maxScore': instance.maxScore,
  'failBelowScore': instance.failBelowScore,
};

const _$MockExamSubjectEnumMap = {
  MockExamSubject.subjectOne: 'SUBJECT_ONE',
  MockExamSubject.subjectTwo: 'SUBJECT_TWO',
  MockExamSubject.unknown: 'unknown',
};

_MockExamInProgressAttempt _$MockExamInProgressAttemptFromJson(
  Map<String, dynamic> json,
) => _MockExamInProgressAttempt(
  attemptUuid: json['attemptUuid'] as String,
  roundUuid: json['roundUuid'] as String,
  roundNumber: (json['roundNumber'] as num).toInt(),
  title: json['title'] as String,
  remainingSeconds: (json['remainingSeconds'] as num).toInt(),
  answeredCount: (json['answeredCount'] as num).toInt(),
);

Map<String, dynamic> _$MockExamInProgressAttemptToJson(
  _MockExamInProgressAttempt instance,
) => <String, dynamic>{
  'attemptUuid': instance.attemptUuid,
  'roundUuid': instance.roundUuid,
  'roundNumber': instance.roundNumber,
  'title': instance.title,
  'remainingSeconds': instance.remainingSeconds,
  'answeredCount': instance.answeredCount,
};

_MockExamRoundSummary _$MockExamRoundSummaryFromJson(
  Map<String, dynamic> json,
) => _MockExamRoundSummary(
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
  examRoundNumber: (json['examRoundNumber'] as num?)?.toInt(),
  examDate: json['examDate'] as String?,
  isFreeTrialRound: json['isFreeTrialRound'] as bool,
  isFreePastExamRound: json['isFreePastExamRound'] as bool? ?? false,
  canStart: json['canStart'] as bool,
  startBlockReason: $enumDecodeNullable(
    _$MockExamStartBlockReasonEnumMap,
    json['startBlockReason'],
    unknownValue: MockExamStartBlockReason.unknown,
  ),
  canStudy: json['canStudy'] as bool? ?? false,
  averageDifficulty: (json['averageDifficulty'] as num?)?.toDouble(),
  submittedAttemptCount: (json['submittedAttemptCount'] as num).toInt(),
  bestScore: (json['bestScore'] as num?)?.toInt(),
  bestAttemptIsPassed: json['bestAttemptIsPassed'] as bool?,
  bestAttemptFailReason: $enumDecodeNullable(
    _$MockExamFailReasonEnumMap,
    json['bestAttemptFailReason'],
    unknownValue: MockExamFailReason.unknown,
  ),
  lastAttempt: json['lastAttempt'] == null
      ? null
      : MockExamLastAttempt.fromJson(
          json['lastAttempt'] as Map<String, dynamic>,
        ),
  hasExamAnswerKey: json['hasExamAnswerKey'] as bool? ?? false,
);

Map<String, dynamic> _$MockExamRoundSummaryToJson(
  _MockExamRoundSummary instance,
) => <String, dynamic>{
  'roundUuid': instance.roundUuid,
  'roundNumber': instance.roundNumber,
  'title': instance.title,
  'roundType': _$MockExamRoundTypeEnumMap[instance.roundType]!,
  'examRoundNumber': instance.examRoundNumber,
  'examDate': instance.examDate,
  'isFreeTrialRound': instance.isFreeTrialRound,
  'isFreePastExamRound': instance.isFreePastExamRound,
  'canStart': instance.canStart,
  'startBlockReason':
      _$MockExamStartBlockReasonEnumMap[instance.startBlockReason],
  'canStudy': instance.canStudy,
  'averageDifficulty': instance.averageDifficulty,
  'submittedAttemptCount': instance.submittedAttemptCount,
  'bestScore': instance.bestScore,
  'bestAttemptIsPassed': instance.bestAttemptIsPassed,
  'bestAttemptFailReason':
      _$MockExamFailReasonEnumMap[instance.bestAttemptFailReason],
  'lastAttempt': instance.lastAttempt,
  'hasExamAnswerKey': instance.hasExamAnswerKey,
};

const _$MockExamRoundTypeEnumMap = {
  MockExamRoundType.mock: 'MOCK',
  MockExamRoundType.pastExam: 'PAST_EXAM',
  MockExamRoundType.finalRound: 'FINAL',
  MockExamRoundType.unknown: 'unknown',
};

const _$MockExamStartBlockReasonEnumMap = {
  MockExamStartBlockReason.proRequired: 'PRO_REQUIRED',
  MockExamStartBlockReason.freeTrialUsed: 'FREE_TRIAL_USED',
  MockExamStartBlockReason.otherAttemptInProgress: 'OTHER_ATTEMPT_IN_PROGRESS',
  MockExamStartBlockReason.unknown: 'unknown',
};

const _$MockExamFailReasonEnumMap = {
  MockExamFailReason.none: 'NONE',
  MockExamFailReason.subjectFail: 'SUBJECT_FAIL',
  MockExamFailReason.totalScoreBelow: 'TOTAL_SCORE_BELOW',
  MockExamFailReason.unknown: 'unknown',
};

_MockExamLastAttempt _$MockExamLastAttemptFromJson(Map<String, dynamic> json) =>
    _MockExamLastAttempt(
      attemptUuid: json['attemptUuid'] as String,
      status: $enumDecode(
        _$MockExamAttemptStatusEnumMap,
        json['status'],
        unknownValue: MockExamAttemptStatus.unknown,
      ),
      totalScore: (json['totalScore'] as num?)?.toInt(),
      isPassed: json['isPassed'] as bool?,
      submittedAt: json['submittedAt'] as String?,
    );

Map<String, dynamic> _$MockExamLastAttemptToJson(
  _MockExamLastAttempt instance,
) => <String, dynamic>{
  'attemptUuid': instance.attemptUuid,
  'status': _$MockExamAttemptStatusEnumMap[instance.status]!,
  'totalScore': instance.totalScore,
  'isPassed': instance.isPassed,
  'submittedAt': instance.submittedAt,
};

const _$MockExamAttemptStatusEnumMap = {
  MockExamAttemptStatus.inProgress: 'IN_PROGRESS',
  MockExamAttemptStatus.submitted: 'SUBMITTED',
  MockExamAttemptStatus.unknown: 'unknown',
};
