// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuestionDetail _$QuestionDetailFromJson(Map<String, dynamic> json) =>
    _QuestionDetail(
      questionUuid: json['questionUuid'] as String,
      topicName: json['topicName'] as String?,
      subtopicName: json['subtopicName'] as String?,
      difficulty: (json['difficulty'] as num?)?.toInt(),
      executionMode: json['executionMode'] as String?,
      stem: json['stem'] as String,
      figureSvg: json['figureSvg'] as String?,
      schemaDisplay: json['schemaDisplay'] as String?,
      schemaDdl: json['schemaDdl'] as String?,
      schemaSampleData: json['schemaSampleData'] as String?,
      schemaIntent: json['schemaIntent'] as String?,
      schemaTables:
          (json['schemaTables'] as List<dynamic>?)
              ?.map(
                (e) => QuestionSchemaTable.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      answerSql: json['answerSql'] as String?,
      hint: json['hint'] as String?,
      choiceSets:
          (json['choiceSets'] as List<dynamic>?)
              ?.map((e) => ChoiceSetSummary.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      isLatestTrend: json['isLatestTrend'] as bool? ?? false,
      isDailySetFreeTrial: json['isDailySetFreeTrial'] as bool? ?? false,
      isBookmarked: json['isBookmarked'] as bool? ?? false,
    );

Map<String, dynamic> _$QuestionDetailToJson(_QuestionDetail instance) =>
    <String, dynamic>{
      'questionUuid': instance.questionUuid,
      'topicName': instance.topicName,
      'subtopicName': instance.subtopicName,
      'difficulty': instance.difficulty,
      'executionMode': instance.executionMode,
      'stem': instance.stem,
      'figureSvg': instance.figureSvg,
      'schemaDisplay': instance.schemaDisplay,
      'schemaDdl': instance.schemaDdl,
      'schemaSampleData': instance.schemaSampleData,
      'schemaIntent': instance.schemaIntent,
      'schemaTables': instance.schemaTables,
      'answerSql': instance.answerSql,
      'hint': instance.hint,
      'choiceSets': instance.choiceSets,
      'isLatestTrend': instance.isLatestTrend,
      'isDailySetFreeTrial': instance.isDailySetFreeTrial,
      'isBookmarked': instance.isBookmarked,
    };
