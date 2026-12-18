import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../design/design.dart';
import '../../providers/plan_providers.dart';

/// 남은 수가 이 값 이하(1 이상)면 미리 알림 색 (마지막 1~2문제)
const int lowRemainingSolvesThreshold = 2;

/// 남은 무료 문제가 곧 떨어지는가 (0은 한도 화면이 맡아 제외)
bool isLowRemainingSolves(int remainingCount) =>
    remainingCount >= 1 && remainingCount <= lowRemainingSolvesThreshold;

/// 오늘 남은 무료 랜덤 문제 수 알약: 값이 바뀌면 한 번 튐 + 젬 뒤집기 (보상 수령·사용), 1~2문제 남으면 경고 색, null 이면 그리지 않음
/// [isCompact] 상단 바용: 크레딧 아이콘 + 숫자만, [onTap] 누르면 크레딧 더 받기 시트 (#966, #971)
class RemainingSolvesPill extends ConsumerStatefulWidget {
  const RemainingSolvesPill({super.key, this.isCompact = false, this.onTap});

  /// true 면 `크레딧 N` 대신 숫자만
  final bool isCompact;
  final VoidCallback? onTap;

  @override
  ConsumerState<RemainingSolvesPill> createState() =>
      _RemainingSolvesPillState();
}

class _RemainingSolvesPillState extends ConsumerState<RemainingSolvesPill>
    with SingleTickerProviderStateMixin {
  // 튀는 최대 배율
  static const double _peakScale = 1.12;

  // initState 에서 생성 (지연 생성이면 값이 null 인 채 닫힐 때 dispose 안에서 처음 만들어져 오류, #1246)
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: PassqlMotion.emphasized,
    );
    _scale =
        TweenSequence<double>([
          TweenSequenceItem(
            tween: Tween(begin: 1.0, end: _peakScale),
            weight: 1,
          ),
          TweenSequenceItem(
            tween: Tween(begin: _peakScale, end: 1.0),
            weight: 1,
          ),
        ]).animate(
          // 곡선은 시퀀스 바깥 입력(0..1)에 적용하면 오버슈트가 assert 에 걸리므로 컨트롤러 쪽에 둠
          CurvedAnimation(parent: _controller, curve: PassqlMotion.curve),
        );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 크레딧 수가 바뀌면 한 번 튐 (받았을 때·썼을 때 모두, 숫자가 바뀐 것을 알아채게)
    ref.listen<int?>(freeRemainingSolvesProvider, (previous, next) {
      if (previous != null && next != null && next != previous) {
        _controller.forward(from: 0);
      }
    });
    final remainingCount = ref.watch(freeRemainingSolvesProvider);
    if (remainingCount == null) return const SizedBox.shrink();
    final isLow = isLowRemainingSolves(remainingCount) || remainingCount == 0;
    final colors = context.passqlColors;
    // 동전 아이콘 + 숫자 (상단 바는 숫자만, 풀이 화면은 `크레딧 N`), 얼마 안 남으면 경고 색
    final badge = Container(
      padding: const EdgeInsets.symmetric(
        horizontal: PassqlSpacing.xs,
        vertical: PassqlSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: isLow
            ? colors.warning.withValues(alpha: PassqlBadge.backgroundAlpha)
            : colors.accentTint,
        borderRadius: BorderRadius.circular(PassqlRadius.capsule),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 값이 바뀌면 젬이 살짝 뒤집힘 (알약 튐과 함께, #1014)
          Passql3dTilt(
            flipTrigger: remainingCount,
            child: const PassqlCreditIcon(),
          ),
          const SizedBox(width: PassqlSpacing.xxs),
          Text(
            widget.isCompact ? '$remainingCount' : '크레딧 $remainingCount',
            style: PassqlTypography.footnoteSemibold.copyWith(
              color: isLow ? colors.warningText : colors.accentText,
            ),
          ),
        ],
      ),
    );
    final onTap = widget.onTap;
    return ScaleTransition(
      scale: _scale,
      child: onTap == null
          ? badge
          : PassqlPressable(
              hasMinimumTouchTarget: true,
              onTap: onTap,
              semanticLabel: '오늘 크레딧 $remainingCount개, 크레딧 더 받기',
              child: badge,
            ),
    );
  }
}
