import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';

import '../../core/billing/pro_purchase_port.dart';
import '../../core/logging/app_logger.dart';
import '../models/billing/play_verify_request.dart';
import '../models/member/member_plan_response.dart';
import 'play_account_identifier.dart';
import 'store_purchase_service.dart';

/// 이용권 Play 결제 (Android): 상품 조회 > 결제 창(소모형) > 구매 스트림 > 서버 확인 > 등급 갱신 > 구매 처리 완료
/// 상품 ID 는 등급 응답 passOptions 에서 받음 (앱 하드코딩 없음). 앱이 파는 상품은 이용권뿐 > 스트림 구매는 모두 서버 확인 대상
/// 소모(consume)는 서버가 함 (앱은 autoConsume: false). 등급 갱신은 refreshPlan 으로 바깥에 맡김 (data 는 등급 상태를 모름)
/// 결제 창·복원이 success 를 돌려주면 등급 갱신은 시트(refreshPlanIfPurchased, 닫혀도 실행) 몫 > 여기서는 판정에 필요할 때·백그라운드만 갱신
class PlayPurchaseService extends StorePurchaseService {
  PlayPurchaseService({
    required super.billingApi,
    required super.refreshPlan,
    required super.readMemberUuid,
    required super.readLastOrderId,
    super.store,
  });

  // 이미 보유(서버 확인 전 구매가 남음) 결제 오류 표시 (BillingResponse.itemAlreadyOwned)
  static const String _itemAlreadyOwnedMarker = 'itemAlreadyOwned';

  // 확인 응답을 잃은 뒤 반영 여부를 다시 보는 간격 3회 (바로, 2초, 4초 뒤): 망이 돌아오거나 서버 처리가 끝날 틈
  static const List<Duration> _appliedCheckDelays = [
    Duration.zero,
    Duration(seconds: 2),
    Duration(seconds: 4),
  ];

  /// 소모형 결제 창 (계정 표시 = 회원 uuid SHA-256, 서버가 obfuscatedExternalAccountId 와 대조)
  @override
  Future<bool> launchPurchase(ProductDetails product, String memberUuid) async {
    _launchedProductId = product.id;
    final isLaunched = await store.buyConsumable(
      purchaseParam: PurchaseParam(
        productDetails: product,
        applicationUserName: toPlayObfuscatedAccountId(memberUuid),
      ),
      autoConsume: false,
    );
    // 창이 안 열림: 다른 계정의 남은 구매가 막은 것인지 확인 (#1389)
    if (!isLaunched) await _completeIfOtherAccount();
    return isLaunched;
  }

  // 마지막으로 결제 창을 연 상품 (오류 갱신에는 상품 ID 가 없음)
  String? _launchedProductId;

  /// 같은 상품의 남은 구매가 다른 계정 것이면 그 안내로 끝냄 (Play 계정 값은 해시라 회원 번호는 모름)
  Future<bool> _completeIfOtherAccount() async {
    final memberUuid = memberUuidNow;
    if (memberUuid == null) return false;
    try {
      final accountId = toPlayObfuscatedAccountId(memberUuid);
      for (final purchase in await loadUnverifiedPurchases()) {
        // 다른 상품의 남은 구매는 지금 결제를 막지 않음
        if (purchase.productID != _launchedProductId) continue;
        final ownerId = purchase is GooglePlayPurchaseDetails
            ? purchase.billingClientPurchase.obfuscatedAccountId
            : null;
        if (ownerId == null || ownerId.isEmpty || ownerId == accountId) {
          continue;
        }
        otherAccountNumber = null;
        completeActivePurchase(ProPurchaseOutcome.otherAccount);
        return true;
      }
    } on Object catch (error) {
      AppLogger.warn('billing', 'unfinished lookup failed : $error');
    }
    return false;
  }

  /// Play 보유 구매(결제 완료) = 서버 확인 전 구매
  /// 서버가 소모한 구매는 Play 목록에서 빠짐 (3일 안에 소모 안 되면 자동 환불)
  @override
  Future<List<PurchaseDetails>> loadUnverifiedPurchases() async {
    if (!await store.isAvailable()) return const [];
    final response = await store
        .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>()
        .queryPastPurchases();
    return [
      for (final purchase in response.pastPurchases)
        if (purchase.productID.isNotEmpty &&
            purchase.status == PurchaseStatus.purchased)
          purchase,
    ];
  }

  @override
  Future<MemberPlanResponse> requestServerVerification(
    PurchaseDetails purchase,
  ) => billingApi.verifyPlayPurchase(
    PlayVerifyRequest(
      productId: purchase.productID,
      purchaseToken: purchase.verificationData.serverVerificationData,
    ),
  );

  /// 확인 응답만 잃은 구매: 서버가 소모한 구매는 Play 목록에 없어 재전송으로 못 찾음 > 등급의 주문 번호로 판정 (#1424)
  /// 결제 창 밖이면 확인 안 함 (안내할 화면 없음, 앱 복귀 때 등급을 다시 받음)
  @override
  Future<StoreCleanupReason?> onVerificationFailed(
    PurchaseDetails purchase,
  ) async {
    if (!hasActivePurchase) return null;
    for (final delay in _appliedCheckDelays) {
      await Future<void>.delayed(delay);
      if (await isAppliedOnServer(purchase)) {
        return StoreCleanupReason.alreadyApplied;
      }
    }
    return null;
  }

  /// 구매 갱신 처리: 결제 창 진행 중이면 그 결과로, 아니면 백그라운드 확인
  /// 상품 ID 빈 갱신 = 결제 창이 끝난 결과(취소·오류·구매 정보 없는 성공)
  @override
  Future<void> onPurchaseUpdates(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      final isPassPurchase = purchase.productID.isNotEmpty;
      AppLogger.info(
        'billing',
        'purchase update : status=${purchase.status.name}',
      );
      switch (purchase.status) {
        case PurchaseStatus.pending:
          completeActivePurchase(ProPurchaseOutcome.pending);
        case PurchaseStatus.canceled:
          completeActivePurchase(ProPurchaseOutcome.cancelled);
        case PurchaseStatus.error:
          await _onPurchaseError(purchase);
        case PurchaseStatus.purchased || PurchaseStatus.restored:
          if (isPassPurchase) {
            await onPurchaseCompleted(purchase);
          } else {
            await completeActivePurchaseFromServerPlan();
          }
      }
    }
  }

  /// 결제 오류: 이미 보유(미확인 구매 남음)면 재전송 후 등급으로 판정, 그 외 failed
  Future<void> _onPurchaseError(PurchaseDetails purchase) async {
    final errorMessage = purchase.error?.message ?? '';
    AppLogger.warn('billing', 'purchase failed : $errorMessage');
    if (!hasActivePurchase) return;
    if (errorMessage.contains(_itemAlreadyOwnedMarker)) {
      if (await _completeIfOtherAccount()) return;
      await completeActivePurchaseFromServerPlan();
      return;
    }
    completeActivePurchase(ProPurchaseOutcome.failed);
  }
}
