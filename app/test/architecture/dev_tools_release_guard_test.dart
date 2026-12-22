import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// 개발자 도구 스토어 빌드 차단 보장 (#820·#819)
/// 규칙 2개: 스토어 워크플로 개발 플래그 없음 + release 적용, 운영 코드의 흉내 연결 지점은 컴파일 상수로 막음
void main() {
  const storeWorkflowPaths = [
    '../.github/workflows/PROJECT-FLUTTER-ANDROID-PLAYSTORE-CICD.yaml',
    '../.github/workflows/PROJECT-FLUTTER-IOS-TESTFLIGHT.yaml',
  ];
  // 운영 코드 경로에 있는 흉내 연결 지점 {파일: 이유} > 컴파일 상수 AppBuildFlavor.canUseDevTools 확인 필수 (#819)
  const devHookGuardedPaths = {
    'lib/core/utils/app_clock.dart': '날짜 넘기기 일수 (모든 오늘 판정이 읽음)',
    'lib/core/logging/app_logger.dart': '최근 로그 메모리 버퍼',
    'lib/core/push/dev_simulated_push_messaging_client.dart': '푸시 흉내 스트림 감싸기',
    'lib/core/storage/first_run_state_reset.dart': '첫 실행 기록 되돌리기',
    'lib/presentation/providers/dev_lock_screen_states.dart': '잠금화면 상태 고정',
    'lib/presentation/providers/dev_plan_overrides.dart': '등급 강제·한도 흉내',
    'lib/presentation/providers/dev_situation_overrides.dart': '시험일 흉내·날짜 넘기기',
  };
  const devToolsCompileGuard = 'AppBuildFlavor.canUseDevTools';

  test('스토어 워크플로는 개발 플래그 없이 release 프로파일을 적용한다', () {
    for (final workflowPath in storeWorkflowPaths) {
      final workflow = File(workflowPath).readAsStringSync();
      expect(
        workflow.contains('APP_FLAVOR'),
        isFalse,
        reason: '$workflowPath 에 개발 플래그',
      );
      expect(
        RegExp(
          r'apply_build_profile\.py"\s*\\\s*\n\s*release\b',
        ).hasMatch(workflow),
        isTrue,
        reason: '$workflowPath 에 release 프로파일 단계 없음',
      );
    }
  });

  test('흉내 연결 지점은 개발 장치 빌드 상수로 막는다 (스토어 빌드에서 빠짐)', () {
    final unguardedPaths = [
      for (final MapEntry(key: sourcePath, value: reason)
          in devHookGuardedPaths.entries)
        if (!File(sourcePath).readAsStringSync().contains(devToolsCompileGuard))
          '$sourcePath ($reason)',
    ];
    expect(unguardedPaths, isEmpty, reason: unguardedPaths.join('\n'));
  });
}
