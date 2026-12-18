import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../data/models/progress/difficulty_level_stat.dart';
import '../../../data/models/progress/difficulty_stat.dart';
import '../../design/design.dart';
import '../common/scale_down_or_wrap_text.dart';
import 'topic_accuracy_rows.dart';

// 정답률 숫자 칸 폭 (100% 까지 오른쪽 맞춤)
const double _percentColumnWidth = 44;
// 단계 칸 폭 (난이도 띠 + "어려움" 세 글자가 한 줄)
const double _levelColumnWidth = 88;

/// 난이도별 정답률 (#909, 프로): 단계(쉬움, 보통, 어려움)마다 난이도 띠·이름 + 막대 + 정답률 + 푼 문제 수, 약한 단계(60% 미만)는 빨강.
/// 전체 기록, 문제마다 마지막 풀이 기준, 1~5 기록을 3단계로 묶음 (#1145). 푼 단계가 없으면 그리지 않음
class DifficultyAccuracySection extends StatelessWidget {
  const DifficultyAccuracySection({super.key, required this.difficultyStats});

  final List<DifficultyStat> difficultyStats;

  @override
  Widget build(BuildContext context) {
    final levelStats = toDifficultyLevelStats(difficultyStats);
    if (levelStats.isEmpty) return const SizedBox.shrink();
    final colors = context.passqlColors;
    return PassqlSection(
      title: '난이도별 정답률',
      trailing: Text(
        '전체 기록',
        style: PassqlTypography.footnote.copyWith(color: colors.secondaryLabel),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final stat in levelStats) _DifficultyRow(stat: stat),
          const SizedBox(height: PassqlSpacing.xs),
          Text(
            '같은 문제는 마지막으로 푼 결과만 세요',
            style: PassqlTypography.caption.copyWith(
              color: colors.secondaryLabel,
            ),
          ),
        ],
      ),
    );
  }
}

class _DifficultyRow extends StatelessWidget {
  const _DifficultyRow({required this.stat});

  final DifficultyLevelStat stat;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final percent = (stat.correctRate * 100).round();
    final isWeak = stat.correctRate < weakAccuracyThreshold;
    final levelLabelStyle = PassqlTypography.subheadline.copyWith(
      color: colors.secondaryLabel,
    );
    return Semantics(
      container: true,
      label: '${stat.level.label}, ${stat.solvedCount}문제, 정답률 $percent%',
      child: ExcludeSemantics(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: PassqlSpacing.xs),
          child: Row(
            children: [
              // 단계 라벨: 난이도 띠 + 글자 (풀이 머리·홈 추천과 같은 부품, #1147)
              // 큰 글자는 이름만 85%까지 줄이고 그래도 넘치면 줄바꿈 (띠는 그대로)
              SizedBox(
                width: _levelColumnWidth,
                child: Row(
                  children: [
                    PassqlDifficultyIndicator(
                      level: stat.level,
                      textStyle: levelLabelStyle,
                      isLabelVisible: false,
                    ),
                    const SizedBox(width: PassqlSpacing.xxs),
                    Flexible(
                      child: ScaleDownOrWrapText(
                        stat.level.label,
                        style: levelLabelStyle,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PassqlProgressBar(
                      value: stat.correctRate,
                      fillColor: isWeak ? colors.wrong : null,
                    ),
                    const SizedBox(height: PassqlSpacing.xxs),
                    Text(
                      '${stat.solvedCount}문제',
                      style: PassqlTypography.caption.copyWith(
                        color: colors.secondaryLabel,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: _percentColumnWidth,
                child: Text(
                  '$percent%',
                  textAlign: TextAlign.right,
                  style: PassqlTypography.subheadlineSemibold.copyWith(
                    color: isWeak ? colors.wrongText : colors.label,
                    fontFeatures: PassqlTypography.tabular,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
