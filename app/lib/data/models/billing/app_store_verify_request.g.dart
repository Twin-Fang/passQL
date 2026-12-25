// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_store_verify_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppStoreVerifyRequest _$AppStoreVerifyRequestFromJson(
  Map<String, dynamic> json,
) => _AppStoreVerifyRequest(
  productId: json['productId'] as String,
  signedTransaction: json['signedTransaction'] as String,
);

Map<String, dynamic> _$AppStoreVerifyRequestToJson(
  _AppStoreVerifyRequest instance,
) => <String, dynamic>{
  'productId': instance.productId,
  'signedTransaction': instance.signedTransaction,
};
