import 'package:flutter_test/flutter_test.dart';
import 'package:passql_app/core/lock_screen/lock_screen_ox_turn_rule.dart';

/// 잠금화면 차례 (#1308): 문제 1번 > OX 1번 번갈아, OX 4번에 1번만 복습
void main() {
  test('홀수 번째 표시가 OX 이고 음수는 문제', () {
    final oxTurns = [
      for (var shownCount = 0; shownCount < 10; shownCount++)
        if (LockScreenOxTurnRule.isOxCardTurn(shownCount)) shownCount,
    ];
    expect(oxTurns, [1, 3, 5, 7, 9]);
    expect(LockScreenOxTurnRule.isOxCardTurn(-1), isFalse);
  });

  test('복습은 OX 4번에 1번이라 연속되지 않음', () {
    final reviewTurns = [
      for (var shownCount = 0; shownCount < 32; shownCount++)
        if (LockScreenOxTurnRule.isReviewTurn(shownCount)) shownCount,
    ];
    expect(reviewTurns, [7, 15, 23, 31]);
  });
}
