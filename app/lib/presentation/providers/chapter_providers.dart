import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/error/app_exception.dart';
import '../../core/monitoring/crash_reporter.dart';
import '../../data/models/question/submit_result.dart';

// ─── 데이터 모델 ────────────────────────────────────────────────

/// 챕터 내 문제 하나의 제출 결과.
class ChapterResult {
  final String questionUuid;
  final bool isCorrect;
  final int durationMs;

  /// 이어 풀기로 채운 앞 문제인지 (이번에 풀지 않아 소요 시간 없음, #566)
  final bool isResumed;

  const ChapterResult({
    required this.questionUuid,
    required this.isCorrect,
    required this.durationMs,
    this.isResumed = false,
  });
}

/// 챕터 완료 후 ChapterResultPage에 넘기는 요약.
class ChapterSummary {
  final String topicName;
  final List<ChapterResult> results;
  final int totalDurationMs;

  /// 마지막 문제까지 풀었는지 (중간에 나가 만든 요약이면 false > 완료 보상 광고 없음)
  final bool isFinished;

  /// 결과 화면에 오답 노트 버튼을 둘지 (오답 노트에서 시작한 풀이는 닫기가 곧 오답 노트)
  final bool shouldOfferWrongNotes;

  const ChapterSummary({
    required this.topicName,
    required this.results,
    required this.totalDurationMs,
    this.isFinished = true,
    this.shouldOfferWrongNotes = true,
  });

  /// 이번에 직접 푼 문제 수 (평균 시간 기준, 이어 풀기로 채운 문제 제외)
  int get timedResultCount =>
      results.where((result) => !result.isResumed).length;

  /// 같은 결과로 표시 옵션만 바꾼 요약
  ChapterSummary copyWith({bool? isFinished, bool? shouldOfferWrongNotes}) =>
      ChapterSummary(
        topicName: topicName,
        results: results,
        totalDurationMs: totalDurationMs,
        isFinished: isFinished ?? this.isFinished,
        shouldOfferWrongNotes:
            shouldOfferWrongNotes ?? this.shouldOfferWrongNotes,
      );
}

/// 풀이 시작 정보: 풀 문제 목록 + 앞에서부터 이미 푼 문제의 정답 여부 (이어 풀기, #566)
class ChapterStart {
  final List<String> questionUuids;
  final List<bool> resumedCorrectness;

  const ChapterStart({
    required this.questionUuids,
    this.resumedCorrectness = const [],
  });
}

// ─── 상태 ────────────────────────────────────────────────────────

class ChapterState {
  /// API에서 로드된 UUID 목록.
  final List<String> questionUuids;

  /// 현재 문제 인덱스 (0-based).
  final int currentIndex;

  /// 제출 완료된 결과 누적 목록.
  final List<ChapterResult> results;

  /// 초기 목록 로드 중 여부.
  final bool isLoadingList;

  /// 목록 로드 에러 메시지 (null = 정상).
  final String? listError;

  /// 현재 문제 제출 결과 (피드백 표시용, 제출 전 null).
  final SubmitResult? lastSubmitResult;

  /// 현재 문제 제출 완료 여부.
  final bool isAnswered;

  /// AI 해설 버튼에 사용할 선택 키 (제출 시 저장).
  final String? lastSelectedKey;

  const ChapterState({
    this.questionUuids = const [],
    this.currentIndex = 0,
    this.results = const [],
    this.isLoadingList = true,
    this.listError,
    this.lastSubmitResult,
    this.isAnswered = false,
    this.lastSelectedKey,
  });

  /// 마지막 문제 여부.
  bool get isLastQuestion =>
      questionUuids.isNotEmpty && currentIndex == questionUuids.length - 1;

  ChapterState copyWith({
    List<String>? questionUuids,
    int? currentIndex,
    List<ChapterResult>? results,
    bool? isLoadingList,
    String? listError,
    bool shouldClearError = false,
    SubmitResult? lastSubmitResult,
    bool shouldClearSubmitResult = false,
    bool? isAnswered,
    String? lastSelectedKey,
    bool shouldClearSelectedKey = false,
  }) {
    return ChapterState(
      questionUuids: questionUuids ?? this.questionUuids,
      currentIndex: currentIndex ?? this.currentIndex,
      results: results ?? this.results,
      isLoadingList: isLoadingList ?? this.isLoadingList,
      listError: shouldClearError ? null : (listError ?? this.listError),
      lastSubmitResult: shouldClearSubmitResult
          ? null
          : (lastSubmitResult ?? this.lastSubmitResult),
      isAnswered: isAnswered ?? this.isAnswered,
      lastSelectedKey: shouldClearSelectedKey
          ? null
          : (lastSelectedKey ?? this.lastSelectedKey),
    );
  }
}

