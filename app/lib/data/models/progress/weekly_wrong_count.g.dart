// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weekly_wrong_count.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WeeklyWrongCount _$WeeklyWrongCountFromJson(Map<String, dynamic> json) =>
    _WeeklyWrongCount(
      weekStartDate: json['weekStartDate'] as String,
      remainingWrongCount: (json['remainingWrongCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$WeeklyWrongCountToJson(_WeeklyWrongCount instance) =>
    <String, dynamic>{
      'weekStartDate': instance.weekStartDate,
      'remainingWrongCount': instance.remainingWrongCount,
    };
