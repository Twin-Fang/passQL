import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/question/choice_item.dart';
import '../../../data/models/question/question_detail.dart';
import '../../../data/models/question/submit_result.dart';
import '../../design/design.dart';
import '../../providers/question_feature_lock_providers.dart';
import '../../providers/question_providers.dart';
import '../pro/locked_preview_samples.dart';
import '../pro/pro_locked_section.dart';
import '../pro/pro_offer_sheet.dart';
import 'ai_explain_sheet.dart';
import 'choice_display_label.dart';
import 'choice_mode_indicator.dart';
import 'daily_set_free_trial_note.dart';
import 'execute_failure_card.dart';
import 'execute_result_card.dart';
import 'execution_comparison_card.dart';
import 'question_choices.dart';
import 'question_sections.dart';
import 'question_stem_recall_overlay.dart';
import 'schema_section.dart';
import 'reveal_above_bottom_bar.dart';
import 'sql_practice_card.dart';

/// 문제 풀이 본문 스크롤: 머리 > 지문 > 테이블(실행형) > 보기 방식 > 선택지 > 실행 중 표시 > 실행 결과 또는 실패 (무료면 블러)
/// > (채점 뒤 실행형) 내 답 vs 정답 비교 + 직접 실행해보기
/// 챕터 풀이(ChapterPage)와 단건 풀이(QuestionDetailPage)가 함께 쓴다. 제출 바는 Scaffold 하단에 따로 붙는다.
class QuestionSolvingBody extends StatelessWidget {
  const QuestionSolvingBody({
    super.key,
    required this.questionUuid,
    required this.question,
    required this.interaction,
    required this.notifier,
    this.submitResult,
    this.gradedSelectedKey,
    this.shouldAlwaysAllowRetry = false,
    this.shouldShowChoiceModeIndicator = true,
    this.shouldShowFeatureTips = true,
    this.topBadge,
    this.gradedFooter,
  });

  /// 보기 방식 칩을 보일지 (오답 노트 다시 풀기는 숨김: 바꾸면 다른 오답 문제까지 바뀌어서, #907)
  final bool shouldShowChoiceModeIndicator;

  /// 기능 첫 만남 말풍선을 띄울지 (온보딩 흐름은 끔)
  final bool shouldShowFeatureTips;

  /// 문제 맨 위에 붙이는 배지 (온보딩에서 들어온 첫 문제의 '첫 문제')
  final Widget? topBadge;

  /// 채점 뒤 본문 맨 아래 (단건 풀이의 유사 문제)
  final Widget? gradedFooter;

  final String questionUuid;
  final QuestionDetail question;
  final QuestionInteractionState interaction;
  final QuestionInteractionNotifier notifier;

  /// 채점 결과. 있으면 선택지에 정답/오답을 표시한다.
  final SubmitResult? submitResult;

  /// 채점 당시 선택 키 (채점 뒤 탭으로 선택이 바뀌어도 표시는 고정)
  final String? gradedSelectedKey;

  /// 재시도가 소용없는 선택지 생성 오류여도 "다시 시도"를 보여 막다른 길을 만들지 않을지
  final bool shouldAlwaysAllowRetry;

  /// 서버 실행 모드 값: SQL 을 실제로 실행해 볼 수 있는 문제
  static const _executableMode = 'EXECUTABLE';

  bool get _isExecutable => question.executionMode == _executableMode;

