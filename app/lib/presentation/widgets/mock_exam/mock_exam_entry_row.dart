import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../router/app_routes.dart';
import '../../design/design.dart';
import '../../providers/mock_exam_providers.dart';
import '../../providers/plan_providers.dart';

/// 모의고사 바로가기 행 (홈 구간·문제 탭 공용): 풀이 중이면 이어서 풀기 안내, 아니면 형식 한 줄
/// 무료 회원이 무료 최신 기출을 풀 수 있으면 둘째 줄 앞에 "최신 기출 무료" (#1184)
/// 등급 판정은 목록 화면이 서버 응답으로 (여기서는 이동만)
class MockExamEntryRow extends ConsumerWidget {
  const MockExamEntryRow({
    super.key,
    this.title = defaultTitle,
    this.hasHorizontalPadding = true,
    this.shouldShowFreeTrialBadge = true,
  });

  static const String defaultTitle = 'SQLD 모의고사';

  /// 행 제목 (홈은 구간 제목이 `SQLD 모의고사` 라 풀이 방식을 말함)
  final String title;
  final bool hasHorizontalPadding;

  /// `무료 1회` 배지를 둘지 (홈 다음에 할 일 카드가 같은 안내를 하면 false, #993)
  final bool shouldShowFreeTrialBadge;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.passqlColors;
    final rounds = ref.watch(mockExamRoundsProvider).valueOrNull;
    final inProgressAttempt = rounds?.inProgressAttempt;
    final rule = rounds?.examRule;
    // 무료 회원이 지금 시작할 수 있는 체험 회차가 있으면 `무료 1회` 배지 (#980)
    final isFreeMember = ref.watch(shouldShowProUiProvider);
    final hasFreeTrial =
        shouldShowFreeTrialBadge &&
        isFreeMember &&
        (rounds?.rounds.any(
              (round) => round.isFreeTrialRound && round.canStart,
            ) ??
            false);
    final hasFreePastExam =
        isFreeMember &&
        (rounds?.rounds.any(
              (round) => round.isFreePastExamRound && round.canStart,
            ) ??
            false);
    final formatText = rule != null
        ? '${rule.questionCount}문항 ${rule.durationMinutes}분 | 합격, 과락 판정'
        : '합격, 과락까지 바로 판정';
    final String subtitle = inProgressAttempt != null
        // 풀이 중 상태는 오른쪽 배지가 말함 (FINAL·기출도 맞게 회차 제목 그대로)
        ? '${inProgressAttempt.title} | 이어서 풀기'
        : hasFreePastExam
        ? '최신 기출 무료 | $formatText'
        : formatText;
    return PassqlListRow(
      title: title,
      subtitle: subtitle,
      leading: PassqlIconTile(
        icon: PassqlSemanticIcons.mockExam,
        color: colors.accent,
      ),
      trailing: inProgressAttempt != null
          ? const PassqlBadge(text: '풀이 중', kind: PassqlBadgeKind.warning)
          : hasFreeTrial
          ? const PassqlBadge(text: '무료 1회', kind: PassqlBadgeKind.success)
          : null,
      hasChevron: true,
      hasHorizontalPadding: hasHorizontalPadding,
      onTap: () => context.push(
        inProgressAttempt != null
            ? AppRoutes.mockExamAttempt(inProgressAttempt.attemptUuid)
            : AppRoutes.mockExams,
      ),
    );
  }
}
