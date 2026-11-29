import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/exam_trend/exam_trend_report_response.dart';
import '../../data/sources/api_providers.dart';
import 'pro_ui_providers.dart';
import 'session_reset.dart';

/// 출제 경향 응답 (문제 탭, #523). 화면을 벗어나면 버림 (다시 들어오면 최신 문제 수로 갱신)
/// 로그아웃이면 로딩 유지 (API 호출 없음), null = 잠금: 무료(결제 켜짐)면 요청 없이 null > 문제 탭 잠금 화면
final examTrendReportProvider =
    FutureProvider.autoDispose<ExamTrendReportResponse?>((ref) async {
      if (ref.watch(currentMemberUuidProvider) == null) {
        return waitForSignedInMember();
      }
      final examTrendApi = ref.read(examTrendApiProvider);
      if (await watchIsProFeatureLocked(ref)) return null;
      return examTrendApi.getLatestReport();
    });

/// 토픽 코드 > 최신 경향 문제 수 (토픽 목록 '최신 경향' 표시, 1개 이상인 토픽만)
/// 무료(결제 켜짐)면 요청 없이 빈 값, 프로가 되면 잠금 판정이 바뀌어 다시 받음
final latestTrendQuestionCountByTopicProvider =
    FutureProvider.autoDispose<Map<String, int>>((ref) async {
      final examTrendApi = ref.read(examTrendApiProvider);
      if (await watchIsProFeatureLocked(ref)) return const {};
      final topicCounts = await examTrendApi.getLatestTrendTopics();
      return {
        for (final topicCount in topicCounts)
          if (topicCount.latestTrendQuestionCount > 0)
            topicCount.topicCode: topicCount.latestTrendQuestionCount,
      };
    });
