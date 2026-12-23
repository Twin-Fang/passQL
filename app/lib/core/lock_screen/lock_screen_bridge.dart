import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logging/app_logger.dart';
import '../utils/question_difficulty.dart';

/// 잠금화면 > 앱 이동 경로 (네이티브 LockScreenRoutes.kt 와 같은 값)
abstract final class LockScreenRoutes {
  static const String creditReward = 'credit_reward';
  static const String passSheet = 'pass_sheet';
  static const String settings = 'settings_lock_screen';
  static const String _questionPrefix = 'question:';
  static const String _discussionPrefix = 'discussion:';

  static String question(String questionUuid) =>
      '$_questionPrefix$questionUuid';

  /// 문제별 의견 목록 (잠금화면 "토론 보기")
  static String discussion(String questionUuid) =>
      '$_discussionPrefix$questionUuid';

  /// `question:<uuid>` 이면 uuid, 아니면 null
  static String? questionUuidOf(String route) =>
      _uuidAfterPrefix(route, _questionPrefix);

  /// `discussion:<uuid>` 이면 uuid, 아니면 null
  static String? discussionQuestionUuidOf(String route) =>
      _uuidAfterPrefix(route, _discussionPrefix);

  static String? _uuidAfterPrefix(String route, String prefix) =>
      route.startsWith(prefix) ? route.substring(prefix.length) : null;
}

/// 잠금화면 필수 권한 3개: 다른 앱 위에 표시, 알림, 배터리 최적화 제외(제한 없음)
@immutable
class LockScreenPermissionStatus {
  const LockScreenPermissionStatus({
    required this.canDrawOverlays,
    required this.hasNotificationPermission,
    required this.isIgnoringBatteryOptimizations,
  });

  static const LockScreenPermissionStatus none = LockScreenPermissionStatus(
    canDrawOverlays: false,
    hasNotificationPermission: false,
    isIgnoringBatteryOptimizations: false,
  );

  final bool canDrawOverlays;
  final bool hasNotificationPermission;
  final bool isIgnoringBatteryOptimizations;

  /// 필수 3개 모두 켜짐 (켜기·"권한 필요" 판정 기준)
  bool get hasRequiredPermissions =>
      canDrawOverlays &&
      hasNotificationPermission &&
      isIgnoringBatteryOptimizations;

  factory LockScreenPermissionStatus.fromMap(Map<Object?, Object?> map) =>
      LockScreenPermissionStatus(
        canDrawOverlays: map['canDrawOverlays'] == true,
        hasNotificationPermission: map['hasNotificationPermission'] == true,
        isIgnoringBatteryOptimizations:
            map['isIgnoringBatteryOptimizations'] == true,
      );
}

/// 잠금화면 설정 (원본은 네이티브 SharedPreferences)
@immutable
class LockScreenSettings {
  const LockScreenSettings({
    required this.isEnabled,
    required this.intervalMinutes,
    required this.isExecutableExcluded,
    required this.maxDifficulty,
    this.isServiceRunning = false,
    this.pausedUntil,
  });

  static const LockScreenSettings disabled = LockScreenSettings(
    isEnabled: false,
    intervalMinutes: 30,
    isExecutableExcluded: false,
    maxDifficulty: defaultLockScreenMaxDifficulty,
  );

  final bool isEnabled;

  /// 상태 알림 서비스가 돌고 있음 (읽은 시점 기준, 강제 중지 뒤에는 켜짐이어도 false)
  final bool isServiceRunning;

  /// 마지막 표시 후 최소 간격 (분, 0 = 매번)
  final int intervalMinutes;

  /// true = 객관식만
  final bool isExecutableExcluded;

  /// 낼 문제 난이도 상한 (2 쉬움만, 3 보통까지, 5 전체)
  final int maxDifficulty;

  /// 알림 "1시간 쉬기" 끝 시각 (쉬지 않으면 null, 읽은 시점 기준)
  final DateTime? pausedUntil;

  factory LockScreenSettings.fromMap(Map<Object?, Object?> map) =>
      LockScreenSettings(
        isEnabled: map['isEnabled'] == true,
        isServiceRunning: map['isServiceRunning'] == true,
        intervalMinutes:
            (map['intervalMinutes'] as int?) ?? disabled.intervalMinutes,
        isExecutableExcluded: map['isExecutableExcluded'] == true,
        maxDifficulty:
            (map['maxDifficulty'] as int?) ?? defaultLockScreenMaxDifficulty,
        pausedUntil: _toPausedUntil(map['pauseUntilMillis']),
      );

  // 네이티브 pauseUntilMillis (epoch 밀리초, 0 = 쉬지 않음) > 시각
  static DateTime? _toPausedUntil(Object? pauseUntilMillis) =>
      pauseUntilMillis is int && pauseUntilMillis > 0
      ? DateTime.fromMillisecondsSinceEpoch(pauseUntilMillis)
      : null;
}

/// 네이티브 잠금화면 채널(passql/lock_screen) 래퍼: Android 전용, 그 외 플랫폼은 아무것도 하지 않음
/// 네이티브 > Dart 신호 2개: 잠금화면 표시(잠금 엔진), 이동 경로(앱 엔진)
class LockScreenBridge {
  LockScreenBridge({MethodChannel? channel, bool? isSupported})
    : _channel = channel ?? const MethodChannel(_channelName),
      isLockScreenSupported =
          isSupported ??
          (isLockScreenShipped &&
              !kIsWeb &&
              defaultTargetPlatform == TargetPlatform.android) {
    if (isLockScreenSupported) _channel.setMethodCallHandler(_onNativeCall);
  }

