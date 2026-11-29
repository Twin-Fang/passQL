import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/app_exception.dart';
import '../../../data/models/mock_exam/mock_exam_result.dart';
import '../../../data/models/mock_exam/mock_exam_sheet.dart';
import '../../design/design.dart';
import '../../providers/mock_exam_providers.dart';
import '../../providers/topic_providers.dart';
import '../../widgets/exam_answer/exam_answer_concept_links.dart';
import '../../widgets/question/choice_display_label.dart';
import '../../widgets/mock_exam/mock_exam_question_view.dart';

/// 모의고사 문항 해설 (#866, 프로): 내 답·정답 표시 보기 > 보기별 근거 > 요약 해설 > (틀린 문항) 개념 학습·토픽 풀기 링크, 이전·다음 / 오답만 보기
/// 결과 화면과 같은 결과 응답을 씀 (저장된 해설만, AI 호출 없음)
/// 전체·틀린 문항 전환은 늘 보임, 제목 번호는 지금 보이는 문항 (#1184)
class MockExamReviewPage extends ConsumerStatefulWidget {
  const MockExamReviewPage({
    super.key,
    required this.attemptUuid,
    required this.initialQuestionNumber,
    this.isInitiallyWrongOnly = false,
  });

  final String attemptUuid;
  final int initialQuestionNumber;

  /// 틀린 문항 필터로 열지 (결과 처방 「틀린 문항 다시 보기」 진입, #1197)
  final bool isInitiallyWrongOnly;

  @override
  ConsumerState<MockExamReviewPage> createState() => _MockExamReviewPageState();
}

class _MockExamReviewPageState extends ConsumerState<MockExamReviewPage> {
  late int _questionNumber = widget.initialQuestionNumber;
  late bool _isWrongOnly = widget.isInitiallyWrongOnly;

  @override
  Widget build(BuildContext context) {
    final resultAsync = ref.watch(mockExamResultProvider(widget.attemptUuid));
    final loadedResult = resultAsync.valueOrNull;
    final shownReview = loadedResult == null
        ? null
        : _shownReviewOf(_filteredReviewsOf(loadedResult));
    return Scaffold(
      appBar: PassqlNavBar(
        title: shownReview == null ? '해설' : '${shownReview.questionNumber}번 해설',
        leading: PassqlNavLeading.back,
      ),
      body: SafeArea(
        child: resultAsync.when(
          loading: () => const PassqlStatusView.loading(),
          error: (error, _) => PassqlStatusView.error(
            message: error.asAppException.message,
            onRetry: () =>
                ref.invalidate(mockExamResultProvider(widget.attemptUuid)),
          ),
          data: _buildBody,
        ),
      ),
    );
  }

  /// 지금 필터의 문항 목록 (틀린 문항 = 오답·안 푼 문항)
  List<MockExamQuestionReview> _filteredReviewsOf(
    MockExamResultResponse result,
  ) => _isWrongOnly
      ? result.reviews.where((review) => !review.isCorrect).toList()
      : result.reviews;

  /// 보이는 문항: 고른 번호가 목록에 없으면 첫 문항 (목록이 비면 null)
  MockExamQuestionReview? _shownReviewOf(
    List<MockExamQuestionReview> reviews,
  ) =>
      reviews
          .where((review) => review.questionNumber == _questionNumber)
          .firstOrNull ??
      reviews.firstOrNull;

