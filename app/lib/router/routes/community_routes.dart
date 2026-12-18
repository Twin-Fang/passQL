import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/pages/community/blocked_members_page.dart';
import '../../presentation/pages/community/community_question_page.dart';
import '../app_routes.dart';
import '../path_parameter_screen_key.dart';

/// 토론 라우트 2개: 문제별 의견 (#525), 차단한 사용자 관리
List<RouteBase> buildCommunityRoutes(
  GlobalKey<NavigatorState> rootNavigatorKey,
) => [
  // 풀스크린: 문제별 의견 (#525), 차단한 사용자 관리
  GoRoute(
    path: AppRoutes.communityQuestionPattern,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => CommunityQuestionPage(
      key: pathParameterScreenKey(state),
      questionUuid: state.pathParameters[AppRoutes.questionUuidParameter]!,
    ),
  ),
  GoRoute(
    path: AppRoutes.blockedMembers,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const BlockedMembersPage(),
  ),
];
