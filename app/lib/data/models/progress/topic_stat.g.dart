// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'topic_stat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TopicStat _$TopicStatFromJson(Map<String, dynamic> json) => _TopicStat(
  topicUuid: json['topicUuid'] as String,
  displayName: json['displayName'] as String,
  correctRate: (json['correctRate'] as num?)?.toDouble() ?? 0.0,
  solvedCount: (json['solvedCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$TopicStatToJson(_TopicStat instance) =>
    <String, dynamic>{
      'topicUuid': instance.topicUuid,
      'displayName': instance.displayName,
      'correctRate': instance.correctRate,
      'solvedCount': instance.solvedCount,
    };
