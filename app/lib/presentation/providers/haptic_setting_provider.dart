import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/haptics/haptic_gated_binding.dart';

/// 설정 > 진동 (#1434). 기기 설정이라 로그아웃·계정 전환에도 유지
final isHapticEnabledProvider = NotifierProvider<HapticSettingNotifier, bool>(
  HapticSettingNotifier.new,
);

class HapticSettingNotifier extends Notifier<bool> {
  @override
  bool build() => HapticSetting.isEnabled;

  /// 화면·관문에 먼저 반영 > 저장
  Future<void> setEnabled({required bool isOn}) async {
    state = isOn;
    await HapticSetting.save(isOn: isOn);
  }
}
