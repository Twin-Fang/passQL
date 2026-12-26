// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AiResult _$AiResultFromJson(Map<String, dynamic> json) => _AiResult(
  text: json['text'] as String,
  promptVersion: (json['promptVersion'] as num?)?.toInt(),
);

Map<String, dynamic> _$AiResultToJson(_AiResult instance) => <String, dynamic>{
  'text': instance.text,
  'promptVersion': instance.promptVersion,
};
