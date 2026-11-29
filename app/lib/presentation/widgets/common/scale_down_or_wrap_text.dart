import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

import '../../../core/utils/word_wrap.dart';

/// 좁은 칸 글자: 넘치면 최소 배율까지만 줄이고, 그래도 넘치면 단어 단위 2줄 (칸 높이는 늘어남)
/// 큰 글자 설정에서 글자가 다시 작아지는 FittedBox(scaleDown) 대신 사용 (비교표·보너스 카드·이용권 카드)
/// IntrinsicHeight 안에서도 쓸 수 있게 LayoutBuilder 없이 렌더 단계에서 배율 계산
class ScaleDownOrWrapText extends StatelessWidget {
  const ScaleDownOrWrapText(
    this.text, {
    super.key,
    required this.style,
    this.textAlign = TextAlign.center,
  });

  final String text;
  final TextStyle style;
  final TextAlign textAlign;

  // 줄이는 하한 (원래 크기의 85%, 그 아래는 줄바꿈)
  static const double minimumScale = 0.85;
  static const int maximumLineCount = 2;

  @override
  Widget build(BuildContext context) {
    return _ScaleDownWithFloor(
      minimumScale: minimumScale,
      child: Text(
        keepWordsTogether(text),
        semanticsLabel: text,
        style: style,
        textAlign: textAlign,
        maxLines: maximumLineCount,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

/// 자식 한 줄 폭이 칸보다 넓으면 [minimumScale] 까지만 축소, 자식은 (칸 폭 / 배율) 폭으로 줄바꿈
class _ScaleDownWithFloor extends SingleChildRenderObjectWidget {
  const _ScaleDownWithFloor({required this.minimumScale, super.child});

  final double minimumScale;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderScaleDownWithFloor(minimumScale);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderScaleDownWithFloor renderObject,
  ) {
    renderObject.minimumScale = minimumScale;
  }
}

class _RenderScaleDownWithFloor extends RenderProxyBox {
  _RenderScaleDownWithFloor(this._minimumScale);

  double _minimumScale;
  double get minimumScale => _minimumScale;
  set minimumScale(double value) {
    if (value == _minimumScale) return;
    _minimumScale = value;
    markNeedsLayout();
  }

  /// 마지막 배치 배율 (그리기·좌표 변환 공통)
  double _scale = 1;

  /// 칸 폭 > 배율 (한 줄이 들어가면 1, 아니면 맞는 배율과 하한 중 큰 값)
  double _scaleFor(double maxWidth) {
    final child = this.child;
    if (child == null || !maxWidth.isFinite) return 1;
    final oneLineWidth = child.getMaxIntrinsicWidth(double.infinity);
    if (oneLineWidth <= maxWidth || oneLineWidth <= 0) return 1;
    return math.max(maxWidth / oneLineWidth, _minimumScale);
  }

  BoxConstraints _childConstraintsFor(
    BoxConstraints constraints,
    double scale,
  ) => BoxConstraints(maxWidth: constraints.maxWidth / scale);

  @override
  void performLayout() {
    final child = this.child;
    if (child == null) {
      size = constraints.smallest;
      return;
    }
    _scale = _scaleFor(constraints.maxWidth);
    child.layout(
      _childConstraintsFor(constraints, _scale),
      parentUsesSize: true,
    );
    size = constraints.constrain(child.size * _scale);
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final child = this.child;
    if (child == null) return constraints.smallest;
    final scale = _scaleFor(constraints.maxWidth);
    return constraints.constrain(
      child.getDryLayout(_childConstraintsFor(constraints, scale)) * scale,
    );
  }

  @override
  double computeMinIntrinsicWidth(double height) =>
      (child?.getMinIntrinsicWidth(height) ?? 0) * _minimumScale;

  @override
  double computeMaxIntrinsicWidth(double height) =>
      child?.getMaxIntrinsicWidth(height) ?? 0;

  @override
  double computeMinIntrinsicHeight(double width) => _scaledHeightFor(width);

  @override
  double computeMaxIntrinsicHeight(double width) => _scaledHeightFor(width);

  double _scaledHeightFor(double width) {
    final child = this.child;
    if (child == null) return 0;
    final scale = _scaleFor(width);
    return child.getMaxIntrinsicHeight(width / scale) * scale;
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final child = this.child;
    if (child == null) return;
    if (_scale == 1) {
      layer = null;
      context.paintChild(child, offset);
      return;
    }
    layer = context.pushTransform(
      needsCompositing,
      offset,
      Matrix4.diagonal3Values(_scale, _scale, 1),
      (context, offset) => context.paintChild(child, offset),
      oldLayer: layer is TransformLayer ? layer as TransformLayer : null,
    );
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    transform.scaleByDouble(_scale, _scale, 1, 1);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      false;
}
