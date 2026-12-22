import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../logging/app_logger.dart';

/// UMP(GDPR) 동의: 정보 갱신 > 필요할 때만 양식 > 광고 요청 가능 판정, 설정의 개인정보 옵션
/// 대상 지역이 아니면 양식 없이 통과. 실패는 로그만 남기고 앱은 그대로 진행
abstract final class UmpConsent {
  // 동의 정보 갱신 응답 대기 최대 시간 (양식을 보는 시간은 제한 없음)
  static const _updateTimeout = Duration(seconds: 10);

  // EEA 양식 확인용 (릴리스 제외): --dart-define=UMP_DEBUG_EEA=true
  static const _isEeaDebugRequested = bool.fromEnvironment('UMP_DEBUG_EEA');

  static Future<void>? _gathering;

  /// 동시 호출 시 양식 1회만. 갱신 실패면 다음 호출에서 다시 시도
  static Future<void> gather() =>
      _gathering ??= _updateAndShowForm().then((isUpdated) {
        if (!isUpdated) _gathering = null;
      });

  /// 지난 세션 동의가 있으면 갱신 실패에도 true. 모르면 요청하지 않음
  static Future<bool> canRequestAds() async {
    try {
      return await ConsentInformation.instance.canRequestAds();
    } catch (error) {
      AppLogger.warn('ads consent', 'consent status failed : $error');
      return false;
    }
  }

  /// 설정에 '광고 개인정보' 진입점을 둘 지역인지 (UMP 필수 요건)
  static Future<bool> isPrivacyOptionsRequired() async {
    await gather();
    try {
      final status = await ConsentInformation.instance
          .getPrivacyOptionsRequirementStatus();
      return status == PrivacyOptionsRequirementStatus.required;
    } catch (error) {
      AppLogger.warn('ads consent', 'privacy options status failed : $error');
      return false;
    }
  }

  static Future<void> showPrivacyOptions() async {
    try {
      await ConsentForm.showPrivacyOptionsForm((formError) {
        if (formError != null) {
          AppLogger.warn(
            'ads consent',
            'privacy options form failed : ${formError.message}',
          );
        }
      });
    } catch (error) {
      AppLogger.warn('ads consent', 'privacy options form threw : $error');
    }
  }

  static Future<bool> _updateAndShowForm() async {
    try {
      final updated = Completer<bool>();
      ConsentInformation.instance.requestConsentInfoUpdate(
        ConsentRequestParameters(
          consentDebugSettings: !kReleaseMode && _isEeaDebugRequested
              ? ConsentDebugSettings(
                  debugGeography: DebugGeography.debugGeographyEea,
                )
              : null,
        ),
        () => updated.complete(true),
        (error) {
          AppLogger.warn(
            'ads consent',
            'consent info update failed : ${error.message}',
          );
          updated.complete(false);
        },
      );
      final isUpdated = await updated.future.timeout(
        _updateTimeout,
        onTimeout: () => false,
      );
      if (!isUpdated) return false;

      final closed = Completer<void>();
      await ConsentForm.loadAndShowConsentFormIfRequired((formError) {
        if (formError != null) {
          AppLogger.warn(
            'ads consent',
            'consent form failed : ${formError.message}',
          );
        }
        closed.complete();
      });
      await closed.future;
      return true;
    } catch (error) {
      AppLogger.warn('ads consent', 'consent gathering threw : $error');
      return false;
    }
  }
}
