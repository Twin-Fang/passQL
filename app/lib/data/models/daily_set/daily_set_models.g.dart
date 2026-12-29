// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_set_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DailySetTodayResponse _$DailySetTodayResponseFromJson(
  Map<String, dynamic> json,
) => _DailySetTodayResponse(
  questions:
      (json['questions'] as List<dynamic>?)
          ?.map((e) => QuestionSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  alreadyCompleted: json['alreadyCompleted'] as bool? ?? false,
  correctCount: (json['correctCount'] as num?)?.toInt(),
  results: (json['results'] as List<dynamic>?)?.map((e) => e as bool?).toList(),
  answeredResults: (json['answeredResults'] as List<dynamic>?)
      ?.map((e) => e as bool?)
      .toList(),
  challengeDate: json['challengeDate'] as String?,
);

Map<String, dynamic> _$DailySetTodayResponseToJson(
  _DailySetTodayResponse instance,
) => <String, dynamic>{
  'questions': instance.questions,
  'alreadyCompleted': instance.alreadyCompleted,
  'correctCount': instance.correctCount,
  'results': instance.results,
  'answeredResults': instance.answeredResults,
  'challengeDate': instance.challengeDate,
};

_DailySetCompleteResponse _$DailySetCompleteResponseFromJson(
  Map<String, dynamic> json,
) => _DailySetCompleteResponse(
  correctCount: (json['correctCount'] as num).toInt(),
  rank: (json['rank'] as num).toInt(),
  totalParticipants: (json['totalParticipants'] as num).toInt(),
);

Map<String, dynamic> _$DailySetCompleteResponseToJson(
  _DailySetCompleteResponse instance,
) => <String, dynamic>{
  'correctCount': instance.correctCount,
  'rank': instance.rank,
  'totalParticipants': instance.totalParticipants,
};

_LeaderboardEntry _$LeaderboardEntryFromJson(Map<String, dynamic> json) =>
    _LeaderboardEntry(
      rank: (json['rank'] as num).toInt(),
      nickname: json['nickname'] as String,
      correctCount: (json['correctCount'] as num).toInt(),
    );

Map<String, dynamic> _$LeaderboardEntryToJson(_LeaderboardEntry instance) =>
    <String, dynamic>{
      'rank': instance.rank,
      'nickname': instance.nickname,
      'correctCount': instance.correctCount,
    };

_LeaderboardResponse _$LeaderboardResponseFromJson(Map<String, dynamic> json) =>
    _LeaderboardResponse(
      date: json['date'] as String?,
      entries:
          (json['entries'] as List<dynamic>?)
              ?.map((e) => LeaderboardEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      myEntry: json['myEntry'] == null
          ? null
          : LeaderboardEntry.fromJson(json['myEntry'] as Map<String, dynamic>),
      totalParticipants: (json['totalParticipants'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$LeaderboardResponseToJson(
  _LeaderboardResponse instance,
) => <String, dynamic>{
  'date': instance.date,
  'entries': instance.entries,
  'myEntry': instance.myEntry,
  'totalParticipants': instance.totalParticipants,
};
