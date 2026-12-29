// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ox_quiz_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OxCardItem _$OxCardItemFromJson(Map<String, dynamic> json) => _OxCardItem(
  cardKey: json['cardKey'] as String,
  conceptUuid: json['conceptUuid'] as String? ?? '',
  conceptTitle: json['conceptTitle'] as String? ?? '',
  topicName: json['topicName'] as String? ?? '',
  statement: json['statement'] as String,
  isTrue: json['isTrue'] as bool? ?? false,
  reason: json['reason'] as String? ?? '',
  box: (json['box'] as num?)?.toInt(),
);

Map<String, dynamic> _$OxCardItemToJson(_OxCardItem instance) =>
    <String, dynamic>{
      'cardKey': instance.cardKey,
      'conceptUuid': instance.conceptUuid,
      'conceptTitle': instance.conceptTitle,
      'topicName': instance.topicName,
      'statement': instance.statement,
      'isTrue': instance.isTrue,
      'reason': instance.reason,
      'box': instance.box,
    };

_OxCardSetResponse _$OxCardSetResponseFromJson(Map<String, dynamic> json) =>
    _OxCardSetResponse(
      cards:
          (json['cards'] as List<dynamic>?)
              ?.map((e) => OxCardItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      dueCardCount: (json['dueCardCount'] as num?)?.toInt() ?? 0,
      newCardCount: (json['newCardCount'] as num?)?.toInt() ?? 0,
      todayAnsweredCount: (json['todayAnsweredCount'] as num?)?.toInt() ?? 0,
      dailyGoalCount: (json['dailyGoalCount'] as num?)?.toInt() ?? 0,
      hasLockedTopics: json['hasLockedTopics'] as bool? ?? false,
    );

Map<String, dynamic> _$OxCardSetResponseToJson(_OxCardSetResponse instance) =>
    <String, dynamic>{
      'cards': instance.cards,
      'dueCardCount': instance.dueCardCount,
      'newCardCount': instance.newCardCount,
      'todayAnsweredCount': instance.todayAnsweredCount,
      'dailyGoalCount': instance.dailyGoalCount,
      'hasLockedTopics': instance.hasLockedTopics,
    };

_OxAnswerRequest _$OxAnswerRequestFromJson(Map<String, dynamic> json) =>
    _OxAnswerRequest(
      cardKey: json['cardKey'] as String,
      isCorrect: json['isCorrect'] as bool,
    );

Map<String, dynamic> _$OxAnswerRequestToJson(_OxAnswerRequest instance) =>
    <String, dynamic>{
      'cardKey': instance.cardKey,
      'isCorrect': instance.isCorrect,
    };

_OxAnswerResponse _$OxAnswerResponseFromJson(Map<String, dynamic> json) =>
    _OxAnswerResponse(
      cardKey: json['cardKey'] as String,
      box: (json['box'] as num?)?.toInt() ?? 1,
      nextReviewDate: json['nextReviewDate'] == null
          ? null
          : DateTime.parse(json['nextReviewDate'] as String),
      correctStreak: (json['correctStreak'] as num?)?.toInt() ?? 0,
      todayAnsweredCount: (json['todayAnsweredCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$OxAnswerResponseToJson(_OxAnswerResponse instance) =>
    <String, dynamic>{
      'cardKey': instance.cardKey,
      'box': instance.box,
      'nextReviewDate': instance.nextReviewDate?.toIso8601String(),
      'correctStreak': instance.correctStreak,
      'todayAnsweredCount': instance.todayAnsweredCount,
    };
