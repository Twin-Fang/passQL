/// POST /billing/app-store/dispose 응답: 끝내도 되는지, 사유(REFUNDED, ACCOUNT_GONE, ALREADY_APPLIED)
/// 값이 없거나 모양이 다르면 끝내지 않음 (isFinishable = false)
class AppStoreDisposeResponse {
  const AppStoreDisposeResponse({this.isFinishable = false, this.reason});

  factory AppStoreDisposeResponse.fromJson(Map<String, dynamic> json) =>
      AppStoreDisposeResponse(
        isFinishable: json['isFinishable'] == true,
        reason: json['reason'] as String?,
      );

  final bool isFinishable;
  final String? reason;
}