  /// 실행 오류 AI 해설 열기 (실행한 선택지 SQL + 오류 메시지)
  void _openExecutionErrorExplanation(BuildContext context) {
    final selectedChoice = interaction.activeChoices
        .where((choice) => choice.key == interaction.executedChoiceKey)
        .firstOrNull;
    AiExplainSheet.show(
      context,
      payload: {
        'questionUuid': questionUuid,
        'sql': selectedChoice?.body ?? '',
        'errorMessage': interaction.currentExecuteResult?.errorMessage ?? '',
      },
      isErrorExplain: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold 안쪽 context 여야 extendBody 가 더한 하단 바 높이를 읽는다.
    // 전부 미리 그림 (화면 밖 실행 결과도 자리를 알아야 스크롤로 보여 줄 수 있음)
    // 보기로 내려가 지문이 안 보이면 위에 「문제」 줄 > 눌러서 지문 펼침 (#1233)
    return QuestionStemRecallOverlay(
      stem: question.stem,
      schemaTables: question.schemaTables,
      figureSvg: question.figureSvg,
      shouldShowTip: shouldShowFeatureTips,
      memoPageKey: questionUuid,
      hasSubmissionStarted: interaction.isSubmitting || interaction.hasSubmitted,
      builder: (context, stemKey) => _buildScrollBody(context, stemKey),
    );
  }

  /// 풀이 스크롤 본문 (지문 카드에 [stemKey])
  Widget _buildScrollBody(BuildContext context, GlobalKey stemKey) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.paddingOf(context).bottom + PassqlSpacing.xl,
      ),
      // 메모 층 (#904): 메모 틀(PassqlMemoScope) 안에서만 동작, 밖이면 내용 그대로
      child: PassqlMemoCanvas(
        pageKey: questionUuid,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (topBadge != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  PassqlSpacing.md,
                  PassqlSpacing.md,
                  PassqlSpacing.md,
                  0,
                ),
                child: Align(alignment: Alignment.centerLeft, child: topBadge),
              ),
            // 난이도 + 실행 모드 뱃지
            QuestionHeader(question: question),
            // 지문 + 테이블 (테이블은 지문 카드 안, #903)
            QuestionStem(
              key: stemKey,
              stem: question.stem,
              schemaTables: question.schemaTables,
              figureSvg: question.figureSvg,
            ),
            // 테이블을 해석하지 못해 DDL 원문만 있을 때 원문 상자
            if (_isExecutable && question.schemaTables.isEmpty)
              SchemaSection(
                tables: const [],
                schemaDdl: question.schemaDdl,
                schemaSampleData: question.schemaSampleData,
              ),
            // 지금 보기 방식 (AI 새 보기·검증된 보기, 누르면 바꾸는 시트 > 지금 문제에 반영)
            if (shouldShowChoiceModeIndicator)
              ChoiceModeIndicator(
                hasSubmitted: interaction.hasSubmitted,
                onModeChanged: notifier.applyChoiceModeChange,
              ),
            // 보기 위 안내 한 줄: 무료 체험 문제면 체험 안내가 실행 안내를 대신함 (#992)
            Consumer(
              builder: (context, ref, _) {
                final shouldShowFreeTrialNote = ref.watch(
                  shouldShowDailySetFreeTrialNoteProvider(questionUuid),
                );
                final isRunLocked = ref.watch(
                  isQuestionExecutionLockedProvider(questionUuid),
                );
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (shouldShowFreeTrialNote)
                      DailySetFreeTrialNote(isExecutable: _isExecutable),
                    QuestionChoices(
                      interaction: interaction,
                      notifier: notifier,
                      isExecutable: _isExecutable,
                      submitResult: submitResult,
                      gradedSelectedKey: gradedSelectedKey,
                      shouldAlwaysAllowRetry: shouldAlwaysAllowRetry,
                      shouldShowRunChoiceHint: !shouldShowFreeTrialNote,
                      isRunLocked: isRunLocked,
                      onLockedRunTap: () =>
                          showSqlExecuteProOffer(context, ref),
                    ),
                  ],
                );
              },
            ),
            _ExecutionOutcomeSection(
              outcomeKey: _executionOutcomeKey,
              outcome: _buildExecutionOutcome(context),
            ),
            if (submitResult != null && _isExecutable)
              ..._buildGradedExecutionSections(submitResult!),
            if (submitResult != null && gradedFooter != null) gradedFooter!,
          ],
        ),
      ),
    );
  }

  /// 채점 뒤 실행형: 오답이면 내 답 vs 정답 실행 결과 비교 > 직접 실행해보기 (#727)
  /// 무료(결제 켜짐)는 채점 응답에 실행 결과가 없어 비교 생략, 실습 실행은 잠금 표시
  List<Widget> _buildGradedExecutionSections(SubmitResult result) {
    final selectedResult = result.selectedResult;
    final correctResult = result.correctResult;
    // 서버 정답 SQL 우선, 없으면 SQL 보기 본문만 (결과 표 보기 본문은 JSON 이라 실행 불가, #828)
    final correctSql =
        result.correctSql ??
        interaction.activeChoices
            .where((choice) => choice.key == result.correctKey && choice.isSql)
            .firstOrNull
            ?.body;
    return [
      if (!result.isCorrect && selectedResult != null && correctResult != null)
        ExecutionComparisonCard(
          myResult: selectedResult,
          correctResult: correctResult,
          myChoiceLabel: findChoiceDisplayLabel(
            interaction.activeChoices,
            gradedSelectedKey,
          ),
          correctChoiceLabel: findChoiceDisplayLabel(
            interaction.activeChoices,
            result.correctKey,
          ),
        ),
      SqlPracticeCard(
        questionUuid: questionUuid,
        correctSql: correctSql,
        mySql: result.isCorrect ? null : result.selectedSql,
        schemaTables: question.schemaTables,
      ),
    ];
  }

  /// 실행 영역 상태 5개: 없음, 잠금, 실행 중, 결과, 요청 실패 (상태가 바뀔 때만 교체 연출)
  Object get _executionOutcomeKey {
    if (interaction.isExecutionLocked) return 'locked';
    if (interaction.isExecuting) return 'executing';
    if (interaction.currentExecuteResult != null) {
      return interaction.currentExecuteResult!;
    }
    if (interaction.executeFailure != null) return 'failure';
    return 'none';
  }

  /// 실행 영역 내용: 잠금 블러 > 실행 중 로딩 > 결과(오류면 AI 해설 버튼) > 요청 실패. 없으면 null
  Widget? _buildExecutionOutcome(BuildContext context) {
    final executeResult = interaction.currentExecuteResult;
    final hasExecutionError = executeResult?.errorCode?.isNotEmpty == true;
    // 무료(결제 켜짐): 실행하지 않고 결과 자리만 블러 (풀이 도중이라 시트는 사용자가 누를 때만)
    if (interaction.isExecutionLocked) {
      return const Padding(
        padding: EdgeInsets.symmetric(
          horizontal: PassqlSpacing.md,
          vertical: PassqlSpacing.xxs,
        ),
        child: ProLockedSection(
          preview: ExecutionResultLockedSample(),
          caption: LockedPreviewCaptions.executionResult,
        ),
      );
    }
    // SQL 실행 중 로딩
    if (interaction.isExecuting) {
      return const Padding(
        padding: EdgeInsets.symmetric(
          horizontal: PassqlSpacing.md,
          vertical: PassqlSpacing.xs,
        ),
        child: PassqlLoadingIndicator(),
      );
    }
    // SQL 실행 결과와 요청 실패(네트워크·5xx·SANDBOX_TIMEOUT 등)
    if (executeResult == null && interaction.executeFailure == null) {
      return null;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (executeResult != null)
          ExecuteResultCard(
            result: executeResult,
            executedChoiceLabel: findChoiceDisplayLabel(
              interaction.activeChoices,
              interaction.executedChoiceKey,
            ),
            onAiExplainTap: hasExecutionError
                ? () => _openExecutionErrorExplanation(context)
                : null,
          ),
        if (interaction.executeFailure != null)
          ExecuteFailureCard(
            message: interaction.executeFailure!.message,
            onRetry: notifier.retryExecution,
          ),
      ],
    );
  }
}

