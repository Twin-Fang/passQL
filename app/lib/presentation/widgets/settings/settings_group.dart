import 'package:flutter/widgets.dart';

import '../../design/design.dart';

/// 설정 화면의 묶음. 디자인 시스템의 [PassqlGroupedSection] 을 기존 이름으로 감싼 얇은 래퍼다.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({
    super.key,
    this.title,
    this.footer,
    required this.children,
  });

  final String? title;

  /// 묶음 아래 안내 한 줄
  final String? footer;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => PassqlGroupedSection(
    header: title,
    footer: footer,
    // 제목 시작선까지 들여 쓴 iOS 설정 앱식 구분선.
    separatorIndent: SettingsRow.titleIndent,
    children: children,
  );
}

/// 설정 그룹 안의 한 줄. 색 아이콘 타일 + 제목(+보조 설명) + 값/스위치/화살표.
class SettingsRow extends StatelessWidget {
  const SettingsRow({
    super.key,
    required this.icon,
    required this.title,
    this.iconColor,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.isDestructive = false,
    this.shouldShowChevron = true,
    this.canWrapTrailing = false,
  });

  final IconData icon;
  final String title;

  /// 타일 배경색. 없으면 정보성 행처럼 회색(secondaryLabel)을 쓴다.
  final Color? iconColor;
  final String? subtitle;

  /// 화살표 왼쪽에 붙는 값(개수, 버전 등) 또는 스위치.
  final Widget? trailing;
  final VoidCallback? onTap;

  /// 탈퇴처럼 되돌릴 수 없는 항목은 오답색으로 구분한다.
  final bool isDestructive;
  final bool shouldShowChevron;

  /// 긴 값을 아래 줄로 내림 ([PassqlListRow.canWrapTrailing])
  final bool canWrapTrailing;

  /// 제목 시작선 (구분선, 줄 아래 붙는 내용의 왼쪽 여백)
  static const double titleIndent =
      PassqlSpacing.md + PassqlSize.iconTile + PassqlSpacing.sm;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return PassqlListRow(
      title: title,
      subtitle: subtitle,
      leading: PassqlIconTile(
        icon: icon,
        color: isDestructive
            ? colors.wrong
            : (iconColor ?? colors.secondaryLabel),
      ),
      trailing: trailing,
      hasChevron: shouldShowChevron && onTap != null,
      isDestructive: isDestructive,
      canWrapTrailing: canWrapTrailing,
      onTap: onTap,
    );
  }
}
