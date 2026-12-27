/// POST /billing/app-store/dispose 요청: StoreKit 2 서명 거래(JWS, 로그에 남기지 않음)
/// 필드 1개라 코드 생성 없이 직접 작성
class AppStoreDisposeRequest {
  const AppStoreDisposeRequest({required this.signedTransaction});

  final String signedTransaction;

  Map<String, dynamic> toJson() => {'signedTransaction': signedTransaction};
}
