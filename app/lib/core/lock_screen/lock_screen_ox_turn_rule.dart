/// 잠금화면 차례 판정 (#1110, #1308): 문제 1번 > OX 1번 번갈아, OX 4번에 1번만 복습 (설정 없음, 고정)
/// 차례 원본은 잠금 엔진이 기기에 저장한 표시 횟수 (엔진 재시작에도 이어짐)
abstract final class LockScreenOxTurnRule {
  // OX 카드 1장 앞에 띄우는 문제 수
  static const int questionCountPerOxCard = 1;

  // OX 카드 몇 번에 1번 복습을 섞는지
  static const int oxCardCountPerReview = 4;

  static const int _showCountPerCycle = questionCountPerOxCard + 1;

  /// 이번 표시가 OX 차례인지 (지난 표시 횟수 0부터: 0 문제, 1 OX, 2 문제, 3 OX)
  static bool isOxCardTurn(int previousShownCount) =>
      previousShownCount >= 0 &&
      previousShownCount % _showCountPerCycle == questionCountPerOxCard;

  /// OX 차례 가운데 복습 차례인지 (4번째, 8번째 OX 카드): 새 카드가 중심, 복습은 연속되지 않음
  static bool isReviewTurn(int previousShownCount) =>
      isOxCardTurn(previousShownCount) &&
      (previousShownCount ~/ _showCountPerCycle) % oxCardCountPerReview ==
          oxCardCountPerReview - 1;
}
