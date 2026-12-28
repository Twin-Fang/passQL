import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../core/billing/pro_purchase_port.dart';
import '../../core/logging/app_logger.dart';
import '../models/member/member_plan_response.dart';
import '../sources/billing_api.dart';

/// 구매 확인 판정 3개: 프로 확인, 지급 없이 정리(안내는 정리 알림), 아직 프로 아님
enum _PurchaseCheck { pro, cleared, notPro }

/// 스토어 결제 어댑터 공통 (Play·App Store): 상품 조회·보관, 결제 창 결과 대기, 서버 확인 중복 합치기, 구매 처리 완료, 등급 갱신
/// 스토어별 차이 4개만 하위 클래스: 결제 창 열기, 구매 갱신 해석, 미확인 구매 목록, 서버 확인 요청
/// 구매 처리 완료(completePurchase)는 서버 확인 성공 또는 서버가 정리 기록한 경우에만 (그 외 실패 구매는 스토어에 남겨 다음 재전송에서 다시)
abstract class StorePurchaseService implements ProPurchasePort {
  StorePurchaseService({
    required this.billingApi,
    required Future<bool> Function() refreshPlan,
    required String? Function() readMemberUuid,
    required String? Function() readLastOrderId,
    InAppPurchase? store,
  }) : _refreshPlan = refreshPlan,
       _readMemberUuid = readMemberUuid,
       _readLastOrderId = readLastOrderId,
       store = store ?? InAppPurchase.instance;

  @protected
  final BillingApiClient billingApi;
  @protected
  final InAppPurchase store;

  /// 등급 다시 받기 > 프로면 true
  final Future<bool> Function() _refreshPlan;

  /// 지금 로그인한 회원 uuid (로그아웃 null), 결제 창 열 때마다 읽음
  final String? Function() _readMemberUuid;

  /// 앱이 아는 등급의 최근 반영 주문 번호 (없음 null)
  final String? Function() _readLastOrderId;

  final StreamController<void> _backgroundUnlockController =
      StreamController<void>.broadcast();
  final StreamController<StoreCleanupReason> _cleanupController =
      StreamController<StoreCleanupReason>.broadcast();
  StreamSubscription<List<PurchaseDetails>>? _purchaseSubscription;

  /// 조회한 상품 {상품 ID: 상품} (못 읽은 상품은 다음 호출에서 다시 조회)
  final Map<String, ProductDetails> _productById = {};

  /// 진행 중인 결제 창의 결과. null 이면 스트림 구매는 백그라운드 처리
  Completer<ProPurchaseOutcome>? _activePurchase;

  /// 구매별 진행 중 서버 확인 (스트림·재전송이 겹쳐도 1회)
  final Map<String, Future<_PurchaseCheck>> _verificationByKey = {};

  /// 결제 창 밖에서 확인된 구매로 프로가 됨 (지연 결제 완료 등)
  Stream<void> get backgroundProUnlocks => _backgroundUnlockController.stream;

  /// 남은 결제를 지급 없이 끝낸 사건 (돈이 걸린 일이라 화면이 반드시 알림)
  Stream<StoreCleanupReason> get clearedPurchases => _cleanupController.stream;

  @protected
  void notifyPurchaseCleared(StoreCleanupReason reason) =>
      _cleanupController.add(reason);

  @override
  String? otherAccountNumber;

  @protected
  String? get memberUuidNow => _readMemberUuid();

  /// 결제 창이 열려 결과를 기다리는 중인가
  @protected
  bool get hasActivePurchase => _activePurchase != null;

  /// 구매 스트림 구독 (앱 수명 동안 1회, 앱이 꺼져 있던 동안의 결제 갱신도 여기로 들어옴)
  void startListening() {
    _purchaseSubscription ??= store.purchaseStream.listen(
      onPurchaseUpdates,
      onError: (Object error) =>
          AppLogger.warn('billing', 'purchase stream error : $error'),
    );
  }

