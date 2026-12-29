// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'greeting_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GreetingResponse _$GreetingResponseFromJson(Map<String, dynamic> json) =>
    _GreetingResponse(
      nickname: json['nickname'] as String,
      message: json['message'] as String,
      messageType: json['messageType'] as String,
    );

Map<String, dynamic> _$GreetingResponseToJson(_GreetingResponse instance) =>
    <String, dynamic>{
      'nickname': instance.nickname,
      'message': instance.message,
      'messageType': instance.messageType,
    };
