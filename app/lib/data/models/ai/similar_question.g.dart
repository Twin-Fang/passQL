// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'similar_question.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SimilarQuestion _$SimilarQuestionFromJson(Map<String, dynamic> json) =>
    _SimilarQuestion(
      questionUuid: json['questionUuid'] as String,
      stem: json['stem'] as String?,
      topicName: json['topicName'] as String?,
      score: (json['score'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$SimilarQuestionToJson(_SimilarQuestion instance) =>
    <String, dynamic>{
      'questionUuid': instance.questionUuid,
      'stem': instance.stem,
      'topicName': instance.topicName,
      'score': instance.score,
    };