// ─── Notifier ────────────────────────────────────────────────────

/// 문제 묶음 풀이 진행: 목록 불러오기 > 제출 기록(소요 시간 포함) > 다음 문제 > 완료 요약
class ChapterNotifier extends AutoDisposeFamilyNotifier<ChapterState, String> {
  /// 현재 문제를 풀 수 있게 된 시각 (보기 준비 완료 기준, 상세 로딩·보기 생성 대기 제외 #1221)
  /// 화면에 그리지 않아 상태 밖에 둠. 준비 전이면 null
  DateTime? _questionReadyAt;

  /// [_questionReadyAt] 을 잰 문제 (같은 문제 보기 교체 때 다시 재지 않음)
  String? _readyQuestionUuid;

  @override
  ChapterState build(String flowId) => const ChapterState();

  /// 현재 문제 보기 준비 완료 표시: 문제마다 첫 준비 시각만 기록 (여러 번 불러도 같음)
  void markQuestionReady(String questionUuid) {
    if (_readyQuestionUuid == questionUuid) return;
    _readyQuestionUuid = questionUuid;
    _questionReadyAt = DateTime.now();
  }

  /// 풀 문제 목록과 이어 풀 위치를 불러온다. 어디서 가져오는지는 흐름(`QuestionFlow`)이 정한다.
  ///
  /// 이미 푼 문제는 결과로 채우고 그다음 문제부터 시작한다(소요 시간은 0, #566).
  /// 실패하면 사용자에게 보여줄 문구를 상태에 담는다(예: 오늘의 세트 이미 완료).
  Future<void> load(Future<ChapterStart> Function() loader) async {
    state = state.copyWith(isLoadingList: true, shouldClearError: true);
    try {
      final start = await loader();
      state = state.copyWith(
        questionUuids: start.questionUuids,
        results: [
          for (var index = 0; index < start.resumedCorrectness.length; index++)
            ChapterResult(
              questionUuid: start.questionUuids[index],
              isCorrect: start.resumedCorrectness[index],
              durationMs: 0,
              isResumed: true,
            ),
        ],
        currentIndex: start.resumedCorrectness.length,
        isLoadingList: false,
      );
    } catch (exception, stackTrace) {
      reportIfUnexpectedFailure(
        exception,
        stackTrace,
        reason: 'chapterLoad:$arg',
      );
      state = state.copyWith(
        isLoadingList: false,
        listError: exception.asAppException.message,
      );
    }
  }

  /// 현재 문제 제출 기록: 소요 시간 계산 > results 추가 > 피드백 상태
  void recordSubmission(SubmitResult result, String selectedKey) {
    // 준비 시각 없음(준비 표시 전 제출)이면 0
    final readyAt = _questionReadyAt;
    final durationMs = readyAt == null
        ? 0
        : DateTime.now().difference(readyAt).inMilliseconds;
    final currentQuestionUuid = state.questionUuids[state.currentIndex];
    state = state.copyWith(
      results: [
        ...state.results,
        ChapterResult(
          questionUuid: currentQuestionUuid,
          isCorrect: result.isCorrect,
          durationMs: durationMs,
        ),
      ],
      lastSubmitResult: result,
      isAnswered: true,
      lastSelectedKey: selectedKey,
    );
  }

  /// 다음 문제로 이동 — currentIndex 증가, 피드백 초기화 (소요 시간은 다음 문제 보기 준비부터)
  void nextQuestion() {
    _questionReadyAt = null;
    _readyQuestionUuid = null;
    state = state.copyWith(
      currentIndex: state.currentIndex + 1,
      shouldClearSubmitResult: true,
      isAnswered: false,
      shouldClearSelectedKey: true,
    );
  }

  /// 이어 풀 문제를 목록 끝에 덧붙임 (연속 흐름, #963). 마지막 문제 여부는 길이로 다시 계산됨
  void appendQuestionUuids(List<String> questionUuids) {
    if (questionUuids.isEmpty) return;
    state = state.copyWith(
      questionUuids: [...state.questionUuids, ...questionUuids],
    );
  }

  /// 완료 요약: 지금까지의 결과 + 총 소요 시간
  ChapterSummary buildSummary(String topicName) => ChapterSummary(
    topicName: topicName,
    results: state.results,
    totalDurationMs: state.results.fold(
      0,
      (sum, result) => sum + result.durationMs,
    ),
  );
}

/// 풀이 흐름별 ChapterNotifier provider. 키는 `QuestionFlow.id`. autoDispose로 이탈 시 해제.
final chapterProvider = NotifierProvider.autoDispose
    .family<ChapterNotifier, ChapterState, String>(ChapterNotifier.new);
