import 'package:material_ui/material_ui.dart';

import '../passql_theme.dart';
import '../tokens/passql_tokens.dart';

/// 행 왼쪽의 회색 선 아이콘. 자리 폭은 제목 시작선을 맞추려 고정(29pt, 작은 것 26pt)
class PassqlIconTile extends StatelessWidget {
  const PassqlIconTile({
    super.key,
    required this.icon,
    this.isDestructive = false,
    this.isCompact = false,
  });
  final IconData icon;

  /// 탈퇴처럼 되돌릴 수 없는 작업만 빨강
  final bool isDestructive;

  /// 구간 제목 앞 작은 아이콘 (26pt, #726). 행에서는 기본 29pt
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return SizedBox.square(
      dimension: isCompact ? PassqlSize.iconTileCompact : PassqlSize.iconTile,
      child: Icon(
        icon,
        size: isCompact
            ? PassqlIconSize.iconTileCompactGlyph
            : PassqlIconSize.iconTileGlyph,
        color: isDestructive ? colors.wrongText : colors.iconSecondary,
      ),
    );
  }
}
