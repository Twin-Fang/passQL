import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:passql_app/app_bootstrap.dart';

void main() {
  test('초기화 실패: 예외 없이 끝나고 서비스는 시작하지 않음', () async {
    var startedCount = 0;
    await startFirebase([
      () async => startedCount++,
    ], initializeFirebase: () async => throw StateError('no config'));
    expect(startedCount, 0);
  });

  test('서비스 하나 실패: 나머지는 시작', () async {
    var startedCount = 0;
    await startFirebase([
      () async => throw StateError('crash'),
      () async => startedCount++,
    ], initializeFirebase: () async {});
    expect(startedCount, 1);
  });

  testWidgets('초기화 응답 없음: 제한 시간 뒤 시작 진행', (tester) async {
    var isFinished = false;
    unawaited(
      startFirebase(
        const [],
        initializeFirebase: () => Completer<void>().future,
      ).then((_) => isFinished = true),
    );
    await tester.pump(firebaseStartTimeout - const Duration(seconds: 1));
    expect(isFinished, isFalse);
    await tester.pump(const Duration(seconds: 2));
    expect(isFinished, isTrue);
  });
}
