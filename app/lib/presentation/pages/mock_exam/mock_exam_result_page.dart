import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/review/store_review_prompter.dart';
import '../../../data/models/mock_exam/mock_exam_enums.dart';
import '../../../data/models/mock_exam/mock_exam_result.dart';
import '../../../router/app_routes.dart';
import '../../design/design.dart';
import '../../providers/mock_exam_providers.dart';
import '../../widgets/mock_exam/mock_exam_past_exam_notice.dart';
import '../../widgets/mock_exam/mock_exam_result_grid.dart';
import '../../widgets/mock_exam/mock_exam_score_hero.dart';
import '../../widgets/mock_exam/mock_exam_subject_breakdown.dart';
import '../../widgets/pro/locked_preview_samples.dart';
import '../../widgets/pro/pro_locked_section.dart';
import '../../widgets/pro/pro_offer_sheet.dart';
import '../../widgets/review/store_review_prompt_on_result.dart';
import '../../widgets/stats/ai_analysis_action_buttons.dart';

/// 모의고사 결과 (#866): 합격·불합격 > 과목·토픽(프로) > 다음에 할 일 > 정오 번호판 > 문항 해설(프로)
/// 무료는 서버가 뺀 묶음(lockedSections)을 잠금 자리 하나로 (첫 잠긴 묶음 자리, 둘 다면 합침, #993), 정오 번호판은 공개
/// 무료 다음에 할 일(서버 무료 처방)은 잠금 자리 위 (막다른 결과 방지, #1184)
/// 기출 복원 회차는 맨 아래 면책 한 줄 (#1079)
class MockExamResultPage extends ConsumerWidget {
  const MockExamResultPage({
    super.key,
    required this.attemptUuid,
    this.isJustSubmitted = false,
  });

  final String attemptUuid;

  /// 풀이 화면에서 막 제출한 진입인지 (회차 목록·점수 추이에서 다시 열면 false)
  final bool isJustSubmitted;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resultAsync = ref.watch(mockExamResultProvider(attemptUuid));
    return Scaffold(
      appBar: PassqlNavBar(
        title: resultAsync.valueOrNull?.title ?? '모의고사 결과',
        leading: PassqlNavLeading.close,
        onLeadingTap: () => _close(context),
      ),
      body: SafeArea(
        child: PassqlAsyncSwitcher(
          value: resultAsync,
          onRetry: () => ref.invalidate(mockExamResultProvider(attemptUuid)),
          failureTargetWithParticle: '결과를',
          dataBuilder: (examResult) {
            final resultBody = _ResultBody(
              attemptUuid: attemptUuid,
              examResult: examResult,
            );
            // 막 제출한 진입에만 스토어 평가 요청 시도 (좋은 결과 = 합격)
            if (!isJustSubmitted) return resultBody;
            return StoreReviewPromptOnResult(
              trigger: StoreReviewTrigger.mockExam,
              isGoodResult: examResult.isPassed,
              child: resultBody,
            );
          },
        ),
      ),
    );
  }

  /// 닫기: 쌓인 화면이 있으면 뒤로, 없으면(풀이에서 대신 열림) 회차 목록
  static void _close(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.mockExams);
    }
  }
}

class _ResultBody extends ConsumerWidget {
  const _ResultBody({required this.attemptUuid, required this.examResult});

  final String attemptUuid;
  final MockExamResultResponse examResult;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.passqlColors;
    final nextStep = examResult.nextStep;
    final unappliedAnswerCount = ref.watch(
      mockExamUnappliedCountProvider(attemptUuid),
    );
    final lockedSection = _lockedSectionOf(examResult);
    final nextStepCard = nextStep == null
        ? null
        : PassqlCard(
            title: nextStep.headline,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  nextStep.message,
                  style: PassqlTypography.subheadline.copyWith(
                    color: colors.secondaryLabel,
                  ),
                ),
                AiAnalysisActionButtons(
                  actions: nextStep.actions,
                  mockExamAttemptUuid: attemptUuid,
                ),
              ],
            ),
          );
    final sections = <Widget>[
      MockExamScoreHero(examResult: examResult),
      if (unappliedAnswerCount > 0)
        PassqlCallout(
          kind: PassqlCalloutKind.accent,
          label: '시간 종료',
          child: Text('$unappliedAnswerCount문제의 답은 시험 시간이 끝난 뒤라 반영되지 않았어요'),
        ),
      // 무료: 다음에 할 일 > 잠금 자리, 프로: 과목·토픽 > 다음에 할 일
      if (examResult.isSubjectDetailLocked) ...[
        ?nextStepCard,
        ?lockedSection,
      ] else ...[
        if (examResult.subjects.isNotEmpty)
          MockExamSubjectBreakdown(examResult: examResult),
        ?nextStepCard,
      ],
      PassqlCard(
        title: '문항별 정오',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MockExamResultGrid(
              questionMarks: examResult.questionMarks,
              onQuestionTap: (questionNumber) => examResult.isReviewLocked
                  ? showProOfferSheet(context, ref)
                  : context.push(
                      AppRoutes.mockExamReview(attemptUuid, questionNumber),
                    ),
            ),
            // 잠금이면 아래 잠금 자리가 같은 안내를 하므로 생략
            if (!examResult.isReviewLocked) ...[
              const SizedBox(height: PassqlSpacing.sm),
              Text(
                '번호를 누르면 정답과 보기 해설을 볼 수 있어요',
                style: PassqlTypography.footnote.copyWith(
                  color: colors.secondaryLabel,
                ),
              ),
            ],
          ],
        ),
      ),
      // 과목이 잠겼으면 위에서 이미 합쳐 보임
      if (examResult.isReviewLocked && !examResult.isSubjectDetailLocked)
        ?lockedSection,
      if (examResult.roundType == MockExamRoundType.pastExam)
        const MockExamPastExamNotice(),
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        PassqlSpacing.md,
        PassqlSpacing.md,
        PassqlSpacing.md,
        PassqlSpacing.xl,
      ),
      children: [
        // 등장 연출은 점수 숫자 하나 (구간은 바로 그림)
        for (var index = 0; index < sections.length; index++) ...[
          if (index > 0) const SizedBox(height: PassqlSpacing.lg),
          sections[index],
        ],
      ],
    );
  }

  /// 잠긴 묶음 > 잠금 자리 하나: 과목·토픽, 문항 해설, 둘 다면 미리보기 둘을 한 자리에 (없으면 null)
  static Widget? _lockedSectionOf(MockExamResultResponse examResult) =>
      switch ((examResult.isSubjectDetailLocked, examResult.isReviewLocked)) {
        (true, true) => const ProLockedSection(
          preview: Column(
            children: [
              MockExamDetailLockedSample(),
              SizedBox(height: PassqlSpacing.sm),
              MockExamReviewLockedSample(),
            ],
          ),
          caption: LockedPreviewCaptions.mockExamResult,
        ),
        (true, false) => const ProLockedSection(
          preview: MockExamDetailLockedSample(),
          caption: LockedPreviewCaptions.mockExamDetail,
        ),
        (false, true) => const ProLockedSection(
          preview: MockExamReviewLockedSample(),
          caption: LockedPreviewCaptions.mockExamReview,
        ),
        (false, false) => null,
      };
}
