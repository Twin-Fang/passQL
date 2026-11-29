import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// 바로 아래 화면이 이 경로인지 (쿼리 제외 경로 비교)
/// 서로를 여는 두 화면이 계속 쌓이지 않게: 맞으면 pop, 아니면 push (#1184)
bool isPreviousRouteLocation(BuildContext context, String location) {
  final routeMatches = GoRouter.of(
    context,
  ).routerDelegate.currentConfiguration.matches;
  return routeMatches.length >= 2 &&
      routeMatches[routeMatches.length - 2].matchedLocation == location;
}
