import 'package:cupertino_ui/cupertino_ui.dart';

import '../passql_semantic_icons.dart';
import '../passql_theme.dart';
import '../tokens/passql_tokens.dart';

/// 태그 의미 10종 > 색·아이콘 (화면은 의미만 고른다, 아이콘은 AI·최신 경향만)
enum PassqlBadgeKind {
  topic, // 주제·분류 (강조색, 아이콘 없음)
  neutral, // 보조 정보 (회색)
  success, // 완료·정답
  warning, // 연속 학습·시험 임박
  important, // 중요 공지
  ai, // AI 생성 내용
  memorize, // 꼭 외울 것 (#876)
  info, // 정보·우세 (파랑, 가답안 #1075)
  latestTrend, // 최신 출제 경향 (주황 + 불꽃)
  pro, // 프로 등급 (보라 점)
}

/// 작은 태그: 1px 테두리 + 색 점 + 기본 글자 (아이콘 있는 AI·최신 경향은 점 대신 아이콘, #1181)
class PassqlBadge extends StatelessWidget {
  const PassqlBadge({
    super.key,
    required this.text,
    this.kind = PassqlBadgeKind.topic,
    this.icon,
  });

  final String text;
  final PassqlBadgeKind kind;

  /// 기본 아이콘 대신 쓸 아이콘 (null 이면 kind 기본값, 대부분 없음)
  final IconData? icon;

  /// 캡션 글자 위아래 여백 (캡슐이 글자에 붙지 않을 만큼만)
  static const double _verticalPadding = 3;
  // 옅은 채움 진하기 (callout 등 배지 색을 빌리는 판)
  static const double backgroundAlpha = 0.12;

  /// 의미 > (채움 색, 글자·아이콘 색). 채움은 옅게 깔고 글자는 대비 4.5 이상인 글자 토큰
  static (Color fillTone, Color textTone) tonesOf(
    PassqlBadgeKind kind,
    PassqlColors colors,
  ) => switch (kind) {
    PassqlBadgeKind.topic ||
    PassqlBadgeKind.ai => (colors.accent, colors.accentText),
    PassqlBadgeKind.neutral => (colors.secondaryLabel, colors.secondaryLabel),
    PassqlBadgeKind.success => (colors.correct, colors.correctText),
    PassqlBadgeKind.warning ||
    PassqlBadgeKind.latestTrend => (colors.warning, colors.warningText),
    PassqlBadgeKind.important => (colors.wrong, colors.wrongText),
    PassqlBadgeKind.memorize => (colors.memorize, colors.memorizeText),
    PassqlBadgeKind.info => (colors.info, colors.infoText),
    PassqlBadgeKind.pro => (colors.accent, colors.accentText),
  };

  /// 의미 > 기본 아이콘 (AI·최신 경향만, 나머지는 색과 글자로 충분)
  static IconData? _defaultIconOf(PassqlBadgeKind kind) => switch (kind) {
    PassqlBadgeKind.ai => PassqlSemanticIcons.ai,
    PassqlBadgeKind.latestTrend => PassqlSemanticIcons.latestTrend,
    _ => null,
  };

  /// 색 점 없이 글자만 두는 종류 (분류·보조 정보)
  static bool _hasDot(PassqlBadgeKind kind) =>
      kind != PassqlBadgeKind.topic && kind != PassqlBadgeKind.neutral;

  static bool _isVerdict(PassqlBadgeKind kind) =>
      kind == PassqlBadgeKind.success || kind == PassqlBadgeKind.important;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final (dotColor, textTone) = tonesOf(kind, colors);
    final badgeIcon = icon ?? _defaultIconOf(kind);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: PassqlSpacing.xs,
        vertical: _verticalPadding,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: colors.outline, width: PassqlSize.hairline),
        borderRadius: BorderRadius.circular(PassqlRadius.sm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (badgeIcon != null) ...[
            Icon(badgeIcon, size: PassqlIconSize.xxs, color: dotColor),
            const SizedBox(width: PassqlSpacing.xxs),
          ] else if (_hasDot(kind)) ...[
            Container(
              width: PassqlSize.badgeDot,
              height: PassqlSize.badgeDot,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: PassqlSpacing.xxs),
          ],
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: PassqlTypography.captionSemibold.copyWith(
                // 정답·오답(중요) 배지는 글자도 의미색 유지
                color: _isVerdict(kind) ? textTone : colors.label,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
