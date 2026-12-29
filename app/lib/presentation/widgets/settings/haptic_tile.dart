import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../design/design.dart';
import '../../providers/haptic_setting_provider.dart';
import 'settings_group.dart';

/// 진동 설정 줄 (#1434): 끄면 앱의 모든 진동이 멈춤
class HapticTile extends ConsumerWidget {
  const HapticTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isEnabled = ref.watch(isHapticEnabledProvider);
    return SettingsRow(
      icon: CupertinoIcons.device_phone_portrait,
      title: '진동',
      shouldShowChevron: false,
      trailing: CupertinoSwitch(
        value: isEnabled,
        activeTrackColor: context.passqlColors.accent,
        onChanged: (isOn) =>
            ref.read(isHapticEnabledProvider.notifier).setEnabled(isOn: isOn),
      ),
    );
  }
}
