// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_bookmark_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuestionBookmarkItem _$QuestionBookmarkItemFromJson(
  Map<String, dynamic> json,
) => _QuestionBookmarkItem(
  questionUuid: json['questionUuid'] as String,
  stemPreview: json['stemPreview'] as String,
  topicName: json['topicName'] as String?,
  subject:
      $enumDecodeNullable(
        _$MockExamSubjectEnumMap,
        json['subject'],
        unknownValue: MockExamSubject.unknown,
      ) ??
      MockExamSubject.unknown,
  bookmarkedAt: json['bookmarkedAt'] == null
      ? null
      : DateTime.parse(json['bookmarkedAt'] as String),
);

Map<String, dynamic> _$QuestionBookmarkItemToJson(
  _QuestionBookmarkItem instance,
) => <String, dynamic>{
  'questionUuid': instance.questionUuid,
  'stemPreview': instance.stemPreview,
  'topicName': instance.topicName,
  'subject': _$MockExamSubjectEnumMap[instance.subject]!,
  'bookmarkedAt': instance.bookmarkedAt?.toIso8601String(),
};

const _$MockExamSubjectEnumMap = {
  MockExamSubject.subjectOne: 'SUBJECT_ONE',
  MockExamSubject.subjectTwo: 'SUBJECT_TWO',
  MockExamSubject.unknown: 'unknown',
};

_QuestionBookmarksResponse _$QuestionBookmarksResponseFromJson(
  Map<String, dynamic> json,
) => _QuestionBookmarksResponse(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => QuestionBookmarkItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
  page: (json['page'] as num?)?.toInt() ?? 0,
  hasNext: json['hasNext'] as bool? ?? false,
);

Map<String, dynamic> _$QuestionBookmarksResponseToJson(
  _QuestionBookmarksResponse instance,
) => <String, dynamic>{
  'items': instance.items,
  'totalCount': instance.totalCount,
  'page': instance.page,
  'hasNext': instance.hasNext,
};

_QuestionBookmarkStatusResponse _$QuestionBookmarkStatusResponseFromJson(
  Map<String, dynamic> json,
) => _QuestionBookmarkStatusResponse(
  questionUuid: json['questionUuid'] as String,
  isBookmarked: json['isBookmarked'] as bool? ?? false,
);

Map<String, dynamic> _$QuestionBookmarkStatusResponseToJson(
  _QuestionBookmarkStatusResponse instance,
) => <String, dynamic>{
  'questionUuid': instance.questionUuid,
  'isBookmarked': instance.isBookmarked,
};

_QuestionBookmarkPracticeSetResponse
_$QuestionBookmarkPracticeSetResponseFromJson(Map<String, dynamic> json) =>
    _QuestionBookmarkPracticeSetResponse(
      questionUuids:
          (json['questionUuids'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$QuestionBookmarkPracticeSetResponseToJson(
  _QuestionBookmarkPracticeSetResponse instance,
) => <String, dynamic>{'questionUuids': instance.questionUuids};
