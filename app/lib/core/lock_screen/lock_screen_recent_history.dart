import '../storage/device_preferences.dart';

/// 잠금화면에 최근 보인 항목 (#1308): 며칠 안에 같은 문제·카드가 다시 나오지 않게 서버에 제외 목록으로 보냄
abstract final class LockScreenRecentHistory {
  // 보관 개수 (하루 표시 몇 번이어도 며칠은 겹치지 않는 크기)
  static const int maximumItemCount = 30;

  // 저장 구분자 (uuid·카드 키에는 쉼표가 없음)
  static const String _delimiter = ',';

  static Future<List<String>> read(String storageKey) async {
    final saved = await DevicePreferences.readString(storageKey);
    if (saved == null || saved.isEmpty) return const [];
    return saved.split(_delimiter);
  }

  /// 맨 앞에 추가 > 중복 제거 > 오래된 것 버림
  static Future<void> add(String storageKey, String item) async {
    final items = [
      item,
      ...(await read(storageKey)).where((saved) => saved != item),
    ];
    await DevicePreferences.writeString(
      storageKey,
      items.take(maximumItemCount).join(_delimiter),
    );
  }
}
