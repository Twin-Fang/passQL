import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../core/billing/pro_purchase_port.dart';
import '../../core/billing/promo_code_redemption_port.dart';
import '../../core/logging/app_logger.dart';
import '../../core/utils/external_url_launcher.dart';
import '../../data/billing/app_store_promo_code_redeemer.dart';
import '../../data/billing/app_store_purchase_service.dart';
import '../../data/billing/play_promo_code_redeemer.dart';
import '../../data/billing/play_purchase_service.dart';
import '../../data/billing/store_purchase_service.dart';
import '../../data/sources/api_providers.dart';
import '../../data/sources/billing_api.dart';
import '../../router/app_routes.dart';
import '../design/components/passql_dialog.dart';
import '../widgets/common/app_toast.dart';
import '../widgets/pro/pro_purchase_feedback.dart';
import 'plan_providers.dart';
import 'session_reset.dart';

/// 스토어 결제 어댑터 생성자 (Play·App Store 공통 인자)
typedef _StorePurchaseServiceFactory =
    StorePurchaseService Function({
      required BillingApiClient billingApi,
      required Future<bool> Function() refreshPlan,
      required String? Function() readMemberUuid,
      required String? Function() readLastOrderId,
      InAppPurchase? store,
    });

/// 스토어 SDK 진입점 (테스트에서 가짜 스토어로 교체, 첫 사용 때 플랫폼 플러그인 등록)
final inAppPurchaseProvider = Provider<InAppPurchase>(
  (_) => InAppPurchase.instance,
);

/// 플랫폼별 스토어 결제 어댑터 (앱 수명 1개): Android Play, iOS App Store, 그 외 null (결제 없음)
/// 확인된 구매 > 등급 다시 받기 > 프로인지. 구매 스트림 구독을 끊지 않도록 API 는 watch 하지 않고 1회 read
final storePurchaseServiceProvider = Provider<StorePurchaseService?>((ref) {
  final _StorePurchaseServiceFactory? createService =
      switch (ref.watch(targetPlatformProvider)) {
        TargetPlatform.android => PlayPurchaseService.new,
        TargetPlatform.iOS => AppStorePurchaseService.new,
        _ => null,
      };
  if (createService == null) return null;
  final service = createService(
    store: ref.read(inAppPurchaseProvider),
    billingApi: ref.read(billingApiProvider),
    readMemberUuid: () => ref.read(currentMemberUuidProvider),
    readLastOrderId: () => ref.read(knownPlanProvider)?.lastOrderId,
    refreshPlan: () async {
      await ref.read(planProvider.notifier).refreshAfterPurchase();
      return ref.read(isProProvider);
    },
  );
  ref.onDispose(service.dispose);
  return service;
});

/// 결제 포트 교체 (main 컨테이너 생성 때): 스토어 어댑터 있으면 그것, 없으면 결제 없음
final Override proPurchasePortOverride = proPurchasePortProvider.overrideWith(
  (ref) =>
      ref.watch(storePurchaseServiceProvider) ??
      const UnavailableProPurchasePort(),
);

/// 프로모션 코드 포트 교체 (main 컨테이너 생성 때, #816): iOS App Store 오퍼 코드 시트, Android Play 코드 화면, 그 외 없음
final Override promoCodeRedemptionPortOverride = promoCodeRedemptionPortProvider
    .overrideWith(
      (ref) => switch (ref.watch(targetPlatformProvider)) {
        TargetPlatform.iOS => AppStorePromoCodeRedeemer(
          store: ref.read(inAppPurchaseProvider),
        ),
        TargetPlatform.android => PlayPromoCodeRedeemer(
          openExternalUrl: launchExternalUrl,
        ),
        _ => const UnavailablePromoCodeRedemptionPort(),
      },
    );

/// 등급·결제 연결 (main 에서 1회)
/// 전 플랫폼: 등급 앱 수명 유지(로그인·회원 전환 때 다시 받음) > 앱 복귀 때 등급 갱신(첫 조회 실패 복구 포함)
/// Android·iOS: 구매 스트림 구독 > 로그인·복귀 때 미확인 구매 재전송 > 결제 창 밖 결제 완료 토스트, 남은 결제 정리 알림 창
void startProPurchaseSync(ProviderContainer container, GoRouter router) {
  container.listen(planProvider, (_, _) {});
  final service = container.read(storePurchaseServiceProvider)
    ?..startListening();
  // 앱 수명 동안 유지 (해제하지 않음)
  AppLifecycleListener(
    onResume: () => unawaited(_refreshOnResume(container, service)),
  );
  if (service == null) return;
  container.listen<String?>(currentMemberUuidProvider, (previous, next) {
    if (next != null && next != previous) {
      unawaited(service.resendUnverifiedPurchases());
    }
  }, fireImmediately: true);
  service.backgroundProUnlocks.listen(
    (_) => _showBackgroundUnlockToast(router),
  );
  service.clearedPurchases.listen(
    (reason) => unawaited(_showCleanupNotice(router, reason)),
  );
}

/// 남은 결제를 정리한 알림 창: 조용히 끝내지 않음, "문의하기" > 건의사항
Future<void> _showCleanupNotice(
  GoRouter router,
  StoreCleanupReason reason,
) async {
  final context = router.routerDelegate.navigatorKey.currentContext;
  if (context == null) return;
  final isAskingSupport = await showPassqlConfirmDialog(
    context,
    title: '결제 정리',
    message: proCleanupMessageOf(reason),
    confirmLabel: '문의하기',
    cancelLabel: '닫기',
    isDestructive: false,
  );
  if (isAskingSupport) unawaited(router.push(AppRoutes.feedback));
}

/// 앱 복귀: 로그인 상태면 등급 갱신 > (Android·iOS) 미확인 구매 재전송
Future<void> _refreshOnResume(
  ProviderContainer container,
  StorePurchaseService? service,
) async {
  if (container.read(currentMemberUuidProvider) == null) return;
  try {
    await container.read(planProvider.notifier).refresh();
  } on Object catch (error) {
    // 인증 만료는 인터셉터가 세션 만료 신호로 처리
    AppLogger.warn('billing', 'plan refresh on resume failed : $error');
  }
  await service?.resendUnverifiedPurchases();
}

/// 결제 창 밖 결제 완료(지연 결제 등) 토스트 (로그인 화면이면 생략)
void _showBackgroundUnlockToast(GoRouter router) {
  final context = router.routerDelegate.navigatorKey.currentContext;
  if (context == null || router.state.matchedLocation == AppRoutes.login) {
    return;
  }
  showAppToast(context, proPurchaseSucceededMessage);
}
