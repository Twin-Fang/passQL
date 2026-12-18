import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../design/design.dart';
import '../../providers/theme_mode_provider.dart';
import 'settings_group.dart';

/// 화면 모드 표시 이름. iOS 의 '자동'(시간 기준 전환)과 헷갈리지 않게 시스템 모드는 '기기 설정' (#774)
String themeModeLabel(ThemeMode mode) => switch (mode) {
  ThemeMode.system => '기기 설정',
  ThemeMode.light => '라이트',
  ThemeMode.dark => '다크',
};

/// 화면 모드 설정 줄: 시트 없이 줄 아래 세그먼트에서 기기 설정/라이트/다크를 바로 고른다.
/// 고를 때 줄 높이가 바뀌지 않게 보조 설명은 두지 않는다 (#774).
class ThemeModeTile extends ConsumerWidget {
  const ThemeModeTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    return Column(
      children: [
        SettingsRow(
          icon: CupertinoIcons.circle_lefthalf_fill,
          iconColor: context.passqlColors.accent,
          title: '화면 모드',
          shouldShowChevron: false,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            PassqlSpacing.md,
            0,
            PassqlSpacing.md,
            PassqlSpacing.sm,
          ),
          child: PassqlSegmentedControl<ThemeMode>(
            segments: [
              for (final themeMode in ThemeMode.values)
                PassqlSegment(
                  value: themeMode,
                  label: themeModeLabel(themeMode),
                ),
            ],
            selectedValue: mode,
            onSelected: (selectedMode) {
              PassqlHaptics.playSelection();
              ref.read(themeModeProvider.notifier).setMode(selectedMode);
            },
          ),
        ),
      ],
    );
  }
}
