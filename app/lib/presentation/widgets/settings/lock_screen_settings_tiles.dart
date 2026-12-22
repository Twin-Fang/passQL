import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/date_format.dart';
import '../../../router/app_routes.dart';
import '../../providers/lock_screen_providers.dart';
import 'lock_screen_option_rows.dart';

/// 설정 > 학습 잠금화면 행들 (#990, Android + 서버 스위치 켜짐일 때만): 토글 > (켜짐) 간격·문제 종류 (선택지 방식은 앱 "새 보기로 풀기" 설정을 따름)
/// 묶음 구분선이 행마다 들어가게 위젯 목록으로 돌려줌
List<Widget> buildLockScreenSettingsRows(WidgetRef ref) {
  if (!ref.watch(isLockScreenAvailableProvider)) return const [];
  final lockScreenState = ref.watch(lockScreenStateProvider).valueOrNull;
  final isEnabled = lockScreenState?.settings.isEnabled ?? false;
  return [
    const LockScreenToggleTile(),
    if (isEnabled) ...buildLockScreenOptionRows(ref),
  ];
}

/// 잠금화면 문제 토글: 켤 때 필수 권한 없으면 권한 단계로, 켜진 뒤 권한이 빠지면 "권한 필요"(누르면 권한 단계)
/// 부제 3가지: 권한 필요 > 쉬는 중("HH:mm까지 쉬는 중", 켜면 쉬기 해제) > 기본 안내
class LockScreenToggleTile extends ConsumerWidget {
  const LockScreenToggleTile({super.key});

  Future<void> _change(
    BuildContext context,
    WidgetRef ref,
    bool isEnabled,
  ) async {
    final notifier = ref.read(lockScreenStateProvider.notifier);
    if (!isEnabled) {
      await notifier.disable();
      return;
    }
    final latest = await notifier.refresh();
    if (!latest.permissionStatus.hasRequiredPermissions) {
      if (context.mounted) {
        unawaited(context.push(AppRoutes.lockScreenPermission));
      }
      return;
    }
    await notifier.enable();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lockScreenAsync = ref.watch(lockScreenStateProvider);
    final lockScreenState = lockScreenAsync.valueOrNull;
    final isEnabled = lockScreenState?.settings.isEnabled ?? false;
    final isPermissionMissing = lockScreenState?.isPermissionMissing ?? false;
    final pausedUntil = isEnabled
        ? lockScreenState?.settings.pausedUntil
        : null;
    return LockScreenSwitchRow(
      isEnabled: isEnabled,
      subtitle: isPermissionMissing
          ? '권한이 필요해요'
          : pausedUntil != null
          ? '${formatHourMinute(pausedUntil)}까지 쉬는 중'
          : LockScreenSwitchRow.defaultSubtitle,
      onTap: isPermissionMissing
          ? () => context.push(AppRoutes.lockScreenPermission)
          : null,
      // 읽는 중에는 값을 모르므로 막음
      onChanged: lockScreenAsync.hasValue
          ? (isEnabled) => _change(context, ref, isEnabled)
          : null,
    );
  }
}