  /// 결제 창 열기 (회원 uuid 는 스토어별 계정 표시로 변환해 넣음). 못 열면 false
  @protected
  Future<bool> launchPurchase(ProductDetails product, String memberUuid);

  /// 구매 갱신 해석 > 결과 (스토어마다 상태 표현이 다름)
  @protected
  Future<void> onPurchaseUpdates(List<PurchaseDetails> purchases);

  /// 스토어에 남은 서버 확인 전 구매 (결제 완료 상태만)
  @protected
  Future<List<PurchaseDetails>> loadUnverifiedPurchases();

  /// 서버 확인 요청 1회 (실패는 throw)
  @protected
  Future<MemberPlanResponse> requestServerVerification(
    PurchaseDetails purchase,
  );

  /// 서버 확인 실패 뒤처리 (기본: 없음, 거래는 남아 다음 재전송에서 다시)
  @protected
  Future<StoreCleanupReason?> onVerificationFailed(
    PurchaseDetails purchase,
  ) async => null;

  /// 서버 확인 중복 합치기 키 (기본: 서버 확인 값)
  @protected
  String verificationKeyOf(PurchaseDetails purchase) =>
      purchase.verificationData.serverVerificationData;

  /// 결제 창 열기 실패 처리 (기본: failed)
  @protected
  Future<void> onPurchaseLaunchFailed(Object error) async {
    AppLogger.warn('billing', 'purchase start failed : $error');
    completeActivePurchase(ProPurchaseOutcome.failed);
  }

  @override
  Future<Map<String, PassPrice>> loadPassPrices(List<String> productIds) async {
    final products = await _loadProducts(productIds);
    return {
      for (final product in products.values)
        product.id: PassPrice(
          displayPrice: product.price,
          rawPrice: product.rawPrice,
          currencyCode: product.currencyCode,
        ),
    };
  }

  /// 결제 창 열기 > 스트림 결과 대기 (결제 중 다시 누르면 같은 결과 공유)
  @override
  Future<ProPurchaseOutcome> purchasePass(String productId) async {
    final runningPurchase = _activePurchase;
    if (runningPurchase != null) return runningPurchase.future;
    // 구매 계정 표시 필수: 서버가 확인 요청 회원과 대조 (회원 미확정이면 결제 창 안 염)
    final memberUuid = _readMemberUuid();
    if (memberUuid == null) {
      AppLogger.warn('billing', 'purchase blocked : member not signed in');
      return ProPurchaseOutcome.failed;
    }
    final product = (await _loadProducts([productId]))[productId];
    if (product == null) return ProPurchaseOutcome.unavailable;
    final activePurchase = _activePurchase = Completer<ProPurchaseOutcome>();
    AppLogger.info('action', 'purchase started $productId');
    try {
      final isLaunched = await launchPurchase(product, memberUuid);
      if (!isLaunched) completeActivePurchase(ProPurchaseOutcome.failed);
    } on Object catch (error) {
      await onPurchaseLaunchFailed(error);
    }
    return activePurchase.future;
  }

  /// 복원: 미확인 구매 재전송 > 프로가 안 됐으면 서버 등급 재조회 (서버 등급이 기준)
  @override
  Future<ProPurchaseOutcome> restorePurchases() async =>
      switch (await _checkAfterResendOrServerPlan()) {
        _PurchaseCheck.pro => ProPurchaseOutcome.success,
        _PurchaseCheck.cleared => ProPurchaseOutcome.cleared,
        _PurchaseCheck.notPro => ProPurchaseOutcome.nothingToRestore,
      };

  /// 백그라운드 미확인 구매 재전송 (앱 시작·복귀·로그인): 확인으로 프로가 되면 등급 갱신
  Future<void> resendUnverifiedPurchases() async {
    if (await _resendAndCheck() == _PurchaseCheck.pro) {
      await _refreshPlanSafely();
    }
  }

