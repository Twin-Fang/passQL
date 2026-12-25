// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'play_verify_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlayVerifyRequest _$PlayVerifyRequestFromJson(Map<String, dynamic> json) =>
    _PlayVerifyRequest(
      productId: json['productId'] as String,
      purchaseToken: json['purchaseToken'] as String,
    );

Map<String, dynamic> _$PlayVerifyRequestToJson(_PlayVerifyRequest instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'purchaseToken': instance.purchaseToken,
    };
