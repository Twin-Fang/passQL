// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mock_exam_sheet.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MockExamSheetResponse _$MockExamSheetResponseFromJson(
  Map<String, dynamic> json,
) => _MockExamSheetResponse(
  attemptUuid: json['attemptUuid'] as String,
  roundUuid: json['roundUuid'] as String,
  roundNumber: (json['roundNumber'] as num).toInt(),
  title: json['title'] as String,
  status: $enumDecode(
    _$MockExamAttemptStatusEnumMap,
    json['status'],
    unknownValue: MockExamAttemptStatus.unknown,
  ),
  remainingSeconds: (json['remainingSeconds'] as num).toInt(),
  questions:
      (json['questions'] as List<dynamic>?)
          ?.map(
            (e) => MockExamSheetQuestion.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$MockExamSheetResponseToJson(
  _MockExamSheetResponse instance,
) => <String, dynamic>{
  'attemptUuid': instance.attemptUuid,
  'roundUuid': instance.roundUuid,
  'roundNumber': instance.roundNumber,
  'title': instance.title,
  'status': _$MockExamAttemptStatusEnumMap[instance.status]!,
  'remainingSeconds': instance.remainingSeconds,
  'questions': instance.questions,
};

const _$MockExamAttemptStatusEnumMap = {
  MockExamAttemptStatus.inProgress: 'IN_PROGRESS',
  MockExamAttemptStatus.submitted: 'SUBMITTED',
  MockExamAttemptStatus.unknown: 'unknown',
};

_MockExamSheetQuestion _$MockExamSheetQuestionFromJson(
  Map<String, dynamic> json,
) => _MockExamSheetQuestion(
  questionNumber: (json['questionNumber'] as num).toInt(),
  subject: $enumDecode(
    _$MockExamSubjectEnumMap,
    json['subject'],
    unknownValue: MockExamSubject.unknown,
  ),
  topicName: json['topicName'] as String?,
  stem: json['stem'] as String,
  figureSvg: json['figureSvg'] as String?,
  schemaDisplay: json['schemaDisplay'] as String?,
  schemaTables:
      (json['schemaTables'] as List<dynamic>?)
          ?.map((e) => QuestionSchemaTable.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  choices:
      (json['choices'] as List<dynamic>?)
          ?.map((e) => MockExamChoice.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  selectedChoiceKey: json['selectedChoiceKey'] as String?,
  isFlagged: json['isFlagged'] as bool? ?? false,
);

Map<String, dynamic> _$MockExamSheetQuestionToJson(
  _MockExamSheetQuestion instance,
) => <String, dynamic>{
  'questionNumber': instance.questionNumber,
  'subject': _$MockExamSubjectEnumMap[instance.subject]!,
  'topicName': instance.topicName,
  'stem': instance.stem,
  'figureSvg': instance.figureSvg,
  'schemaDisplay': instance.schemaDisplay,
  'schemaTables': instance.schemaTables,
  'choices': instance.choices,
  'selectedChoiceKey': instance.selectedChoiceKey,
  'isFlagged': instance.isFlagged,
};

const _$MockExamSubjectEnumMap = {
  MockExamSubject.subjectOne: 'SUBJECT_ONE',
  MockExamSubject.subjectTwo: 'SUBJECT_TWO',
  MockExamSubject.unknown: 'unknown',
};

_MockExamChoice _$MockExamChoiceFromJson(Map<String, dynamic> json) =>
    _MockExamChoice(
      key: json['key'] as String,
      kind: json['kind'] as String,
      body: json['body'] as String,
      isCorrect: json['isCorrect'] as bool?,
      rationale: json['rationale'] as String?,
    );

Map<String, dynamic> _$MockExamChoiceToJson(_MockExamChoice instance) =>
    <String, dynamic>{
      'key': instance.key,
      'kind': instance.kind,
      'body': instance.body,
      'isCorrect': instance.isCorrect,
      'rationale': instance.rationale,
    };

_MockExamAnswerSaveRequest _$MockExamAnswerSaveRequestFromJson(
  Map<String, dynamic> json,
) => _MockExamAnswerSaveRequest(
  selectedChoiceKey: json['selectedChoiceKey'] as String?,
  isFlagged: json['isFlagged'] as bool,
);

Map<String, dynamic> _$MockExamAnswerSaveRequestToJson(
  _MockExamAnswerSaveRequest instance,
) => <String, dynamic>{
  'selectedChoiceKey': instance.selectedChoiceKey,
  'isFlagged': instance.isFlagged,
};

_MockExamAnswerSaveResponse _$MockExamAnswerSaveResponseFromJson(
  Map<String, dynamic> json,
) => _MockExamAnswerSaveResponse(
  questionNumber: (json['questionNumber'] as num).toInt(),
  remainingSeconds: (json['remainingSeconds'] as num).toInt(),
);

Map<String, dynamic> _$MockExamAnswerSaveResponseToJson(
  _MockExamAnswerSaveResponse instance,
) => <String, dynamic>{
  'questionNumber': instance.questionNumber,
  'remainingSeconds': instance.remainingSeconds,
};

_MockExamSubmitRequest _$MockExamSubmitRequestFromJson(
  Map<String, dynamic> json,
) => _MockExamSubmitRequest(
  answers:
      (json['answers'] as List<dynamic>?)
          ?.map((e) => MockExamAnswerEntry.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$MockExamSubmitRequestToJson(
  _MockExamSubmitRequest instance,
) => <String, dynamic>{'answers': instance.answers};

_MockExamAnswerEntry _$MockExamAnswerEntryFromJson(Map<String, dynamic> json) =>
    _MockExamAnswerEntry(
      questionNumber: (json['questionNumber'] as num).toInt(),
      selectedChoiceKey: json['selectedChoiceKey'] as String?,
      isFlagged: json['isFlagged'] as bool? ?? false,
    );

Map<String, dynamic> _$MockExamAnswerEntryToJson(
  _MockExamAnswerEntry instance,
) => <String, dynamic>{
  'questionNumber': instance.questionNumber,
  'selectedChoiceKey': instance.selectedChoiceKey,
  'isFlagged': instance.isFlagged,
};
