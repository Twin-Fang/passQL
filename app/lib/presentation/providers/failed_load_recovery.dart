import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'concept_providers.dart';
import 'notification_preference_providers.dart';
import 'plan_providers.dart';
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
/// 대상 6개: 안 읽은 알림 개수, 크레딧(등급), 개념 단원, 오답 개수, 토픽 목록, 알림 설정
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
}

/// 만들어진 적 있고 지금 오류인 것만 (성공한 값은 그대로, 안 쓰는 데이터는 요청하지 않음)
void _invalidateIfFailed<T>(
  WidgetRef ref,
  ProviderBase<AsyncValue<T>> provider,
) {
  if (ref.exists(provider) && ref.read(provider).hasError) {
    ref.invalidate(provider);
  }
}
