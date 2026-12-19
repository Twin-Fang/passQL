import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'app_launch_gate_routing.dart';
import 'app_routes.dart';
import 'routes/community_routes.dart';
import 'routes/concept_routes.dart';
import 'routes/daily_set_routes.dart';
import 'routes/entry_routes.dart';
import 'routes/exam_routes.dart';
import 'routes/practice_routes.dart';
import 'routes/settings_account_routes.dart';
import 'routes/tab_shell_route.dart';

// 루트 네비게이터 키 — 풀스크린 라우트(탭 바깥)에서 사용
final _rootKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// 앱 전역 라우터.
///
/// - StatefulShellRoute: 바텀 탭 5개 (홈/개념/문제/토론/프로필, 개념은 이용 가능할 때만 보임), 탭별 상태 유지
/// - 루트 라우트: 풀스크린 페이지 (챕터, 챕터 결과, 문제 상세, 결과)
abstract final class AppRouter {
  /// 최상위 Navigator 키 (라우터 바깥 위젯이 시트를 띄울 때, 예: 개발자 도구 #809)
  static GlobalKey<NavigatorState> get rootNavigatorKey => _rootKey;

  /// 로그인 여부. main 에서 인증 상태를 구독해 갱신하고, 값이 바뀌면 라우터가 redirect 를 다시 평가한다.
  static final ValueNotifier<bool> authenticated = ValueNotifier<bool>(false);

  /// 로그인한 신규 가입자가 온보딩을 아직 마치지 않았는지. main 이 온보딩 대기 상태를 구독해 갱신한다.
  static final ValueNotifier<bool> onboardingPending = ValueNotifier<bool>(
    false,
  );

  static final GoRouter router = GoRouter(
    navigatorKey: _rootKey,
    initialLocation: AppRoutes.home,
    refreshListenable: Listenable.merge([
      authenticated,
      onboardingPending,
      AppLaunchGateRouting.gate,
    ]),
    // 로그인 안 했으면 로그인 화면으로, 로그인 했는데 로그인 화면이면 홈으로 보낸다.
    redirect: (_, state) {
      // 점검·강제 업데이트 차단이 로그인보다 우선 (#464)
      final gateRedirect = AppLaunchGateRouting.redirectLocation(
        state.matchedLocation,
      );
      if (gateRedirect != null) return gateRedirect;
      if (AppLaunchGateRouting.isGateLocation(state.matchedLocation)) {
        return null;
      }
      final atLogin = state.matchedLocation == AppRoutes.login;
      // 약관은 가입 전에도 읽을 수 있어야 한다(App Store 5.1.1).
      if (state.matchedLocation.startsWith(AppRoutes.legalPrefix)) return null;
      if (!authenticated.value && !atLogin) return AppRoutes.login;
      // 신규 가입자는 홈 대신 온보딩. 홈으로 가는 길만 가로채 푸시 링크·풀이 화면은 막지 않는다.
      final landing = onboardingPending.value
          ? AppRoutes.onboarding
          : AppRoutes.home;
      if (authenticated.value && atLogin) return landing;
      if (authenticated.value && state.matchedLocation == AppRoutes.home) {
        return landing == AppRoutes.home ? null : landing;
      }
      return null;
    },
    // 기능별 라우트 목록 (경로 원본은 AppRoutes, 문제 상세 동적 경로는 풀이 목록 끝)
    routes: [
      ...buildEntryRoutes(_rootKey),
      ...buildTabShellRoutes(_rootKey),
      ...buildSettingsAccountRoutes(_rootKey),
      ...buildConceptRoutes(_rootKey),
      ...buildCommunityRoutes(_rootKey),
      ...buildPracticeRoutes(_rootKey),
      ...buildDailySetRoutes(_rootKey),
      ...buildExamRoutes(_rootKey),
    ],
  );
}
