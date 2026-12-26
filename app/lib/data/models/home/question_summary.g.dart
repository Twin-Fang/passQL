// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuestionSummary _$QuestionSummaryFromJson(Map<String, dynamic> json) =>
    _QuestionSummary(
      questionUuid: json['questionUuid'] as String,
      topicCode: json['topicCode'] as String?,
      topicName: json['topicName'] as String?,
      stemPreview: json['stemPreview'] as String?,
      difficulty: (json['difficulty'] as num?)?.toInt(),
      executionMode: json['executionMode'] as String?,
      createdAt: json['createdAt'] as String?,
      isLatestTrend: json['isLatestTrend'] as bool? ?? false,
    );

Map<String, dynamic> _$QuestionSummaryToJson(_QuestionSummary instance) =>
    <String, dynamic>{
      'questionUuid': instance.questionUuid,
      'topicCode': instance.topicCode,
      'topicName': instance.topicName,
      'stemPreview': instance.stemPreview,
      'difficulty': instance.difficulty,
      'executionMode': instance.executionMode,
      'createdAt': instance.createdAt,
      'isLatestTrend': instance.isLatestTrend,
    };
