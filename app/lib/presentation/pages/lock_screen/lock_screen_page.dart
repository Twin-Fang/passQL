import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/monitoring/app_analytics.dart';
import '../../design/design.dart';
import '../../providers/lock_screen_ox_card_notifier.dart';
import '../../providers/lock_screen_providers.dart';
import '../../providers/lock_screen_question_providers.dart';
import '../../widgets/lock_screen/lock_screen_exhausted_view.dart';
import '../../widgets/lock_screen/lock_screen_ox_card_view.dart';
import '../../widgets/lock_screen/lock_screen_question_view.dart';
import '../../widgets/lock_screen/lock_screen_settings_sheet.dart';
import '../../widgets/lock_screen/lock_screen_top_bar.dart';

/// 잠금화면 위 문제 화면 (잠금 엔진 전용): 상단 줄(설정 시트 진입) > 본문(로딩·문제+메모·OX 복습·크레딧 소진) > 채점 뒤 하단 버튼
/// OX 복습(#1110)도 고른 뒤 같은 하단 버튼 ("한 문제 더"는 일반 문제)
/// 하단: "잠금 해제" + "한 문제 더"(무료·프로 공통, 공정 상한이면 숨김), 소진은 PRO 구매(보조) + 광고 보고 +5(주)
/// 한 문제 더 받기 실패는 한 줄 안내 + "잠금 해제"·"다시 시도"
/// 무료 "한 문제 더"도 크레딧 1개 사용 > 다 쓰면 소진 화면
/// 광고·구매·결과 보기는 잠금을 푼 뒤 앱에서 엶 (Play 정책: 잠금화면 위 광고·결제 금지)
class LockScreenPage extends ConsumerStatefulWidget {
  const LockScreenPage({super.key});

  @override
  ConsumerState<LockScreenPage> createState() => _LockScreenPageState();
}

class _LockScreenPageState extends ConsumerState<LockScreenPage> {
  StreamSubscription<void>? _shownSubscription;

  // 문제별 메모 (엔진이 오래 살아 표시마다 비움)
  final PassqlMemoController _memoController = PassqlMemoController();

  bool _isSettingsSheetOpen = false;

  LockScreenBridge get _bridge => ref.read(lockScreenBridgeProvider);

