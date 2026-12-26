// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'topic_tree.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubtopicItem _$SubtopicItemFromJson(Map<String, dynamic> json) =>
    _SubtopicItem(
      code: json['code'] as String,
      displayName: json['displayName'] as String,
      sortOrder: (json['sortOrder'] as num?)?.toInt(),
      isActive: json['isActive'] as bool?,
    );

Map<String, dynamic> _$SubtopicItemToJson(_SubtopicItem instance) =>
    <String, dynamic>{
      'code': instance.code,
      'displayName': instance.displayName,
      'sortOrder': instance.sortOrder,
      'isActive': instance.isActive,
    };

_TopicTree _$TopicTreeFromJson(Map<String, dynamic> json) => _TopicTree(
  topicUuid: json['topicUuid'] as String,
  code: json['code'] as String,
  displayName: json['displayName'] as String,
  sortOrder: (json['sortOrder'] as num?)?.toInt(),
  isActive: json['isActive'] as bool?,
  subtopics:
      (json['subtopics'] as List<dynamic>?)
          ?.map((e) => SubtopicItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$TopicTreeToJson(_TopicTree instance) =>
    <String, dynamic>{
      'topicUuid': instance.topicUuid,
      'code': instance.code,
      'displayName': instance.displayName,
      'sortOrder': instance.sortOrder,
      'isActive': instance.isActive,
      'subtopics': instance.subtopics,
    };
