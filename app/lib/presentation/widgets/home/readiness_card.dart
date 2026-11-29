import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/readiness_guide_message.dart';
import '../../../data/models/progress/readiness_response.dart';
import '../../../router/app_routes.dart';
import '../../providers/pro_ui_providers.dart';
import '../practice/open_random_practice.dart';
import 'home_readiness_body.dart';
import 'readiness_metrics_sheet.dart';

/// 홈 합격 준비도 (#972): 링 + 지표 3줄(누르면 지표 뜻 시트) > 가장 낮은 지표를 올리는 풀이로 잇는 한 줄
/// 면은 홈이 감싼다 (인사말과 같은 첫 구간). 인사말 바로 아래라 제목 없이 링부터 (#701)
class ReadinessCard extends ConsumerWidget {
  final ReadinessResponse readiness;

  const ReadinessCard({super.key, required this.readiness});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final guide = decideReadinessGuide(
      score: readiness.score,
      accuracy: readiness.accuracy,
      coverage: readiness.coverage,
      recency: readiness.recency,
    );
    return HomeReadinessBody(
      readiness: readiness,
      scorePercent: (readiness.score * 100).round(),
      guideMessage: guide.message,
      onGuideTap: _guideActionOf(context, ref, guide.lowestMetric),
      onMetricsTap: () => showReadinessMetricsSheet(context),
    );
  }

  /// 올릴 지표 > 이동: 최신성은 랜덤 풀기(결제 꺼짐이면 문제 탭), 정확도·범위는 문제 탭 주제별, 기준 이상은 없음
  static VoidCallback? _guideActionOf(
    BuildContext context,
    WidgetRef ref,
    ReadinessMetric? lowestMetric,
  ) {
    if (lowestMetric == null) return null;
    final isRandomPracticeVisible = ref.watch(isRandomPracticeVisibleProvider);
    if (lowestMetric == ReadinessMetric.recency && isRandomPracticeVisible) {
      return () => openRandomPractice(context, ref);
    }
    return () => context.go(AppRoutes.questions);
  }
}
