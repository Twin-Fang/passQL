import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:passql_app/app_bootstrap.dart';

void main() {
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
