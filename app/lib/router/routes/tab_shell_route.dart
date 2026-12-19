import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/community/community_models.dart';
import '../../presentation/pages/concepts/concepts_home_page.dart';
import '../../presentation/pages/community/community_feed_page.dart';
import '../../presentation/pages/home/home_page.dart';
import '../../presentation/pages/questions/topic_list_page.dart';
import '../../presentation/pages/profile/profile_page.dart';
import '../../presentation/widgets/app_shell.dart';
import '../app_routes.dart';
import '../questions_tab_view.dart';

/// 바텀 탭 쉘: 홈, 개념, 문제, 토론, 프로필 (탭별 상태 유지, 개념 탭은 이용 가능할 때만 보임)
List<RouteBase> buildTabShellRoutes(
  GlobalKey<NavigatorState> rootNavigatorKey,
) => [
  // 탭 쉘: 탭마다 화면 상태를 유지하고 탭 전환은 페이드 (#495)
  // 쉘 진입(로그인 > 홈)도 밀기 전환 없이 바로 바꾼다 (#672)
  StatefulShellRoute(
    pageBuilder: (_, _, navigationShell) =>
        NoTransitionPage(child: AppShell(navigationShell: navigationShell)),
    navigatorContainerBuilder: (_, navigationShell, children) =>
        AppTabFadeStack(
          currentIndex: navigationShell.currentIndex,
          children: children,
        ),
    branches: [
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.home,
            pageBuilder: (_, _) => const NoTransitionPage(child: HomePage()),
          ),
        ],
      ),
      // 개념 탭 (#577): 이용 가능할 때만 셸에 보이지만 브랜치 순서는 고정
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.concepts,
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: ConceptsHomePage()),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.questions,
            pageBuilder: (_, state) => NoTransitionPage(
              child: TopicListPage(
                view: QuestionsTabView.fromQueryValue(
                  state.uri.queryParameters[AppRoutes.questionsViewQuery],
                ),
              ),
            ),
          ),
        ],
      ),
      // 토론 탭: 커뮤니티 피드 (#543, ?source= 로 시작 칩 지정)
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.community,
            pageBuilder: (_, state) => NoTransitionPage(
              child: CommunityFeedPage(
                initialSource: CommunityFeedSource.fromServerValue(
                  state.uri.queryParameters[AppRoutes.communitySourceQuery],
                ),
              ),
            ),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.stats,
            pageBuilder: (_, _) => const NoTransitionPage(child: ProfilePage()),
          ),
        ],
      ),
    ],
  ),
];
