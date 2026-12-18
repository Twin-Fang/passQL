import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/utils/daily_set_bonus_rule.dart';
import '../passql_haptics.dart';
import '../passql_theme.dart';
import '../tokens/passql_tokens.dart';
import 'passql_3d_tilt.dart';
import 'passql_button.dart';
import 'passql_code_block.dart';
import 'passql_credit_icon.dart';
import 'passql_query_status_line.dart';

part 'reward_celebration/reward_coin.dart';
part 'reward_celebration/reward_credit_gauge.dart';

/// 보상 연출 이유 문구 (광고·세트 완료·세트 정답, 보상 받은 화면 공통)
abstract final class PassqlRewardReason {
  static const adWatched = '광고를 끝까지 봐서 받았어요';
  static const dailySetCompleted = '오늘의 세트를 끝내서 받았어요';

  /// 세트 정답 80%: 배정 문제 수 > 기준 맞힌 수를 문장에 (예: 5문제 > 4개)
  static String dailySetAccurateOf(int assignedQuestionCount) =>
      '${DailySetBonusRule.accuracyLabel}(${DailySetBonusRule.accuracyCorrectCountOf(assignedQuestionCount)}개 이상)를 채워서 받았어요';
}

/// 보상 창 SQL 말투 한 줄 원본 (#999): 크레딧 UPDATE 문 > 실행 결과 줄
abstract final class PassqlRewardSql {
  /// 실행 결과 줄 (UPDATE 1행)
  static const updatedRowText = '1행 수정됨';

  /// 받은 크레딧 수 > UPDATE 문 (예: 5 > `SET 오늘 = 오늘 + 5;`)
  static String creditUpdateOf(int bonusCreditCount) =>
      'UPDATE 크레딧\nSET 오늘 = 오늘 + $bonusCreditCount;';
}

/// 보상 연출: 동전 3D 스핀·빛 쓸기·불꽃 > +N 크레딧 > 이유 > UPDATE 한 줄·결과 > 오늘 크레딧 이전 > 이후 + 기본·보너스 게이지 > 주 버튼
/// [dailyBaseCreditCount] 오늘 기본 한도, [todayBonusCreditCount] 오늘 받은 보너스 합 (모르면 이번 보상 기준)
Future<void> showPassqlRewardCelebration(
  BuildContext context, {
  required int bonusQuestionCount,
  required String reasonText,
  required int remainingAfter,
  String actionLabel = '이어서 풀기',
  int? dailyBaseCreditCount,
  int? todayBonusCreditCount,
}) {
  PassqlHaptics.playCorrectAnswer();
  final remainingBefore = math.max(remainingAfter - bonusQuestionCount, 0);
  return showDialog<void>(
    context: context,
    useRootNavigator: true,
    builder: (dialogContext) => _RewardCelebrationPanel(
      bonusCreditCount: bonusQuestionCount,
      reasonText: reasonText,
      remainingBefore: remainingBefore,
      remainingAfter: remainingAfter,
      actionLabel: actionLabel,
      // 기본 구간: 등급 기본 한도, 모르면 받기 전 남은 수
      gaugeBaseCount: dailyBaseCreditCount ?? remainingBefore,
      // 보너스 구간: 오늘 보너스 합 (등급 응답이 늦어 작으면 이번 보상만큼은 보장)
      gaugeBonusCount: math.max(todayBonusCreditCount ?? 0, bonusQuestionCount),
      onActionPressed: () => Navigator.of(dialogContext).pop(),
    ),
  );
}

/// 보상 창 패널: 연출 컨트롤러 하나를 구간별로 나눠 씀
class _RewardCelebrationPanel extends StatefulWidget {
  const _RewardCelebrationPanel({
    required this.bonusCreditCount,
    required this.reasonText,
    required this.remainingBefore,
    required this.remainingAfter,
    required this.actionLabel,
    required this.gaugeBaseCount,
    required this.gaugeBonusCount,
    required this.onActionPressed,
  });

  final int bonusCreditCount;
  final String reasonText;
  final int remainingBefore;
  final int remainingAfter;
  final String actionLabel;
  final int gaugeBaseCount;
  final int gaugeBonusCount;
  final VoidCallback onActionPressed;

