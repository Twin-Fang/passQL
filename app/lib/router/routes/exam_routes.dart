import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/flows/mock_exam_study_flow.dart';
import '../../presentation/pages/exam_guide/exam_guide_page.dart';
import '../../presentation/pages/exam_answer/exam_answer_page.dart';
import '../../presentation/pages/exam_schedule/exam_schedule_page.dart';
import '../../presentation/pages/mock_exam/mock_exam_guide_page.dart';
import '../../presentation/pages/mock_exam/mock_exam_result_page.dart';
import '../../presentation/pages/mock_exam/mock_exam_review_page.dart';
import '../../presentation/pages/mock_exam/mock_exam_round_list_page.dart';
import '../../presentation/pages/study_guide/study_guide_page.dart';
import '../../presentation/pages/mock_exam/mock_exam_solving_page.dart';
import '../../presentation/pages/questions/chapter_page.dart';
import '../app_routes.dart';
import '../path_parameter_screen_key.dart';
import '../result_route_arguments.dart';

/// 시험 준비 라우트: SQLD 시험 일정·알아보기, 가답안 가채점, 모의고사, 학습 가이드
List<RouteBase> buildExamRoutes(GlobalKey<NavigatorState> rootNavigatorKey) => [
  // 풀스크린: SQLD 시험 일정 (#991, 홈 D-day 배지·푸시에서 진입)
  GoRoute(
    path: AppRoutes.examSchedule,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const ExamSchedulePage(),
  ),

  // 풀스크린: SQLD 알아보기 (#1076, #1077, 시험 일정 화면·홈 첫 방문 안내에서 진입)
  GoRoute(
    path: AppRoutes.examGuide,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const ExamGuidePage(),
  ),

  // 풀스크린: 회차별 가답안·OMR 가채점 (#1075, 홈 가답안 구간에서 진입). 회차 번호가 숫자가 아니면 0 > 없는 회차 안내
  GoRoute(
    path: AppRoutes.examAnswerPattern,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => ExamAnswerPage(
      key: pathParameterScreenKey(state),
      certType: state.pathParameters[AppRoutes.examAnswerCertTypeParameter]!
          .toUpperCase(),
      roundNumber:
          int.tryParse(
            state.pathParameters[AppRoutes.examAnswerRoundParameter]!,
          ) ??
          0,
    ),
  ),

  // SQLD 모의고사 (#866): 목록 > 안내 > 풀이 > 결과 > 문항 해설
  GoRoute(
    path: AppRoutes.mockExams,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => MockExamRoundListPage(
      isPastExamTabInitiallySelected:
          state.uri.queryParameters[AppRoutes.mockExamTabQuery] ==
          AppRoutes.mockExamPastTabQueryValue,
    ),
  ),
  // 풀스크린: 학습 가이드 (#1078)
  GoRoute(
    path: AppRoutes.studyGuide,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, _) => const StudyGuidePage(),
  ),
  GoRoute(
    path: AppRoutes.mockExamGuidePattern,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => MockExamGuidePage(
      key: pathParameterScreenKey(state),
      roundUuid: state.pathParameters[AppRoutes.mockExamRoundUuidParameter]!,
    ),
  ),
  // 모의고사 학습 모드 (#1084): extra 회차 제목 (없으면 기본 이름)
  GoRoute(
    path: AppRoutes.mockExamStudyPattern,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => ChapterPage(
      key: pathParameterScreenKey(state),
      flow: MockExamStudyFlow(
        roundUuid: state.pathParameters[AppRoutes.mockExamRoundUuidParameter]!,
        roundTitle: state.extra is String ? state.extra! as String : '모의고사',
      ),
    ),
  ),
  GoRoute(
    path: AppRoutes.mockExamAttemptPattern,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => MockExamSolvingPage(
      key: pathParameterScreenKey(state),
      attemptUuid:
          state.pathParameters[AppRoutes.mockExamAttemptUuidParameter]!,
    ),
  ),
  GoRoute(
    path: AppRoutes.mockExamResultPattern,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => MockExamResultPage(
      key: pathParameterScreenKey(state),
      attemptUuid:
          state.pathParameters[AppRoutes.mockExamAttemptUuidParameter]!,
      isJustSubmitted: ResultRouteArguments.isMockExamJustSubmitted(
        state.extra,
      ),
    ),
  ),
  GoRoute(
    path: AppRoutes.mockExamReviewPattern,
    parentNavigatorKey: rootNavigatorKey,
    builder: (_, state) => MockExamReviewPage(
      key: pathParameterScreenKey(state),
      attemptUuid:
          state.pathParameters[AppRoutes.mockExamAttemptUuidParameter]!,
      initialQuestionNumber:
          int.tryParse(
            state.uri.queryParameters[AppRoutes.mockExamQuestionNumberQuery] ??
                '',
          ) ??
          1,
      isInitiallyWrongOnly:
          state.uri.queryParameters[AppRoutes.mockExamWrongOnlyQuery] == 'true',
    ),
  ),
];
