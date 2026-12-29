// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'choice_set_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChoiceSetSummary _$ChoiceSetSummaryFromJson(Map<String, dynamic> json) =>
    _ChoiceSetSummary(
      choiceSetUuid: json['choiceSetUuid'] as String,
      source: json['source'] as String,
      status: json['status'] as String,
      sandboxValidationPassed: json['sandboxValidationPassed'] as bool?,
      createdAt: json['createdAt'] as String?,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => ChoiceItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ChoiceSetSummaryToJson(_ChoiceSetSummary instance) =>
    <String, dynamic>{
      'choiceSetUuid': instance.choiceSetUuid,
      'source': instance.source,
      'status': instance.status,
      'sandboxValidationPassed': instance.sandboxValidationPassed,
      'createdAt': instance.createdAt,
      'items': instance.items,
    };
