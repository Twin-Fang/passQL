import 'package:flutter/widgets.dart';

import '../tokens/passql_tokens.dart';

/// 세로 스크롤 + 아래에 더 있으면 아래 끝 페이드 (잘린 끝 대신 이어짐 표시, 펼친 지문)
class PassqlFadingBottomScroll extends StatefulWidget {
  const PassqlFadingBottomScroll({super.key, required this.fadeColor, required this.child});

  /// 페이드 끝 색 (판 바탕색)
  final Color fadeColor;
  final Widget child;

  @override
  State<PassqlFadingBottomScroll> createState() => _PassqlFadingBottomScrollState();
}

class _PassqlFadingBottomScrollState extends State<PassqlFadingBottomScroll> {
  /// 아래로 더 스크롤할 내용이 있는지
  bool _hasMoreBelow = false;

  bool _onScrollMetrics(ScrollMetrics metrics) {
    final hasMoreBelow = metrics.extentAfter > 0;
    if (hasMoreBelow != _hasMoreBelow) {
      setState(() => _hasMoreBelow = hasMoreBelow);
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
            child: SingleChildScrollView(child: widget.child),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: PassqlSize.floatingPanelFadeHeight,
          child: IgnorePointer(
            child: AnimatedOpacity(
              opacity: _hasMoreBelow ? 1 : 0,
              duration: PassqlMotion.durationOf(context, PassqlMotion.fast),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      widget.fadeColor.withValues(
                        alpha: PassqlOpacity.transparent,
                      ),
                      widget.fadeColor,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
