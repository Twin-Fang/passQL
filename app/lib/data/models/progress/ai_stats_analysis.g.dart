// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_stats_analysis.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AiStatsAnalysis _$AiStatsAnalysisFromJson(
  Map<String, dynamic> json,
) => _AiStatsAnalysis(
  headline: json['headline'] as String? ?? '',
  findings:
      (json['findings'] as List<dynamic>?)
          ?.map((e) => AiAnalysisFinding.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  trend: json['trend'] as String?,
  strength: json['strength'] == null
      ? null
      : AiAnalysisStrength.fromJson(json['strength'] as Map<String, dynamic>),
  actions:
      (json['actions'] as List<dynamic>?)
          ?.map((e) => AiAnalysisAction.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  periodLabel: json['periodLabel'] as String? ?? '',
  forecast: json['forecast'] == null
      ? null
      : AiExamForecast.fromJson(json['forecast'] as Map<String, dynamic>),
  forecastHint: json['forecastHint'] as String?,
  repeatedWrong: json['repeatedWrong'] == null
      ? null
      : AiRepeatedWrong.fromJson(json['repeatedWrong'] as Map<String, dynamic>),
  readiness: json['readiness'] == null
      ? null
      : AiAnalysisReadiness.fromJson(json['readiness'] as Map<String, dynamic>),
  nextGoal: json['nextGoal'] as String?,
  scoreGainTopics:
      (json['scoreGainTopics'] as List<dynamic>?)
          ?.map((e) => AiScoreGainTopic.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$AiStatsAnalysisToJson(_AiStatsAnalysis instance) =>
    <String, dynamic>{
      'headline': instance.headline,
      'findings': instance.findings,
      'trend': instance.trend,
      'strength': instance.strength,
      'actions': instance.actions,
      'periodLabel': instance.periodLabel,
      'forecast': instance.forecast,
      'forecastHint': instance.forecastHint,
      'repeatedWrong': instance.repeatedWrong,
      'readiness': instance.readiness,
      'nextGoal': instance.nextGoal,
      'scoreGainTopics': instance.scoreGainTopics,
    };

_AiAnalysisFinding _$AiAnalysisFindingFromJson(Map<String, dynamic> json) =>
    _AiAnalysisFinding(
      topicUuid: json['topicUuid'] as String? ?? '',
      topicName: json['topicName'] as String? ?? '',
      kind:
          $enumDecodeNullable(
            _$AiFindingKindEnumMap,
            json['kind'],
            unknownValue: AiFindingKind.unknown,
          ) ??
          AiFindingKind.unknown,
      solvedCount: (json['solvedCount'] as num?)?.toInt() ?? 0,
      correctRatePercent: (json['correctRatePercent'] as num?)?.toInt() ?? 0,
      evidence: json['evidence'] as String? ?? '',
      insight: json['insight'] as String?,
      conceptTopicUuid: json['conceptTopicUuid'] as String?,
    );

Map<String, dynamic> _$AiAnalysisFindingToJson(_AiAnalysisFinding instance) =>
    <String, dynamic>{
      'topicUuid': instance.topicUuid,
      'topicName': instance.topicName,
      'kind': _$AiFindingKindEnumMap[instance.kind]!,
      'solvedCount': instance.solvedCount,
      'correctRatePercent': instance.correctRatePercent,
      'evidence': instance.evidence,
      'insight': instance.insight,
      'conceptTopicUuid': instance.conceptTopicUuid,
    };

const _$AiFindingKindEnumMap = {
  AiFindingKind.weak: 'WEAK',
  AiFindingKind.shaky: 'SHAKY',
  AiFindingKind.untried: 'UNTRIED',
  AiFindingKind.unknown: 'unknown',
};

_AiScoreGainTopic _$AiScoreGainTopicFromJson(Map<String, dynamic> json) =>
    _AiScoreGainTopic(
      topicUuid: json['topicUuid'] as String? ?? '',
      topicName: json['topicName'] as String? ?? '',
      correctRatePercent: (json['correctRatePercent'] as num?)?.toInt() ?? 0,
      targetCorrectRatePercent:
          (json['targetCorrectRatePercent'] as num?)?.toInt() ?? 0,
      examQuestionCount: (json['examQuestionCount'] as num?)?.toInt() ?? 0,
      expectedGainScore: (json['expectedGainScore'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$AiScoreGainTopicToJson(_AiScoreGainTopic instance) =>
    <String, dynamic>{
      'topicUuid': instance.topicUuid,
      'topicName': instance.topicName,
      'correctRatePercent': instance.correctRatePercent,
      'targetCorrectRatePercent': instance.targetCorrectRatePercent,
      'examQuestionCount': instance.examQuestionCount,
      'expectedGainScore': instance.expectedGainScore,
    };

_AiAnalysisStrength _$AiAnalysisStrengthFromJson(Map<String, dynamic> json) =>
    _AiAnalysisStrength(
      topicUuid: json['topicUuid'] as String? ?? '',
      topicName: json['topicName'] as String? ?? '',
      correctRatePercent: (json['correctRatePercent'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$AiAnalysisStrengthToJson(_AiAnalysisStrength instance) =>
    <String, dynamic>{
      'topicUuid': instance.topicUuid,
      'topicName': instance.topicName,
      'correctRatePercent': instance.correctRatePercent,
    };

_AiAnalysisAction _$AiAnalysisActionFromJson(Map<String, dynamic> json) =>
    _AiAnalysisAction(
      type:
          $enumDecodeNullable(
            _$AiAnalysisActionTypeEnumMap,
            json['type'],
            unknownValue: AiAnalysisActionType.unknown,
          ) ??
          AiAnalysisActionType.unknown,
      topicUuid: json['topicUuid'] as String?,
      topicName: json['topicName'] as String?,
      count: (json['count'] as num?)?.toInt() ?? 0,
      label: json['label'] as String? ?? '',
    );

Map<String, dynamic> _$AiAnalysisActionToJson(_AiAnalysisAction instance) =>
    <String, dynamic>{
      'type': _$AiAnalysisActionTypeEnumMap[instance.type]!,
      'topicUuid': instance.topicUuid,
      'topicName': instance.topicName,
      'count': instance.count,
      'label': instance.label,
    };

const _$AiAnalysisActionTypeEnumMap = {
  AiAnalysisActionType.practiceTopic: 'PRACTICE_TOPIC',
  AiAnalysisActionType.reviewWrong: 'REVIEW_WRONG',
  AiAnalysisActionType.randomPractice: 'RANDOM_PRACTICE',
  AiAnalysisActionType.practiceLatestTrend: 'PRACTICE_LATEST_TREND',
  AiAnalysisActionType.reviewMockExamWrong: 'REVIEW_MOCK_EXAM_WRONG',
  AiAnalysisActionType.unknown: 'unknown',
};

_AiExamForecast _$AiExamForecastFromJson(Map<String, dynamic> json) =>
    _AiExamForecast(
      expectedScore: (json['expectedScore'] as num?)?.toInt() ?? 0,
      subjectOneExpectedCount:
          (json['subjectOneExpectedCount'] as num?)?.toInt() ?? 0,
      subjectOneQuestionCount:
          (json['subjectOneQuestionCount'] as num?)?.toInt() ?? 0,
      isSubjectOneFailRisk: json['isSubjectOneFailRisk'] as bool? ?? false,
      subjectTwoExpectedCount:
          (json['subjectTwoExpectedCount'] as num?)?.toInt() ?? 0,
      subjectTwoQuestionCount:
          (json['subjectTwoQuestionCount'] as num?)?.toInt() ?? 0,
      isSubjectTwoFailRisk: json['isSubjectTwoFailRisk'] as bool? ?? false,
      verdict:
          $enumDecodeNullable(
            _$AiForecastVerdictEnumMap,
            json['verdict'],
            unknownValue: AiForecastVerdict.unknown,
          ) ??
          AiForecastVerdict.unknown,
      verdictLabel: json['verdictLabel'] as String? ?? '',
      summary: json['summary'] as String? ?? '',
      detail: json['detail'] as String? ?? '',
    );

Map<String, dynamic> _$AiExamForecastToJson(_AiExamForecast instance) =>
    <String, dynamic>{
      'expectedScore': instance.expectedScore,
      'subjectOneExpectedCount': instance.subjectOneExpectedCount,
      'subjectOneQuestionCount': instance.subjectOneQuestionCount,
      'isSubjectOneFailRisk': instance.isSubjectOneFailRisk,
      'subjectTwoExpectedCount': instance.subjectTwoExpectedCount,
      'subjectTwoQuestionCount': instance.subjectTwoQuestionCount,
      'isSubjectTwoFailRisk': instance.isSubjectTwoFailRisk,
      'verdict': _$AiForecastVerdictEnumMap[instance.verdict]!,
      'verdictLabel': instance.verdictLabel,
      'summary': instance.summary,
      'detail': instance.detail,
    };

const _$AiForecastVerdictEnumMap = {
  AiForecastVerdict.subjectFailRisk: 'SUBJECT_FAIL_RISK',
  AiForecastVerdict.passLikely: 'PASS_LIKELY',
  AiForecastVerdict.borderline: 'BORDERLINE',
  AiForecastVerdict.belowPass: 'BELOW_PASS',
  AiForecastVerdict.unknown: 'unknown',
};

_AiRepeatedWrong _$AiRepeatedWrongFromJson(Map<String, dynamic> json) =>
    _AiRepeatedWrong(
      questionCount: (json['questionCount'] as num?)?.toInt() ?? 0,
      unresolvedCount: (json['unresolvedCount'] as num?)?.toInt() ?? 0,
      text: json['text'] as String? ?? '',
    );

Map<String, dynamic> _$AiRepeatedWrongToJson(_AiRepeatedWrong instance) =>
    <String, dynamic>{
      'questionCount': instance.questionCount,
      'unresolvedCount': instance.unresolvedCount,
      'text': instance.text,
    };

_AiAnalysisReadiness _$AiAnalysisReadinessFromJson(Map<String, dynamic> json) =>
    _AiAnalysisReadiness(
      message: json['message'] as String? ?? '',
      topicName: json['topicName'] as String?,
      solvedCount: (json['solvedCount'] as num?)?.toInt() ?? 0,
      targetCount: (json['targetCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$AiAnalysisReadinessToJson(
  _AiAnalysisReadiness instance,
) => <String, dynamic>{
  'message': instance.message,
  'topicName': instance.topicName,
  'solvedCount': instance.solvedCount,
  'targetCount': instance.targetCount,
};
