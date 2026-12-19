import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/ads/rewarded_ad_player.dart';
import '../../../core/utils/daily_set_bonus_rule.dart';
import '../../../data/models/member/member_plan_response.dart';
import '../../../router/app_routes.dart';
import '../../design/design.dart';
import '../../providers/ad_providers.dart';
import '../../providers/plan_providers.dart';
import '../ads/rewarded_ad_bonus_button.dart';
import '../common/app_toast.dart';
import '../common/scale_down_or_wrap_text.dart';

// 보너스 카드 아이콘 원 지름
const double _iconCircleSize = 36;

/// 보너스 카드 상태 3종: 받음(초록), 받을 수 있음(기본), 광고(강조색, 횟수 제한 없음)
enum _BonusCardState { earned, available, ad }

/// 크레딧 받는 방법 카드 3장 (#966): 세트 완료 +N, 세트 정답 80% +N, 광고 +N씩(횟수 제한 없음)
/// 누르면: 세트 카드 = 오늘의 세트(받은 카드는 누름 없음), 광고 카드 = 크레딧 시트 광고 버튼과 같은 보상형 광고
/// 광고 보너스 대상이 아니면 2장
class ProfileBonusCards extends ConsumerStatefulWidget {
  const ProfileBonusCards({super.key, required this.bonus});

  final DailyFreeBonus bonus;

  @override
  ConsumerState<ProfileBonusCards> createState() => _ProfileBonusCardsState();
}

class _ProfileBonusCardsState extends ConsumerState<ProfileBonusCards> {
  /// 광고 불러오기·시청·보너스 확인 진행 중 (중복 탭 방지)
  bool _isWatchingAd = false;

  /// 광고 > 보상 받았으면 보상 연출, 아니면 실패 안내 토스트
  Future<void> _watchAdForBonus() async {
    if (_isWatchingAd) return;
    if (!ref.read(adsEnabledProvider)) {
      showAppToast(context, rewardedAdUnavailableMessage);
      return;
    }
    setState(() => _isWatchingAd = true);
    final container = ProviderScope.containerOf(context);
    String? failureMessage;
    try {
      final outcome = await watchDailyBonusAd(container);
      failureMessage = rewardedAdOutcomeMessageOf(outcome);
      if (outcome == RewardedAdOutcome.rewarded && mounted) {
        await _celebrateAdBonus();
      }
    } catch (error) {
      failureMessage = rewardedAdFailureMessageOf(error);
    }
    if (!mounted) return;
    setState(() => _isWatchingAd = false);
    if (failureMessage != null) showAppToast(context, failureMessage);
  }

  /// 광고 보상 연출 (크레딧 시트와 같은 +N, 남은 수 차오름)
  Future<void> _celebrateAdBonus() {
    final knownPlan = ref.read(knownPlanProvider);
    final bonusQuestionCount = widget.bonus.bonusQuestionCount;
    return showPassqlRewardCelebration(
      context,
      bonusQuestionCount: bonusQuestionCount,
      reasonText: PassqlRewardReason.adWatched,
      remainingAfter:
          ref.read(freeRemainingSolvesProvider) ?? bonusQuestionCount,
      dailyBaseCreditCount: knownPlan?.dailyFreeLimit,
      todayBonusCreditCount: knownPlan?.todayBonusFreeLimit,
    );
  }

  void _openDailySet() => context.push(AppRoutes.dailySet);

