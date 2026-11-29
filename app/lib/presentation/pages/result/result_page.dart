import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../data/models/question/locked_section_names.dart';
import '../../../router/app_routes.dart';
import '../../../router/result_route_arguments.dart';
import '../../../router/solving_flow_exit.dart';
import '../../design/design.dart';
import '../../providers/ai_explanation_session_provider.dart';
import '../../providers/choice_explanation_providers.dart';
import '../../providers/plan_providers.dart';
import '../../providers/question_providers.dart';
import '../../widgets/ai_explanation/ai_explanation_content.dart';
import '../../widgets/community/community_opinion_chip.dart';
import '../../widgets/pro/locked_preview_samples.dart';
import '../../widgets/pro/pro_locked_section.dart';
import '../../widgets/question/execute_result_card.dart';
import '../../widgets/question/execution_comparison_card.dart';
import '../../widgets/question/result_rows_table.dart';
import '../../widgets/question/stem_text.dart';
import '../../widgets/question/sql_practice_card.dart';
import '../../widgets/report/report_button.dart';
import '../../widgets/result/result_actions.dart';
import '../../widgets/result/similar_questions_section.dart';

/// 정답/오답 피드백 화면.
/// 이동 인자(ResultRouteArguments 가 해석)로 채점 결과를 받아 렌더링. API 재호출 없음.
class ResultPage extends ConsumerWidget {
  /// 없으면 결과 없음 화면
  final QuestionResultArguments? arguments;

  const ResultPage({super.key, this.arguments});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = arguments?.result;

    if (result == null) {
      return PassqlStatusScaffold(
        leading: PassqlNavLeading.close,
        onLeadingTap: () => leaveSolvingFlow(context),
        body: PassqlStatusView.empty(
          icon: CupertinoIcons.exclamationmark_circle,
          title: PassqlLoadFailureCopy.resultLoadFailedTitle,
        ),
      );
    }

    // questionUuid는 GoRouterState pathParameters에서 꺼낸다.
    final goRouterState = GoRouterState.of(context);
    final questionUuid =
        goRouterState.pathParameters[AppRoutes.questionUuidParameter] ?? '';
    final isCorrect = result.isCorrect;
    final colors = context.passqlColors;
    // 무료(결제 켜짐): 실행 결과 자리 블러, 유사 문제 숨김 (요청 없음)
    final shouldShowProUi = ref.watch(shouldShowProUiProvider);

    // AI 해설: 제출한 선택지 세트를 알 때만 (모르면 생성 근거 카드로 대신)
    final explanationRequest = ChoiceExplanationRequest.fromSubmission(
      questionUuid: questionUuid,
      result: result,
      selectedChoiceKey: arguments?.selectedChoiceKey,
    );
    final explanationEntry = explanationRequest == null
        ? null
        : AiExplanationEntry(
            request: explanationRequest,
            isCorrect: isCorrect,
            displayLabelByChoiceKey:
                arguments?.displayLabelByChoiceKey ?? const {},
            rationale: result.rationale,
            correctChoiceKey: result.correctKey,
          );

    // 오답이면 정답 선택지 키를 제목에 다시 보여 준다(기존 헤더 문구 보존).
    final correctLabel = arguments?.correctDisplayLabel ?? result.correctKey;
    final correctTitle = !isCorrect && correctLabel != null
        ? '정답 ($correctLabel)'
        : '정답';
    // 개념 보기 정답 본문 (풀이 화면이 넘겨준 값, 없거나 비면 라벨만)
    final correctChoiceBody = arguments?.correctChoiceBody?.trim();
    final conceptCorrectBody =
        correctChoiceBody == null || correctChoiceBody.isEmpty
        ? null
        : correctChoiceBody;
    final selectedResult = result.selectedResult;
    final correctResult = result.correctResult;
    // 실습 입력 보조용 표·열 이름: 풀이 화면이 이미 불러온 문제 상세에서만 (새로 요청하지 않음)
    final questionDetail =
        questionUuid.isNotEmpty &&
            ref.exists(questionDetailProvider(questionUuid))
        ? ref.read(questionDetailProvider(questionUuid)).valueOrNull
        : null;

