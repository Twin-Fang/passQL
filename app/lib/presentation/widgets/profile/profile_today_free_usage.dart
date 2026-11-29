import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/profile_pass_values.dart';
import '../../../router/app_routes.dart';
import '../../design/design.dart';
import '../../providers/plan_providers.dart';
import '../practice/daily_limit_reward_sheet.dart';
import 'profile_bonus_cards.dart';

/// 무료 오늘 크레딧 구간 (#816 A안): 제목·내역 링크 > 남은 크레딧 한 줄(누르면 크레딧 시트) > 크레딧 받는 방법 카드
/// 잔액 큰 숫자·게이지는 크레딧 시트 한 곳에만. 무료(결제 켜짐) + 오늘 한도 있음만, 앞 띠를 스스로 둠
class ProfileTodayFreeUsage extends ConsumerWidget {
  const ProfileTodayFreeUsage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref.watch(shouldShowProUiProvider)
        ? ref.watch(knownPlanProvider)
        : null;
    // 등급 응답이 없으면(개발자 도구 강제 등) 구간 생략
    if (plan == null || plan.effectiveTodayFreeLimit <= 0) {
      return const SizedBox.shrink();
    }
    final limit = plan.effectiveTodayFreeLimit;
    final remaining = remainingFreeSolves(
      used: plan.todayRandomSolvedCount,
      limit: limit,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const PassqlSectionGap(),
        PassqlSection(
          title: '오늘 크레딧',
          // 날짜별 받은·쓴 내역 화면
          trailing: PassqlSectionLink(
            label: '내역',
            semanticLabel: '크레딧 내역 보기',
            onTap: () => context.push(AppRoutes.creditHistory),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PassqlListRow(
                title: '남은 크레딧',
                leading: const PassqlCreditIcon(size: PassqlIconSize.lg),
                trailing: Text(
                  '$remaining / $limit',
                  style: PassqlTypography.headline.copyWith(
                    color: context.passqlColors.accentText,
                    fontFeatures: PassqlTypography.tabular,
                  ),
                ),
                hasChevron: true,
                hasHorizontalPadding: false,
                semanticLabel: '남은 크레딧 $remaining개, 오늘 $limit개 중',
                onTap: () => showDailyLimitRewardSheet(context),
              ),
              const SizedBox(height: PassqlSpacing.xs),
              ProfileBonusCards(bonus: plan.dailyBonus),
            ],
          ),
        ),
      ],
    );
  }
}
