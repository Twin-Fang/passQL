import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../data/models/notification/notification_models.dart';
import '../../design/design.dart';

/// 알림 종류별 아이콘 (목록 행 왼쪽)
@immutable
class NotificationTypeAppearance {
  const NotificationTypeAppearance({required this.icon});

  final IconData icon;

  /// 종류 > 모양 (중요 공지는 느낌표, 일반 공지는 정보)
  static NotificationTypeAppearance of(NotificationItem item) =>
      switch (item.type) {
        NotificationType.reportResolved => NotificationTypeAppearance(
          icon: CupertinoIcons.checkmark_alt,
        ),
        NotificationType.adminMessage => NotificationTypeAppearance(
          icon: CupertinoIcons.mail,
        ),
        NotificationType.dailySetReminder => NotificationTypeAppearance(
          icon: CupertinoIcons.calendar,
        ),
        NotificationType.notice => NotificationTypeAppearance(
          icon: CupertinoIcons.info,
        ),
        NotificationType.unknown => NotificationTypeAppearance(
          icon: PassqlSemanticIcons.notification,
        ),
      };
}
