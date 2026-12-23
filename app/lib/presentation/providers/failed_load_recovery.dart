import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'concept_providers.dart';
import 'daily_set_providers.dart';
import 'home_providers.dart';
import 'mock_exam_providers.dart';
import 'notification_preference_providers.dart';
import 'plan_providers.dart';
import 'progress_providers.dart';
import 'topic_providers.dart';
import 'unread_notification_providers.dart';
import 'wrong_questions_provider.dart';

/// 네트워크가 연결된 상태로 바뀌었다는 알림 (테스트에서 교체)
final networkConnectedEventsProvider = Provider<Stream<void>>(
  (ref) => Connectivity().onConnectivityChanged.where(
    (results) => results.any((result) => result != ConnectivityResult.none),
  ),
);

/// 탭 쉘이 계속 붙잡는 데이터 중 못 받은 것만 다시 요청 (연결 복구·앱 복귀·홈 새로고침 공통, #1341)
/// 대상: 안 읽은 알림 개수, 크레딧(등급), 개념 단원, 오답 개수, 토픽 목록, 알림 설정,
/// 모의고사 회차(로드맵 단계의 원본), 홈 데이터(진행 현황·오늘의 세트·인사말과 시험 일정)
void reloadFailedShellData(WidgetRef ref) {
  // 알림 개수는 실패 표시가 따로 없어 매번 조회 (진행 중이면 합쳐짐, 로그아웃이면 요청 없음)
  unawaited(ref.read(unreadNotificationCountProvider.notifier).refresh());
  if (ref.exists(planProvider) && ref.read(planProvider).hasError) {
    unawaited(ref.read(planProvider.notifier).refresh());
  }
  _invalidateIfFailed(ref, conceptTopicsProvider);
  _invalidateIfFailed(ref, wrongQuestionTotalCountProvider);
  _invalidateIfFailed(ref, topicsProvider);
  _invalidateIfFailed(ref, notificationPreferenceProvider);
  _invalidateIfFailed(ref, mockExamRoundsProvider);
  _reloadFailedHomeData(ref);
}

/// 홈 묶음의 못 받은 원본만 다시 요청 (#1358)
void _reloadFailedHomeData(WidgetRef ref) {
  final hasFailedProgress = _invalidateIfFailed(ref, learningProgressProvider);
  final hasFailedDailySet = _invalidateIfFailed(ref, dailySetTodayProvider);

  // 인사말·시험 일정은 실패를 null 로 삼켜 오류 상태가 없음 > 인사말 유무로 판정
  var hasMissingGreeting = false;
  if (ref.exists(homeOverviewProvider)) {
    final overview = ref.read(homeOverviewProvider);
    hasMissingGreeting =
        !overview.isLoading &&
        overview.hasValue &&
        overview.requireValue.greeting == null;
    if (hasMissingGreeting) invalidateHomeOverview(ref.invalidate);
  }

  // 합친 Provider 도 함께 비워야 새로고침 취급 (이전 화면 유지, 스켈레톤 깜빡임 없음)
  if (hasFailedProgress || hasFailedDailySet || hasMissingGreeting) {
    ref.invalidate(homeDataProvider);
  }
}

/// 만들어진 적 있고 지금 오류인 것만 (성공한 값은 그대로, 안 쓰는 데이터는 요청하지 않음)
/// 다시 받는 중이면 건너뜀 (요청 중복 방지). 반환: 다시 요청했는지
bool _invalidateIfFailed<T>(
  WidgetRef ref,
  ProviderBase<AsyncValue<T>> provider,
) {
  if (!ref.exists(provider)) return false;
  final state = ref.read(provider);
  if (state.isLoading || !state.hasError) return false;
  ref.invalidate(provider);
  return true;
}
