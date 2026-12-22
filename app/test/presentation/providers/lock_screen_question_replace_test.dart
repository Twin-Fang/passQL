import 'package:flutter_test/flutter_test.dart';
import 'package:passql_app/core/lock_screen/lock_screen_bridge.dart';
import 'package:passql_app/data/models/question/submit_result.dart';
import 'package:passql_app/presentation/providers/lock_screen_question_state.dart';

/// 설정 변경 뒤 문제 교체 판정 (#1269): 안 푼 문제만 교체
void main() {
  const previousSettings = LockScreenSettings(
    isEnabled: true,
    intervalMinutes: 30,
    isExecutableExcluded: false,
    maxDifficulty: 3,
  );
  const easierSettings = LockScreenSettings(
    isEnabled: true,
    intervalMinutes: 30,
    isExecutableExcluded: false,
    maxDifficulty: 2,
  );

  bool shouldReplace(LockScreenQuestionState questionState) =>
      shouldReplaceLockScreenQuestion(
        questionState: questionState,
        previousSettings: previousSettings,
        latestSettings: easierSettings,
      );

  test('미제출 문제만 교체: 제출 중·제출 뒤·OX·소진은 유지', () {
    const question = LockScreenQuestionState(phase: LockScreenPhase.question);
    expect(shouldReplace(question), isTrue);
    expect(shouldReplace(question.copyWith(isSubmitting: true)), isFalse);
    expect(
      shouldReplace(
        question.copyWith(
          submitResult: const SubmitResult(isCorrect: true, correctKey: 'A'),
        ),
      ),
      isFalse,
    );
    for (final phase in [LockScreenPhase.oxCard, LockScreenPhase.exhausted]) {
      expect(shouldReplace(LockScreenQuestionState(phase: phase)), isFalse);
    }
  });

  test('종류·난이도가 그대로면(간격만 바꿈) 유지', () {
    expect(
      shouldReplaceLockScreenQuestion(
        questionState: const LockScreenQuestionState(
          phase: LockScreenPhase.question,
        ),
        previousSettings: previousSettings,
        latestSettings: const LockScreenSettings(
          isEnabled: true,
          intervalMinutes: 60,
          isExecutableExcluded: false,
          maxDifficulty: 3,
        ),
      ),
      isFalse,
    );
  });
}
