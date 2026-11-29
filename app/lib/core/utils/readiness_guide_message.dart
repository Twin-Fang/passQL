// 준비도가 충분하다고 보는 점수 (0~1)
const double readinessSolidScore = 0.7;

/// 준비도 지표 3개 (같은 값이면 이 순서로 가장 낮은 지표를 고름)
enum ReadinessMetric { accuracy, coverage, recency }

/// 홈 준비도 링 아래 한 줄: 문구 + 올릴 지표 (null = 기준 이상, 누를 곳 없음)
typedef ReadinessGuide = ({String message, ReadinessMetric? lowestMetric});

/// 홈 준비도 안내 판정 (#995): 점수 기준 이상 > 유지 / 그 외 > 가장 낮은 지표 올리기
/// 시험 임박 문구는 상단 D-day 배지·인사말이 맡아 여기서는 반복하지 않음
/// 문구는 누르면 바로 할 행동 (화면이 지표별 풀이로 이동)
ReadinessGuide decideReadinessGuide({
  required double score,
  required double accuracy,
  required double coverage,
  required double recency,
}) {
  if (score >= readinessSolidScore) {
    return (message: '준비가 탄탄해요. 지금 페이스를 지켜요', lowestMetric: null);
  }
  final lowestValue = [
    accuracy,
    coverage,
    recency,
  ].reduce((lowest, value) => value < lowest ? value : lowest);
  if (accuracy == lowestValue) {
    return (message: '토픽별로 풀고 정확도 올리기', lowestMetric: ReadinessMetric.accuracy);
  }
  if (coverage == lowestValue) {
    return (
      message: '안 푼 토픽 풀고 범위 채우기',
      lowestMetric: ReadinessMetric.coverage,
    );
  }
  return (message: '오늘 한 문제 풀고 최신성 올리기', lowestMetric: ReadinessMetric.recency);
}
