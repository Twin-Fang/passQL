import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/question_difficulty.dart';
import '../../../data/models/home/question_summary.dart';
import '../../../router/app_routes.dart';
import '../../design/design.dart';
import '../../providers/home_providers.dart';
import '../../providers/pro_ui_providers.dart';
import '../question/stem_text.dart';

/// 홈 「더 풀기」 추천 문제 행 (#1198): 탭 > 추천 3개 시트 > 문제 풀이
/// 잠금(무료·결제 켜짐)·판정 전이면 숨김. 추천 요청은 시트를 열 때만 (홈 첫 표시 요청 없음)
class RecommendedQuestionsRow extends ConsumerWidget {
  const RecommendedQuestionsRow({super.key, this.hasHorizontalPadding = true});

  /// false: 이미 좌우 여백이 있는 구간 면 안 (홈 구간)
  final bool hasHorizontalPadding;

  static const String title = '추천 문제';

  /// 잠금 판정이 풀림으로 끝났는가 (행 표시 조건, 구분선도 함께 판정)
  static bool isVisibleIn(WidgetRef ref) =>
      ref.watch(isProFeatureLockedProvider).valueOrNull == false;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PassqlListRow(
      title: title,
      subtitle: '내 풀이 기록으로 고른 3문제',
      leading: PassqlIconTile(
        icon: CupertinoIcons.scope,
        color: context.passqlColors.accent,
      ),
      hasChevron: true,
      hasHorizontalPadding: hasHorizontalPadding,
      onTap: () => showPassqlSheet<void>(
        context,
        title: title,
        builder: (_) => const _RecommendedQuestionsSheetBody(),
      ),
    );
  }
}

/// 시트 본문: 로딩 > 추천 행 목록 / 없음·실패 한 줄
class _RecommendedQuestionsSheetBody extends ConsumerWidget {
  const _RecommendedQuestionsSheetBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recommendationsAsync = ref.watch(recommendedQuestionsProvider);
    if (recommendationsAsync.isLoading) {
      return const Padding(
        padding: EdgeInsets.all(PassqlSpacing.xl),
        child: PassqlLoadingIndicator(),
      );
    }
    final questions = recommendationsAsync.valueOrNull?.questions ?? const [];
    if (questions.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(PassqlSpacing.xl),
        child: Text(
          '추천할 문제가 아직 없어요',
          textAlign: TextAlign.center,
          style: PassqlTypography.subheadline.copyWith(
            color: context.passqlColors.secondaryLabel,
          ),
        ),
      );
    }
    final colors = context.passqlColors;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        PassqlSpacing.md,
        PassqlSpacing.xs,
        PassqlSpacing.md,
        PassqlSpacing.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < questions.length; i++) ...[
            // 행 사이 헤어라인
            if (i > 0)
              Container(height: PassqlSize.hairline, color: colors.separator),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: PassqlSpacing.sm),
              child: _QuestionRow(
                question: questions[i],
                // 시트를 닫고 풀이로 (뒤로 오면 홈)
                onTap: () {
                  Navigator.of(context).pop();
                  context.push(
                    AppRoutes.questionDetail(questions[i].questionUuid),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _QuestionRow extends StatelessWidget {
  final QuestionSummary question;
  final VoidCallback? onTap;

  const _QuestionRow({required this.question, this.onTap});

  /// 난이도 앞 메타 글자: "SQL 기본 | 최신 경향" (없는 항목 생략, #523)
  static String _metaTextOf(QuestionSummary question) =>
      [?question.topicName, if (question.isLatestTrend) '최신 경향'].join(' | ');

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final metaStyle = PassqlTypography.footnote.copyWith(
      color: colors.secondaryLabel,
    );
    final metaText = _metaTextOf(question);
    final difficultyLevel = toQuestionDifficultyLevel(question.difficulty);
    final hasMetaLine = metaText.isNotEmpty || difficultyLevel != null;
    return PassqlPressable(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 제목 위 회색 메타 한 줄: "SQL 기본 | 최신 경향 | ━━─ 어려움" (칩 없이, 풀이 머리와 같은 모양, #1147)
          if (hasMetaLine) ...[
            Text.rich(
              TextSpan(
                style: metaStyle,
                children: [
                  TextSpan(text: metaText),
                  if (difficultyLevel != null) ...[
                    if (metaText.isNotEmpty) const TextSpan(text: ' | '),
                    PassqlDifficultyIndicator.spanOf(
                      difficultyLevel,
                      metaStyle,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: PassqlSpacing.xxs),
          ],
          Text(
            stripCodeFences(question.stemPreview ?? ''),
            style: PassqlTypography.subheadline.copyWith(color: colors.label),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