  Widget _buildBody(MockExamResultResponse result) {
    final reviews = _filteredReviewsOf(result);
    final review = _shownReviewOf(reviews);
    final filterControl = Padding(
      padding: const EdgeInsets.fromLTRB(
        PassqlSpacing.md,
        PassqlSpacing.xs,
        PassqlSpacing.md,
        0,
      ),
      child: PassqlSegmentedControl<bool>(
        segments: const [
          PassqlSegment(value: false, label: '전체'),
          PassqlSegment(value: true, label: '틀린 문항'),
        ],
        selectedValue: _isWrongOnly,
        // 전환 전 보던 문항 기준 > 전환 후 보이는 문항 번호로 맞춤 (이전·다음 기준)
        onSelected: (isWrongOnly) => setState(() {
          _questionNumber = review?.questionNumber ?? _questionNumber;
          _isWrongOnly = isWrongOnly;
          final shownReview = _shownReviewOf(_filteredReviewsOf(result));
          if (shownReview != null) {
            _questionNumber = shownReview.questionNumber;
          }
        }),
      ),
    );
    if (review == null) {
      return Column(
        children: [
          filterControl,
          Expanded(
            child: PassqlStatusView.empty(
              icon: CupertinoIcons.checkmark_seal,
              title: '틀린 문항이 없어요',
            ),
          ),
        ],
      );
    }
    final reviewIndex = reviews.indexOf(review);
    return Column(
      children: [
        filterControl,
        Expanded(
          child: PassqlPageSlideSwitcher(
            child: SingleChildScrollView(
              key: ValueKey(review.questionNumber),
              padding: const EdgeInsets.only(bottom: PassqlSpacing.xl),
              child: MockExamQuestionView(
                questionNumber: review.questionNumber,
                subject: review.subject,
                topicName: review.topicName,
                stem: review.stem,
                schemaTables: review.schemaTables,
                figureSvg: review.figureSvg,
                choices: review.choices,
                choiceStateOf: (choice) => _choiceStateOf(choice, review),
                footer: _ReviewExplanation(review: review),
              ),
            ),
          ),
        ),
        PassqlBottomActionBar(
          actions: [
            Row(
              children: [
                Expanded(
                  child: PassqlButton(
                    label: '이전',
                    variant: PassqlButtonVariant.tinted,
                    size: PassqlButtonSize.regular,
                    onPressed: reviewIndex == 0
                        ? null
                        : () => setState(
                            () => _questionNumber =
                                reviews[reviewIndex - 1].questionNumber,
                          ),
                  ),
                ),
                const SizedBox(width: PassqlSpacing.sm),
                Expanded(
                  child: PassqlButton(
                    label: '다음',
                    size: PassqlButtonSize.regular,
                    onPressed: reviewIndex == reviews.length - 1
                        ? null
                        : () => setState(
                            () => _questionNumber =
                                reviews[reviewIndex + 1].questionNumber,
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  /// 정답 보기 초록, 내가 고른 오답 빨강, 나머지 흐림
  static PassqlChoiceState _choiceStateOf(
    MockExamChoice choice,
    MockExamQuestionReview review,
  ) {
    if (choice.key == review.correctChoiceKey) return PassqlChoiceState.correct;
    if (choice.key == review.selectedChoiceKey) return PassqlChoiceState.wrong;
    return PassqlChoiceState.dimmed;
  }
}

/// 보기 아래 해설: 내 답 한 줄 > 보기별 근거 > 요약 해설 > (틀린 문항) 개념 학습·토픽 풀기 링크
class _ReviewExplanation extends ConsumerWidget {
  const _ReviewExplanation({required this.review});

  final MockExamQuestionReview review;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.passqlColors;
    // 응답은 토픽 UUID 만 실음 > 링크가 받는 토픽 코드는 토픽 목록에서 짝지음
    final topicCode = review.isCorrect
        ? null
        : ref
              .watch(topicsProvider)
              .valueOrNull
              ?.where((topic) => topic.topicUuid == review.topicUuid)
              .firstOrNull
              ?.code;
    final labelByKey = choiceDisplayLabelsOf(
      review.choices.map((choice) => choice.toChoiceItem()).toList(),
    );
    final selectedLabel = review.selectedChoiceKey == null
        ? null
        : labelByKey[review.selectedChoiceKey];
    final verdict = selectedLabel == null
        ? '안 푼 문항이에요. 정답은 ${labelByKey[review.correctChoiceKey]}'
        : review.isCorrect
        ? '$selectedLabel 정답이에요'
        : '$selectedLabel 오답, 정답은 ${labelByKey[review.correctChoiceKey]}';
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        PassqlSpacing.md,
        PassqlSpacing.md,
        PassqlSpacing.md,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            verdict,
            style: PassqlTypography.headline.copyWith(
              color: review.isCorrect ? colors.correctText : colors.wrongText,
            ),
          ),
          const SizedBox(height: PassqlSpacing.sm),
          for (final choice in review.choices)
            if (choice.rationale != null && choice.rationale!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: PassqlSpacing.xs),
                child: Text(
                  '${labelByKey[choice.key]}  ${choice.rationale}',
                  style: PassqlTypography.subheadline.copyWith(
                    color: colors.label,
                  ),
                ),
              ),
          if (review.explanationSummary != null &&
              review.explanationSummary!.isNotEmpty) ...[
            const SizedBox(height: PassqlSpacing.sm),
            PassqlCallout(
              kind: PassqlCalloutKind.accent,
              label: '핵심 정리',
              child: Text(review.explanationSummary!),
            ),
          ],
          if (topicCode != null) ...[
            const SizedBox(height: PassqlSpacing.md),
            ExamAnswerConceptLinks(topicCode: topicCode),
          ],
        ],
      ),
    );
  }
}
