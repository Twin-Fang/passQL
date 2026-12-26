// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppPlatformVersionPolicy _$AppPlatformVersionPolicyFromJson(
  Map<String, dynamic> json,
) => _AppPlatformVersionPolicy(
  minimumVersion: json['minimumVersion'] as String? ?? '0.0.0',
  recommendedVersion: json['recommendedVersion'] as String? ?? '0.0.0',
  storeUrl: json['storeUrl'] as String?,
);

Map<String, dynamic> _$AppPlatformVersionPolicyToJson(
  _AppPlatformVersionPolicy instance,
) => <String, dynamic>{
  'minimumVersion': instance.minimumVersion,
  'recommendedVersion': instance.recommendedVersion,
  'storeUrl': instance.storeUrl,
};

_AppMaintenanceStatus _$AppMaintenanceStatusFromJson(
  Map<String, dynamic> json,
) => _AppMaintenanceStatus(
  isUnderMaintenance: json['isUnderMaintenance'] as bool? ?? false,
  message: json['message'] as String? ?? '',
);

Map<String, dynamic> _$AppMaintenanceStatusToJson(
  _AppMaintenanceStatus instance,
) => <String, dynamic>{
  'isUnderMaintenance': instance.isUnderMaintenance,
  'message': instance.message,
};

_AppNotice _$AppNoticeFromJson(Map<String, dynamic> json) => _AppNotice(
  noticeUuid: json['noticeUuid'] as String,
  title: json['title'] as String,
  body: json['body'] as String,
  isImportant: json['isImportant'] as bool? ?? false,
  publishedAt: json['publishedAt'] == null
      ? null
      : DateTime.parse(json['publishedAt'] as String),
);

Map<String, dynamic> _$AppNoticeToJson(_AppNotice instance) =>
    <String, dynamic>{
      'noticeUuid': instance.noticeUuid,
      'title': instance.title,
      'body': instance.body,
      'isImportant': instance.isImportant,
      'publishedAt': instance.publishedAt?.toIso8601String(),
    };

_BusinessInfo _$BusinessInfoFromJson(Map<String, dynamic> json) =>
    _BusinessInfo(
      companyName: json['companyName'] as String?,
      representativeName: json['representativeName'] as String?,
      registrationNumber: json['registrationNumber'] as String?,
      contactEmail: json['contactEmail'] as String?,
      mailOrderSalesNumber: json['mailOrderSalesNumber'] as String?,
    );

Map<String, dynamic> _$BusinessInfoToJson(_BusinessInfo instance) =>
    <String, dynamic>{
      'companyName': instance.companyName,
      'representativeName': instance.representativeName,
      'registrationNumber': instance.registrationNumber,
      'contactEmail': instance.contactEmail,
      'mailOrderSalesNumber': instance.mailOrderSalesNumber,
    };

_AppConfig _$AppConfigFromJson(Map<String, dynamic> json) => _AppConfig(
  ios: json['ios'] == null
      ? const AppPlatformVersionPolicy()
      : AppPlatformVersionPolicy.fromJson(json['ios'] as Map<String, dynamic>),
  android: json['android'] == null
      ? const AppPlatformVersionPolicy()
      : AppPlatformVersionPolicy.fromJson(
          json['android'] as Map<String, dynamic>,
        ),
  maintenance: json['maintenance'] == null
      ? const AppMaintenanceStatus()
      : AppMaintenanceStatus.fromJson(
          json['maintenance'] as Map<String, dynamic>,
        ),
  notices:
      (json['notices'] as List<dynamic>?)
          ?.map((e) => AppNotice.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  isAndroidBillingEnabled: json['isAndroidBillingEnabled'] as bool? ?? false,
  businessInfo: json['businessInfo'] == null
      ? const BusinessInfo()
      : BusinessInfo.fromJson(json['businessInfo'] as Map<String, dynamic>),
  isLockScreenEnabled: json['isLockScreenEnabled'] as bool? ?? false,
  lockScreenDefaultIntervalMinutes:
      (json['lockScreenDefaultIntervalMinutes'] as num?)?.toInt() ?? 30,
  isLockScreenExecutableIncluded:
      json['isLockScreenExecutableIncluded'] as bool? ?? true,
);

Map<String, dynamic> _$AppConfigToJson(
  _AppConfig instance,
) => <String, dynamic>{
  'ios': instance.ios,
  'android': instance.android,
  'maintenance': instance.maintenance,
  'notices': instance.notices,
  'isAndroidBillingEnabled': instance.isAndroidBillingEnabled,
  'businessInfo': instance.businessInfo,
  'isLockScreenEnabled': instance.isLockScreenEnabled,
  'lockScreenDefaultIntervalMinutes': instance.lockScreenDefaultIntervalMinutes,
  'isLockScreenExecutableIncluded': instance.isLockScreenExecutableIncluded,
};
