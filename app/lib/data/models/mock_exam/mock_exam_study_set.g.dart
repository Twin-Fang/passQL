// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mock_exam_study_set.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MockExamStudySetResponse _$MockExamStudySetResponseFromJson(
  Map<String, dynamic> json,
) => _MockExamStudySetResponse(
  roundUuid: json['roundUuid'] as String,
  title: json['title'] as String,
  questionUuids: (json['questionUuids'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$MockExamStudySetResponseToJson(
  _MockExamStudySetResponse instance,
) => <String, dynamic>{
  'roundUuid': instance.roundUuid,
  'title': instance.title,
  'questionUuids': instance.questionUuids,
};