  @override
  void initState() {
    super.initState();
    // 보일 때마다 새 문제 (엔진은 재사용되므로 화면 상태를 처음으로)
    _shownSubscription = _bridge.shownSignals.listen((_) => _show());
    // Dart 준비 전에 온 첫 표시 요청
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (await _bridge.consumePendingShow()) _show();
    });
  }

  @override
  void dispose() {
    _shownSubscription?.cancel();
    _memoController.dispose();
    super.dispose();
  }

  void _show() {
    // 열어 둔 설정 시트는 닫고 시작 (엔진이 살아 있어 다음 표시까지 남음)
    if (_isSettingsSheetOpen) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
    _memoController.clearAllPages();
    ref.read(lockScreenQuestionProvider.notifier).show();
  }

  /// 한 문제 더: 메모 켬은 끄고(새 보기를 바로 누를 수 있게) 다음 문제
  void _loadNext() {
    _memoController.turnOffMemoMode();
    ref.read(lockScreenQuestionProvider.notifier).loadNext();
  }

  /// 설정 시트: 저장값 다시 읽기 > 시트 > 종류·난이도가 바뀌었고 안 푼 문제면 새로 받기
  Future<void> _openSettings() async {
    if (_isSettingsSheetOpen) return;
    _isSettingsSheetOpen = true;
    try {
      // 엔진이 오래 살아 있어 앱에서 바꾼 값을 먼저 반영
      final previousState = await ref
          .read(lockScreenStateProvider.notifier)
          .refresh();
      if (!mounted) return;
      await showLockScreenSettingsSheet(context);
      if (!mounted) return;
      final latestSettings = await _bridge.getSettings();
      if (!mounted) return;
      if (shouldReplaceLockScreenQuestion(
        questionState: ref.read(lockScreenQuestionProvider),
        previousSettings: previousState.settings,
        latestSettings: latestSettings,
      )) {
        _loadNext();
      }
    } finally {
      _isSettingsSheetOpen = false;
    }
  }

  void _close() {
    unawaited(AppAnalytics.current.logLockScreenDismissed());
    unawaited(_bridge.dismiss());
  }

  void _unlock() {
    unawaited(AppAnalytics.current.logLockScreenDismissed());
    unawaited(_bridge.unlock());
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(lockScreenQuestionProvider);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LockScreenTopBar(
              onClose: _close,
              onOpenSettings: () => unawaited(_openSettings()),
              memoToggle: state.phase == LockScreenPhase.question
                  ? PassqlMemoToggleButton(
                      controller: _memoController,
                      activePageKey: state.question?.questionUuid ?? '',
                    )
                  : null,
            ),
            Expanded(
              child: PassqlFadeSwitcher(
                child: KeyedSubtree(
                  key: ValueKey(
                    '${state.phase.name}:${state.question?.questionUuid}',
                  ),
                  child: switch (state.phase) {
                    LockScreenPhase.loading => const Center(
                      child: PassqlLoadingIndicator(),
                    ),
                    LockScreenPhase.exhausted =>
                      const LockScreenExhaustedView(),
                    LockScreenPhase.loadFailed => PassqlStatusView.empty(
                      icon: CupertinoIcons.exclamationmark_circle,
                      title: state.loadFailureMessage ?? '',
                    ),
                    LockScreenPhase.oxCard => _buildOxCardBody(),
                    // 메모: 상단 바 펜으로 켜고 끔 (앱 풀이 화면과 같은 틀)
                    LockScreenPhase.question => PassqlMemoScope(
                      controller: _memoController,
                      activePageKey: state.question?.questionUuid ?? '',
                      child: LockScreenQuestionView(
                        state: state,
                        onChoiceTap: (choiceKey) => ref
                            .read(lockScreenQuestionProvider.notifier)
                            .submit(choiceKey),
                        onProUnlock: () =>
                            _bridge.unlockAndOpen(LockScreenRoutes.passSheet),
                        onOpenDiscussion: () => _openDiscussion(state),
                      ),
                    ),
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(state),
    );
  }

  /// OX 복습 본문: 고르면 바로 채점 + 정오 햅틱 (카드 상태 없으면 로딩)
  Widget _buildOxCardBody() {
    final oxCardState = ref.watch(lockScreenOxCardProvider);
    if (oxCardState == null) {
      return const Center(child: PassqlLoadingIndicator());
    }
    return LockScreenOxCardView(
      oxCardState: oxCardState,
      onPicked: (isTrue) {
        unawaited(ref.read(lockScreenOxCardProvider.notifier).pick(isTrue));
        unawaited(
          PassqlHaptics.playAnswerResult(
            isCorrect: isTrue == oxCardState.card.isTrue,
          ),
        );
      },
    );
  }

  /// 토론 보기: 잠금 해제 > 앱에서 그 문제의 의견 목록
  void _openDiscussion(LockScreenQuestionState state) {
    final questionUuid = state.question?.questionUuid;
    if (questionUuid == null) return;
    unawaited(_bridge.unlockAndOpen(LockScreenRoutes.discussion(questionUuid)));
  }

  /// 하단 버튼: 소진·받기 실패 화면은 늘, 문제는 채점 뒤에만
  Widget? _buildBottomBar(LockScreenQuestionState state) {
    // 한 문제 더 실패: 잠금 해제 + 다시 시도(낼 문제 없음이면 잠금 해제만)
    if (state.phase == LockScreenPhase.loadFailed) {
      return PassqlBottomActionBar(
        actions: [
          PassqlButton(
            label: '잠금 해제',
            icon: CupertinoIcons.lock_open_fill,
            variant: state.canRetryLoad
                ? PassqlButtonVariant.tinted
                : PassqlButtonVariant.filled,
            onPressed: _unlock,
          ),
          if (state.canRetryLoad)
            PassqlButton(
              label: PassqlLoadFailureCopy.retryLabel,
              onPressed: _loadNext,
            ),
        ],
      );
    }
    if (state.phase == LockScreenPhase.exhausted) {
      return PassqlBottomActionBar(
        actions: [
          PassqlButton(
            label: 'PRO 구매',
            variant: PassqlButtonVariant.tinted,
            onPressed: () => _bridge.unlockAndOpen(LockScreenRoutes.passSheet),
          ),
          PassqlButton(
            label: '광고 보고 +5',
            icon: CupertinoIcons.play_fill,
            onPressed: () =>
                _bridge.unlockAndOpen(LockScreenRoutes.creditReward),
          ),
        ],
      );
    }
    // OX 복습은 고른 뒤, 문제는 채점 뒤에만
    final hasAnswered = switch (state.phase) {
      LockScreenPhase.question => state.hasSubmitted,
      LockScreenPhase.oxCard =>
        ref.watch(lockScreenOxCardProvider)?.hasPicked ?? false,
      _ => false,
    };
    if (!hasAnswered) return null;
    // 무료도 이어 풀기 허용 (크레딧이 다하면 다음 받기에서 소진 화면)
    final canSolveMore = !state.isFairUseLimitReached;
    return PassqlBottomActionBar(
      actions: [
        PassqlButton(
          label: '잠금 해제',
          icon: CupertinoIcons.lock_open_fill,
          variant: canSolveMore
              ? PassqlButtonVariant.tinted
              : PassqlButtonVariant.filled,
          onPressed: _unlock,
        ),
        if (canSolveMore)
          PassqlButton(
            label: '한 문제 더',
            icon: CupertinoIcons.arrow_right,
            onPressed: _loadNext,
          ),
      ],
    );
  }
}
