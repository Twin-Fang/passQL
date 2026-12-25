import '../storage/device_preferences.dart';
import '../storage/storage_keys.dart';

/// 모의고사 학습 모드 기기 진도 (#1084): 회차별 푼 문항 정답 여부, 끝낸 회차 목록
/// 기기에 회원별로 저장 (다른 기기·재설치는 처음부터)
abstract final class MockExamStudyProgressStore {
  // 정답 여부 문자 2개: 정답, 오답
  static const String _correctMark = '1';
  static const String _wrongMark = '0';
  // 끝낸 회차 uuid 구분자
  static const String _roundUuidDelimiter = ',';
  // 회원 구분 키 표시: 진도 키에 이것이 없으면 옛 키
  static const String _memberKeyMarker = 'member_';

  /// 회차 진도 > 앞에서부터 푼 문항 정답 여부 (없으면 빈 목록)
  static Future<List<bool>> readCorrectness(
    String memberUuid,
    String roundUuid,
  ) async {
    await _adoptLegacyProgress(memberUuid);
    final savedMarks = await DevicePreferences.readString(
      _progressKey(memberUuid, roundUuid),
    );
    if (savedMarks == null) return const [];
    return [for (final mark in savedMarks.split('')) mark == _correctMark];
  }

  /// 풀이마다 진도 저장 (지금까지 푼 문항 정답 여부 전체)
  static Future<void> saveCorrectness(
    String memberUuid,
    String roundUuid,
    List<bool> correctness,
  ) => DevicePreferences.writeString(
    _progressKey(memberUuid, roundUuid),
    correctness
        .map((isCorrect) => isCorrect ? _correctMark : _wrongMark)
        .join(),
  );

  /// 50문항 끝: 진도 지움(다음엔 처음부터) > 끝낸 회차 목록에 추가
  static Future<void> markCompleted(String memberUuid, String roundUuid) async {
    await DevicePreferences.remove(_progressKey(memberUuid, roundUuid));
    final completedRoundUuids = await readCompletedRoundUuids(memberUuid);
    if (completedRoundUuids.contains(roundUuid)) return;
    await DevicePreferences.writeString(
      _completedKey(memberUuid),
      {...completedRoundUuids, roundUuid}.join(_roundUuidDelimiter),
    );
  }

  /// 학습 모드로 끝낸 회차 uuid 목록
  static Future<Set<String>> readCompletedRoundUuids(String memberUuid) async {
    await _adoptLegacyProgress(memberUuid);
    final saved = await DevicePreferences.readString(_completedKey(memberUuid));
    if (saved == null || saved.isEmpty) return const {};
    return saved.split(_roundUuidDelimiter).toSet();
  }

  /// 옛 키(회원 구분 없음) > 지금 회원 키로 한 번에 옮김 (다음 회원에게 남지 않게)
  static Future<void> _adoptLegacyProgress(String memberUuid) async {
    const prefix = StorageKeys.mockExamStudyProgressPrefix;
    for (final key in await DevicePreferences.readKeys()) {
      final isLegacyProgressKey =
          key.startsWith(prefix) &&
          !key.startsWith('$prefix$_memberKeyMarker') &&
          !key.startsWith(StorageKeys.mockExamStudyCompletedRoundUuids);
      if (isLegacyProgressKey) {
        final roundUuid = key.substring(prefix.length);
        await _moveValue(key, _progressKey(memberUuid, roundUuid));
      }
    }
    await _moveValue(
      StorageKeys.mockExamStudyCompletedRoundUuids,
      _completedKey(memberUuid),
    );
  }

  static Future<void> _moveValue(String fromKey, String toKey) async {
    final value = await DevicePreferences.readString(fromKey);
    if (value == null) return;
    await DevicePreferences.writeString(toKey, value);
    await DevicePreferences.remove(fromKey);
  }

  static String _progressKey(String memberUuid, String roundUuid) =>
      '${StorageKeys.mockExamStudyProgressPrefix}$_memberKeyMarker${memberUuid}_$roundUuid';

  static String _completedKey(String memberUuid) =>
      '${StorageKeys.mockExamStudyCompletedRoundUuids}_$memberUuid';
}
