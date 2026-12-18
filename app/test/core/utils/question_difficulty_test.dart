import 'package:flutter_test/flutter_test.dart';
import 'package:passql_app/core/utils/question_difficulty.dart';

void main() {
  // 경계값 2/3/4 (1~2 쉬움, 3 보통, 4~5 어려움) + 범위 밖은 표시 없음 (#1145)
  test('toDifficultyLabel: 경계 2 쉬움, 3 보통, 4 어려움, 범위 밖·없음은 null', () {
    expect(toDifficultyLabel(2), '쉬움');
    expect(toDifficultyLabel(3), '보통');
    expect(toDifficultyLabel(4), '어려움');
    expect(toDifficultyLabel(0), isNull);
    expect(toDifficultyLabel(6), isNull);
    expect(toDifficultyLabel(null), isNull);
  });

  // 난이도 띠 채운 칸 수: 경계값 2/3/4 > 1/2/3칸 (#1147)
  test('difficultyStepNumber: 경계 2 > 1칸, 3 > 2칸, 4 > 3칸', () {
    expect(toQuestionDifficultyLevel(2)!.difficultyStepNumber, 1);
    expect(toQuestionDifficultyLevel(3)!.difficultyStepNumber, 2);
    expect(toQuestionDifficultyLevel(4)!.difficultyStepNumber, 3);
    expect(QuestionDifficultyLevel.difficultyStepCount, 3);
  });

  // 잠금화면 난이도 상한: 선택지 2/3/5 이름과 기본값 3 (선택지 밖 값은 기본 이름)
  test('toLockScreenMaxDifficultyLabel: 2 쉬움만, 3 보통까지, 5 전체, 기본값 3', () {
    expect(lockScreenMaxDifficultyOptions, [2, 3, 5]);
    expect(toLockScreenMaxDifficultyLabel(2), '쉬움만');
    expect(toLockScreenMaxDifficultyLabel(3), '보통까지');
    expect(toLockScreenMaxDifficultyLabel(5), '전체');
    expect(defaultLockScreenMaxDifficulty, 3);
    expect(toLockScreenMaxDifficultyLabel(4), '보통까지');
  });
}
