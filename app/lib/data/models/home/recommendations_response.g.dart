// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recommendations_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecommendationsResponse _$RecommendationsResponseFromJson(
  Map<String, dynamic> json,
) => _RecommendationsResponse(
  questions:
      (json['questions'] as List<dynamic>?)
          ?.map((e) => QuestionSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$RecommendationsResponseToJson(
  _RecommendationsResponse instance,
) => <String, dynamic>{'questions': instance.questions};
