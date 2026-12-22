import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../design/design.dart';
import '../../providers/lock_screen_providers.dart';
import '../settings/lock_screen_option_rows.dart';
import '../settings/settings_group.dart';

/// 잠금화면 위 "잠금화면 설정" 시트 (#1269): 끄기 스위치 + 앱 설정과 같은 선택 행
Future<void> showLockScreenSettingsSheet(BuildContext context) =>
    showPassqlSheet<void>(
      context,
      title: '잠금화면 설정',
      builder: (_) => const SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          PassqlSpacing.md,
          0,
          PassqlSpacing.md,
          PassqlSpacing.md,
        ),
        child: _LockScreenSettingsRows(),
      ),
    );

class _LockScreenSettingsRows extends ConsumerWidget {
  const _LockScreenSettingsRows();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lockScreenState = ref.watch(lockScreenStateProvider).valueOrNull;
    return SettingsGroup(
      children: [
        // 끄기만: 오버레이는 켜진 상태에서만 뜨고, 끄면 네이티브가 화면을 닫음
        LockScreenSwitchRow(
          isEnabled: lockScreenState?.settings.isEnabled ?? false,
          onChanged: lockScreenState == null
              ? null
              : (isEnabled) {
                  if (isEnabled) return;
                  unawaited(
                    ref.read(lockScreenStateProvider.notifier).disable(),
                  );
                },
        ),
        ...buildLockScreenOptionRows(ref),
      ],
    );
  }
}
