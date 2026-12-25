import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 이용권 결제·복원 결과 8종 (화면은 이 값으로 안내 문구만 고름)
enum ProPurchaseOutcome {
  success, // 서버 확인까지 끝나 프로가 됨
  pending, // 결제 확인 대기 (지연 결제)
  cancelled, // 사용자가 결제 창을 닫음
  failed, // 결제·서버 확인 실패
  nothingToRestore, // 복원할 구매 없음
  unavailable, // 결제를 쓸 수 없는 환경 (상품·스토어 없음)
  otherAccount, // 다른 계정의 끝나지 않은 결제가 남아 새로 살 수 없음
  cleared, // 남아 있던 결제를 지급 없이 정리함 (안내는 정리 알림이 함)
}

/// 서버가 "끝내도 됨"이라고 답한 사유 3종 (#1389)
enum StoreCleanupReason { refunded, accountGone, alreadyApplied }

/// 원화 통화 코드 (ISO 4217)
const String koreanWonCurrencyCode = 'KRW';

/// 이용권 1종의 스토어 가격: 표시 문자열(₩9,900) + 숫자 가격(할인 계산용, 스토어 통화 단위) + 통화 코드
class PassPrice {
  const PassPrice({
    required this.displayPrice,
    required this.rawPrice,
    required this.currencyCode,
  });

  final String displayPrice;
  final double rawPrice;

  /// 스토어 통화 코드 (ISO 4217, 예: KRW·USD)
  final String currencyCode;

  /// 원화 가격인가 (`원` 표기·원 단위 반올림 계산은 원화일 때만)
  bool get isKoreanWon => currencyCode == koreanWonCurrencyCode;
}

/// 이용권 결제 포트: 시트는 SDK 를 모르고 이 포트만 부른다 (실제 어댑터는 Provider 교체로 연결)
/// 상품 ID 는 서버 등급 응답 passOptions 가 원본 (포트는 받은 ID 만 조회·결제)
abstract interface class ProPurchasePort {
  /// 상품 ID별 스토어 가격 (못 읽은 상품은 결과에서 빠짐)
  Future<Map<String, PassPrice>> loadPassPrices(List<String> productIds);

  /// 결제 창 열기 > 서버 확인
  Future<ProPurchaseOutcome> purchasePass(String productId);

  /// 스토어 보유 조회 > 서버 확인
  Future<ProPurchaseOutcome> restorePurchases();

  /// [ProPurchaseOutcome.otherAccount] 일 때 그 결제를 한 계정의 회원 번호 (PQL-XXXXXXXX)
  String? get otherAccountNumber;
}

/// 결제 어댑터가 없을 때의 기본 구현: 가격 없음, 모든 동작 unavailable
class UnavailableProPurchasePort implements ProPurchasePort {
  const UnavailableProPurchasePort();

  @override
  Future<Map<String, PassPrice>> loadPassPrices(
    List<String> productIds,
  ) async => const {};

  @override
  Future<ProPurchaseOutcome> purchasePass(String productId) async =>
      ProPurchaseOutcome.unavailable;

  @override
  String? get otherAccountNumber => null;

  @override
  Future<ProPurchaseOutcome> restorePurchases() async =>
      ProPurchaseOutcome.unavailable;
}

/// 결제 포트 (기본 unavailable, 실제 in_app_purchase 어댑터가 override)
final proPurchasePortProvider = Provider<ProPurchasePort>(
  (_) => const UnavailableProPurchasePort(),
);
