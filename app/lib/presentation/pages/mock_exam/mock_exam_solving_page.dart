import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/error/app_exception.dart';
import '../../../router/app_routes.dart';
import '../../../router/result_route_arguments.dart';
import '../../design/design.dart';
import '../../providers/mock_exam_countdown.dart';
import '../../providers/mock_exam_providers.dart';
import '../../providers/mock_exam_session_notifier.dart';
import '../../providers/mock_exam_session_state.dart';
import '../../widgets/common/app_toast.dart';
import '../../widgets/mock_exam/mock_exam_palette_sheet.dart';
import '../../widgets/mock_exam/mock_exam_question_view.dart';
import '../../widgets/mock_exam/mock_exam_solving_action_bar.dart';
import '../../widgets/mock_exam/mock_exam_timer_chip.dart';
import '../../widgets/question/question_stem_recall_overlay.dart';
import '../../widgets/question/solving_feature_tip.dart';

/// 모의고사 풀이 (#866): 남은 시간·문항 이동·표시·문항 목록·제출, 시간 끝 자동 제출
/// 정답·해설·SQL 실행·광고 없음. 답은 보기 탭마다 서버 저장, 남은 시간은 서버 값 + 단조 시계
class MockExamSolvingPage extends ConsumerStatefulWidget {
  const MockExamSolvingPage({super.key, required this.attemptUuid});

  final String attemptUuid;

  @override
  ConsumerState<MockExamSolvingPage> createState() =>
      _MockExamSolvingPageState();
}

