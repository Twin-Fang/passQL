import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/lock_screen/lock_screen_bridge.dart';
import '../../core/lock_screen/lock_screen_intro_rule.dart';
import '../../core/monitoring/app_analytics.dart';
import '../../core/storage/device_preferences.dart';
import '../../core/storage/storage_keys.dart';
import '../../core/utils/app_clock.dart';
import '../../data/models/member/member_plan_response.dart';
import 'dev_situation_overrides.dart';
import 'app_config_providers.dart';
import 'auth_provider.dart';
import 'plan_providers.dart';
import 'session_reset.dart';

export '../../core/lock_screen/lock_screen_bridge.dart';

/// 띄우는 간격 선택지 (분, 0 = 매번)
const List<int> lockScreenIntervalOptions = [0, 30, 60, 180];

/// 간격(분) > 표시 이름
String toLockScreenIntervalLabel(int intervalMinutes) =>
    switch (intervalMinutes) {
      0 => '매번',
      60 => '1시간마다',
      180 => '3시간마다',
      _ when intervalMinutes % 60 == 0 => '${intervalMinutes ~/ 60}시간마다',
      _ => '$intervalMinutes분마다',
    };

/// 잠금화면 기능을 보일지: Android + (서버 전체 스위치 켜짐 또는 개발자 도구 강제 켜기) (설정 못 받으면 숨김)
final isLockScreenAvailableProvider = Provider<bool>((ref) {
  if (!ref.watch(lockScreenBridgeProvider).isLockScreenSupported) return false;
  final isServerEnabled =
      ref.watch(appConfigProvider).valueOrNull?.isLockScreenEnabled ?? false;
  return isServerEnabled || ref.watch(devLockScreenForcedProvider);
});

/// 서버 기본 간격 (분, 사용자가 고르기 전 값)
final lockScreenDefaultIntervalProvider = Provider<int>(
  (ref) =>
      ref
          .watch(appConfigProvider)
          .valueOrNull
          ?.lockScreenDefaultIntervalMinutes ??
      LockScreenSettings.disabled.intervalMinutes,
);

/// 서버가 실행형 SQL 문제를 내는가 (false 면 문제 종류 행 숨김·늘 객관식만)
final isLockScreenExecutableIncludedProvider = Provider<bool>(
  (ref) =>
      ref
          .watch(appConfigProvider)
          .valueOrNull
          ?.isLockScreenExecutableIncluded ??
      true,
);

/// 잠금화면 상태: 네이티브 설정 + 권한 + 한 번이라도 켰는지
@immutable
class LockScreenState {
  const LockScreenState({
    required this.settings,
    required this.permissionStatus,
    required this.hasEverEnabled,
  });

  final LockScreenSettings settings;
  final LockScreenPermissionStatus permissionStatus;
  final bool hasEverEnabled;

  /// 켜 두었는데 필수 권한이 빠짐 > 설정 행 "권한 필요"
  bool get isPermissionMissing =>
      settings.isEnabled && !permissionStatus.hasRequiredPermissions;

  /// 켜 두었고 권한도 있는데 서비스가 멈춤 > 다시 시작 (쉬는 중 포함: 화면은 네이티브가 막음)
  bool get isServiceStopped =>
      settings.isEnabled &&
      permissionStatus.hasRequiredPermissions &&
      !settings.isServiceRunning;
}

/// 잠금화면 설정·권한 (앱 복귀 때 스스로, 권한 단계에서 refresh)
final lockScreenStateProvider =
    AsyncNotifierProvider<LockScreenStateNotifier, LockScreenState>(
      LockScreenStateNotifier.new,
    );

class LockScreenStateNotifier extends AsyncNotifier<LockScreenState> {
  LockScreenBridge get _bridge => ref.read(lockScreenBridgeProvider);

  @override
  Future<LockScreenState> build() {
    // 복귀 때 다시 읽기: 값의 원본은 네이티브 (기기 설정의 권한, 잠금화면 설정 시트가 다른 엔진에서 바꿈)
    final lifecycleListener = AppLifecycleListener(onResume: refresh);
    ref.onDispose(lifecycleListener.dispose);
    return _load();
  }

