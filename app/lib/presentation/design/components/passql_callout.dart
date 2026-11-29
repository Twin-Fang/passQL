import 'package:flutter/material.dart';

import '../passql_theme.dart';
import '../tokens/passql_tokens.dart';
import 'passql_badge.dart';

/// 강조 상자 의미 3종: 강조(핵심·시험 포인트), 주의(자주 틀리는 점), 외울 것(꼭 외울 것 카드, #876)
enum PassqlCalloutKind { accent, warning, memorize }

/// 강조 상자: 옅은 의미색 바탕 + 둥근 모서리 > 라벨 > 내용 (화면당 최대 1개, #1181)
/// 종류 구분은 바탕색·라벨 글자색으로 (왼쪽 세로 막대·원형 아이콘 금지, #1158). 개념 학습·가답안 안내·모의고사 공통 (#835)
class PassqlCallout extends StatelessWidget {
  const PassqlCallout({
    super.key,
    required this.kind,
    required this.child,
    this.icon,
    this.label,
  });

  final PassqlCalloutKind kind;
  final Widget child;

  /// 그리지 않음 (원형 아이콘 제거)
  // #1201 이후 호출부 정리 예정 (모의고사 화면 3곳이 아직 넘김)
  @Deprecated('그리지 않음, 넘기지 않는다 (#1201)')
  final IconData? icon;

  /// 내용 위 작은 라벨 (예: '한 줄 핵심', '헷갈리는 점 1')
  final String? label;

  /// 의미 > (바탕 색, 라벨 글자색)
  static (Color fillTone, Color textTone) tonesOf(
    PassqlCalloutKind kind,
    PassqlColors colors,
  ) => switch (kind) {
    PassqlCalloutKind.accent => (colors.accent, colors.accentText),
    PassqlCalloutKind.warning => (colors.warning, colors.warningText),
    PassqlCalloutKind.memorize => (colors.memorize, colors.memorizeText),
  };

  @override
  Widget build(BuildContext context) {
    final (fillTone, textTone) = tonesOf(kind, context.passqlColors);
    final labelText = label;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(PassqlSpacing.md),
      decoration: BoxDecoration(
        // 배경 진하기는 배지와 같은 값 (대비 기준 공유)
        color: fillTone.withValues(alpha: PassqlBadge.backgroundAlpha),
        borderRadius: BorderRadius.circular(PassqlRadius.md),
      ),
      // 라벨 > 내용
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (labelText != null) ...[
            Text(
              labelText,
              style: PassqlTypography.footnoteSemibold.copyWith(
                color: textTone,
              ),
            ),
            const SizedBox(height: PassqlSpacing.xxs),
          ],
          child,
        ],
      ),
    );
  }
}
