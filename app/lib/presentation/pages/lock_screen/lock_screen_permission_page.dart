import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/monitoring/app_analytics.dart';
import '../../design/design.dart';
import '../../providers/lock_screen_providers.dart';
import '../../widgets/lock_screen/lock_screen_permission_step_card.dart';
import '../../widgets/settings/lock_screen_option_rows.dart';
import '../../widgets/settings/settings_group.dart';

/// 잠금화면 권한 단계 하나 (모두 필수): 분석 이름, 제목, 이유 한 줄
enum LockScreenPermissionStep {
  // 설정은 앱 목록으로 열림 (Android 11+ 앱별 화면 직접 열기 불가) > 목록에서 찾는 방법을 함께 안내 (#1066)
  overlay(
    'overlay',
    '다른 앱 위에 표시',
    '목록에서 passQL을 눌러 허용해 주세요. 잠금화면 위에 문제를 띄울 때 필요해요',
  ),
  notification('notification', '알림 허용', '오늘 푼 문제 수를 상단 알림으로 보여 줘요'),
  // passQL 배터리 화면을 바로 엶 (제한 없음 = 최적화 제외, 삼성 절전 예외도 따로 필요 없음, #1260)
  battery(
    'battery',
    '배터리 사용 제한 없음',
    '열리는 화면에서 제한 없음을 골라 주세요. 휴대폰이 기능을 멈추지 않게 해요',
  );

  const LockScreenPermissionStep(this.analyticsName, this.title, this.reason);

  final String analyticsName;
  final String title;
  final String reason;
}

/// 잠금화면 켜기 권한 단계 (#990): 띄우는 방식 고르기(#1068) > 진행 막대 > 단계 카드(현재 단계 강조·설정 열기) > 준비 끝
/// 필수 3개(다른 앱 위에 표시, 알림, 배터리 제한 없음) 모두 켜지면 바로 켜기
/// 설정 앱에서 돌아오면 실제 권한 상태(시스템 값)를 다시 읽어 자동 체크
class LockScreenPermissionPage extends ConsumerStatefulWidget {
  const LockScreenPermissionPage({super.key});

  @override
  ConsumerState<LockScreenPermissionPage> createState() =>
      _LockScreenPermissionPageState();
}