  Future<LockScreenState> _load() async {
    final (settings, permissionStatus, hasEverEnabled) = await (
      _bridge.getSettings(),
      _bridge.getPermissionStatus(),
      DevicePreferences.readBool(StorageKeys.lockScreenEverEnabled),
    ).wait;
    return LockScreenState(
      settings: settings,
      permissionStatus: permissionStatus,
      hasEverEnabled: hasEverEnabled ?? false,
    );
  }

  /// 네이티브 값 다시 읽기 (설정 앱에서 돌아온 뒤)
  Future<LockScreenState> refresh() async {
    final latest = await _load();
    state = AsyncData(latest);
    return latest;
  }

  /// 켜기: 간격(켜기 전 고른 값 > 기존 값 > 서버 기본)·유형 저장 > 네이티브 켜기(필수 권한 없으면 false) > 기록·분석
  Future<bool> enable({int? selectedIntervalMinutes}) async {
    final current = state.valueOrNull ?? await future;
    final int savedOrDefaultIntervalMinutes = current.hasEverEnabled
        ? current.settings.intervalMinutes
        : ref.read(lockScreenDefaultIntervalProvider);
    final int intervalMinutes =
        selectedIntervalMinutes ?? savedOrDefaultIntervalMinutes;
    final isEnabled = await _bridge.enable(
      intervalMinutes: intervalMinutes,
      isExecutableExcluded: current.settings.isExecutableExcluded,
    );
    if (isEnabled) {
      await DevicePreferences.writeBool(
        StorageKeys.lockScreenEverEnabled,
        true,
      );
      unawaited(ref.read(appAnalyticsProvider).logLockScreenEnabled());
      syncLockScreenStatus(_bridge, ref.read(knownPlanProvider));
    }
    await refresh();
    return isEnabled;
  }

  Future<void> disable() async {
    await _bridge.disable();
    await refresh();
  }

  Future<void> updateInterval(int intervalMinutes) async {
    await _bridge.updateSettings(intervalMinutes: intervalMinutes);
    await refresh();
  }

  Future<void> updateExecutableExcluded(bool isExecutableExcluded) async {
    await _bridge.updateSettings(isExecutableExcluded: isExecutableExcluded);
    await refresh();
  }

  Future<void> updateMaxDifficulty(int maxDifficulty) async {
    await _bridge.updateSettings(maxDifficulty: maxDifficulty);
    await refresh();
  }
}

/// 상태 알림 갱신: 오늘 푼 수·남은 크레딧(무료만)·프로 여부 (등급 모르면 보내지 않음)
void syncLockScreenStatus(LockScreenBridge bridge, MemberPlanResponse? plan) {
  if (plan == null || !bridge.isLockScreenSupported) return;
  final isPro = plan.plan == MemberPlanType.pro || !plan.isBillingEnabled;
  final limit = plan.effectiveTodayFreeLimit;
  unawaited(
    bridge.updateStatus(
      solvedTodayCount: plan.todayRandomSolvedCount,
      remainingCredits: isPro || limit <= 0
          ? null
          : (limit - plan.todayRandomSolvedCount).clamp(0, limit),
      isPro: isPro,
    ),
  );
}

/// 등급이 바뀔 때마다(제출 뒤 다시 받기·광고 보상·구매) 상태 알림 갱신 (앱·잠금화면 엔진 공통, main 에서 1회)
void startLockScreenStatusSync(ProviderContainer container) {
  final bridge = container.read(lockScreenBridgeProvider);
  if (!bridge.isLockScreenSupported) return;
  container.listen<MemberPlanResponse?>(
    knownPlanProvider,
    (_, plan) => syncLockScreenStatus(bridge, plan),
    fireImmediately: true,
  );
}

