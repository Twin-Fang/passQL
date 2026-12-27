import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/error/app_exception.dart';
import '../../core/error/error_code.dart';
import '../../core/logging/app_logger.dart';
import '../../core/mock_exam/mock_exam_pending_answer_store.dart';
import '../../data/models/mock_exam/mock_exam_enums.dart';
import '../../data/models/mock_exam/mock_exam_sheet.dart';
import '../../data/sources/api_providers.dart';
import '../../data/sources/mock_exam_api.dart';
import 'learning_refresh.dart';
import 'mock_exam_countdown.dart';
import 'mock_exam_providers.dart';
import 'mock_exam_save_queue.dart';
import 'mock_exam_session_state.dart';
import 'session_reset.dart';

/// 모의고사 풀이 상태 (응시 UUID 별): 시험지 받기 > 보기 고르기·표시(바로 저장) > 다시 맞추기 > 제출
/// 시간·채점은 서버 판정, 기기는 서버 남은 초 + 단조 시계로 표시만
final mockExamSessionProvider = AsyncNotifierProvider.autoDispose
    .family<MockExamSessionNotifier, MockExamSessionState, String>(
      MockExamSessionNotifier.new,
    );

class MockExamSessionNotifier
    extends AutoDisposeFamilyAsyncNotifier<MockExamSessionState, String> {
  final Stopwatch _sinceSync = Stopwatch();
  int _remainingSecondsAtSync = 0;
  // 저장 못 한 답의 주인 (null: 로그아웃, 기기 보관 없음)
  String? _memberUuid;
  bool _isDisposed = false;

  MockExamApiClient get _mockExamApi => ref.read(mockExamApiProvider);

  String get _attemptUuid => arg;

  MockExamSaveQueue get _saveQueue =>
      ref.read(mockExamSaveQueueProvider(_attemptUuid));

  @override
  Future<MockExamSessionState> build(String attemptUuid) async {
    _isDisposed = false;
    ref.onDispose(() => _isDisposed = true);
    final memberUuid = _memberUuid = ref.watch(currentMemberUuidProvider);
    final sheet = await _mockExamApi.getSheet(attemptUuid);
    _restartCountdown(sheet.remainingSeconds);
    final isFinished = sheet.status != MockExamAttemptStatus.inProgress;
    return MockExamSessionState(
      sheet: sheet,
      currentIndex: 0,
      answerByNumber: await _restorePendingAnswers(
        memberUuid,
        sheet,
        isFinished: isFinished,
      ),
      isFinished: isFinished,
    );
  }

  /// 채점 끝: 남은 기록 삭제 / 풀이 중: 시험지 위에 기기 답을 얹고 바로 다시 보냄
  Future<Map<int, MockExamLocalAnswer>> _restorePendingAnswers(
    String? memberUuid,
    MockExamSheetResponse sheet, {
    required bool isFinished,
  }) async {
    final serverAnswers = answersFromSheet(sheet);
    if (memberUuid == null) return serverAnswers;
    if (isFinished) {
      await _clearPendingAnswers(memberUuid);
      return serverAnswers;
    }
    final pendingAnswers = await MockExamPendingAnswerStore.read(
      memberUuid,
      _attemptUuid,
    );
    // 상태가 채워진 뒤에 전송
    if (pendingAnswers.isNotEmpty) Future(_retryUnsyncedAnswers);
    return overlayPendingAnswers(serverAnswers, pendingAnswers);
  }

  /// 지금 남은 시간 (서버 값 + 단조 경과)
  MockExamCountdown get countdown => MockExamCountdown(
    remainingSecondsAtSync: _remainingSecondsAtSync,
    elapsedSinceSync: () => _sinceSync.elapsed,
  );

  /// 보기 고르기: 같은 보기를 다시 누르면 선택 해제
  void selectChoice(String choiceKey) {
    final current = state.valueOrNull;
    if (current == null || current.isFinished) return;
    final questionNumber = current.currentQuestion.questionNumber;
    final answer = current.answerOf(questionNumber);
    final nextKey = answer.selectedChoiceKey == choiceKey ? null : choiceKey;
    _updateAnswer(
      questionNumber,
      answer.copyWith(selectedChoiceKey: () => nextKey, isSynced: false),
    );
  }

  /// 현재 문항 표시 켜기·끄기
  void toggleFlag() {
    final current = state.valueOrNull;
    if (current == null || current.isFinished) return;
    final questionNumber = current.currentQuestion.questionNumber;
    final answer = current.answerOf(questionNumber);
    _updateAnswer(
      questionNumber,
      answer.copyWith(isFlagged: !answer.isFlagged, isSynced: false),
    );
  }

  void goTo(int index) {
    final current = state.valueOrNull;
    if (current == null) return;
    if (index < 0 || index >= current.questions.length) return;
    state = AsyncData(current.copyWith(currentIndex: index));
  }

  /// 서버와 다시 맞추기 (앱 복귀·주기): 저장 못 한 답 먼저 보냄 > 시험지·남은 시간 다시 받기
  Future<void> resync() async {
    final current = state.valueOrNull;
    if (current == null || current.isFinished || current.isSubmitting) return;
    await _retryUnsyncedAnswers();
    // 시험지 요청 시점의 답 (응답이 늦으면 그 뒤에 바뀐 답과 구분)
    final answersAtRequest = (state.valueOrNull ?? current).answerByNumber;
    try {
      final sheet = await _mockExamApi.getSheet(_attemptUuid);
      final latest = state.valueOrNull ?? current;
      _restartCountdown(sheet.remainingSeconds);
      state = AsyncData(
        latest.copyWith(
          sheet: sheet.questions.isEmpty ? latest.sheet : sheet,
          answerByNumber: sheet.questions.isEmpty
              ? latest.answerByNumber
              : mergeLateSheetAnswers(
                  answersFromSheet(sheet),
                  localAnswers: latest.answerByNumber,
                  answersAtRequest: answersAtRequest,
                ),
          isFinished: sheet.status != MockExamAttemptStatus.inProgress,
        ),
      );
      if (sheet.status != MockExamAttemptStatus.inProgress) {
        await _clearPendingAnswers(_memberUuid);
      }
    } catch (error) {
      // 네트워크 끊김: 기기 타이머로 계속 (다음 주기에 다시 맞춤), 인증 만료는 위로
      if (error.asAppException.code == ErrorCode.unauthorized) rethrow;
    }
  }

  /// 제출 (멱등): 기기 답 전부를 묶어 보냄 > 채점 끝 표시 > 학습 현황 갱신
  Future<void> submit() async {
    final current = state.valueOrNull;
    if (current == null || current.isSubmitting || current.isFinished) return;
    state = AsyncData(current.copyWith(isSubmitting: true));
    try {
      await _saveQueue.done;
      final latest = state.valueOrNull ?? current;
      await _mockExamApi.submit(
        _attemptUuid,
        MockExamSubmitRequest(answers: _toAnswerEntries(latest.answerByNumber)),
      );
      await _clearPendingAnswers(_memberUuid);
      _finish();
    } catch (error) {
      if (_isAttemptClosed(error)) {
        await _clearPendingAnswers(_memberUuid);
        _finish();
        return;
      }
      state = AsyncData(
        (state.valueOrNull ?? current).copyWith(isSubmitting: false),
      );
      rethrow;
    }
  }

  void _finish() {
    final latest = state.valueOrNull;
    if (latest != null) {
      state = AsyncData(latest.copyWith(isSubmitting: false, isFinished: true));
    }
    _sinceSync.stop();
    refreshLearningData(ref.invalidate);
    ref.invalidate(mockExamRoundsProvider);
    ref.invalidate(mockExamHistoryProvider);
    ref.invalidate(expectedPassProvider);
  }

  /// 닫힌 응시의 남은 답 정리: 못 보낸 답이 있으면 반영 안 된 수 확인 > 삭제 (확인 실패면 남겨 다음에 다시)
  Future<void> _clearPendingAnswers(String? memberUuid) async {
    if (memberUuid == null) return;
    final pendingAnswers = await MockExamPendingAnswerStore.read(
      memberUuid,
      _attemptUuid,
    );
    if (pendingAnswers.isEmpty) return;
    try {
      // 제출은 멱등: 닫힌 응시에는 저장본과 다른 답의 수만 돌아옴
      final closedResult = await _mockExamApi.submit(
        _attemptUuid,
        MockExamSubmitRequest(
          answers: _toAnswerEntries(
            overlayPendingAnswers(const {}, pendingAnswers),
          ),
        ),
      );
      if (closedResult.unappliedAnswerCount > 0 && !_isDisposed) {
        ref.read(mockExamUnappliedCountProvider(_attemptUuid).notifier).state =
            closedResult.unappliedAnswerCount;
      }
    } catch (error) {
      AppLogger.warn(
        'mock exam',
        'unapplied check failed: ${error.runtimeType}',
      );
      return;
    }
    await MockExamPendingAnswerStore.clear(memberUuid, _attemptUuid);
  }

  void _updateAnswer(int questionNumber, MockExamLocalAnswer answer) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        answerByNumber: {...current.answerByNumber, questionNumber: answer},
      ),
    );
    // 전송 전에 기기에 남김 (앱 종료·시험 나가기 대비)
    final memberUuid = _memberUuid;
    if (memberUuid != null) {
      unawaited(
        MockExamPendingAnswerStore.put(
          memberUuid,
          _attemptUuid,
          questionNumber,
          answer.pendingValue,
        ),
      );
    }
    _enqueueSave(questionNumber, answer);
  }

  void _enqueueSave(int questionNumber, MockExamLocalAnswer answer) {
    final memberUuid = _memberUuid;
    final api = _mockExamApi;
    _saveQueue.add(() => _saveAnswer(api, memberUuid, questionNumber, answer));
  }

  /// 문항 1개 저장: 성공 > 저장됨·기기 기록 삭제, 시간 끝·이미 제출 > 채점 끝, 그 외 실패 > 저장 안 됨 유지
  /// 화면을 나간 뒤 차례가 오면 누를 때 값을 보내고 상태는 건드리지 않음
  Future<void> _saveAnswer(
    MockExamApiClient api,
    String? memberUuid,
    int questionNumber,
    MockExamLocalAnswer queuedAnswer,
  ) async {
    final current = _isDisposed ? null : state.valueOrNull;
    if (current != null && current.isFinished) return;
    final answer = current?.answerOf(questionNumber) ?? queuedAnswer;
    try {
      final response = await api.saveAnswer(
        _attemptUuid,
        questionNumber,
        MockExamAnswerSaveRequest(
          selectedChoiceKey: answer.selectedChoiceKey,
          isFlagged: answer.isFlagged,
        ),
      );
      if (memberUuid != null) {
        await MockExamPendingAnswerStore.removeIfUnchanged(
          memberUuid,
          _attemptUuid,
          questionNumber,
          answer.pendingValue,
        );
      }
      if (_isDisposed) return;
      _restartCountdown(response.remainingSeconds);
      _markSynced(questionNumber, answer);
    } catch (error) {
      if (!_isAttemptClosed(error)) return;
      await _clearPendingAnswers(memberUuid);
      if (!_isDisposed) _finish();
    }
  }

  /// 저장 중 다시 바뀌었으면 다음 저장이 맡음
  void _markSynced(int questionNumber, MockExamLocalAnswer savedAnswer) {
    final latest = state.valueOrNull;
    if (latest == null) return;
    final latestAnswer = latest.answerOf(questionNumber);
    if (latestAnswer.pendingValue != savedAnswer.pendingValue) return;
    state = AsyncData(
      latest.copyWith(
        answerByNumber: {
          ...latest.answerByNumber,
          questionNumber: latestAnswer.copyWith(isSynced: true),
        },
      ),
    );
  }

  Future<void> _retryUnsyncedAnswers() async {
    if (_isDisposed) return;
    final current = state.valueOrNull;
    if (current == null) return;
    for (final entry in current.answerByNumber.entries) {
      if (!entry.value.isSynced) _enqueueSave(entry.key, entry.value);
    }
    await _saveQueue.done;
  }

  void _restartCountdown(int remainingSeconds) {
    _remainingSecondsAtSync = remainingSeconds;
    _sinceSync
      ..reset()
      ..start();
  }

  static List<MockExamAnswerEntry> _toAnswerEntries(
    Map<int, MockExamLocalAnswer> answerByNumber,
  ) => [
    for (final entry in answerByNumber.entries)
      // 저장 못 한 해제도 보냄 (빼면 서버에 남은 옛 답이 채점됨, #1340)
      if (entry.value.isAnswered ||
          entry.value.isFlagged ||
          !entry.value.isSynced)
        MockExamAnswerEntry(
          questionNumber: entry.key,
          selectedChoiceKey: entry.value.selectedChoiceKey,
          isFlagged: entry.value.isFlagged,
        ),
  ];

  /// 서버가 이미 채점한 응시 (시간 끝 자동 제출·다른 기기 제출)
  static bool _isAttemptClosed(Object error) {
    final code = error.asAppException.code;
    return code == ErrorCode.mockExamTimeOver ||
        code == ErrorCode.mockExamAlreadySubmitted;
  }
}