  /// 결제 완료 > 서버 확인 > 결과 (결제 창: 결과만, 백그라운드: 등급 갱신 + 프로 알림)
  /// 확인 실패 = 스토어 결제는 끝남 > pending, 미확인으로 남겨 다음 재전송에서 다시
  @protected
  Future<void> onPurchaseCompleted(PurchaseDetails purchase) async {
    final isActivePurchase = _activePurchase != null;
    final check = await _verifyPurchase(purchase);
    if (isActivePurchase) {
      // 서버가 결제 대기로 보면 등급 그대로 > pending
      completeActivePurchase(switch (check) {
        _PurchaseCheck.pro => ProPurchaseOutcome.success,
        _PurchaseCheck.cleared => ProPurchaseOutcome.cleared,
        _PurchaseCheck.notPro => ProPurchaseOutcome.pending,
      });
      return;
    }
    if (check != _PurchaseCheck.pro) return;
    await _refreshPlanSafely();
    _backgroundUnlockController.add(null);
  }

  /// 구매 정보 없이 끝난 결제 창: 미확인 구매 재전송·서버 등급 > 프로면 success, 아니면 failed
  @protected
  Future<void> completeActivePurchaseFromServerPlan() async {
    if (_activePurchase == null) return;
    completeActivePurchase(switch (await _checkAfterResendOrServerPlan()) {
      _PurchaseCheck.pro => ProPurchaseOutcome.success,
      _PurchaseCheck.cleared => ProPurchaseOutcome.cleared,
      _PurchaseCheck.notPro => ProPurchaseOutcome.failed,
    });
  }

  @protected
  void completeActivePurchase(ProPurchaseOutcome outcome) {
    final activePurchase = _activePurchase;
    if (activePurchase == null) return;
    _activePurchase = null;
    AppLogger.info('action', 'purchase result ${outcome.name}');
    activePurchase.complete(outcome);
  }

  /// 남은 구매를 한 번 더 확인 (실패분은 [onVerificationFailed] 를 거침)
  @protected
  Future<void> recheckUnverifiedPurchases() async {
    await _resendAndCheck();
  }

  /// 미확인 구매 재전송 > 프로 확인이 아니면 서버 등급 재조회로 판정
  Future<_PurchaseCheck> _checkAfterResendOrServerPlan() async {
    final check = await _resendAndCheck();
    if (check == _PurchaseCheck.pro) return check;
    return await _refreshPlanSafely() ? _PurchaseCheck.pro : check;
  }

  /// 미확인 구매 재전송 > 판정 (프로 우선, 다음 정리)
  Future<_PurchaseCheck> _resendAndCheck() async {
    try {
      final unverifiedPurchases = await loadUnverifiedPurchases();
      final checks = await Future.wait(
        unverifiedPurchases.map(_verifyPurchase),
      );
      if (checks.contains(_PurchaseCheck.pro)) return _PurchaseCheck.pro;
      return checks.contains(_PurchaseCheck.cleared)
          ? _PurchaseCheck.cleared
          : _PurchaseCheck.notPro;
    } on Object catch (error) {
      AppLogger.warn('billing', 'resend unverified failed : $error');
      return _PurchaseCheck.notPro;
    }
  }

  /// 상품 조회: 보관 안 된 ID만 조회 > 보관 > 요청 ID 중 읽은 상품 (스토어 없음·상품 없음은 빠짐)
  Future<Map<String, ProductDetails>> _loadProducts(
    List<String> productIds,
  ) async {
    final missingProductIds = productIds
        .where((productId) => !_productById.containsKey(productId))
        .toSet();
    if (missingProductIds.isNotEmpty) await _queryProducts(missingProductIds);
    return {
      for (final productId in productIds) productId: ?_productById[productId],
    };
  }

