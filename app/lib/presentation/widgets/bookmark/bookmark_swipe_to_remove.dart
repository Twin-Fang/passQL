import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';

import '../../design/design.dart';

/// 즐겨찾기 줄 밀어서 해제 (#1433): 왼쪽으로 밀기 > 빠지는 연출 > [onRemove]
/// 스크린리더는 사용자 지정 동작 '즐겨찾기 해제'
class BookmarkSwipeToRemove extends StatelessWidget {
  const BookmarkSwipeToRemove({
    super.key,
    required this.onRemove,
    required this.child,
  });

  final VoidCallback onRemove;
  final Widget child;

  static const String _actionLabel = '즐겨찾기 해제';

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final duration = PassqlMotion.durationOf(context, PassqlMotion.standard);
    return Semantics(
      customSemanticsActions: {
        const CustomSemanticsAction(label: _actionLabel): onRemove,
      },
      child: Dismissible(
        key: key!,
        direction: DismissDirection.endToStart,
        movementDuration: duration,
        resizeDuration: duration,
        onDismissed: (_) => onRemove(),
        background: ColoredBox(
          color: colors.wrong,
          child: Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: PassqlSpacing.md),
              child: ExcludeSemantics(
                child: Text(
                  '해제',
                  style: PassqlTypography.subheadlineSemibold.copyWith(
                    color: colors.onAccent,
                  ),
                ),
              ),
            ),
          ),
        ),
        // 밀 때 뒤 색이 글자 사이로 비치지 않게 카드 색을 깔아 둠
        child: ColoredBox(color: colors.card, child: child),
      ),
    );
  }
}
