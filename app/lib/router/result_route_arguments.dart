import '../data/models/daily_set/daily_set_models.dart';
import '../presentation/providers/chapter_providers.dart';

/// 오늘의 세트 결과 화면 이동 인자 (풀이를 막 끝낸 진입에만)
class DailySetOutcome {
  const DailySetOutcome({
    required this.results,
    required this.correctCount,
    this.completed,
    this.saveError,
  });

  /// 문제별 정오답.
  final List<ChapterResult> results;

  /// 이번에 맞힌 개수.
  final int correctCount;

  /// 서버가 돌려준 순위 정보. 점수 등록에 실패했으면 null.
  final DailySetCompleteResponse? completed;

  /// 점수 등록에 실패한 사유. 풀이 결과는 보여주되 순위 반영이 안 됐음을 알린다.
  final String? saveError;
}

/// 모의고사 결과 이동 인자: 풀이 화면에서 막 제출한 진입 표식 (회차 목록·점수 추이 진입은 없음)
class MockExamSubmittedArguments {
  const MockExamSubmittedArguments();
}

/// 결과 화면 이동 인자(GoRouterState.extra) 해석 공통 지점: 타입이 다르면 null (결과 없음·서버 기록 화면)
abstract final class ResultRouteArguments {
  /// 오늘의 세트 결과: 없으면 홈 '이미 완료' 진입
  static DailySetOutcome? dailySetOutcomeOf(Object? extra) =>
      extra is DailySetOutcome ? extra : null;

  /// 챕터 결과 요약 (랜덤 풀기 요약도 같은 인자)
  static ChapterSummary? chapterSummaryOf(Object? extra) =>
      extra is ChapterSummary ? extra : null;

  /// 모의고사 결과: 막 제출한 진입인지 (스토어 평가 요청 대상)
  static bool isMockExamJustSubmitted(Object? extra) =>
      extra is MockExamSubmittedArguments;
}
