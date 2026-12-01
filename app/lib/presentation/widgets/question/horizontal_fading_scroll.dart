import 'package:flutter/widgets.dart';

import '../../design/design.dart';

/// 가로 스크롤 + 넘친 쪽 가장자리 페이드 (잘린 열 대신 이어짐 표시, 결과 표)
/// 세로판 PassqlFadingBottomScroll 과 같은 방식: 스크롤 위치마다 왼쪽·오른쪽 페이드 켜고 끔
class HorizontalFadingScroll extends StatefulWidget {
  const HorizontalFadingScroll({
    super.key,
    required this.fadeColor,
    required this.child,
  });

  /// 페이드 끝 색 (표 바탕색)
  final Color fadeColor;
  final Widget child;

  @override
  State<HorizontalFadingScroll> createState() => _HorizontalFadingScrollState();
}

class _HorizontalFadingScrollState extends State<HorizontalFadingScroll> {
  bool _hasMoreLeft = false;
  bool _hasMoreRight = false;

  bool _onScrollMetrics(ScrollMetrics metrics) {
    final hasMoreLeft = metrics.extentBefore > 0;
    final hasMoreRight = metrics.extentAfter > 0;
    if (hasMoreLeft != _hasMoreLeft || hasMoreRight != _hasMoreRight) {
      setState(() {
        _hasMoreLeft = hasMoreLeft;
        _hasMoreRight = hasMoreRight;
      });
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        NotificationListener<ScrollMetricsNotification>(
          onNotification: (notification) =>
              _onScrollMetrics(notification.metrics),
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) =>
                _onScrollMetrics(notification.metrics),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: widget.child,
            ),
          ),
        ),
        _buildEdgeFade(context, isVisible: _hasMoreLeft, isRightEdge: false),
        _buildEdgeFade(context, isVisible: _hasMoreRight, isRightEdge: true),
      ],
    );
  }

  /// 한쪽 가장자리 페이드 (바깥으로 갈수록 바탕색, 터치는 아래 표로 통과)
  Widget _buildEdgeFade(
    BuildContext context, {
    required bool isVisible,
    required bool isRightEdge,
  }) {
    final transparentColor = widget.fadeColor.withValues(
      alpha: PassqlOpacity.transparent,
    );
    return Positioned(
      top: 0,
      bottom: 0,
      left: isRightEdge ? null : 0,
      right: isRightEdge ? 0 : null,
      // 세로 펼친 지문 페이드와 같은 크기
      width: PassqlSize.floatingPanelFadeHeight,
      child: IgnorePointer(
        child: AnimatedOpacity(
          opacity: isVisible ? 1 : 0,
          duration: PassqlMotion.durationOf(context, PassqlMotion.fast),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isRightEdge
                    ? [transparentColor, widget.fadeColor]
                    : [widget.fadeColor, transparentColor],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
