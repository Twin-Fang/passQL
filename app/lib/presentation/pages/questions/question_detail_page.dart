import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/error/app_exception.dart';
import '../../../data/models/question/submit_result.dart';
import '../../../presentation/providers/ai_explanation_session_provider.dart';
import '../../../presentation/providers/choice_explanation_providers.dart';
import '../../../presentation/providers/lock_screen_graded_snapshot.dart';
import '../../../presentation/providers/learning_refresh.dart';
import '../../../presentation/providers/plan_providers.dart';
import '../../../presentation/providers/question_providers.dart';
import '../../../router/app_routes.dart';
import '../../../router/solving_flow_exit.dart';
import '../../design/design.dart';
import '../../widgets/ai_explanation/ai_explanation_dock.dart';
import '../../widgets/ai_explanation/submission_explanation_entry.dart';
import '../../widgets/chapter/chapter_feedback_bar.dart';
import '../../widgets/practice/daily_limit_reward_view.dart';
import '../../widgets/pro/pro_access_feedback.dart';
import '../../widgets/question/question_bookmark_button.dart';
import '../../widgets/question/question_sections.dart';
import '../../widgets/question/question_load_error_view.dart';
import '../../widgets/question/question_pro_access_notice.dart';
import '../../widgets/question/question_solving_body.dart';
import '../../widgets/question/question_solving_skeleton.dart';
import '../../widgets/question/choice_display_label.dart';
import '../../widgets/result/result_actions.dart';
import '../../widgets/result/similar_questions_section.dart';

/// 문제 상세 + 풀기 화면 (풀스크린).
/// 진입 시 GET /questions/{uuid} > 선택지 준비 (세트가 없거나 새 보기 모드면 SSE 자동 시작)
/// 제출 뒤: 제자리 채점 표시 + 하단 피드백 바 + 해설 시트 (챕터 풀이와 같은 방식)
class QuestionDetailPage extends ConsumerStatefulWidget {
  final String questionUuid;

  /// 알림 탭으로 들어왔는지: 첫 로드 실패에 프로 안내 시트를 띄우지 않음 (다시 시도부터는 띄움)
  final bool isPushEntry;

  /// 오답 노트에서 다시 풀기로 들어왔는지: 보기 방식 칩 숨김, 회원 설정 방식 그대로 (#907)
  final bool isWrongNoteRetry;

  /// 잠금화면에서 채점한 내용: 있으면 채점된 상태로 열고 해설을 펼침 (#1342)
  final LockScreenGradedSnapshot? gradedSnapshot;

  const QuestionDetailPage({
    super.key,
    required this.questionUuid,
    this.gradedSnapshot,
    this.isPushEntry = false,
    this.isWrongNoteRetry = false,
  });

  @override
  ConsumerState<QuestionDetailPage> createState() => _QuestionDetailPageState();
}

class _QuestionDetailPageState extends ConsumerState<QuestionDetailPage> {
  bool _isChoicesInitialized = false;

  /// 이번 로드 실패의 프로 접근 안내를 띄웠는지 (다시 시도하면 내림)
  late bool _isProAccessNoticed = widget.isPushEntry;

