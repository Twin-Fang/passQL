part of '../passql_memo_scope.dart';

/// 메모 켬 상태의 도구 막대 (내용 폭만큼 작은 알약, 끌어서 옮김)
/// 접힘: 끌기 손잡이 | 지금 도구 | 되돌리기 | 완료 / 펼침(지금 도구 누름): 펜·형광펜·지우개 | 색 3개 > 고르면 다시 접힘
class _PassqlMemoToolbar extends StatefulWidget {
  const _PassqlMemoToolbar({
    super.key,
    required this.controller,
    required this.activePageKey,
    required this.onDone,
  });

  final PassqlMemoController controller;
  final Object activePageKey;
  final VoidCallback onDone;

  @override
  State<_PassqlMemoToolbar> createState() => _PassqlMemoToolbarState();
}

class _PassqlMemoToolbarState extends State<_PassqlMemoToolbar> {
  /// 도구·색 고르기 칸을 펼쳤는지
  bool _isToolPickerExpanded = false;

  // 막대 안 여백 (위아래 4 · 좌우 4)
  static const EdgeInsets _padding = EdgeInsets.all(PassqlSpacing.xxs);

  static const List<(PassqlMemoTool, _PassqlMemoGlyph, String)> _toolItems = [
    (PassqlMemoTool.pen, _PassqlMemoGlyph.pen, '펜'),
    (PassqlMemoTool.highlighter, _PassqlMemoGlyph.highlighter, '형광펜'),
    (PassqlMemoTool.eraser, _PassqlMemoGlyph.eraser, '지우개'),
  ];

  PassqlMemoController get controller => widget.controller;

  /// 고르고 접기 (도구·색 공통)
  void _pickAndCollapse(VoidCallback pick) {
    pick();
    setState(() => _isToolPickerExpanded = false);
  }

