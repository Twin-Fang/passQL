import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/flows/daily_set_flow.dart';
import '../../presentation/flows/daily_set_retry_flow.dart';
import '../../presentation/pages/daily_set/daily_set_result_page.dart';
import '../../presentation/pages/daily_set/leaderboard_page.dart';
import '../../presentation/pages/onboarding/onboarding_celebration_page.dart';
import '../../presentation/pages/questions/chapter_page.dart';
import '../app_routes.dart';
import '../result_route_arguments.dart';

/// 오늘의 세트 라우트: 풀이, 온보딩 첫 문제 축하, 결과, 틀린 문제 다시 풀기, 리더보드
List<RouteBase> buildDailySetRoutes(
  GlobalKey<NavigatorState> rootNavigatorKey,
) => [
  // 풀스크린: 오늘의 세트 풀이 / 결과 / 리더보드
  GoRoute(
    path: AppRoutes.dailySet,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => ChapterPage(
      flow: DailySetFlow(
        isOnboarding:
            state.uri.queryParameters[AppRoutes.dailySetOnboardingQuery] ==
            'true',
      ),
    ),
  ),
  // 온보딩 첫 문제 축하: 풀이 화면 위에 띄우고 닫히면 풀이를 이어 간다
  GoRoute(
    path: AppRoutes.onboardingCelebration,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) {
      // 인자가 없으면(복원 등) 1문제 세트로 보고 진행 바 1/1
      final arguments = state.extra is OnboardingCelebrationArguments
          ? state.extra! as OnboardingCelebrationArguments
          : (isLastQuestion: false, setQuestionCount: 1);
      return OnboardingCelebrationPage(
        isLastQuestion: arguments.isLastQuestion,
        setQuestionCount: arguments.setQuestionCount,
      );
    },
  ),
  GoRoute(
    path: AppRoutes.dailySetResult,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => DailySetResultPage(
      outcome: ResultRouteArguments.dailySetOutcomeOf(state.extra),
    ),
  ),
  // 세트 결과에서 틀린 문제 차례로 다시 풀기 (#1035)
  GoRoute(
    path: AppRoutes.dailySetRetry,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => ChapterPage(
      flow: DailySetRetryFlow(
        questionUuids:
            (state.uri.queryParameters[AppRoutes.dailySetRetryQuestionsQuery] ??
                    '')
                .split(AppRoutes.dailySetRetryQuestionDelimiter)
                .where((questionUuid) => questionUuid.isNotEmpty)
                .toList(),
      ),
    ),
  ),
  GoRoute(
    path: AppRoutes.leaderboard,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const LeaderboardPage(),
  ),
];
