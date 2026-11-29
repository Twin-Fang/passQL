import 'package:flutter_test/flutter_test.dart';
import 'package:passql_app/core/utils/readiness_guide_message.dart';

/// 홈 준비도 한 줄 판정: 기준 이상 > 유지(이동 없음), 그 외 > 가장 낮은 지표 (#995)
void main() {
  test('점수가 기준 이상이면 올릴 지표 없음', () {
    expect(
      decideReadinessGuide(
        score: 0.75,
        accuracy: 0.9,
        coverage: 0.9,
        recency: 0.92,
      ).lowestMetric,
      isNull,
    );
  });

  test('기준 미만이면 가장 낮은 지표를 고름', () {
    expect(
      decideReadinessGuide(
        score: 0.2,
        accuracy: 0.3,
        coverage: 0.8,
        recency: 0.8,
      ).lowestMetric,
      ReadinessMetric.accuracy,
    );
    expect(
      decideReadinessGuide(
        score: 0.2,
        accuracy: 0.8,
        coverage: 0.3,
        recency: 0.8,
      ).lowestMetric,
      ReadinessMetric.coverage,
    );
    expect(
      decideReadinessGuide(
        score: 0.2,
        accuracy: 0.8,
        coverage: 0.8,
        recency: 0.3,
      ).lowestMetric,
      ReadinessMetric.recency,
    );
  });
}
