import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/pages/settings/app_info_page.dart';
import '../../presentation/pages/feedback/feedback_page.dart';
import '../../presentation/pages/lock_screen/lock_screen_permission_page.dart';
import '../../presentation/pages/lock_screen/lock_screen_preview_page.dart';
import '../../presentation/pages/notice/notice_detail_page.dart';
import '../../presentation/pages/notice/notice_list_page.dart';
import '../../presentation/pages/notification/notification_inbox_page.dart';
import '../../presentation/pages/settings/settings_page.dart';
import '../../presentation/pages/account/account_page.dart';
import '../../presentation/pages/account/credit_history_page.dart';
import '../app_routes.dart';
import '../path_parameter_screen_key.dart';

/// 설정·계정 라우트: 설정, 건의, 알림함, 공지, 앱 정보, 계정·크레딧 내역, 잠금화면 문제
List<RouteBase> buildSettingsAccountRoutes(
  GlobalKey<NavigatorState> rootNavigatorKey,
) => [
  // 설정: 프로필 탭의 톱니바퀴로 여는 푸시 화면
  GoRoute(path: AppRoutes.settings, builder: (_, _) => const SettingsPage()),

  // 풀스크린: 건의사항
  GoRoute(
    path: AppRoutes.feedback,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const FeedbackPage(),
  ),

  // 풀스크린: 알림함
  GoRoute(
    path: AppRoutes.notificationInbox,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const NotificationInboxPage(),
  ),

  // 풀스크린: 공지 목록·상세 (#529)
  GoRoute(
    path: AppRoutes.notices,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const NoticeListPage(),
  ),
  GoRoute(
    path: AppRoutes.noticeDetailPattern,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => NoticeDetailPage(
      key: pathParameterScreenKey(state),
      noticeUuid: state.pathParameters[AppRoutes.noticeUuidParameter]!,
    ),
  ),
  GoRoute(
    path: AppRoutes.appInfo,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const AppInfoPage(),
  ),

  // 풀스크린: 계정·이용권 관리 (#816, 프로필 계정 줄에서 진입)
  GoRoute(
    path: AppRoutes.account,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const AccountPage(),
  ),

  // 풀스크린: 크레딧 내역 (#974, 프로필 오늘 크레딧 `내역`에서 진입)
  GoRoute(
    path: AppRoutes.creditHistory,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const CreditHistoryPage(),
  ),
  // 잠금화면 문제 (#990, Android): 미리 풀어 보기 > 권한 단계
  GoRoute(
    path: AppRoutes.lockScreenPreview,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const LockScreenPreviewPage(),
  ),
  GoRoute(
    path: AppRoutes.lockScreenPermission,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const LockScreenPermissionPage(),
  ),
];
