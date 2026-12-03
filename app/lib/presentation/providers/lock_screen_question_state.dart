import 'package:flutter/foundation.dart';

import '../../core/lock_screen/lock_screen_bridge.dart';
import '../../data/models/question/choice_item.dart';
import '../../data/models/question/question_detail.dart';
import '../../data/models/question/submit_result.dart';

/// 잠금화면에 쓸 선택지 세트 (READY 세트 또는 AI 생성 세트)
typedef PreparedLockScreenChoices = ({
  String choiceSetId,
  List<ChoiceItem> items,
});

/// 잠금화면 화면 단계 5개: 불러오는 중, 문제, OX 복습 카드(#1110, 카드 상태는 lockScreenOxCardProvider), 크레딧 소진,
/// 한 문제 더 받기 실패(한 줄 안내 + 잠금 해제·다시 시도)
enum LockScreenPhase { loading, question, oxCard, exhausted, loadFailed }

/// 잠금화면 문제 상태 (미리보기도 같은 모양으로 본문을 그림)
@immutable
class LockScreenQuestionState {
  const LockScreenQuestionState({
    this.phase = LockScreenPhase.loading,
    this.question,
    this.choiceSetId,
    this.choices = const [],
    this.selectedKey,
    this.submitResult,
    this.isSubmitting = false,
    this.isGeneratingChoices = false,
    this.isFairUseLimitReached = false,
    this.submitErrorMessage,
    this.loadFailureMessage,
    this.canRetryLoad = false,
  });

  final LockScreenPhase phase;
  final QuestionDetail? question;
  final String? choiceSetId;
  final List<ChoiceItem> choices;

  /// 고른 보기 (채점 뒤에도 표시 고정)
  final String? selectedKey;
  final SubmitResult? submitResult;
  final bool isSubmitting;

  /// AI 선택지 생성 대기 중 (선택지 자리 로딩)
  final bool isGeneratingChoices;

  /// 프로 공정 사용 상한(429) > "한 문제 더" 숨김
  final bool isFairUseLimitReached;

  /// 제출 실패 한 줄 (한도 외 오류)
  final String? submitErrorMessage;

  /// 한 문제 더 받기 실패 한 줄 (loadFailed 단계)
  final String? loadFailureMessage;

  /// 한 문제 더 다시 시도가 의미 있는지 (낼 문제 없음이면 false)
  final bool canRetryLoad;

  bool get hasSubmitted => submitResult != null;

  /// 실행형 SQL 문제 (서버 executionMode)
  bool get isExecutable => question?.executionMode == 'EXECUTABLE';

  LockScreenQuestionState copyWith({
    String? selectedKey,
    SubmitResult? submitResult,
    bool? isSubmitting,
    bool? isFairUseLimitReached,
    String? submitErrorMessage,
    bool shouldClearSelection = false,
    bool shouldClearSubmitError = false,
  }) => LockScreenQuestionState(
    phase: phase,
    question: question,
    choiceSetId: choiceSetId,
    choices: choices,
    selectedKey: shouldClearSelection ? null : selectedKey ?? this.selectedKey,
    submitResult: submitResult ?? this.submitResult,
    isSubmitting: isSubmitting ?? this.isSubmitting,
    isGeneratingChoices: isGeneratingChoices,
    isFairUseLimitReached: isFairUseLimitReached ?? this.isFairUseLimitReached,
    submitErrorMessage: shouldClearSubmitError
        ? null
        : submitErrorMessage ?? this.submitErrorMessage,
  );
}

/// 설정을 바꾼 뒤 지금 문제를 새 조건으로 다시 받을지
/// 조건 3개: 켜져 있음, 문제 종류·난이도가 바뀜, 아직 안 푼 문제 (제출 중은 푼 것: 크레딧만 쓰고 채점을 못 보게 되지 않게)
bool shouldReplaceLockScreenQuestion({
  required LockScreenQuestionState questionState,
  required LockScreenSettings previousSettings,
  required LockScreenSettings latestSettings,
}) {
  final hasConditionChanged =
      previousSettings.isExecutableExcluded !=
          latestSettings.isExecutableExcluded ||
      previousSettings.maxDifficulty != latestSettings.maxDifficulty;
  final isUnsolvedQuestion =
      questionState.phase == LockScreenPhase.question &&
      !questionState.isSubmitting &&
      !questionState.hasSubmitted;
  return latestSettings.isEnabled && hasConditionChanged && isUnsolvedQuestion;
}