/// 소개 시트를 지금 띄울지 (기기 기록 + 판정 규칙)
Future<bool> shouldShowLockScreenIntro(
  WidgetRef ref, {
  required bool hasStudiedEnoughToday,
}) async {
  if (!ref.read(isLockScreenAvailableProvider)) return false;
  final lockScreenState = await ref.read(lockScreenStateProvider.future);
  final shownCount =
      await DevicePreferences.readInt(StorageKeys.lockScreenIntroShownCount) ??
      0;
  final lastShownAtMillis = await DevicePreferences.readInt(
    StorageKeys.lockScreenIntroLastShownAt,
  );
  return LockScreenIntroRule.shouldShow(
    isAvailable: true,
    isEnabled: lockScreenState.settings.isEnabled,
    hasStudiedEnoughToday: hasStudiedEnoughToday,
    shownCount: shownCount,
    lastShownAt: lastShownAtMillis == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(lastShownAtMillis),
    now: AppClock.now(),
  );
}

/// 소개 시트 노출 기록 (띄우기 전에 기록: 닫는 방법과 무관하게 횟수 셈)
Future<void> recordLockScreenIntroShown() async {
  final shownCount =
      await DevicePreferences.readInt(StorageKeys.lockScreenIntroShownCount) ??
      0;
  await DevicePreferences.writeInt(
    StorageKeys.lockScreenIntroShownCount,
    shownCount + 1,
  );
  await DevicePreferences.writeInt(
    StorageKeys.lockScreenIntroLastShownAt,
    AppClock.now().millisecondsSinceEpoch,
  );
  unawaited(AppAnalytics.current.logLockScreenIntroShown());
}

/// 홈 다음 할 일에 잠금화면 카드를 낼 수 있는가: 사용 가능 + 안 켬 + 소개를 끝까지 거절하지 않음 (노출 2회 미만)
final canSuggestLockScreenProvider = FutureProvider.autoDispose<bool>((
  ref,
) async {
  if (!ref.watch(isLockScreenAvailableProvider)) return false;
  final lockScreenState = await ref.watch(lockScreenStateProvider.future);
  if (lockScreenState.settings.isEnabled) return false;
  final shownCount =
      await DevicePreferences.readInt(StorageKeys.lockScreenIntroShownCount) ??
      0;
  return shownCount < LockScreenIntroRule.maximumShownCount;
});

/// 멈춘 잠금화면 서비스 다시 켜기 (#1343, 앱 엔진에서 1회 연결)
/// 강제 중지 뒤에는 부팅·업데이트 방송이 오지 않아 앱이 앞에 올 때가 유일한 기회
/// 판정 시점 3개: 상태 읽기(시작·앱 복귀), 서버 스위치 도착, 로그인
/// 로그아웃(만료·이용 제한·탈퇴 포함)이면 서비스·알림 정리 (#1360)
void startLockScreenServiceResume(ProviderContainer container) {
  final bridge = container.read(lockScreenBridgeProvider);
  if (!bridge.isLockScreenSupported) return;

  void resumeIfStopped() {
    if (!container.read(isLockScreenAvailableProvider)) return;
    if (container.read(currentMemberUuidProvider) == null) return;
    final lockScreenState = container.read(lockScreenStateProvider).valueOrNull;
    if (lockScreenState?.isServiceStopped ?? false) {
      unawaited(bridge.resumeService());
    }
  }

  // 로그인 여부 반영 > 상태 다시 읽기 > 멈춰 있으면 다시 켜기 (네이티브 반영이 먼저)
  Future<void> applySignInState(bool isSignedIn) async {
    await bridge.setSignedIn(isSignedIn);
    await container.read(lockScreenStateProvider.notifier).refresh();
    resumeIfStopped();
  }

  container
    ..listen(lockScreenStateProvider, (_, _) => resumeIfStopped())
    ..listen(isLockScreenAvailableProvider, (_, _) => resumeIfStopped())
    // null = 세션 확인 전 (로그아웃으로 보지 않음)
    ..listen<bool?>(
      authProvider.select(
        (session) => session.hasValue ? session.value != null : null,
      ),
      (_, isSignedIn) {
        if (isSignedIn != null) unawaited(applySignInState(isSignedIn));
      },
      fireImmediately: true,
    );
}
