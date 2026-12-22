import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/question_difficulty.dart';
import '../../design/design.dart';
import '../../providers/lock_screen_providers.dart';
import 'settings_group.dart';

// 잠금화면 설정 행 공통 (#1068): 켜기 스위치·띄우는 간격·문제 종류·난이도 (설정 화면·켜기 단계·잠금화면 설정 시트가 함께 씀)
// 고르면 lockScreenStateProvider 에 바로 저장

/// 켜진 상태의 선택 행 목록: 간격 > 문제 종류(서버가 실행형을 낼 때만) > 난이도
List<Widget> buildLockScreenOptionRows(WidgetRef ref) => [
  const LockScreenIntervalTile(),
  if (ref.watch(isLockScreenExecutableIncludedProvider))
    const LockScreenQuestionTypeTile(),
  const LockScreenMaxDifficultyTile(),
];

/// "잠금화면 문제" 켜기 스위치 행 모양 (아이콘·제목·기본 부제 원본)
class LockScreenSwitchRow extends StatelessWidget {
  const LockScreenSwitchRow({
    super.key,
    required this.isEnabled,
    required this.onChanged,
    this.subtitle = defaultSubtitle,
    this.onTap,
  });

  static const String defaultSubtitle = '화면 켤 때 한 문제씩 풀어요';

  final bool isEnabled;

  /// null 이면 스위치 막음
  final ValueChanged<bool>? onChanged;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return SettingsRow(
      icon: CupertinoIcons.lock_fill,
      iconColor: colors.accent,
      title: '잠금화면 문제',
      subtitle: subtitle,
      shouldShowChevron: false,
      onTap: onTap,
      trailing: CupertinoSwitch(
        value: isEnabled,
        activeTrackColor: colors.accent,
        onChanged: onChanged,
      ),
    );
  }
}

/// 지금 보일 간격 (분): 한 번이라도 켰으면 저장값, 처음 켜기 전이면 서버 기본
int resolveLockScreenIntervalMinutes(WidgetRef ref) {
  final lockScreenState = ref.watch(lockScreenStateProvider).valueOrNull;
  final defaultIntervalMinutes = ref.watch(lockScreenDefaultIntervalProvider);
  if (lockScreenState == null) return defaultIntervalMinutes;
  final hasSavedInterval =
      lockScreenState.hasEverEnabled || lockScreenState.settings.isEnabled;
  return hasSavedInterval
      ? lockScreenState.settings.intervalMinutes
      : defaultIntervalMinutes;
}

/// 띄우는 간격: 매번·30분·1시간·3시간 (고른 뒤 [onSelected] 로 알림)
class LockScreenIntervalTile extends ConsumerWidget {
  const LockScreenIntervalTile({super.key, this.onSelected});

  final ValueChanged<int>? onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final intervalMinutes = resolveLockScreenIntervalMinutes(ref);
    return SettingsRow(
      icon: CupertinoIcons.timer,
      title: '띄우는 간격',
      trailing: Text(toLockScreenIntervalLabel(intervalMinutes)),
      onTap: () async {
        final selected = await showLockScreenOptionSheet<int>(
          context,
          title: '띄우는 간격',
          options: [
            for (final option in lockScreenIntervalOptions)
              (option, toLockScreenIntervalLabel(option)),
          ],
          selectedValue: intervalMinutes,
        );
        if (selected == null) return;
        await ref
            .read(lockScreenStateProvider.notifier)
            .updateInterval(selected);
        onSelected?.call(selected);
      },
    );
  }
}

/// 문제 종류: 전체 / 객관식만
class LockScreenQuestionTypeTile extends ConsumerWidget {
  const LockScreenQuestionTypeTile({super.key});

  static const String _allLabel = '전체';
  static const String _choiceOnlyLabel = '객관식만';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isExecutableExcluded =
        ref
            .watch(lockScreenStateProvider)
            .valueOrNull
            ?.settings
            .isExecutableExcluded ??
        false;
    return SettingsRow(
      icon: CupertinoIcons.square_list,
      title: '문제 종류',
      trailing: Text(isExecutableExcluded ? _choiceOnlyLabel : _allLabel),
      onTap: () async {
        final shouldExcludeExecutable = await showLockScreenOptionSheet<bool>(
          context,
          title: '문제 종류',
          options: const [(false, _allLabel), (true, _choiceOnlyLabel)],
          selectedValue: isExecutableExcluded,
        );
        if (shouldExcludeExecutable != null) {
          await ref
              .read(lockScreenStateProvider.notifier)
              .updateExecutableExcluded(shouldExcludeExecutable);
        }
      },
    );
  }
}

/// 문제 난이도: 쉬움만 / 보통까지 / 전체
class LockScreenMaxDifficultyTile extends ConsumerWidget {
  const LockScreenMaxDifficultyTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final maxDifficulty =
        ref
            .watch(lockScreenStateProvider)
            .valueOrNull
            ?.settings
            .maxDifficulty ??
        defaultLockScreenMaxDifficulty;
    return SettingsRow(
      icon: CupertinoIcons.chart_bar,
      title: '문제 난이도',
      trailing: Text(toLockScreenMaxDifficultyLabel(maxDifficulty)),
      onTap: () async {
        final selected = await showLockScreenOptionSheet<int>(
          context,
          title: '문제 난이도',
          options: [
            for (final option in lockScreenMaxDifficultyOptions)
              (option, toLockScreenMaxDifficultyLabel(option)),
          ],
          // 선택지 밖 저장값은 기본 선택지로 표시
          selectedValue: lockScreenMaxDifficultyOptions.contains(maxDifficulty)
              ? maxDifficulty
              : defaultLockScreenMaxDifficulty,
        );
        if (selected != null) {
          await ref
              .read(lockScreenStateProvider.notifier)
              .updateMaxDifficulty(selected);
        }
      },
    );
  }
}

/// 하나 고르는 시트 (고른 값, 그냥 닫으면 null)
Future<T?> showLockScreenOptionSheet<T>(
  BuildContext context, {
  required String title,
  required List<(T, String)> options,
  required T selectedValue,
}) => showPassqlSheet<T>(
  context,
  title: title,
  builder: (sheetContext) => SafeArea(
    top: false,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(
        PassqlSpacing.md,
        0,
        PassqlSpacing.md,
        PassqlSpacing.md,
      ),
      child: PassqlGroupedSection(
        children: [
          for (final (value, label) in options)
            PassqlCheckRow(
              title: label,
              isSelected: value == selectedValue,
              onTap: () => Navigator.of(sheetContext).pop(value),
            ),
        ],
      ),
    ),
  ),
);