    // 뒤로가기 = 닫기 (제출을 마친 풀이 화면으로 돌아가지 않음)
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) leaveSolvingFlow(context);
      },
      child: PassqlResultScaffold(
        title: '채점 결과',
        onClose: () => leaveSolvingFlow(context),
        header: _ResultHeader(isCorrect: isCorrect),
        sections: [
          // 오답일 때만 내가 고른 SQL 을 보여 준다.
          if (!isCorrect && result.selectedSql != null)
            PassqlCard(
              title: '내 답',
              child: PassqlCodeBlock(code: result.selectedSql!),
            ),
          // EXECUTABLE: 정답 SQL, CONCEPT_ONLY: 정답 보기 라벨 + 본문 (본문 모르면 라벨만)
          if (result.correctSql != null)
            PassqlCard(
              title: correctTitle,
              child: PassqlCodeBlock(code: result.correctSql!),
            )
          else
            PassqlCard(
              // 본문을 보여 주면 정답·오답 모두 제목에 보기 라벨
              title: conceptCorrectBody == null || correctLabel == null
                  ? correctTitle
                  : '정답 ($correctLabel)',
              child: conceptCorrectBody == null
                  ? Text(
                      correctLabel ?? '-',
                      style: PassqlTypography.callout.copyWith(
                        color: colors.label,
                      ),
                    )
                  : _ConceptChoiceBody(body: conceptCorrectBody),
            ),
          // 카드가 이미 좌우 inset 을 가지므로 목록 inset 과 겹치지 않게 가로 여백을 뺀다.
          // 오답: 내 답 vs 정답 실행 결과 비교, 정답: 정답 실행 결과 (#727)
          if (!isCorrect && selectedResult != null && correctResult != null)
            ExecutionComparisonCard(
              myResult: selectedResult,
              correctResult: correctResult,
              myChoiceLabel: arguments
                  ?.displayLabelByChoiceKey[arguments?.selectedChoiceKey],
              correctChoiceLabel: correctLabel,
              margin: EdgeInsets.zero,
            )
          else if (correctResult != null)
            ExecuteResultCard(result: correctResult, margin: EdgeInsets.zero)
          else if (shouldShowProUi &&
              result.lockedSections.isExecutionResultLocked)
            const ProLockedSection(
              preview: ExecutionResultLockedSample(),
              caption: LockedPreviewCaptions.executionResult,
            ),
          // 실행형: 정답 SQL 로 직접 실행해보기 (#727)
          if (result.correctSql != null && questionUuid.isNotEmpty)
            SqlPracticeCard(
              questionUuid: questionUuid,
              correctSql: result.correctSql,
              mySql: isCorrect ? null : result.selectedSql,
              schemaTables: questionDetail?.schemaTables ?? const [],
              margin: EdgeInsets.zero,
            ),
          // 해설: AI 해설 본문(실패 시 근거 폴백 포함) 또는 생성 근거
          if (explanationEntry != null)
            // 머리는 다른 해설 자리와 같은 AI 머리(반짝이 아이콘 + 제목)
            PassqlCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const PassqlAiHeader(title: 'AI 해설'),
                  const SizedBox(height: PassqlSpacing.sm),
                  AiExplanationContent(entry: explanationEntry),
                ],
              ),
            )
          else if (result.rationale != null && result.rationale!.isNotEmpty)
            PassqlCard(
              title: '해설',
              child: Text(
                result.rationale!,
                style: PassqlTypography.callout.copyWith(color: colors.label),
              ),
            ),
          // 의견 N 칩 + 문제 신고
          if (questionUuid.isNotEmpty)
            Row(
              children: [
                CommunityOpinionChip(questionUuid: questionUuid),
                const Spacer(),
                if (result.submissionUuid != null)
                  ReportButton(
                    questionUuid: questionUuid,
                    submissionUuid: result.submissionUuid!,
                    choiceSetUuid: result.choiceSetUuid,
                  ),
              ],
            ),
          // 유사 문제 (비동기 로드, 무료면 숨김)
          if (questionUuid.isNotEmpty && !shouldShowProUi)
            SimilarQuestionsSection(questionUuid: questionUuid),
        ],
        // 다음 문제(랜덤 풀기, 크레딧 1개) > 닫기
        primaryAction: const ContinueSolvingButton(
          label: ResultActionLabels.nextQuestion,
        ),
        actions: [
          ResultCloseButton(onPressed: () => leaveSolvingFlow(context)),
        ],
      ),
    );
  }
}

/// 개념 정답 보기 본문: 결과 행 JSON 이면 작은 표, 아니면 인라인 코드 섞인 글 (보기 카드와 같은 표시)
class _ConceptChoiceBody extends StatelessWidget {
  const _ConceptChoiceBody({required this.body});

  final String body;

  @override
  Widget build(BuildContext context) {
    final resultRows = parseResultRows(body);
    if (resultRows != null) return ResultRowsTable(rows: resultRows);
    return InlineCodeText(
      body,
      style: PassqlTypography.callout.copyWith(
        color: context.passqlColors.label,
      ),
    );
  }
}

/// 결과 머리: 정답/오답 표시 + 처음 나타날 때 한 번 햅틱 (챕터 피드백 바와 같은 느낌)
class _ResultHeader extends StatefulWidget {
  const _ResultHeader({required this.isCorrect});

  final bool isCorrect;

  @override
  State<_ResultHeader> createState() => _ResultHeaderState();
}

class _ResultHeaderState extends State<_ResultHeader> {
  @override
  void initState() {
    super.initState();
    PassqlHaptics.playAnswerResult(isCorrect: widget.isCorrect);
  }

  @override
  Widget build(BuildContext context) {
    return PassqlResultMark(
      isCorrect: widget.isCorrect,
      isLarge: true,
      label: widget.isCorrect ? '정답이에요' : '오답이에요',
    );
  }
}
