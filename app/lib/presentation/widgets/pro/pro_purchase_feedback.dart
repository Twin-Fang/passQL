import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/billing/pro_purchase_port.dart';
import '../../providers/plan_providers.dart';

/// 구매 성공 토스트 (시트가 닫힌 뒤 호출부 화면에서 띄움)
const String proPurchaseSucceededMessage = '이용권이 열렸어요';

/// 연장 성공 토스트 (이용 중 재구매 > 현재 만료일 뒤로 이어 붙음)
const String proExtendSucceededMessage = '이용권을 연장했어요';
// 결제·복원 확인은 됐지만 만료일이 그대로 (이미 반영된 구매를 다시 확인한 경우, #1389)
const String proExtendUnchangedMessage = '새로 더해진 기간이 없어요';

/// 연장 화면의 성공 안내: 만료일이 실제로 뒤로 밀렸을 때만 "연장했어요"
String proExtendResultMessage({
  required DateTime previousExpiresAt,
  required DateTime? currentExpiresAt,
}) => currentExpiresAt != null && currentExpiresAt.isAfter(previousExpiresAt)
    ? proExtendSucceededMessage
    : proExtendUnchangedMessage;

// 시트 안 한 줄 안내 문구 (시트가 토스트를 가리므로 성공 외 결과는 시트 안에 표시)
const String _purchasePendingMessage = '결제가 확인되면 열려요';
const String _purchaseFailedMessage = '결제를 마치지 못했어요';
const String _nothingToRestoreMessage = '복원할 구매가 없어요';

/// 구매 불가 안내 (시트 사유 줄 공통)
const String proPurchaseUnavailableMessage = '지금은 구매할 수 없어요';

/// 성공이면 등급 다시 받기: 시트가 이미 닫혔어도 실행해야 하므로 위젯 ref 대신 컨테이너를 받음
Future<void> refreshPlanIfPurchased(
  ProviderContainer container,
  ProPurchaseOutcome outcome,
) async {
  if (outcome != ProPurchaseOutcome.success) return;
  await container.read(planProvider.notifier).refreshAfterPurchase();
}

/// 남은 결제를 정리한 뒤 알림: 무엇이 정리됐는지 + 못 쓴 이용권 문의
String proCleanupMessageOf(StoreCleanupReason reason) => switch (reason) {
  StoreCleanupReason.accountGone => '지난 계정의 결제가 정리됐어요. 못 쓴 이용권은 문의해 주세요',
  StoreCleanupReason.refunded => '환불된 결제가 정리됐어요. 궁금한 점은 문의해 주세요',
  StoreCleanupReason.alreadyApplied =>
    '이미 반영된 결제가 정리됐어요. 못 쓴 이용권이 있으면 문의해 주세요',
};

/// 다른 계정의 결제가 남은 경우: 로그인할 계정의 회원 번호 안내 (탈퇴 계정은 되살릴 수 없어 문의로)
String otherAccountPurchaseMessage(String? accountNumber) =>
    '다른 계정${accountNumber == null ? '' : '($accountNumber)'}에서 결제한 이용권이 남아 있어요. '
    '그 계정으로 로그인해 주세요. 탈퇴한 계정이면 건의사항으로 알려 주세요';

/// 결과 > 시트 안 한 줄 안내 (성공·취소는 안내 없음)
String? proPurchaseStatusMessageOf(
  ProPurchaseOutcome outcome, {
  String? otherAccountNumber,
}) => switch (outcome) {
  ProPurchaseOutcome.otherAccount => otherAccountPurchaseMessage(
    otherAccountNumber,
  ),
  ProPurchaseOutcome.pending => _purchasePendingMessage,
  ProPurchaseOutcome.failed => _purchaseFailedMessage,
  ProPurchaseOutcome.nothingToRestore => _nothingToRestoreMessage,
  ProPurchaseOutcome.unavailable => proPurchaseUnavailableMessage,
  ProPurchaseOutcome.success ||
  ProPurchaseOutcome.cancelled ||
  ProPurchaseOutcome.cleared => null,
};