  /// 상세 실패 1회 안내: 프로 접근 오류면 시트·토스트 > 시트로 열렸을 때만(프로 전환) 다시 받기
  /// 무료 하루 한도는 본문 한도 화면이 맡음 (#963)
  void _showProAccessFeedbackOnce(Object error) {
    if (_isProAccessNoticed || isFreeDailyLimitError(error)) return;
    _isProAccessNoticed = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final feedbackResult = await showProAccessFeedback(context, ref, error);
      if (feedbackResult == ProAccessFeedbackResult.sheetUnlocked && mounted) {
        _retryQuestionDetail();
      }
    });
  }

  /// 선택지 생성 실패 안내 (챕터 풀이와 같은 공통 지점, #995)
  final QuestionProAccessNotice _proAccessNotice = QuestionProAccessNotice();

  /// 알림 진입 첫 선택지 실패 이벤트: 시트 없이 본문 안내만 (§4-5), 다시 시도한 실패부터 시트
  Object? _pushEntryChoiceFailure;

  void _noticeChoiceGenerationFailureOnce(
    QuestionInteractionState interaction,
    QuestionInteractionNotifier notifier,
  ) {
    final sseError = interaction.sseError;
    if (sseError == null) return;
    if (widget.isPushEntry && _pushEntryChoiceFailure == null) {
      _pushEntryChoiceFailure = sseError;
    }
    if (identical(sseError, _pushEntryChoiceFailure)) return;
    _proAccessNotice.showOnceForChoiceGeneration(
      context,
      ref,
      interaction,
      notifier,
    );
  }

  /// 이 화면에서 답안을 제출했는지 (벗어날 때 학습 현황 갱신 여부)
  bool _hasSubmittedAny = false;

  /// 채점 결과 (있으면 선택지 채점 표시 + 피드백 바)
  SubmitResult? _gradedResult;

  /// 채점 당시 고른 보기 키 (채점 뒤 선택이 바뀌어도 표시 고정)
  String? _gradedSelectedKey;

  /// dispose 시점에는 ref 를 쓸 수 없어 미리 잡아 둔 컨테이너
  late final ProviderContainer _container;

  @override
  void initState() {
    super.initState();
    _container = ProviderScope.containerOf(context, listen: false);
    final gradedSnapshot = widget.gradedSnapshot;
    if (gradedSnapshot != null) {
      _gradedResult = gradedSnapshot.result;
      _gradedSelectedKey = gradedSnapshot.selectedKey;
      // 잠금 엔진의 제출은 앱 엔진 화면에 반영 전 > 벗어날 때 학습 현황 갱신
      _hasSubmittedAny = true;
    }
    // 해설 패널은 앱 공용 상태 > 아래 화면(유사 문제로 연 앞 문제)의 열린 해설을 닫고 시작
    if (_container.exists(aiExplanationSessionProvider)) {
      Future.microtask(
        () =>
            _container.read(aiExplanationSessionProvider.notifier).closePanel(),
      );
    }
  }

  @override
  void dispose() {
    // 제출마다가 아니라 풀이 흐름을 벗어날 때 한 번만 갱신 (챕터 풀이와 같은 방식)
    if (_hasSubmittedAny) refreshLearningData(_container.invalidate);
    super.dispose();
  }

  /// 문제 상세 다시 받기 (오류 안내도 다시 가능)
  void _retryQuestionDetail() {
    _isProAccessNoticed = false;
    ref.invalidate(questionDetailProvider(widget.questionUuid));
  }

  @override
  Widget build(BuildContext context) {
    final detailAsync = ref.watch(questionDetailProvider(widget.questionUuid));
    final interaction = ref.watch(
      questionInteractionProvider(widget.questionUuid),
    );
    final notifier = ref.read(
      questionInteractionProvider(widget.questionUuid).notifier,
    );
    _noticeChoiceGenerationFailureOnce(interaction, notifier);
    // 선택지 받기가 하루 한도로 막힘 > 본문은 한도 화면, 하단 바 없음
    final choiceLimitFailure = dailyLimitFailureOfChoiceGeneration(interaction);

    // 링크로 바로 연 화면: 아래 화면 없음 > 뒤로(화면 버튼·Android 뒤로 키) 시 홈 (#1256)
    final hasScreenBelow = ModalRoute.of(context)?.canPop ?? true;

    return PopScope<Object?>(
      canPop: hasScreenBelow,
      onPopInvokedWithResult: (isPopped, _) {
        if (!isPopped) context.go(AppRoutes.home);
      },
      child: Scaffold(
        // 하단 제출 바(글래스) 뒤로 본문이 비쳐 보이도록 body 를 바 아래까지 확장한다.
        extendBody: true,
        appBar: PassqlNavBar(
          title: detailAsync.valueOrNull?.topicName ?? '문제 풀기',
          leading: PassqlNavLeading.back,
          // Android 뒤로 키와 같은 길 (아래 PopScope)
          onLeadingTap: () => Navigator.maybePop(context),
          // 즐겨찾기 별 (#1082)
          trailing: QuestionBookmarkButton(questionUuid: widget.questionUuid),
        ),
        // 로딩 자리 스켈레톤 > 내용 페이드 교체, 해설 시트는 본문 위에 떠서 하단 바를 가리지 않음
        body: AiExplanationDock(
          child: PassqlAsyncSwitcher(
            value: detailAsync,
            loadingBuilder: () => const QuestionSolvingSkeleton(),
            onRetry: _retryQuestionDetail,
            // 프로 접근·한도·없는 문제는 사유 화면
            errorBuilder: (error) {
              _showProAccessFeedbackOnce(error);
              return QuestionLoadErrorView(
                error: error,
                onRetry: _retryQuestionDetail,
              );
            },
            // 선택지 한도 화면 <-> 풀이 본문 교체도 페이드
            dataKeyOf: (_) => choiceLimitFailure != null ? 'limit' : 'data',
            dataBuilder: (question) {
              // 로드 성공 > 알림 진입 억제 해제 (이후 실패는 일반 진입처럼 안내)
              _isProAccessNoticed = false;
              // 최초 1회: 선택지 준비(재사용·생성 판단은 notifier 몫)
              if (!_isChoicesInitialized) {
                _isChoicesInitialized = true;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  final gradedSnapshot = widget.gradedSnapshot;
                  if (gradedSnapshot == null) {
                    notifier.initializeChoices(question);
                  } else {
                    _restoreGraded(gradedSnapshot, notifier);
                  }
                });
              }

              if (choiceLimitFailure != null) {
                return QuestionLoadErrorView(
                  error: choiceLimitFailure,
                  onRetry: notifier.startSseGeneration,
                );
              }
              // Scaffold 안쪽 context 여야 extendBody 가 더한 하단 바 높이를 읽는다.
              return Builder(
                builder: (context) => QuestionSolvingBody(
                  questionUuid: widget.questionUuid,
                  question: question,
                  interaction: interaction,
                  notifier: notifier,
                  submitResult: _gradedResult,
                  gradedSelectedKey: _gradedSelectedKey,
                  shouldShowChoiceModeIndicator: !widget.isWrongNoteRetry,
                  // 재시도가 소용없는 오류여도 다시 눌러 볼 수 있게 (막다른 길 방지)
                  shouldAlwaysAllowRetry: true,
                  // 유사 문제 (무료면 숨김)
                  gradedFooter: ref.watch(shouldShowProUiProvider)
                      ? null
                      : SimilarQuestionsSection(
                          questionUuid: widget.questionUuid,
                        ),
                ),
              );
            },
          ),
        ),
        // 하단 바 — 미제출: 제출 / 채점 뒤: 피드백 바 / 한도 화면: 없음
        bottomNavigationBar: !detailAsync.hasValue || choiceLimitFailure != null
            ? null
            : _gradedResult == null
            ? QuestionSubmitBar(
                interaction: interaction,
                onSubmit: () => _submitAnswer(context, notifier),
              )
            : _buildFeedbackBar(_gradedResult!, interaction),
      ),
    );
  }

  /// 잠금화면 채점 복원: 보기·고른 답 > 해설함 추가 > 해설 펼치기 (재제출 없음)
  void _restoreGraded(
    LockScreenGradedSnapshot snapshot,
    QuestionInteractionNotifier notifier,
  ) {
    if (!mounted) return;
    notifier.restoreSubmitted(
      choiceSetId: snapshot.choiceSetId,
      choices: snapshot.choices,
      selectedKey: snapshot.selectedKey,
    );
    addSubmissionExplanationEntry(
      ref,
      questionUuid: widget.questionUuid,
      result: snapshot.result,
      selectedKey: snapshot.selectedKey,
      questionNumber: null,
      displayLabelByChoiceKey: choiceDisplayLabelsOf(snapshot.choices),
    );
    final request = ChoiceExplanationRequest.fromSubmission(
      questionUuid: widget.questionUuid,
      result: snapshot.result,
      selectedChoiceKey: snapshot.selectedKey,
    );
    if (request != null) {
      ref.read(aiExplanationSessionProvider.notifier).openEntry(request.id);
    }
  }

  /// 채점 뒤 하단 바: 정답/오답 + 해설 미리보기 > 닫기 · 다음 문제 풀기(랜덤 풀기, 크레딧 1개)
  Widget _buildFeedbackBar(
    SubmitResult gradedResult,
    QuestionInteractionState interaction,
  ) {
    final explanationEntry = watchExplanationEntryOfSubmission(
      ref,
      questionUuid: widget.questionUuid,
      result: gradedResult,
      selectedKey: _gradedSelectedKey,
    );
    return ChapterFeedbackBar(
      result: gradedResult,
      questionUuid: widget.questionUuid,
      explanationEntry: explanationEntry,
      onOpenExplanation: explanationEntry == null
          ? null
          : () => ref
                .read(aiExplanationSessionProvider.notifier)
                .openEntry(explanationEntry.id),
      correctDisplayLabel: findChoiceDisplayLabel(
        interaction.activeChoices,
        gradedResult.correctKey,
      ),
      actions: [
        ResultCloseButton(onPressed: () => leaveSolvingFlow(context)),
        const ContinueSolvingButton(label: ResultActionLabels.nextQuestion),
      ],
    );
  }

  Future<void> _submitAnswer(
    BuildContext context,
    QuestionInteractionNotifier notifier,
  ) async {
    // 고른 보기·표시 라벨 미리 저장 (제출 뒤 interaction 이 바뀔 수 있음)
    final interactionBeforeSubmit = ref.read(
      questionInteractionProvider(widget.questionUuid),
    );
    final selectedKey = interactionBeforeSubmit.selectedChoiceKey ?? '';
    final displayLabelByChoiceKey = choiceDisplayLabelsOf(
      interactionBeforeSubmit.activeChoices,
    );
    final SubmitResult? submitResult;
    try {
      submitResult = await notifier.submit();
    } on AppException catch (exception) {
      if (!context.mounted) return;
      // 제출 시점 하루 한도·프로 필요 > 한도 시트(광고·세트)·이용권 시트, 풀리면 다시 제출 (#867·#963)
      final shouldResubmit = await showSubmitFailureFeedback(
        context,
        ref,
        exception,
      );
      if (!shouldResubmit || !context.mounted) return;
      return _submitAnswer(context, notifier);
    }
    if (!context.mounted || submitResult == null) return;
    // 채점 표시 > 해설함 추가 (미리보기 해설 조회 시작)
    setState(() {
      _hasSubmittedAny = true;
      _gradedResult = submitResult;
      _gradedSelectedKey = selectedKey;
    });
    addSubmissionExplanationEntry(
      ref,
      questionUuid: widget.questionUuid,
      result: submitResult,
      selectedKey: selectedKey,
      questionNumber: null,
      displayLabelByChoiceKey: displayLabelByChoiceKey,
    );
  }
}