/// 실행 결과 자리: 높이가 부드럽게 늘고 내용은 페이드 교체, 새 결과·실패면 그 위치까지 스크롤
class _ExecutionOutcomeSection extends StatefulWidget {
  const _ExecutionOutcomeSection({
    required this.outcomeKey,
    required this.outcome,
  });

  /// 상태 구분 값 (바뀔 때만 교체·스크롤)
  final Object outcomeKey;

  /// 보여 줄 내용. null 이면 접힘
  final Widget? outcome;

  @override
  State<_ExecutionOutcomeSection> createState() =>
      _ExecutionOutcomeSectionState();
}

class _ExecutionOutcomeSectionState extends State<_ExecutionOutcomeSection> {
  /// 높이 연출이 끝난 뒤 스크롤 (끝난 크기 기준으로 보이게)
  Timer? _revealTimer;

  @override
  void didUpdateWidget(covariant _ExecutionOutcomeSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    final hasNewSettledOutcome =
        widget.outcomeKey != oldWidget.outcomeKey &&
        widget.outcome != null &&
        widget.outcomeKey != 'executing';
    if (hasNewSettledOutcome) _scheduleRevealOutcome();
  }

  /// 결과 자리를 화면 안으로 스크롤 (동작 줄이기면 즉시)
  void _scheduleRevealOutcome() {
    _revealTimer?.cancel();
    final isReduced = PassqlMotion.isReduced(context);
    _revealTimer = Timer(isReduced ? Duration.zero : PassqlMotion.standard, () {
      if (!mounted) return;
      // 이미 보이면 그대로, 가려져 있으면 하단 바 바로 위까지
      revealAboveBottomBar(context);
    });
  }

  @override
  void dispose() {
    _revealTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final content = KeyedSubtree(
      key: ValueKey(widget.outcomeKey),
      child: widget.outcome ?? const SizedBox.shrink(),
    );
    if (PassqlMotion.isReduced(context)) return content;
    return AnimatedSize(
      duration: PassqlMotion.standard,
      curve: PassqlMotion.curve,
      alignment: Alignment.topCenter,
      child: PassqlFadeSwitcher(child: content),
    );
  }
}