class _LockScreenPermissionPageState
    extends ConsumerState<LockScreenPermissionPage> {
  late final AppLifecycleListener _lifecycleListener;

  LockScreenPermissionStatus _status = LockScreenPermissionStatus.none;

  /// 설정 화면을 열고 돌아오기를 기다리는 단계 (돌아오면 결과 기록)
  LockScreenPermissionStep? _openedStep;

  /// 이 화면에서 고른 간격 (켜기에 넘겨 서버 기본 대신 저장)
  int? _selectedIntervalMinutes;

  bool _isEnabled = false;
  bool _isEnabling = false;

  LockScreenBridge get _bridge => ref.read(lockScreenBridgeProvider);

  @override
  void initState() {
    super.initState();
    _lifecycleListener = AppLifecycleListener(onResume: _onResume);
    unawaited(_reloadStatus());
  }

  @override
  void dispose() {
    _lifecycleListener.dispose();
    super.dispose();
  }

  List<LockScreenPermissionStep> get _steps => LockScreenPermissionStep.values;

  bool _isStepDone(LockScreenPermissionStep step) => switch (step) {
    LockScreenPermissionStep.overlay => _status.canDrawOverlays,
    LockScreenPermissionStep.notification => _status.hasNotificationPermission,
    LockScreenPermissionStep.battery => _status.isIgnoringBatteryOptimizations,
  };

  /// 지금 할 단계: 순서대로 첫 미완료 (모두 끝났으면 null)
  LockScreenPermissionStep? get _currentStep =>
      _steps.where((step) => !_isStepDone(step)).firstOrNull;

  /// 설정에서 돌아옴: 다녀온 단계 결과 기록 > 상태 다시 읽기
  Future<void> _onResume() async {
    final openedStep = _openedStep;
    _openedStep = null;
    await _reloadStatus();
    if (openedStep != null) {
      unawaited(
        AppAnalytics.current.logLockScreenPermissionStep(
          stepName: openedStep.analyticsName,
          isGranted: _isStepDone(openedStep),
        ),
      );
    }
  }

  /// 권한 다시 읽기 > 필수 3개 다 켜졌으면 켜기 (1회)
  Future<void> _reloadStatus() async {
    final status = await _bridge.getPermissionStatus();
    if (!mounted) return;
    setState(() => _status = status);
    if (status.hasRequiredPermissions && !_isEnabled && !_isEnabling) {
      await _enable();
    }
  }

  Future<void> _enable() async {
    setState(() => _isEnabling = true);
    final isEnabled = await ref
        .read(lockScreenStateProvider.notifier)
        .enable(selectedIntervalMinutes: _selectedIntervalMinutes);
    if (!mounted) return;
    setState(() {
      _isEnabling = false;
      _isEnabled = isEnabled;
    });
  }

  void _openSettings(LockScreenPermissionStep step) {
    _openedStep = step;
    unawaited(switch (step) {
      LockScreenPermissionStep.overlay => _bridge.openOverlaySettings(),
      LockScreenPermissionStep.notification =>
        _bridge.openNotificationSettings(),
      LockScreenPermissionStep.battery =>
        _bridge.openBatteryOptimizationSettings(),
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final steps = _steps;
    final currentStep = _currentStep;
    final doneCount = steps.where(_isStepDone).length;
    final isFinished = currentStep == null && _isEnabled;
    return Scaffold(
      appBar: PassqlNavBar(
        title: '잠금화면 문제 켜기',
        leading: PassqlNavLeading.back,
        onLeadingTap: () => context.pop(),
      ),
      body: ListView(
        padding: const EdgeInsets.all(PassqlSpacing.md),
        children: [
          SettingsGroup(
            title: '어떻게 띄울까요',
            footer: '나중에 설정에서도 바꿀 수 있어요',
            children: [
              LockScreenIntervalTile(
                onSelected: (intervalMinutes) =>
                    _selectedIntervalMinutes = intervalMinutes,
              ),
              if (ref.watch(isLockScreenExecutableIncludedProvider))
                const LockScreenQuestionTypeTile(),
                const LockScreenMaxDifficultyTile(),
            ],
          ),
          const SizedBox(height: PassqlSpacing.lg),
          PassqlProgressBar(value: doneCount / steps.length),
          const SizedBox(height: PassqlSpacing.md),
          for (final (index, step) in steps.indexed) ...[
            LockScreenPermissionStepCard(
              number: index + 1,
              title: step.title,
              reason: step.reason,
              isDone: _isStepDone(step),
              isCurrent: step == currentStep,
              onOpenSettings: () => _openSettings(step),
            ),
            const SizedBox(height: PassqlSpacing.sm),
          ],
          if (isFinished) ...[
            const SizedBox(height: PassqlSpacing.md),
            PassqlPopIn(
              child: Text(
                '준비 끝',
                textAlign: TextAlign.center,
                style: PassqlTypography.title2.copyWith(color: colors.label),
              ),
            ),
            const SizedBox(height: PassqlSpacing.xs),
            PassqlKeepAllText(
              '화면을 껐다 켜면 잠금화면에 문제가 떠요',
              textAlign: TextAlign.center,
              style: PassqlTypography.subheadline.copyWith(
                color: colors.secondaryLabel,
              ),
            ),
          ],
        ],
      ),
      bottomNavigationBar: isFinished
          ? PassqlBottomActionBar(
              actions: [
                PassqlButton(label: '완료', onPressed: () => context.pop()),
              ],
            )
          : null,
    );
  }
}