  static const String _channelName = 'passql/lock_screen';

  // 잠금화면 기능 출시 여부: AndroidManifest 포그라운드 서비스·권한 선언과 함께 바꿈 (#1002 임시 제외, #1043 복구)
  static const bool isLockScreenShipped = true;

  final MethodChannel _channel;

  /// 잠금화면 기능을 쓸 수 있는 플랫폼 (Android)
  final bool isLockScreenSupported;

  final StreamController<void> _shownController =
      StreamController<void>.broadcast();
  final StreamController<String> _routeController =
      StreamController<String>.broadcast();

  /// 잠금화면이 새로 보임 (잠금 엔진만)
  Stream<void> get shownSignals => _shownController.stream;

  /// 잠금화면·알림에서 앱을 연 경로 (앱이 이미 떠 있을 때)
  Stream<String> get openedRoutes => _routeController.stream;

  Future<dynamic> _onNativeCall(MethodCall call) async {
    switch (call.method) {
      case 'onShown':
        _shownController.add(null);
      case 'openRoute':
        final route = call.arguments;
        if (route is String) _routeController.add(route);
    }
  }

  Future<LockScreenPermissionStatus> getPermissionStatus() async {
    final map = await _invoke<Map<Object?, Object?>>('getPermissionStatus');
    return map == null
        ? LockScreenPermissionStatus.none
        : LockScreenPermissionStatus.fromMap(map);
  }

  Future<LockScreenSettings> getSettings() async {
    final map = await _invoke<Map<Object?, Object?>>('getSettings');
    return map == null
        ? LockScreenSettings.disabled
        : LockScreenSettings.fromMap(map);
  }

  Future<void> openOverlaySettings() => _invoke<void>('openOverlaySettings');
  Future<void> openNotificationSettings() =>
      _invoke<void>('openNotificationSettings');
  Future<void> openBatteryOptimizationSettings() =>
      _invoke<void>('openBatteryOptimizationSettings');

  /// 켜기 (쉬는 중이면 쉬기도 해제): 필수 권한 3개가 없으면 네이티브가 거부 > false
  Future<bool> enable({
    required int intervalMinutes,
    required bool isExecutableExcluded,
  }) async =>
      await _invoke<bool>('enable', {
        'intervalMinutes': intervalMinutes,
        'isExecutableExcluded': isExecutableExcluded,
      }) ??
      false;

  Future<void> disable() => _invoke<void>('disable');

  /// 로그인 상태 전달: false > 서비스·알림·잠금화면 정리 (켜짐 설정은 유지, #1360)
  Future<void> setSignedIn(bool isSignedIn) =>
      _invoke<void>('setSignedIn', isSignedIn);

  /// 멈춘 서비스만 다시 시작 (설정·쉬기 값은 그대로, 켜짐·권한·실행 여부는 네이티브가 다시 확인)
  Future<void> resumeService() => _invoke<void>('resumeService');

  Future<void> updateSettings({
    int? intervalMinutes,
    bool? isExecutableExcluded,
    int? maxDifficulty,
  }) => _invoke<void>('updateSettings', {
    'intervalMinutes': ?intervalMinutes,
    'isExecutableExcluded': ?isExecutableExcluded,
    'maxDifficulty': ?maxDifficulty,
  });

  /// 오늘 크레딧 소진 화면을 보였음 > 그날은 안 띄움
  Future<void> markExhaustedToday() => _invoke<void>('markExhaustedToday');

  /// 오늘은 그만: 내일 0시까지 쉬기 (알림의 "다시 켜기"로 되돌림)
  Future<void> pauseToday() => _invoke<void>('pauseToday');

  /// 상태 알림 본문 갱신 ([remainingCredits] null = 크레딧 미적용)
  Future<void> updateStatus({
    required int solvedTodayCount,
    required int? remainingCredits,
    required bool isPro,
  }) => _invoke<void>('updateStatus', {
    'solvedTodayCount': solvedTodayCount,
    'remainingCredits': remainingCredits,
    'isPro': isPro,
  });

  /// Dart 준비 전에 온 표시 요청 (잠금 엔진 시작 때 1회)
  Future<bool> consumePendingShow() async =>
      await _invoke<bool>('consumePendingShow') ?? false;

  /// 앱이 꺼진 상태에서 열린 경로 (앱 엔진 시작 때 1회)
  Future<String?> takePendingRoute() => _invoke<String>('takePendingRoute');

  /// 잠금화면 닫기 (잠금은 그대로)
  Future<void> dismiss() => _invoke<void>('dismiss');

  /// 잠금 해제만
  Future<void> unlock() => _invoke<void>('unlock');

  /// 잠금 해제 후 앱에서 [route] 열기
  Future<void> unlockAndOpen(String route) =>
      _invoke<void>('unlockAndOpen', {'route': route});

  /// 채널 호출 (미지원 플랫폼 null, 채널 오류는 로그만 남기고 null)
  Future<T?> _invoke<T>(
    String method, [
    Object? arguments,
  ]) async {
    if (!isLockScreenSupported) return null;
    try {
      return await _channel.invokeMethod<T>(method, arguments);
    } on PlatformException catch (error) {
      AppLogger.warn('lock screen', '$method failed : ${error.code}');
      return null;
    } on MissingPluginException {
      return null;
    }
  }
}

/// 앱 전역 잠금화면 채널 (테스트는 가짜로 교체)
final lockScreenBridgeProvider = Provider<LockScreenBridge>(
  (ref) => LockScreenBridge(),
);
