import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../design/design.dart';
import '../../providers/plan_providers.dart';
import '../practice/credit_gauge.dart';
import '../pro/pro_access_feedback.dart';

// 등급 응답에 값이 없을 때의 하루 기본 크레딧 (DEC-0239)
const int _fallbackDailyFreeLimit = 10;

// 흑백 변환 행렬 (Rec.709 밝기, 투명도 유지)
const List<double> _grayscaleMatrix = [
  0.2126,
  0.7152,
  0.0722,
  0,
  0,
  0.2126,
  0.7152,
  0.0722,
  0,
  0,
  0.2126,
  0.7152,
  0.0722,
  0,
  0,
  0,
  0,
  0,
  1,
  0,
];

/// 잠금화면 크레딧 소진 화면 본문: 흑백 동전 > 제목 > 두 줄 설명 > 빈 게이지 > 충전 시각
/// 잠긴 화면에는 광고·구매 안내를 두지 않음 (#1307)
class LockScreenExhaustedView extends ConsumerWidget {
  const LockScreenExhaustedView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.passqlColors;
    final knownPlan = ref.watch(knownPlanProvider);
    final dailyFreeLimit = (knownPlan?.dailyFreeLimit ?? 0) > 0
        ? knownPlan!.dailyFreeLimit
        : _fallbackDailyFreeLimit;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: PassqlSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 다 쓴 동전: 무늬를 남긴 흑백 (단색 덮기는 회색 덩어리로 보임, #1318)
            const ColorFiltered(
              colorFilter: ColorFilter.matrix(_grayscaleMatrix),
              child: PassqlCreditIcon(size: PassqlSize.sheetHeroCircle),
            ),
            const SizedBox(height: PassqlSpacing.md),
            Semantics(
              header: true,
              child: PassqlKeepAllText(
                freeDailyLimitReason,
                textAlign: TextAlign.center,
                style: PassqlTypography.title2.copyWith(color: colors.label),
              ),
            ),
            const SizedBox(height: PassqlSpacing.lg),
            CreditGauge(
              remainingCount: 0,
              baseLimit: dailyFreeLimit,
              totalLimit: knownPlan?.effectiveTodayFreeLimit ?? dailyFreeLimit,
            ),
            const SizedBox(height: PassqlSpacing.sm),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  CupertinoIcons.clock_fill,
                  size: PassqlIconSize.xs,
                  color: colors.iconSecondary,
                ),
                const SizedBox(width: PassqlSpacing.xxs),
                Text(
                  '0시에 $dailyFreeLimit개 충전',
                  style: PassqlTypography.footnote.copyWith(
                    color: colors.secondaryLabel,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
