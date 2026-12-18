import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/app_exception.dart';
import '../../../data/push/push_notification_service.dart';
import '../../design/design.dart';
import '../../providers/push_notification_providers.dart';
import '../common/app_toast.dart';
import '../notification/notification_permission_flow.dart';
import 'settings_group.dart';

/// 알림 받기 토글 (이 기기 수신 동의 = 서버 값)
/// 켤 때: 아직 안 물었으면 안내 시트 > 시스템 권한, 이미 거부했으면 기기 설정 안내
class PushNotificationTile extends ConsumerWidget {
  const PushNotificationTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.passqlColors;
    final pushEnabled = ref.watch(pushEnabledProvider);
    final isEnabled = pushEnabled.valueOrNull ?? false;

    return SettingsRow(
      icon: PassqlSemanticIcons.notification,
      iconColor: colors.accent,
      title: '알림 받기',
      subtitle: isEnabled ? '오늘의 세트, 새 소식' : '알림을 보내지 않아요',
      shouldShowChevron: false,
      trailing: CupertinoSwitch(
        value: isEnabled,
        activeTrackColor: colors.accent,
        // 등록 확인 중에는 조작 막음
        onChanged: pushEnabled.isLoading
            ? null
            : (value) => _change(context, ref, value),
      ),
    );
  }

  /// 켜기: 권한 안내 공통 흐름, 끄기: 서버 저장 (실패 사유 토스트, 값은 Notifier 가 되돌림)
  Future<void> _change(
    BuildContext context,
    WidgetRef ref,
    bool isEnabled,
  ) async {
    if (isEnabled) {
      await enablePushNotificationsWithGuide(context, ref);
      return;
    }
    try {
      await ref.read(pushEnabledProvider.notifier).setPushEnabled(false);
    } on PushSettingException catch (exception) {
      if (context.mounted) showAppToast(context, exception.message);
    } on AppException catch (exception) {
      if (context.mounted) showAppToast(context, exception.message);
    }
  }
}