class _MockExamSolvingPageState extends ConsumerState<MockExamSolvingPage>
    with WidgetsBindingObserver {
  final ValueNotifier<int> _remainingSeconds = ValueNotifier(0);
  Timer? _tickTimer;
  Timer? _resyncTimer;
  int? _lastAnnouncedMinute;
  bool _isAutoSubmitStarted = false;

  /// 시간 끝 자동 제출 실패: 자동 재시도 대신 화면 안내 + 제출 버튼으로 다시 내기 (#1221)
  bool _hasAutoSubmitFailed = false;
  bool _isLeavingToResult = false;

  /// 문항별 메모 (#904): 이 응시 화면 동안만 메모리에, 나가거나 제출하면 사라짐
  final PassqlMemoController _memoController = PassqlMemoController();

  MockExamSessionNotifier get _session =>
      ref.read(mockExamSessionProvider(widget.attemptUuid).notifier);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _tickTimer = Timer.periodic(_tickInterval, (_) => _onTick());
    _resyncTimer = Timer.periodic(_resyncInterval, (_) => _session.resync());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _tickTimer?.cancel();
    _resyncTimer?.cancel();
    _remainingSeconds.dispose();
    _memoController.dispose();
    super.dispose();
  }

  /// 앱 복귀: 서버와 다시 맞춤 (잠든 동안 흐른 시간·다른 기기 답 반영)
  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycleState) {
    if (lifecycleState == AppLifecycleState.resumed) _session.resync();
  }

  /// 1초마다: 남은 시간 표시 > 스크린리더 알림 > 마감 지나면 자동 제출 1회
  void _onTick() {
    final session = ref
        .read(mockExamSessionProvider(widget.attemptUuid))
        .valueOrNull;
    if (session == null || session.isFinished) return;
    final countdown = _session.countdown;
    _remainingSeconds.value = countdown.remainingSeconds;
    _announceRemainingMinutes(countdown.remainingSeconds);
    if (!_isAutoSubmitStarted &&
        !_hasAutoSubmitFailed &&
        countdown.secondsPastDeadline >= mockExamAutoSubmitDelaySeconds) {
      _autoSubmit();
    }
  }

  /// 마감 뒤 자동 제출 1회: 실패면 진행 표시 해제 > 안내 표시 (반복 자동 제출 없음)
  Future<void> _autoSubmit() async {
    _isAutoSubmitStarted = true;
    final isSubmitted = await _submit();
    _isAutoSubmitStarted = false;
    if (!isSubmitted && mounted) setState(() => _hasAutoSubmitFailed = true);
  }

  void _announceRemainingMinutes(int remainingSeconds) {
    for (final minute in mockExamAnnounceMinutes) {
      final isCrossing =
          remainingSeconds <= minute * 60 &&
          remainingSeconds > minute * 60 - _tickInterval.inSeconds;
      if (isCrossing && _lastAnnouncedMinute != minute) {
        _lastAnnouncedMinute = minute;
        SemanticsService.sendAnnouncement(
          View.of(context),
          '남은 시간 $minute분',
          TextDirection.ltr,
        );
      }
    }
  }

  /// 제출 > 성공 여부 (실패는 토스트 + 다시 제출 버튼)
  Future<bool> _submit() async {
    try {
      await _session.submit();
      return true;
    } catch (error) {
      if (mounted) {
        showAppToast(
          context,
          error.asAppException.message,
          actionLabel: '다시 제출',
          onAction: _submit,
        );
      }
      return false;
    }
  }

  Future<void> _confirmSubmit(MockExamSessionState session) async {
    final isConfirmed = await showPassqlConfirmDialog(
      context,
      title: '제출할까요?',
      message:
          '안 푼 문항 ${session.unansweredCount}개 | 표시한 문항 ${session.flaggedCount}개\n'
          '제출하면 답을 바꿀 수 없어요.',
      confirmLabel: '제출',
      isDestructive: false,
    );
    if (isConfirmed) await _submit();
  }

  Future<void> _confirmLeave() async {
    final hasUnsyncedAnswer =
        ref
            .read(mockExamSessionProvider(widget.attemptUuid))
            .valueOrNull
            ?.hasUnsyncedAnswer ??
        false;
    final isConfirmed = await showPassqlConfirmDialog(
      context,
      title: '시험을 잠시 나갈까요?',
      message: [
        '시간은 계속 흘러요. 목록에서 이어서 풀 수 있어요.',
        // 저장 못 한 답은 다시 들어와야 전송됨 (#1340)
        if (hasUnsyncedAnswer)
          '저장 안 된 답은 이 기기에 남아요. 시간이 끝나기 전에 연결해 다시 들어오면 저장돼요.',
      ].join('\n'),
      confirmLabel: '나가기',
      isDestructive: false,
    );
    if (!isConfirmed || !mounted) return;
    // 목록의 이어 풀기 띠(남은 시간·답한 문항)를 나간 시점 값으로 (#902)
    ref.invalidate(mockExamRoundsProvider);
    context.pop();
  }

  void _goToResult() {
    if (_isLeavingToResult) return;
    _isLeavingToResult = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.pushReplacement(
        AppRoutes.mockExamResult(widget.attemptUuid),
        extra: const MockExamSubmittedArguments(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final sessionAsync = ref.watch(mockExamSessionProvider(widget.attemptUuid));
    final session = sessionAsync.valueOrNull;
    if (session != null && session.isFinished) _goToResult();
    if (session != null &&
        _remainingSeconds.value == 0 &&
        !session.isFinished) {
      _remainingSeconds.value = _session.countdown.remainingSeconds;
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (isPopped, _) {
        if (!isPopped) _confirmLeave();
      },
      child: Scaffold(
        appBar: PassqlNavBar(
          leading: PassqlNavLeading.close,
          onLeadingTap: _confirmLeave,
          middle: session == null
              ? null
              : Text(
                  '${session.currentIndex + 1} / ${session.questions.length}',
                  style: PassqlTypography.headline.copyWith(
                    fontFeatures: PassqlTypography.tabular,
                  ),
                ),
          trailing: session == null
              ? null
              : _NavTrailing(
                  remainingSeconds: _remainingSeconds,
                  hasUnsyncedAnswer: session.hasUnsyncedAnswer,
                  // 메모 펜 (#1233): 문항 번호별 메모, 문항 받기 전이면 없음
                  memoToggle: session.questions.isEmpty
                      ? null
                      : SolvingFeatureTip.memo(
                          isEnabled: true,
                          child: PassqlMemoToggleButton(
                            controller: _memoController,
                            activePageKey:
                                session.currentQuestion.questionNumber,
                          ),
                        ),
                ),
        ),
        body: SafeArea(
          child: PassqlAsyncSwitcher(
            value: sessionAsync,
            onRetry: () =>
                ref.invalidate(mockExamSessionProvider(widget.attemptUuid)),
            failureTargetWithParticle: '시험지를',
            dataBuilder: (session) =>
                session.isFinished || session.questions.isEmpty
                ? const PassqlStatusView.loading()
                : _SolvingBody(
                    session: session,
                    memoController: _memoController,
                    onChoiceTap: _session.selectChoice,
                    onPrevious: () => _session.goTo(session.currentIndex - 1),
                    onNext: () => _session.goTo(session.currentIndex + 1),
                    onToggleFlag: _session.toggleFlag,
                    onOpenPalette: () => showMockExamPaletteSheet(
                      context,
                      session: session,
                      onQuestionSelected: _session.goTo,
                      onSubmitRequested: () => _confirmSubmit(session),
                    ),
                    // 자동 제출 실패 뒤엔 시간이 끝나 확인 없이 바로 제출
                    onSubmit: _hasAutoSubmitFailed
                        ? _submit
                        : () => _confirmSubmit(session),
                    hasAutoSubmitFailed: _hasAutoSubmitFailed,
                  ),
          ),
        ),
      ),
    );
  }
}

/// 상단 바 오른쪽: 저장 안 됨 아이콘(있을 때) + 남은 시간 (1초마다 이 부분만 다시 그림)
class _NavTrailing extends StatelessWidget {
  const _NavTrailing({
    required this.remainingSeconds,
    required this.hasUnsyncedAnswer,
    this.memoToggle,
  });

  final ValueListenable<int> remainingSeconds;
  final bool hasUnsyncedAnswer;
  final Widget? memoToggle;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ?memoToggle,
        if (hasUnsyncedAnswer) ...[
          Semantics(
            label: '저장 안 된 답이 있어요. 연결되면 다시 저장해요',
            child: Icon(
              CupertinoIcons.cloud,
              size: PassqlIconSize.sm,
              color: colors.warningText,
            ),
          ),
          const SizedBox(width: PassqlSpacing.xs),
        ],
        ValueListenableBuilder<int>(
          valueListenable: remainingSeconds,
          builder: (_, seconds, _) =>
              MockExamTimerChip(remainingSeconds: seconds),
        ),
      ],
    );
  }
}

