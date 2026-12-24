import 'package:cupertino_ui/cupertino_ui.dart';
import '../../../data/models/progress/readiness_response.dart';
import '../../design/design.dart';

/// 홈 합격 준비도 본문 (#972): 준비도 링(가운데 점수) + 오른쪽 지표 3줄(이름·값·막대) > 안내 한 줄
/// 링·숫자·막대는 한 진행값으로 0에서 함께 차오름 (점수 차오름 700ms, 동작 줄이기면 바로 최종값)
/// 링·지표 탭 > 지표 뜻 시트, 안내 줄 탭 > 가장 낮은 지표를 올리는 풀이 (누를 곳 없으면 글자만)
class HomeReadinessBody extends StatelessWidget {
  const HomeReadinessBody({
    super.key,
    required this.readiness,
    required this.scorePercent,
    required this.guideMessage,
    required this.onMetricsTap,
    this.onGuideTap,
  });

  final ReadinessResponse readiness;
  final int scorePercent;
  final String guideMessage;
  final VoidCallback onMetricsTap;

  /// null = 이동할 곳 없음 (준비도 기준 이상)
  final VoidCallback? onGuideTap;

  /// 아직 푼 기록이 없음: 점수·정확도·최신성 모두 0, 다룬 토픽 0
  bool get _isEmpty =>
      readiness.score <= 0 &&
      readiness.accuracy <= 0 &&
      readiness.recency <= 0 &&
      readiness.coveredTopicCount == 0;

  @override
  Widget build(BuildContext context) {
    // 기록이 없으면 0% 지표 대신 무엇을 하면 채워지는지 안내 (빈 링은 자리 표시로 남김)
    if (_isEmpty) return const _EmptyReadinessBody();

    final accuracyText = '${(readiness.accuracy * 100).round()}%';
    final coverageText =
        '${readiness.coveredTopicCount}/${readiness.activeTopicCount}';
    final recencyText = '${(readiness.recency * 100).round()}%';
    // 지표 3개: 이름, 표시 값, 막대 비율 (범위는 7/9 처럼 개수로 표시)
    final metrics = [
      (label: '정확도', valueText: accuracyText, ratio: readiness.accuracy),
      (label: '범위', valueText: coverageText, ratio: readiness.coverage),
      (label: '최신성', valueText: recencyText, ratio: readiness.recency),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 링과 지표를 한 번에 읽음 (차오르는 중간값은 읽지 않음)
        PassqlPressable(
          onTap: onMetricsTap,
          semanticLabel:
              '합격 준비도 $scorePercent%, 정확도 $accuracyText, '
              '범위 $coverageText, 최신성 $recencyText. 지표 뜻 보기',
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: PassqlMotion.durationOf(context, PassqlMotion.scoreFill),
            curve: PassqlMotion.curve,
            builder: (context, fillProgress, _) => Row(
              children: [
                PassqlReadinessRing(
                  value: readiness.score * fillProgress,
                  center: _RingCenterLabel(
                    displayedPercent: (scorePercent * fillProgress).round(),
                  ),
                ),
                const SizedBox(width: PassqlSpacing.lg),
                Expanded(
                  child: Column(
                    children: [
                      for (var i = 0; i < metrics.length; i++) ...[
                        if (i > 0) const SizedBox(height: PassqlSpacing.sm),
                        _ReadinessMetricRow(
                          label: metrics[i].label,
                          valueText: metrics[i].valueText,
                          barRatio: metrics[i].ratio * fillProgress,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: PassqlSpacing.md),
        _ReadinessGuideRow(message: guideMessage, onTap: onGuideTap),
      ],
    );
  }
}

/// 안내 한 줄: 이동할 곳이 있으면 화면 배경색 바탕 행 + 화살표, 없으면 회색 글자만
class _ReadinessGuideRow extends StatelessWidget {
  const _ReadinessGuideRow({required this.message, required this.onTap});

  final String message;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final tapAction = onTap;
    if (tapAction == null) {
      return PassqlKeepAllText(
        message,
        style: PassqlTypography.subheadline.copyWith(
          color: colors.secondaryLabel,
        ),
      );
    }
    // 첫 구간(card 면) 안이라 공지 배너와 같은 화면 배경색 바탕
    return PassqlPressable(
      onTap: tapAction,
      semanticLabel: message,
      child: Container(
        constraints: const BoxConstraints(minHeight: PassqlSize.minTouchTarget),
        padding: const EdgeInsets.symmetric(
          horizontal: PassqlSpacing.md,
          vertical: PassqlSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: colors.background,
          borderRadius: BorderRadius.circular(PassqlRadius.lg),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                message,
                style: PassqlTypography.subheadlineSemibold.copyWith(
                  color: colors.label,
                ),
              ),
            ),
            const SizedBox(width: PassqlSpacing.xs),
            Icon(
              CupertinoIcons.chevron_right,
              size: PassqlIconSize.md,
              color: colors.iconSecondary,
            ),
          ],
        ),
      ),
    );
  }
}

/// 링 가운데: 차오르는 점수(크게, 강조 글자색) > '합격 준비도' 캡션
class _RingCenterLabel extends StatelessWidget {
  const _RingCenterLabel({required this.displayedPercent});

  final int displayedPercent;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    // 큰 글자 배율에서도 링 안쪽을 넘지 않게 줄여 맞춤
    return Padding(
      // 글자 상자 모서리가 링 선에 닿지 않게 선 두께보다 안쪽으로 여유를 둠
      padding: const EdgeInsets.all(
        PassqlSize.readinessRingStroke + PassqlSpacing.xs,
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$displayedPercent%',
              style: PassqlTypography.largeTitle.copyWith(
                color: colors.label,
                fontFeatures: PassqlTypography.tabular,
              ),
            ),
            Text(
              '합격 준비도',
              style: PassqlTypography.caption.copyWith(
                color: colors.secondaryLabel,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 지표 한 줄: 이름(본문), 값(강조 글자색 굵게) > 둥근 막대
class _ReadinessMetricRow extends StatelessWidget {
  const _ReadinessMetricRow({
    required this.label,
    required this.valueText,
    required this.barRatio,
  });

  final String label;
  final String valueText;
  final double barRatio;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: Text(
                label,
                style: PassqlTypography.body.copyWith(color: colors.label),
              ),
            ),
            Text(
              valueText,
              style: PassqlTypography.headline.copyWith(
                color: colors.label,
                fontFeatures: PassqlTypography.tabular,
              ),
            ),
          ],
        ),
        const SizedBox(height: PassqlSpacing.xs),
        PassqlProgressBar(
          value: barRatio,
          height: PassqlSize.readinessMetricBarHeight,
          isFillAnimated: false,
        ),
      ],
    );
  }
}

/// 기록 없음: 빈 링 + 첫 세트 안내
class _EmptyReadinessBody extends StatelessWidget {
  const _EmptyReadinessBody();

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return Semantics(
      label: '합격 준비도 아직 없음. 첫 세트를 풀면 준비도가 채워져요',
      excludeSemantics: true,
      child: Row(
        children: [
          const PassqlReadinessRing(value: 0),
          const SizedBox(width: PassqlSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PassqlKeepAllText(
                  '첫 세트를 풀면\n합격 준비도가 채워져요',
                  style: PassqlTypography.headline.copyWith(
                    color: colors.label,
                  ),
                ),
                const SizedBox(height: PassqlSpacing.xxs),
                PassqlKeepAllText(
                  '정확도, 범위, 최신성으로 계산해요',
                  style: PassqlTypography.footnote.copyWith(
                    color: colors.secondaryLabel,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
