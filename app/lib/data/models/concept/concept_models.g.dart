// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'concept_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConceptTopicListResponse _$ConceptTopicListResponseFromJson(
  Map<String, dynamic> json,
) => _ConceptTopicListResponse(
  isAvailable: json['isAvailable'] as bool? ?? false,
  freeTopicCount: (json['freeTopicCount'] as num?)?.toInt() ?? 2,
  topics:
      (json['topics'] as List<dynamic>?)
          ?.map((e) => ConceptTopicSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ConceptTopicListResponseToJson(
  _ConceptTopicListResponse instance,
) => <String, dynamic>{
  'isAvailable': instance.isAvailable,
  'freeTopicCount': instance.freeTopicCount,
  'topics': instance.topics,
};

_ConceptTopicSummary _$ConceptTopicSummaryFromJson(Map<String, dynamic> json) =>
    _ConceptTopicSummary(
      topicUuid: json['topicUuid'] as String,
      displayName: json['displayName'] as String,
      orderIndex: (json['orderIndex'] as num?)?.toInt() ?? 0,
      conceptCount: (json['conceptCount'] as num?)?.toInt() ?? 0,
      completedCount: (json['completedCount'] as num?)?.toInt() ?? 0,
      isLocked: json['isLocked'] as bool? ?? false,
    );

Map<String, dynamic> _$ConceptTopicSummaryToJson(
  _ConceptTopicSummary instance,
) => <String, dynamic>{
  'topicUuid': instance.topicUuid,
  'displayName': instance.displayName,
  'orderIndex': instance.orderIndex,
  'conceptCount': instance.conceptCount,
  'completedCount': instance.completedCount,
  'isLocked': instance.isLocked,
};

_ConceptListResponse _$ConceptListResponseFromJson(Map<String, dynamic> json) =>
    _ConceptListResponse(
      topicUuid: json['topicUuid'] as String,
      displayName: json['displayName'] as String,
      isLocked: json['isLocked'] as bool? ?? false,
      concepts:
          (json['concepts'] as List<dynamic>?)
              ?.map((e) => ConceptSummary.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ConceptListResponseToJson(
  _ConceptListResponse instance,
) => <String, dynamic>{
  'topicUuid': instance.topicUuid,
  'displayName': instance.displayName,
  'isLocked': instance.isLocked,
  'concepts': instance.concepts,
};

_ConceptSummary _$ConceptSummaryFromJson(Map<String, dynamic> json) =>
    _ConceptSummary(
      conceptUuid: json['conceptUuid'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String?,
      status:
          $enumDecodeNullable(
            _$ConceptStatusEnumMap,
            json['status'],
            unknownValue: ConceptStatus.notStarted,
          ) ??
          ConceptStatus.notStarted,
      checkCorrectCount: (json['checkCorrectCount'] as num?)?.toInt() ?? 0,
      checkQuestionCount: (json['checkQuestionCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ConceptSummaryToJson(_ConceptSummary instance) =>
    <String, dynamic>{
      'conceptUuid': instance.conceptUuid,
      'title': instance.title,
      'summary': instance.summary,
      'status': _$ConceptStatusEnumMap[instance.status]!,
      'checkCorrectCount': instance.checkCorrectCount,
      'checkQuestionCount': instance.checkQuestionCount,
    };

const _$ConceptStatusEnumMap = {
  ConceptStatus.notStarted: 'NOT_STARTED',
  ConceptStatus.read: 'READ',
  ConceptStatus.solved: 'SOLVED',
};

_ConceptDetailResponse _$ConceptDetailResponseFromJson(
  Map<String, dynamic> json,
) => _ConceptDetailResponse(
  conceptUuid: json['conceptUuid'] as String,
  topicUuid: json['topicUuid'] as String,
  title: json['title'] as String,
  summary: json['summary'] as String?,
  coreMd: json['coreMd'] as String?,
  detailSections:
      (json['detailSections'] as List<dynamic>?)
          ?.map((e) => ConceptDetailSection.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  previousConceptUuid: json['previousConceptUuid'] as String?,
  nextConceptUuid: json['nextConceptUuid'] as String?,
  lastMode:
      $enumDecodeNullable(
        _$ConceptStudyModeEnumMap,
        json['lastMode'],
        unknownValue: ConceptStudyMode.read,
      ) ??
      ConceptStudyMode.read,
  lastDepth:
      $enumDecodeNullable(
        _$ConceptReadingDepthEnumMap,
        json['lastDepth'],
        unknownValue: ConceptReadingDepth.core,
      ) ??
      ConceptReadingDepth.core,
  isRead: json['isRead'] as bool? ?? false,
  checkCorrectCount: (json['checkCorrectCount'] as num?)?.toInt() ?? 0,
  relatedQuestionUuids:
      (json['relatedQuestionUuids'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
);

Map<String, dynamic> _$ConceptDetailResponseToJson(
  _ConceptDetailResponse instance,
) => <String, dynamic>{
  'conceptUuid': instance.conceptUuid,
  'topicUuid': instance.topicUuid,
  'title': instance.title,
  'summary': instance.summary,
  'coreMd': instance.coreMd,
  'detailSections': instance.detailSections,
  'previousConceptUuid': instance.previousConceptUuid,
  'nextConceptUuid': instance.nextConceptUuid,
  'lastMode': _$ConceptStudyModeEnumMap[instance.lastMode]!,
  'lastDepth': _$ConceptReadingDepthEnumMap[instance.lastDepth]!,
  'isRead': instance.isRead,
  'checkCorrectCount': instance.checkCorrectCount,
  'relatedQuestionUuids': instance.relatedQuestionUuids,
};

const _$ConceptStudyModeEnumMap = {
  ConceptStudyMode.read: 'READ',
  ConceptStudyMode.solve: 'SOLVE',
};

const _$ConceptReadingDepthEnumMap = {
  ConceptReadingDepth.core: 'CORE',
  ConceptReadingDepth.detail: 'DETAIL',
};

_ConceptDetailSection _$ConceptDetailSectionFromJson(
  Map<String, dynamic> json,
) => _ConceptDetailSection(
  anchor: json['anchor'] as String,
  title: json['title'] as String,
  bodyMd: json['bodyMd'] as String? ?? '',
);

Map<String, dynamic> _$ConceptDetailSectionToJson(
  _ConceptDetailSection instance,
) => <String, dynamic>{
  'anchor': instance.anchor,
  'title': instance.title,
  'bodyMd': instance.bodyMd,
};

_ConceptCheckQuestionResponse _$ConceptCheckQuestionResponseFromJson(
  Map<String, dynamic> json,
) => _ConceptCheckQuestionResponse(
  questionUuid: json['questionUuid'] as String,
  sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
  stem: json['stem'] as String,
  stemSql: json['stemSql'] as String?,
  choices:
      (json['choices'] as List<dynamic>?)
          ?.map(
            (e) =>
                ConceptCheckChoiceResponse.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$ConceptCheckQuestionResponseToJson(
  _ConceptCheckQuestionResponse instance,
) => <String, dynamic>{
  'questionUuid': instance.questionUuid,
  'sortOrder': instance.sortOrder,
  'stem': instance.stem,
  'stemSql': instance.stemSql,
  'choices': instance.choices,
};

_ConceptCheckChoiceResponse _$ConceptCheckChoiceResponseFromJson(
  Map<String, dynamic> json,
) => _ConceptCheckChoiceResponse(
  choiceKey: json['choiceKey'] as String,
  body: json['body'] as String,
);

Map<String, dynamic> _$ConceptCheckChoiceResponseToJson(
  _ConceptCheckChoiceResponse instance,
) => <String, dynamic>{'choiceKey': instance.choiceKey, 'body': instance.body};

_ConceptCheckAnswerRequest _$ConceptCheckAnswerRequestFromJson(
  Map<String, dynamic> json,
) => _ConceptCheckAnswerRequest(choiceKey: json['choiceKey'] as String);

Map<String, dynamic> _$ConceptCheckAnswerRequestToJson(
  _ConceptCheckAnswerRequest instance,
) => <String, dynamic>{'choiceKey': instance.choiceKey};

_ConceptCheckAnswerResponse _$ConceptCheckAnswerResponseFromJson(
  Map<String, dynamic> json,
) => _ConceptCheckAnswerResponse(
  isCorrect: json['isCorrect'] as bool? ?? false,
  correctKey: json['correctKey'] as String,
  explanation: json['explanation'] as String? ?? '',
  rereadAnchor: json['rereadAnchor'] as String? ?? '',
  rationaleByChoiceKey:
      (json['rationaleByChoiceKey'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const {},
  checkCorrectCount: (json['checkCorrectCount'] as num?)?.toInt() ?? 0,
  checkSolvedCount: (json['checkSolvedCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ConceptCheckAnswerResponseToJson(
  _ConceptCheckAnswerResponse instance,
) => <String, dynamic>{
  'isCorrect': instance.isCorrect,
  'correctKey': instance.correctKey,
  'explanation': instance.explanation,
  'rereadAnchor': instance.rereadAnchor,
  'rationaleByChoiceKey': instance.rationaleByChoiceKey,
  'checkCorrectCount': instance.checkCorrectCount,
  'checkSolvedCount': instance.checkSolvedCount,
};

_ConceptProgressRequest _$ConceptProgressRequestFromJson(
  Map<String, dynamic> json,
) => _ConceptProgressRequest(
  isRead: json['isRead'] as bool?,
  lastMode: $enumDecodeNullable(_$ConceptStudyModeEnumMap, json['lastMode']),
  lastDepth: $enumDecodeNullable(
    _$ConceptReadingDepthEnumMap,
    json['lastDepth'],
  ),
);

Map<String, dynamic> _$ConceptProgressRequestToJson(
  _ConceptProgressRequest instance,
) => <String, dynamic>{
  'isRead': instance.isRead,
  'lastMode': _$ConceptStudyModeEnumMap[instance.lastMode],
  'lastDepth': _$ConceptReadingDepthEnumMap[instance.lastDepth],
};