  @override
  Widget build(BuildContext context) {
    final bonus = widget.bonus;
    final bonusText = '+${bonus.bonusQuestionCount}';
    final cards = [
      _BonusCard(
        icon: CupertinoIcons.checkmark_alt,
        label: DailySetBonusRule.completionLabel,
        valueText: bonusText,
        captionWhenAvailable: '오늘의 세트를 끝내면',
        state: bonus.isDailySetCompletionEarned
            ? _BonusCardState.earned
            : _BonusCardState.available,
        onTap: _openDailySet,
      ),
      _BonusCard(
        icon: CupertinoIcons.scope,
        label: DailySetBonusRule.accuracyLabel,
        valueText: bonusText,
        captionWhenAvailable:
            '세트 정답이 ${DailySetBonusRule.accuracyPercentThreshold}%면',
        state: bonus.isDailySetAccuracyEarned
            ? _BonusCardState.earned
            : _BonusCardState.available,
        onTap: _openDailySet,
      ),
      if (bonus.canEarnAdBonus)
        _BonusCard(
          icon: CupertinoIcons.play_fill,
          label: '광고 보기',
          valueText: '$bonusText씩',
          // 진행 중 > 받은 횟수 > 제한 없음 안내
          captionWhenAvailable: _isWatchingAd
              ? rewardedAdCheckingMessage
              : bonus.adBonusUsedCount > 0
              ? '오늘 ${bonus.adBonusUsedCount}번 받음'
              : '횟수 제한 없음',
          state: _BonusCardState.ad,
          onTap: _watchAdForBonus,
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '크레딧 더 받기',
          style: PassqlTypography.footnoteSemibold.copyWith(
            color: context.passqlColors.secondaryLabel,
          ),
        ),
        const SizedBox(height: PassqlSpacing.xs),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var index = 0; index < cards.length; index++) ...[
                if (index > 0) const SizedBox(width: PassqlSpacing.xs),
                Expanded(child: cards[index]),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// 보너스 카드 1장: 아이콘 원 > 이름 > 문제 수 > 상태 한 줄, 받은 카드는 누름 없음
class _BonusCard extends StatelessWidget {
  const _BonusCard({
    required this.icon,
    required this.label,
    required this.valueText,
    required this.captionWhenAvailable,
    required this.state,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String valueText;

  /// 아직 안 받았을 때(또는 광고) 아래 한 줄. 받은 뒤에는 글자 없이 초록 체크만
  final String captionWhenAvailable;
  final _BonusCardState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final (
      cardColor,
      borderColor,
      circleColor,
      glyphColor,
      valueColor,
    ) = switch (state) {
      _BonusCardState.earned => (
        colors.correctTint,
        colors.correctTint,
        colors.correct,
        colors.onSemantic,
        colors.correctText,
      ),
      _BonusCardState.available => (
        colors.card,
        colors.separator,
        colors.fill,
        colors.iconSecondary,
        colors.label,
      ),
      _BonusCardState.ad => (
        Color.alphaBlend(colors.accentTint, colors.card),
        colors.accent,
        colors.accent,
        colors.onAccent,
        colors.accentText,
      ),
    };
    // 받은 카드는 초록 체크가 상태를 말함 (글자 없음, 줄 높이만 유지)
    final isEarned = state == _BonusCardState.earned;
    final caption = isEarned ? ' ' : captionWhenAvailable;
    final card = Container(
      padding: const EdgeInsets.symmetric(
        horizontal: PassqlSpacing.xxs,
        vertical: PassqlSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(PassqlRadius.md),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: _iconCircleSize,
            height: _iconCircleSize,
            decoration: BoxDecoration(
              color: circleColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: PassqlIconSize.md, color: glyphColor),
          ),
          const SizedBox(height: PassqlSpacing.xs),
          ScaleDownOrWrapText(
            label,
            style: PassqlTypography.caption.copyWith(
              color: colors.secondaryLabel,
            ),
          ),
          ScaleDownOrWrapText(
            valueText,
            style: PassqlTypography.headline.copyWith(color: valueColor),
          ),
          ScaleDownOrWrapText(
            caption,
            style: PassqlTypography.caption.copyWith(
              color: colors.secondaryLabel,
            ),
          ),
        ],
      ),
    );
    if (isEarned) {
      return Semantics(
        label: '$label, 크레딧 $valueText 받음',
        excludeSemantics: true,
        child: card,
      );
    }
    return PassqlSemanticButton(
      label: '$label, 크레딧 $valueText, $caption',
      onTap: onTap,
      child: PassqlPressable(onTap: onTap, child: card),
    );
  }
}
