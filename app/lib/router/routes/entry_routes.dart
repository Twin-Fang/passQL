import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/pages/app_gate/force_update_page.dart';
import '../../presentation/pages/app_gate/maintenance_page.dart';
import '../../presentation/pages/legal/legal_page.dart';
import '../../presentation/pages/login/login_page.dart';
import '../../presentation/pages/onboarding/onboarding_page.dart';
import '../app_routes.dart';
import '../path_parameter_screen_key.dart';

/// 진입 화면 라우트 5개: 약관, 앱 시작 차단 2개(강제 업데이트·점검), 로그인, 온보딩
List<RouteBase> buildEntryRoutes(GlobalKey<NavigatorState> rootNavigatorKey) =>
    [
      // 약관
      GoRoute(
        path: AppRoutes.legalPattern,
        parentNavigatorKey: rootNavigatorKey,
        builder: (_, state) => LegalPage(
          key: pathParameterScreenKey(state),
          typeValue: state.pathParameters[AppRoutes.legalTypeParameter]!,
        ),
      ),

      // 앱 시작 차단 화면
      GoRoute(
        path: AppRoutes.forceUpdate,
        parentNavigatorKey: rootNavigatorKey,
        builder: (_, _) => const ForceUpdatePage(),
      ),
      GoRoute(
        path: AppRoutes.maintenance,
        parentNavigatorKey: rootNavigatorKey,
        builder: (_, _) => const MaintenancePage(),
      ),

      // 로그인: 로그인·로그아웃 redirect 로 탭 쉘과 맞바뀌는 화면이라 밀기 전환 없이 바로 바꾼다 (#672)
      GoRoute(
        path: AppRoutes.login,
        parentNavigatorKey: rootNavigatorKey,
        pageBuilder: (_, _) => const NoTransitionPage(child: LoginPage()),
      ),

      // 온보딩: 로그인 화면처럼 탭 쉘과 맞바뀌는 화면이라 밀기 전환 없이 바로 바꾼다
      GoRoute(
        path: AppRoutes.onboarding,
        parentNavigatorKey: rootNavigatorKey,
        pageBuilder: (_, _) => const NoTransitionPage(child: OnboardingPage()),
      ),
    ];
