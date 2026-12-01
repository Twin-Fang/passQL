import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

/// 경로 파라미터로 대상을 여는 화면의 위젯 키: 실제 경로(/questions/A) 기준
/// go_router page key 는 경로 패턴(/questions/:questionUuid) > 링크(go)로 다른 대상을 열면 화면 상태가 남음 (#1256)
ValueKey<String> pathParameterScreenKey(GoRouterState state) =>
    ValueKey(state.matchedLocation);
