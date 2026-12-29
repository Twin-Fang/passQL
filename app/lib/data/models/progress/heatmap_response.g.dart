// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'heatmap_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HeatmapEntry _$HeatmapEntryFromJson(Map<String, dynamic> json) =>
    _HeatmapEntry(
      date: json['date'] as String,
      solvedCount: (json['solvedCount'] as num).toInt(),
      correctCount: (json['correctCount'] as num).toInt(),
    );

Map<String, dynamic> _$HeatmapEntryToJson(_HeatmapEntry instance) =>
    <String, dynamic>{
      'date': instance.date,
      'solvedCount': instance.solvedCount,
      'correctCount': instance.correctCount,
    };

_HeatmapResponse _$HeatmapResponseFromJson(Map<String, dynamic> json) =>
    _HeatmapResponse(
      entries:
          (json['entries'] as List<dynamic>?)
              ?.map((e) => HeatmapEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$HeatmapResponseToJson(_HeatmapResponse instance) =>
    <String, dynamic>{'entries': instance.entries};
