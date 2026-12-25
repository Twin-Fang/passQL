// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sqld_exam_guide.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SqldExamGuide _$SqldExamGuideFromJson(
  Map<String, dynamic> json,
) => _SqldExamGuide(
  oneLineDefinition: json['oneLineDefinition'] as String,
  organizerName: json['organizerName'] as String,
  certificationNumber: json['certificationNumber'] as String,
  recommendedFor:
      (json['recommendedFor'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  subjects:
      (json['subjects'] as List<dynamic>?)
          ?.map((e) => SqldExamSubject.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SqldExamSubject>[],
  examDurationMinutes: (json['examDurationMinutes'] as num).toInt(),
  passingTotalScore: (json['passingTotalScore'] as num).toInt(),
  failingSubjectPercent: (json['failingSubjectPercent'] as num).toInt(),
  examFeeWon: (json['examFeeWon'] as num).toInt(),
  validityDescription: json['validityDescription'] as String,
  faqs:
      (json['faqs'] as List<dynamic>?)
          ?.map((e) => SqldExamFaq.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SqldExamFaq>[],
  yearlyStatistics:
      (json['yearlyStatistics'] as List<dynamic>?)
          ?.map((e) => SqldYearlyStatistic.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SqldYearlyStatistic>[],
  roundNotes:
      (json['roundNotes'] as List<dynamic>?)
          ?.map((e) => SqldRoundNote.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SqldRoundNote>[],
  comparisons:
      (json['comparisons'] as List<dynamic>?)
          ?.map(
            (e) =>
                SqldCertificationComparison.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <SqldCertificationComparison>[],
  insights: json['insights'] == null
      ? null
      : SqldExamInsights.fromJson(json['insights'] as Map<String, dynamic>),
  sources:
      (json['sources'] as List<dynamic>?)
          ?.map((e) => SqldExamSource.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SqldExamSource>[],
);

Map<String, dynamic> _$SqldExamGuideToJson(_SqldExamGuide instance) =>
    <String, dynamic>{
      'oneLineDefinition': instance.oneLineDefinition,
      'organizerName': instance.organizerName,
      'certificationNumber': instance.certificationNumber,
      'recommendedFor': instance.recommendedFor,
      'subjects': instance.subjects,
      'examDurationMinutes': instance.examDurationMinutes,
      'passingTotalScore': instance.passingTotalScore,
      'failingSubjectPercent': instance.failingSubjectPercent,
      'examFeeWon': instance.examFeeWon,
      'validityDescription': instance.validityDescription,
      'faqs': instance.faqs,
      'yearlyStatistics': instance.yearlyStatistics,
      'roundNotes': instance.roundNotes,
      'comparisons': instance.comparisons,
      'insights': instance.insights,
      'sources': instance.sources,
    };

_SqldExamSubject _$SqldExamSubjectFromJson(Map<String, dynamic> json) =>
    _SqldExamSubject(
      name: json['name'] as String,
      questionCount: (json['questionCount'] as num).toInt(),
      points: (json['points'] as num).toInt(),
    );

Map<String, dynamic> _$SqldExamSubjectToJson(_SqldExamSubject instance) =>
    <String, dynamic>{
      'name': instance.name,
      'questionCount': instance.questionCount,
      'points': instance.points,
    };

_SqldExamFaq _$SqldExamFaqFromJson(Map<String, dynamic> json) => _SqldExamFaq(
  question: json['question'] as String,
  answer: json['answer'] as String,
);

Map<String, dynamic> _$SqldExamFaqToJson(_SqldExamFaq instance) =>
    <String, dynamic>{'question': instance.question, 'answer': instance.answer};

_SqldYearlyStatistic _$SqldYearlyStatisticFromJson(Map<String, dynamic> json) =>
    _SqldYearlyStatistic(
      year: (json['year'] as num).toInt(),
      applicantCount: (json['applicantCount'] as num).toInt(),
      examineeCount: (json['examineeCount'] as num).toInt(),
      passerCount: (json['passerCount'] as num).toInt(),
      passRatePercent: (json['passRatePercent'] as num).toDouble(),
    );

Map<String, dynamic> _$SqldYearlyStatisticToJson(
  _SqldYearlyStatistic instance,
) => <String, dynamic>{
  'year': instance.year,
  'applicantCount': instance.applicantCount,
  'examineeCount': instance.examineeCount,
  'passerCount': instance.passerCount,
  'passRatePercent': instance.passRatePercent,
};

_SqldRoundNote _$SqldRoundNoteFromJson(Map<String, dynamic> json) =>
    _SqldRoundNote(
      round: (json['round'] as num).toInt(),
      examDate: json['examDate'] as String,
      difficultyNote: json['difficultyNote'] as String,
      difficultyLevel: (json['difficultyLevel'] as num?)?.toInt() ?? 0,
      passRatePercent: (json['passRatePercent'] as num?)?.toDouble(),
      isOfficial: json['isOfficial'] as bool? ?? false,
    );

Map<String, dynamic> _$SqldRoundNoteToJson(_SqldRoundNote instance) =>
    <String, dynamic>{
      'round': instance.round,
      'examDate': instance.examDate,
      'difficultyNote': instance.difficultyNote,
      'difficultyLevel': instance.difficultyLevel,
      'passRatePercent': instance.passRatePercent,
      'isOfficial': instance.isOfficial,
    };

_SqldCertificationComparison _$SqldCertificationComparisonFromJson(
  Map<String, dynamic> json,
) => _SqldCertificationComparison(
  certificationName: json['certificationName'] as String,
  year: (json['year'] as num).toInt(),
  passRatePercent: (json['passRatePercent'] as num).toDouble(),
);

Map<String, dynamic> _$SqldCertificationComparisonToJson(
  _SqldCertificationComparison instance,
) => <String, dynamic>{
  'certificationName': instance.certificationName,
  'year': instance.year,
  'passRatePercent': instance.passRatePercent,
};

_SqldExamInsights _$SqldExamInsightsFromJson(Map<String, dynamic> json) =>
    _SqldExamInsights(
      latestYear: (json['latestYear'] as num).toInt(),
      previousYear: (json['previousYear'] as num).toInt(),
      growthBaseYear: (json['growthBaseYear'] as num).toInt(),
      examineeGrowthMultiple: (json['examineeGrowthMultiple'] as num)
          .toDouble(),
      passRateChangePoints: (json['passRateChangePoints'] as num).toDouble(),
    );

Map<String, dynamic> _$SqldExamInsightsToJson(_SqldExamInsights instance) =>
    <String, dynamic>{
      'latestYear': instance.latestYear,
      'previousYear': instance.previousYear,
      'growthBaseYear': instance.growthBaseYear,
      'examineeGrowthMultiple': instance.examineeGrowthMultiple,
      'passRateChangePoints': instance.passRateChangePoints,
    };

_SqldExamSource _$SqldExamSourceFromJson(Map<String, dynamic> json) =>
    _SqldExamSource(
      name: json['name'] as String,
      url: json['url'] as String?,
      checkedDate: json['checkedDate'] as String,
    );

Map<String, dynamic> _$SqldExamSourceToJson(_SqldExamSource instance) =>
    <String, dynamic>{
      'name': instance.name,
      'url': instance.url,
      'checkedDate': instance.checkedDate,
    };
