import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/flows/concept_related_flow.dart';
import '../../presentation/pages/concepts/concept_page.dart';
import '../../presentation/pages/concepts/concept_topic_page.dart';
import '../../presentation/pages/questions/chapter_page.dart';
import '../app_routes.dart';
import '../path_parameter_screen_key.dart';

/// 개념 학습 라우트 3개: 단원 상세, 개념 읽기·풀기, 관련 문제 풀기 (#577)
List<RouteBase> buildConceptRoutes(
  GlobalKey<NavigatorState> rootNavigatorKey,
) => [
  // 개념 학습 (#577): 단원 상세, 개념 읽기·풀기
  GoRoute(
    path: AppRoutes.conceptTopicPattern,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => ConceptTopicPage(
      key: pathParameterScreenKey(state),
      topicUuid: state.pathParameters[AppRoutes.topicUuidParameter]!,
    ),
  ),
  GoRoute(
    path: AppRoutes.conceptStudyPattern,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => ConceptPage(
      key: pathParameterScreenKey(state),
      conceptUuid: state.pathParameters[AppRoutes.conceptUuidParameter]!,
    ),
  ),
  GoRoute(
    path: AppRoutes.conceptRelatedPattern,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => ChapterPage(
      key: pathParameterScreenKey(state),
      flow: ConceptRelatedFlow(
        conceptUuid: state.pathParameters[AppRoutes.conceptUuidParameter]!,
        conceptTitle:
            state.uri.queryParameters[AppRoutes.conceptTitleQuery] ?? '개념',
      ),
    ),
  ),
];
