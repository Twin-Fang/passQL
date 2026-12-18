import 'package:material_ui/material_ui.dart';

import '../../design/design.dart';

/// 준비도 지표 3개 뜻 (서버 ReadinessCalculator 기준: 최근 50문제, 최근 14일, 마지막 풀이일)
const _readinessMetricMeanings = [
  (name: '정확도', meaning: '최근 푼 50문제 중 맞힌 비율'),
  (name: '범위', meaning: '최근 14일 동안 푼 토픽 수 / 전체 토픽 수'),
  (name: '최신성', meaning: '마지막으로 푼 날이 가까울수록 높아요. 하루 안에 풀면 100%'),
];

/// 합격 준비도 지표 뜻 시트: 계산 방식 한 줄 > 지표 3개(이름 / 뜻) > 닫기
Future<void> showReadinessMetricsSheet(BuildContext context) =>
    showPassqlSheet<void>(
      context,
      title: '합격 준비도',
      builder: (sheetContext) => const _ReadinessMetricsSheetBody(),
    );

class _ReadinessMetricsSheetBody extends StatelessWidget {
  const _ReadinessMetricsSheetBody();

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        PassqlSpacing.md,
        0,
        PassqlSpacing.md,
        PassqlSpacing.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PassqlKeepAllText(
            '세 지표를 곱해 계산해요. 틀린 문제를 다시 맞히거나 토픽을 고르게 풀면 조금 더 올라요',
            style: PassqlTypography.subheadline.copyWith(
              color: colors.secondaryLabel,
            ),
          ),
          const SizedBox(height: PassqlSpacing.md),
          // 시트 바탕 위에 상자 없이 이름 / 뜻 줄만
          for (final metric in _readinessMetricMeanings) ...[
            Text(
              metric.name,
              style: PassqlTypography.subheadlineSemibold.copyWith(
                color: colors.label,
              ),
            ),
            const SizedBox(height: PassqlSpacing.hairlineGap),
            PassqlKeepAllText(
              metric.meaning,
              style: PassqlTypography.footnote.copyWith(
                color: colors.secondaryLabel,
              ),
            ),
            const SizedBox(height: PassqlSpacing.sm),
          ],
          const SizedBox(height: PassqlSpacing.sm),
          PassqlButton(
            label: '닫기',
            variant: PassqlButtonVariant.tinted,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}