  @override
  State<_RewardCelebrationPanel> createState() =>
      _RewardCelebrationPanelState();
}

class _RewardCelebrationPanelState extends State<_RewardCelebrationPanel>
    with SingleTickerProviderStateMixin {
  // 연출 구간 (전체 PassqlMotion.rewardCelebration 기준 비율)
  // 동전 3D 스핀·빛 쓸기 (#1014): 약 0.1s > 1.05s, 한 바퀴 뒤 빛이 지나가도록 팝보다 길게
  static const Interval _coinInterval = Interval(0.05, 0.5);
  static const Interval _glowInterval = Interval(0.07, 0.64);
  static const Interval _sparkInterval = Interval(0.18, 0.49);
  static const Interval _titleInterval = Interval(0.26, 0.43);
  static const Interval _sqlInterval = Interval(0.33, 0.48);
  static const Interval _resultInterval = Interval(0.43, 0.55);
  static const Interval _baseGaugeInterval = Interval(0.48, 0.76);
  static const Interval _bonusGaugeInterval = Interval(0.71, 1.0);

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: PassqlMotion.rewardCelebration,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller.isAnimating || _controller.isCompleted) return;
    // 동작 줄이기면 마지막 모습만
    if (PassqlMotion.isReduced(context)) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Animation<double> _phase(Interval interval) =>
      CurvedAnimation(parent: _controller, curve: interval);

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return Dialog(
      backgroundColor: colors.card,
      insetPadding: const EdgeInsets.all(PassqlSpacing.lg),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(PassqlRadius.lg),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          PassqlSpacing.lg,
          PassqlSpacing.xl,
          PassqlSpacing.lg,
          PassqlSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _RewardCoin(
              coinProgress: _phase(_coinInterval),
              glowProgress: _phase(_glowInterval),
              sparkProgress: _phase(_sparkInterval),
            ),
            const SizedBox(height: PassqlSpacing.sm),
            _RiseIn(
              progress: _phase(_titleInterval),
              child: Text(
                '+${widget.bonusCreditCount} 크레딧',
                style: PassqlTypography.largeTitle.copyWith(
                  color: colors.correctText,
                ),
              ),
            ),
            const SizedBox(height: PassqlSpacing.xxs),
            Text(
              widget.reasonText,
              textAlign: TextAlign.center,
              style: PassqlTypography.subheadline.copyWith(
                color: colors.secondaryLabel,
              ),
            ),
            const SizedBox(height: PassqlSpacing.md),
            _RiseIn(
              progress: _phase(_sqlInterval),
              child: PassqlCodeBlock(
                code: PassqlRewardSql.creditUpdateOf(widget.bonusCreditCount),
                isSelectable: false,
                highlightedKeywords: PassqlCodeBlock.sqlKeywords,
              ),
            ),
            const SizedBox(height: PassqlSpacing.xs),
            _RiseIn(
              progress: _phase(_resultInterval),
              child: const Align(
                alignment: Alignment.centerLeft,
                child: PassqlQueryStatusLine(
                  text: PassqlRewardSql.updatedRowText,
                ),
              ),
            ),
            const SizedBox(height: PassqlSpacing.md),
            _CreditCountRow(
              remainingBefore: widget.remainingBefore,
              remainingAfter: widget.remainingAfter,
              countProgress: _phase(_bonusGaugeInterval),
            ),
            const SizedBox(height: PassqlSpacing.xs),
            _CreditGauge(
              baseCount: widget.gaugeBaseCount,
              bonusCount: widget.gaugeBonusCount,
              baseProgress: _phase(_baseGaugeInterval),
              bonusProgress: _phase(_bonusGaugeInterval),
            ),
            const SizedBox(height: PassqlSpacing.xs),
            _GaugeLegend(
              baseCount: widget.gaugeBaseCount,
              bonusCount: widget.gaugeBonusCount,
            ),
            const SizedBox(height: PassqlSpacing.lg),
            PassqlButton(
              label: widget.actionLabel,
              onPressed: widget.onActionPressed,
            ),
          ],
        ),
      ),
    );
  }
}
