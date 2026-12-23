/// Google 로그인 설정값: Android 가 ID 토큰을 요청할 웹 클라이언트 ID
abstract final class GoogleSignInConfig {
  // google-services.json 의 client_type 3 (APK 에 그대로 실리는 공개 값). Firebase 프로젝트를 바꾸면 함께 변경
  static const String androidServerClientId =
      '662424763183-9h0np54pnigv0d5f1u5otp9rmci70rvd.apps.googleusercontent.com';
}
