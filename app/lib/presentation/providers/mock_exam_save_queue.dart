import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 응시별 답 저장 요청 줄 (늦게 도착한 옛 선택이 새 선택을 덮지 않게)
/// autoDispose 아님: 화면을 나갔다 다시 들어와도 앞 요청 뒤에 이어 보냄 (#1340)
final mockExamSaveQueueProvider = Provider.family<MockExamSaveQueue, String>(
  (ref, attemptUuid) => MockExamSaveQueue(),
);

class MockExamSaveQueue {
  Future<void> _last = Future.value();

  /// 지금까지 줄 세운 요청이 모두 끝남
  Future<void> get done => _last;

  /// 앞 요청 뒤에 실행 (실패한 요청이 다음 요청을 막지 않음)
  void add(Future<void> Function() request) {
    _last = _last.then((_) => request()).then((_) {}, onError: (_) {});
  }
}
