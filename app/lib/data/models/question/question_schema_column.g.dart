// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_schema_column.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuestionSchemaColumn _$QuestionSchemaColumnFromJson(
  Map<String, dynamic> json,
) => _QuestionSchemaColumn(
  name: json['name'] as String,
  type: json['type'] as String? ?? '',
  isPrimaryKey: json['isPrimaryKey'] as bool? ?? false,
  isForeignKey: json['isForeignKey'] as bool? ?? false,
);

Map<String, dynamic> _$QuestionSchemaColumnToJson(
  _QuestionSchemaColumn instance,
) => <String, dynamic>{
  'name': instance.name,
  'type': instance.type,
  'isPrimaryKey': instance.isPrimaryKey,
  'isForeignKey': instance.isForeignKey,
};
