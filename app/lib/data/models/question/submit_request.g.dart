// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubmitRequest _$SubmitRequestFromJson(Map<String, dynamic> json) =>
    _SubmitRequest(
      choiceSetId: json['choiceSetId'] as String,
      selectedChoiceKey: json['selectedChoiceKey'] as String,
      sessionUuid: json['sessionUuid'] as String?,
    );

Map<String, dynamic> _$SubmitRequestToJson(_SubmitRequest instance) =>
    <String, dynamic>{
      'choiceSetId': instance.choiceSetId,
      'selectedChoiceKey': instance.selectedChoiceKey,
      'sessionUuid': instance.sessionUuid,
    };
