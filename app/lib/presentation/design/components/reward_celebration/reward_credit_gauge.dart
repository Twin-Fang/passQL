part of '../passql_reward_celebration.dart';

/// 오늘 크레딧  이전 → 이후 (이후 숫자는 보너스 게이지와 함께 올라감)
class _CreditCountRow extends StatelessWidget {
  const _CreditCountRow({
    required this.remainingBefore,
    required this.remainingAfter,
    required this.countProgress,
  });

  final int remainingBefore;
  final int remainingAfter;
  final Animation<double> countProgress;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return Semantics(
      label: '오늘 크레딧 $remainingBefore개에서 $remainingAfter개',
      excludeSemantics: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            '오늘 크레딧',
            style: PassqlTypography.subheadlineSemibold.copyWith(
              color: colors.label,
            ),
          ),
          const Spacer(),
          Text(
            '$remainingBefore → ',
            style: PassqlTypography.subheadlineSemibold.copyWith(
              color: colors.secondaryLabel,
              fontFeatures: PassqlTypography.tabular,
            ),
          ),
          AnimatedBuilder(
            animation: countProgress,
            builder: (_, _) => Text(
              '${(remainingBefore + (remainingAfter - remainingBefore) * countProgress.value).round()}',
              style: PassqlTypography.title3.copyWith(
                color: colors.label,
                fontWeight: FontWeight.w700,
                fontFeatures: PassqlTypography.tabular,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 오늘 한도 게이지: 기본 구간(accent)이 먼저 차고 > 보너스 구간(correct)이 늘어남, 사이 2px
class _CreditGauge extends StatelessWidget {
  const _CreditGauge({
    required this.baseCount,
    required this.bonusCount,
    required this.baseProgress,
    required this.bonusProgress,
  });

  final int baseCount;
  final int bonusCount;
  final Animation<double> baseProgress;
  final Animation<double> bonusProgress;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final totalCount = baseCount + bonusCount;
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(PassqlRadius.capsule),
        child: SizedBox(
          height: PassqlSize.rewardGaugeHeight,
          child: LayoutBuilder(
            builder: (_, constraints) {
              // 두 구간이 다 있을 때만 사이 틈
              final gap = baseCount > 0 && bonusCount > 0
                  ? PassqlSpacing.hairlineGap
                  : 0.0;
              final fillableWidth = constraints.maxWidth - gap;
              final baseFullWidth = totalCount <= 0
                  ? 0.0
                  : fillableWidth * baseCount / totalCount;
              final bonusFullWidth = totalCount <= 0
                  ? 0.0
                  : fillableWidth * bonusCount / totalCount;
              return AnimatedBuilder(
                animation: Listenable.merge([baseProgress, bonusProgress]),
                builder: (_, _) => Stack(
                  children: [
                    Positioned.fill(child: ColoredBox(color: colors.fill)),
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      width: baseFullWidth * baseProgress.value,
                      child: ColoredBox(color: colors.accent),
                    ),
                    Positioned(
                      left: baseFullWidth + gap,
                      top: 0,
                      bottom: 0,
                      width: bonusFullWidth * bonusProgress.value,
                      child: ColoredBox(color: colors.correct),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// 범례: ■ 기본 N  ■ 보너스 +M
class _GaugeLegend extends StatelessWidget {
  const _GaugeLegend({required this.baseCount, required this.bonusCount});

  final int baseCount;
  final int bonusCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _LegendItem(color: colors.accent, text: '기본 $baseCount'),
        const SizedBox(width: PassqlSpacing.sm),
        _LegendItem(color: colors.correct, text: '보너스 +$bonusCount'),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.text});

  final Color color;
  final String text;

  // 범례 색 칸 한 변·모서리
  static const double _swatchSize = 8;
  static const double _swatchRadius = 2;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: _swatchSize,
          height: _swatchSize,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(_swatchRadius),
          ),
        ),
        const SizedBox(width: PassqlSpacing.xxs),
        Text(
          text,
          style: PassqlTypography.caption.copyWith(
            color: context.passqlColors.secondaryLabel,
          ),
        ),
      ],
    );
  }
}
