import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/progress/progress_response.dart';
import '../../data/sources/api_providers.dart';
import 'session_reset.dart';

/// 진행 현황 (홈 학습 묶음·통계 공용: 한 번 받아 함께 씀). 로그아웃이면 로딩 유지 (API 호출 없음)
/// 풀이 뒤·날짜 변경·홈 새로고침 때 함께 비움 (learning_refresh, invalidateHomeData)
final learningProgressProvider = FutureProvider.autoDispose<ProgressResponse>(
  (ref) => ref.watch(currentMemberUuidProvider) == null
      ? waitForSignedInMember()
      : ref.read(progressApiProvider).getProgress(),
);
