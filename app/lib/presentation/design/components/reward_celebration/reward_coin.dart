part of '../passql_reward_celebration.dart';

/// 크레딧 동전: 빛 번짐 + 8개 불꽃 퍼짐 + 동전 3D 스핀 등장·빛 쓸기 (Passql3dTilt)
class _RewardCoin extends StatelessWidget {
  const _RewardCoin({
    required this.coinProgress,
    required this.glowProgress,
    required this.sparkProgress,
  });

  final Animation<double> coinProgress;
  final Animation<double> glowProgress;
  final Animation<double> sparkProgress;

  // 불꽃 개수·지름·퍼지는 거리, 빛이 동전 밖으로 나가는 폭
  static const int _sparkCount = 8;
  static const double _sparkDiameter = 6;
  static const double _sparkTravel = 60;
  static const double _glowOutset = 14;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: PassqlIconSize.rewardCoin,
        child: AnimatedBuilder(
          animation: Listenable.merge([glowProgress, sparkProgress]),
          child: Passql3dTilt(
            spinInProgress: coinProgress,
            child: const PassqlCreditIcon(size: PassqlIconSize.rewardCoin),
          ),
          builder: (_, coin) => Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              _buildGlow(colors),
              for (var index = 0; index < _sparkCount; index++)
                _buildSpark(colors, index),
              coin!,
            ],
          ),
        ),
      ),
    );
  }

  /// 빛: 0.6 > 1.4배로 커지며 40% 지점까지 밝아졌다 사라짐
  Widget _buildGlow(PassqlColors colors) {
    final progress = glowProgress.value;
    if (progress <= 0 || progress >= 1) return const SizedBox.shrink();
    const brightestPoint = 0.4;
    final opacity = progress < brightestPoint
        ? progress / brightestPoint
        : 1 - (progress - brightestPoint) / (1 - brightestPoint);
    return Positioned(
      left: -_glowOutset,
      top: -_glowOutset,
      right: -_glowOutset,
      bottom: -_glowOutset,
      child: Opacity(
        opacity: opacity,
        child: Transform.scale(
          scale: 0.6 + 0.8 * progress,
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [colors.passGlow, colors.passGlow.withValues(alpha: 0)],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 불꽃 한 개: 가운데에서 각도 방향으로 퍼지며 작아지고 사라짐
  Widget _buildSpark(PassqlColors colors, int index) {
    final progress = sparkProgress.value;
    if (progress <= 0 || progress >= 1) return const SizedBox.shrink();
    final angle = index / _sparkCount * 2 * math.pi;
    return Transform.translate(
      offset: Offset(
        math.cos(angle) * _sparkTravel * progress,
        math.sin(angle) * _sparkTravel * progress,
      ),
      child: Opacity(
        opacity: 1 - progress,
        child: Transform.scale(
          scale: 1 - 0.7 * progress,
          child: Container(
            width: _sparkDiameter,
            height: _sparkDiameter,
            decoration: BoxDecoration(
              color: colors.accent,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}

/// 아래에서 살짝 올라오며 나타남
class _RiseIn extends StatelessWidget {
  const _RiseIn({required this.progress, required this.child});

  final Animation<double> progress;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progress,
      child: child,
      builder: (_, child) => Opacity(
        opacity: progress.value,
        child: Transform.translate(
          offset: Offset(
            0,
            PassqlMotion.revealSlideDistance * (1 - progress.value),
          ),
          child: child,
        ),
      ),
    );
  }
}
