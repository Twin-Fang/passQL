import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/date_format.dart';
import '../../../presentation/providers/chapter_providers.dart';
import '../../../router/app_routes.dart';
import '../../../router/solving_flow_exit.dart';
import '../../design/design.dart';
import '../../widgets/ads/rewarded_interstitial_on_result.dart';
import '../../widgets/notification/study_result_seen_recorder.dart';
import '../../widgets/result/result_actions.dart';
import '../../widgets/result/solved_question_result_table.dart';

/// 챕터 결과 화면: 점수 고리(흐름 이름) > 분석(오답 안내·시간) > 푼 문제 표(틀린 문제 먼저) > 이어 풀기 > 오답 노트(틀린 문제 있을 때)·닫기
///
/// 이동 인자 [summary] 로 렌더링 (없으면 결과 없음 화면). 중간에 나간 요약도 같은 화면
class ChapterResultPage extends StatelessWidget {
  final ChapterSummary? summary;

  const ChapterResultPage({super.key, this.summary});

  // 상단 바 제목 (랜덤 풀기 요약과 같은 말, 토픽 이름은 점수 고리 캡션)
  static const String _title = '이번에 푼 문제';

  // 결과 표 위 SQL 문 (#999)
  static const String _resultQuery = 'SELECT 문제, 결과\nFROM 챕터;';

  @override
  Widget build(BuildContext context) {
    final summary = this.summary;
    if (summary == null) {
      return PassqlStatusScaffold(
        title: _title,
        leading: PassqlNavLeading.close,
        onLeadingTap: () => leaveSolvingFlow(context),
        body: PassqlStatusView.empty(
          icon: CupertinoIcons.exclamationmark_circle,
          title: PassqlLoadFailureCopy.resultLoadFailedTitle,
        ),
      );
    }

    final correctCount = summary.results
        .where((result) => result.isCorrect)
        .length;
    final total = summary.results.length;
    final hasWrongAnswer = correctCount < total;

    final resultScaffold = PassqlResultScaffold(
      title: _title,
      onClose: () => leaveSolvingFlow(context),
      header: PassqlScoreHeader(
        score: correctCount,
        total: total,
        caption: summary.topicName,
      ),
      sections: [
        // 정답 수·정답률은 점수 고리가 보여 줌 > 분석은 오답 안내와 시간만
        PassqlCard(
          title: '분석',
          child: _Analysis(
            wrongCount: total - correctCount,
            totalDurationMs: summary.totalDurationMs,
            timedResultCount: summary.timedResultCount,
          ),
        ),
        // 틀린 문제 먼저, 많으면 앞 5행만 보이고 펼침
        SolvedQuestionResultTable(
          query: _resultQuery,
          isWrongFirst: true,
          solvedQuestions: [
            for (final result in summary.results)
              (questionUuid: result.questionUuid, isCorrect: result.isCorrect),
          ],
          isTopicShown: false,
        ),
      ],
      // 이어 풀기(랜덤 풀기) > 오답 노트(틀린 문제 있을 때)·닫기
      primaryAction: const ContinueSolvingButton(),
      actions: [
        if (hasWrongAnswer && summary.shouldOfferWrongNotes)
          PassqlButton(
            label: '오답 노트',
            variant: PassqlButtonVariant.plain,
            onPressed: () => context.push(AppRoutes.wrongNotes),
          ),
        ResultCloseButton(onPressed: () => leaveSolvingFlow(context)),
      ],
    );

    // 끝까지 푼 진입에만 보상형 전면 광고 제안 (결과 없음·중간 나가기 요약 제외, #963)
    // 결과를 본 기록 > 탭 화면 복귀 때 알림 권한 사전 안내 시점
    return StudyResultSeenRecorder(
      child: summary.isFinished
          ? RewardedInterstitialOnEnter(child: resultScaffold)
          : resultScaffold,
    );
  }
}

/// 분석 두 줄: 오답 안내(사실 한 줄) > 풀이 시간(전체·문제당 평균, 이번에 직접 푼 문제 기준)
class _Analysis extends StatelessWidget {
  const _Analysis({
    required this.wrongCount,
    required this.totalDurationMs,
    required this.timedResultCount,
  });
  final int wrongCount;
  final int totalDurationMs;

  /// 시간을 잰 문제 수 (0 이면 시간 줄 숨김)
  final int timedResultCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final wrongNoteMessage = wrongCount > 0
        ? '틀린 $wrongCount문제는 오답 노트에 모여요'
        : '모두 맞혔어요';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          wrongNoteMessage,
          style: PassqlTypography.callout.copyWith(color: colors.label),
        ),
        if (timedResultCount > 0) ...[
          const SizedBox(height: PassqlSpacing.xs),
          Text(
            '모두 ${_formatDuration(totalDurationMs)} | '
            '문제당 평균 ${_formatDuration(totalDurationMs ~/ timedResultCount)}',
            style: PassqlTypography.footnote.copyWith(
              color: colors.secondaryLabel,
            ),
          ),
        ],
      ],
    );
  }

  static String _formatDuration(int milliseconds) =>
      formatElapsedMinutesSeconds(Duration(milliseconds: milliseconds));
}
