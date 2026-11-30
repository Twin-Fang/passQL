part of '../passql_memo_scope.dart';

/// 상단 바 펜 버튼: 메모 켬·끔 (켬이면 강조 옅은 원), 끔인데 이 문항에 메모가 있으면 오른쪽 위 빨간 점
/// 메모 틀 밖(상단 바)에 놓이므로 컨트롤러를 직접 받음
class PassqlMemoToggleButton extends StatelessWidget {
  const PassqlMemoToggleButton({
    super.key,
    required this.controller,
    required this.activePageKey,
  });

  final PassqlMemoController controller;

  /// 지금 보이는 문항 (메모 있음 점)
  final Object activePageKey;

  // 메모 있음 점 위치 (버튼 안쪽 위·오른쪽에서)
  static const double _memoDotInset = 8;
  // 점 둘레 테두리 (상단 바 바탕과 떨어져 보이게)
  static const double _memoDotBorderWidth = 2;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final colors = context.passqlColors;
        final isMemoMode = controller.isMemoMode;
        final hasMemo = controller.hasStrokesOn(activePageKey);
        return PassqlPressable(
          onTap: () => PassqlMemoScope.toggleMemoMode(context, controller),
          semanticLabel: isMemoMode
              ? '메모 끄기'
              : hasMemo
              ? '메모 켜기, 메모 있음'
              : '메모 켜기',
          child: SizedBox.square(
            dimension: PassqlSize.minTouchTarget,
            child: Stack(
              children: [
                Positioned.fill(
                  child: AnimatedContainer(
                    duration: PassqlMotion.durationOf(
                      context,
                      PassqlMotion.fast,
                    ),
                    decoration: BoxDecoration(
                      color: isMemoMode ? colors.accentTint : null,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: _PassqlMemoToolIcon(
                      glyph: _PassqlMemoGlyph.penWithTip,
                      color: isMemoMode
                          ? colors.accentText
                          : colors.iconSecondary,
                    ),
                  ),
                ),
                if (hasMemo && !isMemoMode)
                  Positioned(
                    top: _memoDotInset,
                    right: _memoDotInset,
                    child: Container(
                      width: PassqlSize.unreadDot + _memoDotBorderWidth * 2,
                      height: PassqlSize.unreadDot + _memoDotBorderWidth * 2,
                      decoration: BoxDecoration(
                        color: colors.countBadge,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: colors.background,
                          width: _memoDotBorderWidth,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
