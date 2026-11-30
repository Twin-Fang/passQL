import 'package:flutter/widgets.dart';

import '../passql_theme.dart';
import '../tokens/passql_tokens.dart';
import 'passql_pressable.dart';

/// 기능 첫 만남 말풍선: [child] 아래에 반전 알약 한 줄 + 위쪽 꼬리, 누르면 닫힘
/// 화면 맨 위 층(Overlay)에 그려 상단 바 버튼 아래로도 내려옴. 언제 띄울지는 부르는 쪽이 정함
class PassqlTipAnchor extends StatefulWidget {
  const PassqlTipAnchor({
    super.key,
    required this.isVisible,
    required this.message,
    required this.onDismiss,
    required this.child,
    this.tailAlignment = Alignment.topCenter,
  });

  final bool isVisible;
  final String message;
  final VoidCallback onDismiss;
  final Widget child;

  /// 꼬리·말풍선을 [child] 의 어느 쪽 끝에 맞출지 (상단 바 오른쪽 버튼은 topRight)
  final Alignment tailAlignment;

  @override
  State<PassqlTipAnchor> createState() => _PassqlTipAnchorState();
}

class _PassqlTipAnchorState extends State<PassqlTipAnchor> {
  final OverlayPortalController _portalController = OverlayPortalController();
  final LayerLink _anchorLink = LayerLink();

  @override
  void initState() {
    super.initState();
    if (widget.isVisible) _portalController.show();
  }

  @override
  void didUpdateWidget(PassqlTipAnchor oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 보임 > 숨김 전환은 다음 프레임 (빌드 중 Overlay 변경 방지)
    if (widget.isVisible != oldWidget.isVisible) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        widget.isVisible ? _portalController.show() : _portalController.hide();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isRightAligned = widget.tailAlignment.x > 0;
    final anchor = isRightAligned
        ? Alignment.bottomRight
        : Alignment.bottomLeft;
    return CompositedTransformTarget(
      link: _anchorLink,
      child: OverlayPortal(
        controller: _portalController,
        overlayChildBuilder: (context) => Positioned(
          left: 0,
          top: 0,
          child: CompositedTransformFollower(
            link: _anchorLink,
            targetAnchor: anchor,
            followerAnchor: isRightAligned
                ? Alignment.topRight
                : Alignment.topLeft,
            child: _PassqlTipBubble(
              message: widget.message,
              isTailOnRight: isRightAligned,
              onTap: widget.onDismiss,
            ),
          ),
        ),
        child: widget.child,
      ),
    );
  }
}

/// 말풍선: 위쪽 꼬리 + 반전 알약 (label 바탕 + background 글자, 토스트와 같은 색)
class _PassqlTipBubble extends StatelessWidget {
  const _PassqlTipBubble({
    required this.message,
    required this.isTailOnRight,
    required this.onTap,
  });

  final String message;
  final bool isTailOnRight;
  final VoidCallback onTap;

  // 꼬리 크기 (밑변·높이), 말풍선 끝에서 꼬리까지 (상단 바 아이콘 가운데에 오게)
  static const Size _tailSize = Size(14, 7);
  static const double _tailEdgeOffset = 15;
  // 말풍선 최대 폭 (긴 문구도 두 줄 안)
  static const double _maximumWidth = 260;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return PassqlPressable(
      onTap: onTap,
      semanticLabel: '$message, 닫기',
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maximumWidth),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: isTailOnRight
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: _tailEdgeOffset),
              child: CustomPaint(
                size: _tailSize,
                painter: _PassqlTipTailPainter(color: colors.label),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                color: colors.label,
                borderRadius: BorderRadius.circular(PassqlRadius.md),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: PassqlSpacing.sm,
                  vertical: PassqlSpacing.xs,
                ),
                child: Text(
                  message,
                  style: PassqlTypography.footnote.copyWith(
                    color: colors.background,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 위를 가리키는 삼각 꼬리
class _PassqlTipTailPainter extends CustomPainter {
  const _PassqlTipTailPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_PassqlTipTailPainter oldDelegate) =>
      oldDelegate.color != color;
}
