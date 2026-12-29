// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'topic_analysis_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TopicAnalysisResponse _$TopicAnalysisResponseFromJson(
  Map<String, dynamic> json,
) => _TopicAnalysisResponse(
  topicStats:
      (json['topicStats'] as List<dynamic>?)
          ?.map((e) => TopicStat.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$TopicAnalysisResponseToJson(
  _TopicAnalysisResponse instance,
) => <String, dynamic>{'topicStats': instance.topicStats};
