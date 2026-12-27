import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/billing/app_store_dispose_request.dart';
import '../models/billing/app_store_dispose_response.dart';
import '../models/billing/app_store_verify_request.dart';
import '../models/billing/play_verify_request.dart';
import '../models/member/member_plan_response.dart';

part 'billing_api.g.dart';

@RestApi()
abstract class BillingApiClient {
  factory BillingApiClient(Dio dio, {String baseUrl}) = _BillingApiClient;

  /// Play 구매 확인: 서버가 검증 > 만료일 저장 > 소모 처리 후 새 등급을 돌려준다.
  @POST('/billing/play/verify')
  Future<MemberPlanResponse> verifyPlayPurchase(@Body() PlayVerifyRequest body);

  /// App Store 구매 확인: 서버가 서명 거래 검증 > 만료일 저장 후 새 등급을 돌려준다.
  @POST('/billing/app-store/verify')
  Future<MemberPlanResponse> verifyAppStorePurchase(
    @Body() AppStoreVerifyRequest body,
  );

  /// App Store 거래 정리 문의: 확인이 안 되는 남은 거래를 끝내도 되는지 (서버가 기록한 뒤에만 true)
  @POST('/billing/app-store/dispose')
  Future<AppStoreDisposeResponse> disposeAppStoreTransaction(
    @Body() AppStoreDisposeRequest body,
  );
}
