// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_plan_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MemberPlanResponse _$MemberPlanResponseFromJson(Map<String, dynamic> json) =>
    _MemberPlanResponse(
      isBillingEnabled: json['isBillingEnabled'] as bool? ?? false,
      plan:
          $enumDecodeNullable(
            _$MemberPlanTypeEnumMap,
            json['plan'],
            unknownValue: MemberPlanType.free,
          ) ??
          MemberPlanType.free,
      proExpiresAt: json['proExpiresAt'] == null
          ? null
          : DateTime.parse(json['proExpiresAt'] as String),
      todayRandomSolvedCount:
          (json['todayRandomSolvedCount'] as num?)?.toInt() ?? 0,
      dailyFreeLimit: (json['dailyFreeLimit'] as num?)?.toInt() ?? 0,
      todayFreeLimit: (json['todayFreeLimit'] as num?)?.toInt() ?? 0,
      dailyBonus: json['dailyBonus'] == null
          ? const DailyFreeBonus()
          : DailyFreeBonus.fromJson(json['dailyBonus'] as Map<String, dynamic>),
      purchasableUntil: json['purchasableUntil'] == null
          ? null
          : DateTime.parse(json['purchasableUntil'] as String),
      passOptions:
          (json['passOptions'] as List<dynamic>?)
              ?.map((e) => PassOption.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PassOption>[],
      lastPurchasedAt: json['lastPurchasedAt'] == null
          ? null
          : DateTime.parse(json['lastPurchasedAt'] as String),
      lastOrderId: json['lastOrderId'] as String?,
    );

Map<String, dynamic> _$MemberPlanResponseToJson(_MemberPlanResponse instance) =>
    <String, dynamic>{
      'isBillingEnabled': instance.isBillingEnabled,
      'plan': _$MemberPlanTypeEnumMap[instance.plan]!,
      'proExpiresAt': instance.proExpiresAt?.toIso8601String(),
      'todayRandomSolvedCount': instance.todayRandomSolvedCount,
      'dailyFreeLimit': instance.dailyFreeLimit,
      'todayFreeLimit': instance.todayFreeLimit,
      'dailyBonus': instance.dailyBonus,
      'purchasableUntil': instance.purchasableUntil?.toIso8601String(),
      'passOptions': instance.passOptions,
      'lastPurchasedAt': instance.lastPurchasedAt?.toIso8601String(),
      'lastOrderId': instance.lastOrderId,
    };

const _$MemberPlanTypeEnumMap = {
  MemberPlanType.free: 'FREE',
  MemberPlanType.pro: 'PRO',
};

_DailyFreeBonus _$DailyFreeBonusFromJson(Map<String, dynamic> json) =>
    _DailyFreeBonus(
      isDailySetCompletionEarned:
          json['isDailySetCompletionEarned'] as bool? ?? false,
      isDailySetAccuracyEarned:
          json['isDailySetAccuracyEarned'] as bool? ?? false,
      adBonusUsedCount: (json['adBonusUsedCount'] as num?)?.toInt() ?? 0,
      adBonusMaxCount: (json['adBonusMaxCount'] as num?)?.toInt() ?? 0,
      bonusQuestionCount: (json['bonusQuestionCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$DailyFreeBonusToJson(_DailyFreeBonus instance) =>
    <String, dynamic>{
      'isDailySetCompletionEarned': instance.isDailySetCompletionEarned,
      'isDailySetAccuracyEarned': instance.isDailySetAccuracyEarned,
      'adBonusUsedCount': instance.adBonusUsedCount,
      'adBonusMaxCount': instance.adBonusMaxCount,
      'bonusQuestionCount': instance.bonusQuestionCount,
    };

_PassOption _$PassOptionFromJson(Map<String, dynamic> json) => _PassOption(
  productId: json['productId'] as String,
  durationDays: (json['durationDays'] as num).toInt(),
  expiresAtIfPurchased: DateTime.parse(json['expiresAtIfPurchased'] as String),
);

Map<String, dynamic> _$PassOptionToJson(_PassOption instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'durationDays': instance.durationDays,
      'expiresAtIfPurchased': instance.expiresAtIfPurchased.toIso8601String(),
    };
