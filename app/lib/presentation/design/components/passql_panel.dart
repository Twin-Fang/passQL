import 'package:flutter/widgets.dart';

import '../tokens/passql_tokens.dart';

/// 판 공통 모양 원본: card 면 + 1px 선 + 모서리 12. 카드·묶음·구간과 화면의 판이 함께 씀
BoxDecoration passqlPanelDecoration(
  PassqlColors colors, {
  Color? color,
  double radius = PassqlRadius.lg,
}) => BoxDecoration(
  color: color ?? colors.card,
  border: Border.all(color: colors.separator, width: PassqlSize.hairline),
  borderRadius: BorderRadius.circular(radius),
);