  @override
  Widget build(BuildContext context) {
    final canUndo = controller.canUndoOn(widget.activePageKey);
    final (_, selectedGlyph, selectedLabel) = _toolItems.firstWhere(
      (item) => item.$1 == controller.selectedTool,
    );
    return _PassqlMemoFloatingSurface(
      child: Padding(
        padding: _padding,
        // 좁은 화면이면 막대 전체를 비율대로 줄임 (넘침 없음)
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: AnimatedSize(
            duration: PassqlMotion.durationOf(context, PassqlMotion.fast),
            curve: PassqlMotion.curve,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const _PassqlMemoDragHandle(),
                if (_isToolPickerExpanded) ...[
                  for (final (tool, glyph, label) in _toolItems)
                    _PassqlMemoIconButton(
                      glyph: glyph,
                      label: label,
                      isSelected: controller.selectedTool == tool,
                      onTap: () =>
                          _pickAndCollapse(() => controller.selectTool(tool)),
                    ),
                  for (final ink in PassqlMemoInk.values)
                    _PassqlMemoInkButton(
                      ink: ink,
                      isSelected:
                          controller.selectedTool == PassqlMemoTool.pen &&
                          controller.selectedInk == ink,
                      onTap: () =>
                          _pickAndCollapse(() => controller.selectInk(ink)),
                    ),
                ] else
                  // 지금 도구: 펜이면 고른 색으로 그림 > 누르면 도구·색 펼침
                  _PassqlMemoIconButton(
                    glyph: selectedGlyph,
                    label: '$selectedLabel, 도구 바꾸기',
                    isSelected: true,
                    iconColorOverride:
                        controller.selectedTool == PassqlMemoTool.pen
                        ? passqlMemoInkColor(
                            controller.selectedInk,
                            context.passqlColors,
                          )
                        : null,
                    onTap: () => setState(() => _isToolPickerExpanded = true),
                  ),
                _PassqlMemoIconButton(
                  glyph: _PassqlMemoGlyph.undo,
                  label: '되돌리기',
                  onTap: canUndo
                      ? () => controller.undo(widget.activePageKey)
                      : null,
                ),
                const SizedBox(width: PassqlSpacing.xxs),
                PassqlButton(
                  label: '완료',
                  size: PassqlButtonSize.small,
                  isFullWidth: false,
                  onPressed: widget.onDone,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 끌기 손잡이: 세로 점 2줄 (막대를 끌어 옮길 수 있다는 표시, 터치는 막대 전체가 받음)
class _PassqlMemoDragHandle extends StatelessWidget {
  const _PassqlMemoDragHandle();

  // 점 지름·줄 수, 손잡이 칸 폭
  static const double _dotSize = 3;
  static const int _dotRowCount = 3;
  static const double _handleWidth = 20;

  @override
  Widget build(BuildContext context) {
    final dotColor = context.passqlColors.tertiaryLabel;
    Widget dotColumn() => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var row = 0; row < _dotRowCount; row++)
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: PassqlSpacing.hairlineGap / 2,
            ),
            child: Container(
              width: _dotSize,
              height: _dotSize,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
    return ExcludeSemantics(
      child: SizedBox(
        width: _handleWidth,
        height: PassqlSize.minTouchTarget,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            dotColumn(),
            const SizedBox(width: PassqlSpacing.hairlineGap),
            dotColumn(),
          ],
        ),
      ),
    );
  }
}

/// 도구 칸 (44 원): 고른 도구는 강조 옅은 바탕 + 강조 글자색, 비활성(되돌릴 것 없음)은 흐림
class _PassqlMemoIconButton extends StatelessWidget {
  const _PassqlMemoIconButton({
    required this.glyph,
    required this.label,
    required this.onTap,
    this.isSelected,
    this.iconColorOverride,
  });

  final _PassqlMemoGlyph glyph;
  final String label;
  final VoidCallback? onTap;

  /// 도구만 지정 (되돌리기는 선택 개념 없음)
  final bool? isSelected;

  /// 아이콘 색 지정 (접힌 막대의 펜: 고른 펜 색)
  final Color? iconColorOverride;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final isChosen = isSelected ?? false;
    final iconColor = onTap == null
        ? colors.tertiaryLabel
        : iconColorOverride != null
        ? iconColorOverride!
        : isChosen
        ? colors.accentText
        : colors.iconSecondary;
    return PassqlSemanticButton(
      label: label,
      onTap: onTap,
      isSelected: isSelected,
      child: PassqlPressable(
        onTap: onTap,
        isTapExposedToScreenReader: false,
        child: AnimatedContainer(
          duration: PassqlMotion.durationOf(context, PassqlMotion.fast),
          width: PassqlSize.minTouchTarget,
          height: PassqlSize.minTouchTarget,
          decoration: BoxDecoration(
            color: isChosen ? colors.accentTint : null,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: _PassqlMemoToolIcon(glyph: glyph, color: iconColor),
        ),
      ),
    );
  }
}

/// 색 칸: 색 원, 고른 색은 바탕색 틈 + 같은 색 고리
class _PassqlMemoInkButton extends StatelessWidget {
  const _PassqlMemoInkButton({
    required this.ink,
    required this.isSelected,
    required this.onTap,
  });

  final PassqlMemoInk ink;
  final bool isSelected;
  final VoidCallback onTap;

  // 색 원 지름, 고른 색 고리 굵기·틈 (시안 20 · 1.5 · 2)
  static const double _dotSize = 20;
  static const double _selectedRingWidth = 1.5;
  static const double _selectedRingGap = 2;

  /// 스크린리더 이름 (label 펜은 라이트 검정·다크 흰색으로 보임)
  static String _labelOf(PassqlMemoInk ink, {required bool isDark}) =>
      switch (ink) {
        PassqlMemoInk.red => '빨강 펜',
        PassqlMemoInk.blue => '파랑 펜',
        PassqlMemoInk.label => isDark ? '흰색 펜' : '검정 펜',
      };

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final inkColor = passqlMemoInkColor(ink, colors);
    const ringSize = _dotSize + (_selectedRingWidth + _selectedRingGap) * 2;
    return PassqlSemanticButton(
      label: _labelOf(ink, isDark: context.isDark),
      onTap: onTap,
      isSelected: isSelected,
      child: PassqlPressable(
        onTap: onTap,
        isTapExposedToScreenReader: false,
        child: SizedBox(
          width: _inkTouchWidth,
          height: PassqlSize.minTouchTarget,
          child: Center(
            child: Container(
              width: ringSize,
              height: ringSize,
              padding: const EdgeInsets.all(
                _selectedRingWidth + _selectedRingGap,
              ),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: isSelected
                    ? Border.all(color: inkColor, width: _selectedRingWidth)
                    : null,
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: inkColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// 색 칸 누르는 폭 (막대 한 줄에 다 들어가게 44 보다 좁게, 높이는 44)
const double _inkTouchWidth = 30;
