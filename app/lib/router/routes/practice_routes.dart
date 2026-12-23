import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/progress/wrong_note_filter.dart';
import '../../presentation/providers/lock_screen_graded_snapshot.dart';
import '../../presentation/flows/bookmark_flow.dart';
import '../../presentation/flows/hardest_flow.dart';
import '../../presentation/flows/question_flow.dart';
import '../../presentation/flows/random_practice_flow.dart';
import '../../presentation/flows/wrong_note_retry_flow.dart';
import '../../presentation/pages/bookmarks/bookmarks_page.dart';
import '../../presentation/pages/questions/chapter_page.dart';
import '../../presentation/pages/questions/chapter_result_page.dart';
import '../../presentation/pages/questions/hardest_questions_page.dart';
import '../../presentation/pages/ox_quiz/ox_quiz_page.dart';
import '../../presentation/pages/questions/random_practice_summary_page.dart';
import '../../presentation/pages/questions/question_detail_page.dart';
import '../../presentation/pages/questions/wrong_notes_page.dart';
import '../app_routes.dart';
import '../path_parameter_screen_key.dart';
import '../push_link_routes.dart';
import '../questions_tab_view.dart';
import '../result_route_arguments.dart';

/// 문제 풀이 라우트: 오답 노트, 오답률 TOP, OX, 즐겨찾기, 챕터·랜덤 풀이, 문제 상세·결과
/// 정적 경로(/questions/chapter)를 /questions/:questionUuid 보다 먼저 둠 (먼저 맞는 경로 우선)
List<RouteBase> buildPracticeRoutes(
  GlobalKey<NavigatorState> rootNavigatorKey,
) => [
  // 옛 출제 경향 경로 > 문제 탭 '최신 경향' 보기 (#574)
  GoRoute(
    path: AppRoutes.examTrend,
    redirect: (_, _) => QuestionsTabView.latestTrend.location,
  ),

  // 풀스크린: 오답 노트 (문제 탭 오답 노트 바로가기에서 진입)
  GoRoute(
    path: AppRoutes.wrongNotes,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const WrongNotesPage(),
  ),
  // 오답률 TOP 목록·한 번에 풀기 (#1080)
  GoRoute(
    path: AppRoutes.hardestQuestions,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const HardestQuestionsPage(),
  ),
  GoRoute(
    path: AppRoutes.hardestPractice,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const ChapterPage(flow: HardestFlow()),
  ),
  // OX 퀴즈 (#1083)
  GoRoute(
    path: AppRoutes.oxQuiz,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const OxQuizPage(),
  ),
  // 즐겨찾기 목록·풀기 (#1082)
  GoRoute(
    path: AppRoutes.bookmarks,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const BookmarksPage(),
  ),
  GoRoute(
    path: AppRoutes.bookmarkPractice,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const ChapterPage(flow: BookmarkFlow()),
  ),
  // 오답 다시 풀기 풀이 (#1081): 끝나면 오답 노트로 복귀
  GoRoute(
    path: AppRoutes.wrongNoteRetrySet,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => ChapterPage(
      flow: WrongNoteRetryFlow(
        subject: subjectFromQueryValue(
          state.uri.queryParameters[AppRoutes.subjectQuery],
        ),
      ),
    ),
  ),
  // 풀스크린: 챕터 플로우 (/questions/chapter?topic=CODE&topicName=NAME)
  // 반드시 /questions/:questionUuid 보다 먼저 정의 (정적 경로 우선)
  GoRoute(
    path: AppRoutes.questionChapter,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) {
      final params = state.uri.queryParameters;
      return ChapterPage(
        flow: TopicFlow(
          topicCode: params[AppRoutes.topicCodeQuery] ?? '',
          topicName: params[AppRoutes.topicNameQuery] ?? '문제 풀기',
          isLatestTrendOnly:
              params[AppRoutes.latestTrendQuery] ==
              AppRoutes.latestTrendQueryValue,
        ),
      );
    },
  ),

  // 풀스크린: 랜덤 풀기 풀이 (#576)
  GoRoute(
    path: AppRoutes.randomPractice,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const ChapterPage(flow: RandomPracticeFlow()),
  ),
  // 풀스크린: 문제 상세 + 결과
  GoRoute(
    path: AppRoutes.questionDetailPattern,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) {
      final questionUuid =
          state.pathParameters[AppRoutes.questionUuidParameter]!;
      return QuestionDetailPage(
        key: pathParameterScreenKey(state),
        questionUuid: questionUuid,
        gradedSnapshot: switch (state.extra) {
          final LockScreenGradedSnapshot snapshot => snapshot,
          _ => null,
        },
        isPushEntry: state.extra is PushEntryMarker,
        isWrongNoteRetry:
            state.uri.queryParameters[AppRoutes.questionEntryQuery] ==
            AppRoutes.wrongNoteEntryQueryValue,
      );
    },
  ),

  // 풀스크린: 챕터 결과 (챕터 화면을 대신해 열림)
  GoRoute(
    path: AppRoutes.chapterResult,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => ChapterResultPage(
      summary: ResultRouteArguments.chapterSummaryOf(state.extra),
    ),
  ),
  // 풀스크린: 랜덤 풀기 요약 (랜덤 풀이 화면을 대신해 열림, #963)
  GoRoute(
    path: AppRoutes.randomPracticeSummary,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => RandomPracticeSummaryPage(
      summary: ResultRouteArguments.chapterSummaryOf(state.extra),
    ),
  ),
];
