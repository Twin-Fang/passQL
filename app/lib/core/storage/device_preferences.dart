import 'package:shared_preferences/shared_preferences.dart';

/// 기기 단위 일반 저장소(SharedPreferences) 공통 지점: 계정과 무관한 기기 설정·기록
/// 키는 StorageKeys 에서만. 토큰·회원 정보는 두지 않음 (보안 저장소 TokenStore)
abstract final class DevicePreferences {
  static Future<int?> readInt(String key) async => (await _open()).getInt(key);

  static Future<String?> readString(String key) async =>
      (await _open()).getString(key);

  static Future<bool?> readBool(String key) async =>
      (await _open()).getBool(key);

  static Future<void> writeInt(String key, int value) async {
    await (await _open()).setInt(key, value);
  }

  static Future<void> writeString(String key, String value) async {
    await (await _open()).setString(key, value);
  }

  static Future<void> writeBool(String key, bool value) async {
    await (await _open()).setBool(key, value);
  }

  /// 저장된 키 전체 (접두사로 묶인 값을 옮길 때)
  static Future<Set<String>> readKeys() async => (await _open()).getKeys();

  /// 다른 엔진(isolate)이 쓴 값 다시 읽기 (SDK 가 isolate 별로 캐시)
  static Future<void> reload() async => (await _open()).reload();

  static Future<void> remove(String key) async {
    await (await _open()).remove(key);
  }

  // SDK 가 인스턴스를 캐시 > 호출마다 열어도 디스크 재읽기 없음
  static Future<SharedPreferences> _open() => SharedPreferences.getInstance();
}
