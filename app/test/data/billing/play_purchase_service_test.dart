import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:passql_app/core/billing/pro_purchase_port.dart';
import 'package:passql_app/data/billing/play_purchase_service.dart';
import 'package:passql_app/data/models/billing/play_verify_request.dart';
import 'package:passql_app/data/models/member/member_plan_response.dart';
import 'package:passql_app/data/sources/billing_api.dart';

/// 돈: 서버가 반영한 뒤 확인 응답만 잃은 Play 결제 (#1424)
/// 이용 중(프로) 연장에서 실패를 성공으로 알리지 않는지도 함께 봄 (#1389)
void main() {
  testWidgets('확인 응답을 잃어도 서버의 최근 주문이 이 결제면 성공', (tester) async {
    expect(
      await _purchaseWithLostReply(tester, 'GPA.new'),
      ProPurchaseOutcome.success,
    );
  });

  testWidgets('프로여도 최근 주문이 예전 결제면 확인 대기', (tester) async {
    expect(
      await _purchaseWithLostReply(tester, 'GPA.old'),
      ProPurchaseOutcome.pending,
    );
  });
}

/// 주문 GPA.new 결제 > 서버 확인 응답 유실 > 결과. [serverLastOrderId]: 다시 받은 등급의 최근 주문
Future<ProPurchaseOutcome?> _purchaseWithLostReply(
  WidgetTester tester,
  String serverLastOrderId,
) async {
  final store = _FakeStore();
  String? knownOrderId;
  final service = PlayPurchaseService(
    billingApi: _LostReplyBillingApi(),
    store: store,
    readMemberUuid: () => 'member',
    readLastOrderId: () => knownOrderId,
    refreshPlan: () async {
      knownOrderId = serverLastOrderId;
      return true;
    },
  )..startListening();
  addTearDown(service.dispose);

  ProPurchaseOutcome? outcome;
  unawaited(service.purchasePass('pass').then((value) => outcome = value));
  await tester.pump();
  store.updates.add([
    PurchaseDetails(
      purchaseID: 'GPA.new',
      productID: 'pass',
      verificationData: PurchaseVerificationData(
        localVerificationData: '',
        serverVerificationData: 'token',
        source: 'google_play',
      ),
      transactionDate: null,
      status: PurchaseStatus.purchased,
    ),
  ]);
  await tester.pump(const Duration(seconds: 10));
  return outcome;
}

class _LostReplyBillingApi extends Fake implements BillingApiClient {
  @override
  Future<MemberPlanResponse> verifyPlayPurchase(PlayVerifyRequest body) =>
      Future.error(TimeoutException('reply lost'));
}

class _FakeStore extends Fake implements InAppPurchase {
  final updates = StreamController<List<PurchaseDetails>>.broadcast();

  @override
  Stream<List<PurchaseDetails>> get purchaseStream => updates.stream;

  @override
  Future<bool> isAvailable() async => true;

  @override
  Future<ProductDetailsResponse> queryProductDetails(
    Set<String> identifiers,
  ) async => ProductDetailsResponse(
    productDetails: [
      ProductDetails(
        id: 'pass',
        title: '',
        description: '',
        price: '₩4,400',
        rawPrice: 4400,
        currencyCode: 'KRW',
      ),
    ],
    notFoundIDs: const [],
  );

  @override
  Future<bool> buyConsumable({
    required PurchaseParam purchaseParam,
    bool autoConsume = true,
  }) async => true;
}
