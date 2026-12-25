import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../passql_theme.dart';
import '../tokens/passql_tokens.dart';
import 'passql_panel.dart';

/// iOS 설정 앱의 inset grouped 목록 묶음.
class PassqlGroupedSection extends StatelessWidget {
  const PassqlGroupedSection({
    super.key,
    this.header,
    this.headerTrailing,
    this.footer,
    required this.children,
    this.separatorIndent = PassqlSpacing.md,
  });

  final String? header;

  /// 머리글 오른쪽 끝 요소 (날짜별 묶음의 그날 합계 등, [header] 가 있을 때만 그림, #974)
  final Widget? headerTrailing;
  final String? footer;
  final List<Widget> children;
  final double separatorIndent;

  /// 머리·꼬리 글 <-> 묶음 카드 간격 (iOS inset grouped 규격)
  static const double _headerFooterGap = 6;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      rows.add(children[i]);
      if (i < children.length - 1) {
        rows.add(
          Padding(
            padding: EdgeInsets.only(left: separatorIndent),
            child: Container(
              height: PassqlSize.hairline,
              color: colors.separator,
            ),
          ),
        );
      }
    }
    // 내용 높이만 차지한다. 기본(max)이면 시트처럼 높이 제한이 있는 곳에서 남은 공간을 다 채운다.
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (header != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              PassqlSpacing.md,
              0,
              PassqlSpacing.md,
              _headerFooterGap,
            ),
            child: Row(
              children: [
                // 제목 이동(로터·제목 탐색)용 머리글
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      header!,
                      style: PassqlTypography.footnote.copyWith(
                        color: colors.secondaryLabel,
                      ),
                    ),
                  ),
                ),
                ?headerTrailing,
              ],
            ),
          ),
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: passqlPanelDecoration(colors),
          // 선 두께만큼 안쪽 (행 눌림 배경이 테두리를 덮지 않게)
          padding: const EdgeInsets.all(PassqlSize.hairline),
          // 행은 카드 폭을 꽉 채움 (글자만 쌓은 행이 가운데로 몰리지 않게, #1158)
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: rows,
          ),
        ),
        if (footer != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              PassqlSpacing.md,
              _headerFooterGap,
              PassqlSpacing.md,
              0,
            ),
            child: Text(
              footer!,
              style: PassqlTypography.footnote.copyWith(
                color: colors.secondaryLabel,
              ),
            ),
          ),
      ],
    );
  }
}
