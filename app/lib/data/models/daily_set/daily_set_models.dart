import 'package:freezed_annotation/freezed_annotation.dart';

import '../home/question_summary.dart';

part 'daily_set_models.freezed.dart';
part 'daily_set_models.g.dart';

/// GET /daily-set/today 응답.
///
/// 전 회원이 같은 문제 묶음을 푼다. [alreadyCompleted] 가 true 면 오늘은 이미 끝낸 것이다.
@freezed
abstract class DailySetTodayResponse with _$DailySetTodayResponse {
  const factory DailySetTodayResponse({
    @Default([]) List<QuestionSummary> questions,
    @Default(false) bool alreadyCompleted,
    // 이미 완료했을 때의 정답 수. 아직이면 null.
    int? correctCount,
    // 이미 완료했을 때 문제별 정답 여부(questions 순서). 기록을 못 찾은 문제는 null.
    List<bool?>? results,
    // 풀다 만 세트의 문제별 오늘 첫 제출 정답 여부(questions 순서, 미제출 null). 이어 풀기용 (#566)
    List<bool?>? answeredResults,
    // 이 세트의 날짜(yyyy-MM-dd): 완료 등록 때 그대로 보냄 (#1347, 구버전 서버는 null)
    String? challengeDate,
  }) = _DailySetTodayResponse;

  factory DailySetTodayResponse.fromJson(Map<String, dynamic> json) =>
      _$DailySetTodayResponseFromJson(json);
}

/// POST /daily-set/complete 요청.
class DailySetCompleteRequest {
  const DailySetCompleteRequest({
    required this.correctCount,
    required this.sessionUuid,
    this.challengeDate,
  });

  /// 푼 세트의 날짜 (자정을 넘겨 끝내도 시작한 날로 등록, #1347)
  final String? challengeDate;

  final int correctCount;

  /// 이번 풀이 세션. 제출한 답안들을 같은 세션으로 묶는 값이다.
  final String sessionUuid;

  Map<String, dynamic> toJson() => {
    'correctCount': correctCount,
    'sessionUuid': sessionUuid,
    'challengeDate': ?challengeDate,
  };
}

/// POST /daily-set/complete 응답.
@freezed
abstract class DailySetCompleteResponse with _$DailySetCompleteResponse {
  const factory DailySetCompleteResponse({
    required int correctCount,
    required int rank,
    required int totalParticipants,
  }) = _DailySetCompleteResponse;

  factory DailySetCompleteResponse.fromJson(Map<String, dynamic> json) =>
      _$DailySetCompleteResponseFromJson(json);
}

/// 리더보드 한 줄.
@freezed
abstract class LeaderboardEntry with _$LeaderboardEntry {
  const factory LeaderboardEntry({
    required int rank,
    required String nickname,
    required int correctCount,
  }) = _LeaderboardEntry;

  factory LeaderboardEntry.fromJson(Map<String, dynamic> json) =>
      _$LeaderboardEntryFromJson(json);
}

/// GET /daily-set/leaderboard 응답.
@freezed
abstract class LeaderboardResponse with _$LeaderboardResponse {
  const factory LeaderboardResponse({
    // 서버는 날짜(yyyy-MM-dd)를 내려준다. 화면은 문자열 그대로 보여준다.
    String? date,
    @Default([]) List<LeaderboardEntry> entries,
    // 내가 오늘 완료하지 않았으면 null.
    LeaderboardEntry? myEntry,
    // 순위 대상 전체 인원 (entries 는 상위 100명까지, 구버전 서버는 0)
    @Default(0) int totalParticipants,
  }) = _LeaderboardResponse;

  factory LeaderboardResponse.fromJson(Map<String, dynamic> json) =>
      _$LeaderboardResponseFromJson(json);
}
