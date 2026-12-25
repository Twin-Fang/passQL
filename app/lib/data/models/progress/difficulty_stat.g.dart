// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'difficulty_stat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DifficultyStat _$DifficultyStatFromJson(Map<String, dynamic> json) =>
    _DifficultyStat(
      difficulty: (json['difficulty'] as num).toInt(),
      solvedCount: (json['solvedCount'] as num?)?.toInt() ?? 0,
      correctRate: (json['correctRate'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$DifficultyStatToJson(_DifficultyStat instance) =>
    <String, dynamic>{
      'difficulty': instance.difficulty,
      'solvedCount': instance.solvedCount,
      'correctRate': instance.correctRate,
    };