/// 문항 본문 + 하단 버튼 줄 (이전·표시·문항 목록·다음 또는 제출)
class _SolvingBody extends StatelessWidget {
  const _SolvingBody({
    required this.session,
    required this.memoController,
    required this.onChoiceTap,
    required this.onPrevious,
    required this.onNext,
    required this.onToggleFlag,
    required this.onOpenPalette,
    required this.onSubmit,
    required this.hasAutoSubmitFailed,
  });

  final MockExamSessionState session;
  final PassqlMemoController memoController;
  final void Function(String choiceKey) onChoiceTap;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onToggleFlag;
  final VoidCallback onOpenPalette;
  final VoidCallback onSubmit;
  final bool hasAutoSubmitFailed;

  @override
  Widget build(BuildContext context) {
    final question = session.currentQuestion;
    final answer = session.answerOf(question.questionNumber);
    return Column(
      children: [
        // 메모: 상단 바 펜으로 켜고 끔, 끄면 터치는 전부 문항으로 (#904)
        Expanded(
          child: PassqlMemoScope(
            controller: memoController,
            activePageKey: question.questionNumber,
            child: PassqlPageSlideSwitcher(
              // 보기로 내려가 지문이 안 보이면 위에 「문제」 줄 > 눌러서 지문 펼침 (#1233)
              child: QuestionStemRecallOverlay(
                key: ValueKey(question.questionNumber),
                stem: question.stem,
                schemaTables: question.schemaTables,
                figureSvg: question.figureSvg,
                memoPageKey: question.questionNumber,
                builder: (context, stemKey) => SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: PassqlSpacing.xl),
                  child: PassqlMemoCanvas(
                    pageKey: question.questionNumber,
                    child: MockExamQuestionView(
                      stemKey: stemKey,
                      questionNumber: question.questionNumber,
                      subject: question.subject,
                      topicName: question.topicName,
                      stem: question.stem,
                      schemaTables: question.schemaTables,
                      figureSvg: question.figureSvg,
                      choices: question.choices,
                      isFlagged: answer.isFlagged,
                      choiceStateOf: (choice) =>
                          choice.key == answer.selectedChoiceKey
                          ? PassqlChoiceState.selected
                          : PassqlChoiceState.idle,
                      onChoiceTap: (choice) => onChoiceTap(choice.key),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        MockExamSolvingActionBar(
          isFirstQuestion: session.isFirstQuestion,
          isLastQuestion: session.isLastQuestion,
          isFlagged: answer.isFlagged,
          isSubmitting: session.isSubmitting,
          onPrevious: onPrevious,
          onNext: onNext,
          onToggleFlag: onToggleFlag,
          onOpenQuestionList: onOpenPalette,
          onSubmit: onSubmit,
          hasAutoSubmitFailed: hasAutoSubmitFailed,
        ),
      ],
    );
  }
}

// 남은 시간 표시 주기
const Duration _tickInterval = Duration(seconds: 1);
// 서버와 다시 맞추는 주기 (다른 기기 답·기기 잠듦 보정)
const Duration _resyncInterval = Duration(seconds: 30);
