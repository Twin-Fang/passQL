import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/question/execute_result.dart';
import '../../design/design.dart';
import '../../providers/lock_screen_question_providers.dart';
import '../question/choice_display_label.dart';
import '../question/choice_item_card.dart';
import '../question/execute_result_card.dart';
import '../question/question_sections.dart';
import '../question/sse_loading_widget.dart';
import 'lock_screen_bottom_aligned_scroll.dart';
import 'lock_screen_question_actions.dart';

/// 잠금화면 문제 본문 (실제 잠금화면·미리보기 공통): 캡션·태그·지문(위) > 보기(아래쪽 엄지 영역, 탭 = 제출) > 채점 마크·한 줄 이유
/// 긴 해설은 앱에서 (잠긴 화면에는 구매 유도를 두지 않음, #1307)
/// 메모 층은 바깥 [PassqlMemoScope] 가 있을 때만 동작 (미리보기는 없음)
class LockScreenQuestionView extends ConsumerStatefulWidget {
  const LockScreenQuestionView({
    super.key,
    required this.state,
    required this.onChoiceTap,
    this.onOpenInApp,
    this.onOpenDiscussion,
    this.caption = defaultCaption,
  });

  static const String defaultCaption = '오늘의 잠금 문제';

  final LockScreenQuestionState state;
  final ValueChanged<String> onChoiceTap;

  /// 채점 뒤 "앱에서 해설 보기" (null 이면 버튼 없음: 미리보기)
  final VoidCallback? onOpenInApp;

  /// 채점 뒤 토론 보기 (null 이면 토론·신고 줄 없음: 미리보기)
  final VoidCallback? onOpenDiscussion;
  final String caption;

  @override
  ConsumerState<LockScreenQuestionView> createState() =>
      _LockScreenQuestionViewState();
}

class _LockScreenQuestionViewState
    extends ConsumerState<LockScreenQuestionView> {
  // 무료 응답에서 실행 결과가 빠졌다는 표시 (서버 lockedSections 값)

  final GlobalKey _resultKey = GlobalKey();

  @override
  void didUpdateWidget(covariant LockScreenQuestionView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 채점 직후 결과 자리를 화면 안으로
    if (oldWidget.state.submitResult == null &&
        widget.state.submitResult != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _revealResult());
    }
  }

  void _revealResult() {
    final resultContext = _resultKey.currentContext;
    if (resultContext == null || !mounted) return;
    Scrollable.ensureVisible(
      resultContext,
      duration: PassqlMotion.durationOf(context, PassqlMotion.standard),
      curve: PassqlMotion.curve,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final state = widget.state;
    final question = state.question;
    if (question == null) return const SizedBox.shrink();
    final topicName = question.topicName;
    // 메모 층: 앱 풀이 화면과 같은 낙서 (문제마다 따로)
    return PassqlMemoCanvas(
      pageKey: question.questionUuid,
      child: LockScreenBottomAlignedScroll(
        top: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 캡션 + 주제 태그
            Padding(
              padding: const EdgeInsets.fromLTRB(
                PassqlSpacing.md,
                PassqlSpacing.xs,
                PassqlSpacing.md,
                0,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.caption,
                      style: PassqlTypography.footnote.copyWith(
                        color: colors.secondaryLabel,
                      ),
                    ),
                  ),
                  if (topicName != null && topicName.isNotEmpty)
                    PassqlBadge(text: topicName, kind: PassqlBadgeKind.neutral),
                ],
              ),
            ),
            QuestionStem(
              stem: question.stem,
              schemaTables: question.schemaTables,
              figureSvg: question.figureSvg,
            ),
          ],
        ),
        bottom: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // AI 선택지 생성 대기: 선택지 자리에 기존 생성 로딩
            if (state.isGeneratingChoices)
              const SseLoadingWidget(statusMessage: 'AI가 선택지를 만드는 중이에요'),
            for (final (displayIndex, choice) in state.choices.indexed)
              ChoiceItemCard(
                item: choice,
                displayLabel: toChoiceDisplayLabel(displayIndex),
                state: resolveChoiceState(
                  key: choice.key,
                  selectedKey: state.selectedKey,
                  result: state.submitResult,
                ),
                onTap: () => widget.onChoiceTap(choice.key),
                isRunning:
                    state.isSubmitting && state.selectedKey == choice.key,
              ),
            if (state.submitErrorMessage != null)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: PassqlSpacing.md,
                  vertical: PassqlSpacing.xs,
                ),
                child: PassqlKeepAllText(
                  state.submitErrorMessage!,
                  style: PassqlTypography.footnote.copyWith(
                    color: colors.wrongText,
                  ),
                ),
              ),
            if (state.submitResult != null)
              KeyedSubtree(
                key: _resultKey,
                child: _buildGradedSection(context),
              ),
            const SizedBox(height: PassqlSpacing.md),
          ],
        ),
      ),
    );
  }

  /// 채점 뒤: 정답/오답 마크·토론·신고 > (실행형) 실행 결과 표 > 해설
  Widget _buildGradedSection(BuildContext context) {
    final state = widget.state;
    final submitResult = state.submitResult!;
    return PassqlReveal(
      index: 0,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          PassqlSpacing.md,
          PassqlSpacing.sm,
          PassqlSpacing.md,
          0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 채점 마크 + (실제 잠금화면) 조용한 토론·신고
            Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: PassqlPopIn(
                      child: PassqlResultMark(
                        isCorrect: submitResult.isCorrect,
                      ),
                    ),
                  ),
                ),
                if (widget.onOpenDiscussion != null)
                  LockScreenQuestionActions(
                    questionUuid: state.question!.questionUuid,
                    submissionUuid: submitResult.submissionUuid,
                    // 서버 채점 응답에는 세트 UUID 가 없어 화면이 쓴 세트 기준
                    choiceSetUuid: state.choiceSetId,
                    onOpenDiscussion: widget.onOpenDiscussion!,
                  ),
              ],
            ),
            if (state.isExecutable) ...[
              const SizedBox(height: PassqlSpacing.sm),
              _buildExecutionResult(context, submitResult.correctResult),
            ],
            const SizedBox(height: PassqlSpacing.sm),
            _buildExplanation(context),
          ],
        ),
      ),
    );
  }

  /// 한 줄 이유(기본 해설 > 생성 근거) + 앱에서 해설 보기
  Widget _buildExplanation(BuildContext context) {
    final submitResult = widget.state.submitResult!;
    final reason = (submitResult.basicExplanation ?? submitResult.rationale)
        ?.trim();
    final onOpenInApp = widget.onOpenInApp;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (reason != null && reason.isNotEmpty)
          PassqlCard(
            child: PassqlKeepAllText(
              reason,
              style: PassqlTypography.explanationBody.copyWith(
                color: context.passqlColors.label,
              ),
            ),
          ),
        if (onOpenInApp != null)
          PassqlButton(
            label: '앱에서 해설 보기',
            variant: PassqlButtonVariant.plain,
            onPressed: onOpenInApp,
          ),
      ],
    );
  }

  /// 실행 결과: 정답 실행 결과 표 (무료로 빠졌으면 없음, PRO 안내는 해설 쪽 한 곳만)
  Widget _buildExecutionResult(
    BuildContext context,
    ExecuteResult? correctResult,
  ) {
    if (correctResult == null) return const SizedBox.shrink();
    return ExecuteResultCard(
      result: correctResult,
      subjectLabel: '정답 SQL',
      margin: EdgeInsets.zero,
    );
  }
}