  /// 스토어 상품 조회 > 보관 (실패는 로그만, 다음 호출에서 다시)
  Future<void> _queryProducts(Set<String> productIds) async {
    try {
      if (!await store.isAvailable()) return;
      final response = await store.queryProductDetails(productIds);
      if (response.error != null || response.notFoundIDs.isNotEmpty) {
        AppLogger.warn(
          'billing',
          'product query failed : ${response.error?.message ?? 'not found ${response.notFoundIDs}'}',
        );
      }
      for (final product in response.productDetails) {
        _productById[product.id] = product;
      }
    } on Object catch (error) {
      AppLogger.warn('billing', 'product query failed : $error');
    }
  }

  /// 서버 확인 (같은 구매 진행 중이면 공유): 성공 > 구매 처리 완료 > 새 등급, 실패 > 정리 여부
  Future<_PurchaseCheck> _verifyPurchase(PurchaseDetails purchase) {
    final verificationKey = verificationKeyOf(purchase);
    // 정리 콜백은 block body (지운 Future 를 돌려주면 whenComplete 가 자기 자신을 기다려 멈춤)
    return _verificationByKey[verificationKey] ??= _sendVerification(purchase)
        .whenComplete(() {
          _verificationByKey.remove(verificationKey);
        });
  }

  Future<_PurchaseCheck> _sendVerification(
    PurchaseDetails purchase,
  ) async {
    try {
      final verifiedPlan = await requestServerVerification(purchase);
      AppLogger.info('billing', 'verified : plan=${verifiedPlan.plan.name}');
      await _completePurchaseSafely(purchase);
      return verifiedPlan.plan == MemberPlanType.pro
          ? _PurchaseCheck.pro
          : _PurchaseCheck.notPro;
    } on Object catch (error) {
      // 구매 토큰·서명 거래는 로그에 넣지 않음
      AppLogger.warn('billing', 'verify failed : ${error.runtimeType}');
      return _checkFailedPurchase(purchase);
    }
  }

  /// 확인 실패 거래: 끝낸 것 없음 > notPro, 이미 반영 + 등급 프로 > pro, 그 외 정리 알림 > cleared
  Future<_PurchaseCheck> _checkFailedPurchase(PurchaseDetails purchase) async {
    final reason = await onVerificationFailed(purchase);
    if (reason == null) return _PurchaseCheck.notPro;
    // 서버는 반영했는데 확인 응답만 잃은 경우 (#1422)
    if (reason == StoreCleanupReason.alreadyApplied &&
        await _refreshPlanSafely()) {
      return _PurchaseCheck.pro;
    }
    notifyPurchaseCleared(reason);
    return _PurchaseCheck.cleared;
  }

  /// 스트림 항목 처리 완료 (이미 처리된 구매면 스토어 오류만 남고 무시)
  Future<void> _completePurchaseSafely(PurchaseDetails purchase) async {
    if (!purchase.pendingCompletePurchase) return;
    try {
      await store.completePurchase(purchase);
    } on Object catch (error) {
      AppLogger.warn('billing', 'complete purchase failed : $error');
    }
  }

  /// 서버가 이 구매를 이미 반영했는지: 등급 다시 받기 > 프로 + 최근 반영 주문이 이 구매 (#1424)
  /// 프로인지만 보면 이용 중 연장이 실패해도 반영된 것으로 보임 (#1389)
  @protected
  Future<bool> isAppliedOnServer(PurchaseDetails purchase) async {
    final orderId = purchase.purchaseID;
    if (orderId == null || orderId.isEmpty) return false;
    return await _refreshPlanSafely() && _readLastOrderId() == orderId;
  }

  /// 등급 다시 받기 (실패 > 프로 아님으로 봄)
  Future<bool> _refreshPlanSafely() async {
    try {
      return await _refreshPlan();
    } on Object catch (error) {
      AppLogger.warn('billing', 'plan refresh failed : $error');
      return false;
    }
  }

  void dispose() {
    unawaited(_purchaseSubscription?.cancel());
    unawaited(_backgroundUnlockController.close());
    unawaited(_cleanupController.close());
  }
}
