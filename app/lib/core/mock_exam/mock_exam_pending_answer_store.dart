import 'dart:convert';

import '../logging/app_logger.dart';
import '../storage/device_preferences.dart';
import '../storage/storage_keys.dart';

/// 서버에 아직 저장 못 한 문항 답 1개 (선택 해제는 null)
typedef MockExamPendingAnswer = ({String? selectedChoiceKey, bool isFlagged});

/// 저장 못 한 모의고사 답 기기 보관 (#1340): 회원별 1건 = 응시 uuid + {문항 번호: 답}
/// 풀이 중 응시는 회원당 1개 > 지난 응시 기록은 다음 응시의 첫 쓰기가 덮어씀
/// 지우기는 저장된 응시가 같을 때만 (옛 응시의 늦은 응답·화면이 새 기록을 지우지 않게)
/// 저장소 실패는 경고 로그만 (풀이·서버 전송은 계속)
/// 읽고 고쳐 쓰는 작업은 한 줄로 세움 (늦게 끝난 저장이 새 답을 지우지 않게)
abstract final class MockExamPendingAnswerStore {
  // 저장 JSON 필드 이름
  static const String _attemptUuidField = 'attemptUuid';
  static const String _answersField = 'answers';
  static const String _choiceField = 'choice';
  static const String _flagField = 'flag';

  static Future<void> _lastOperation = Future.value();

  /// 응시의 남은 답 (없거나 다른 응시·깨진 값이면 빈 목록, 깨진 값은 삭제)
  static Future<Map<int, MockExamPendingAnswer>> read(
    String memberUuid,
    String attemptUuid,
  ) => _enqueue(() => _read(memberUuid, attemptUuid), fallback: {});

  static Future<void> put(
    String memberUuid,
    String attemptUuid,
    int questionNumber,
    MockExamPendingAnswer answer,
  ) => _enqueue(() async {
    final answers = await _read(memberUuid, attemptUuid);
    answers[questionNumber] = answer;
    await _write(memberUuid, attemptUuid, answers);
  }, fallback: null);

  /// 서버 저장 확인된 답만 삭제 (그 사이 바뀐 답은 남김)
  static Future<void> removeIfUnchanged(
    String memberUuid,
    String attemptUuid,
    int questionNumber,
    MockExamPendingAnswer savedAnswer,
  ) => _enqueue(() async {
    final answers = await _read(memberUuid, attemptUuid);
    if (answers[questionNumber] != savedAnswer) return;
    answers.remove(questionNumber);
    await _write(memberUuid, attemptUuid, answers);
  }, fallback: null);

  /// 채점 끝난 응시: 그 응시의 남은 기록만 삭제
  static Future<void> clear(String memberUuid, String attemptUuid) =>
      _enqueue(() async {
        final answers = await _read(memberUuid, attemptUuid);
        if (answers.isNotEmpty) {
          await DevicePreferences.remove(_key(memberUuid));
        }
      }, fallback: null);

  /// 앞 작업 뒤에 실행 (실패는 경고 로그 + 대체 값, 다음 작업을 막지 않음)
  static Future<T> _enqueue<T>(
    Future<T> Function() operation, {
    required T fallback,
  }) {
    final result = _lastOperation
        .then((_) => operation())
        .then(
          (value) => value,
          onError: (Object error) {
            AppLogger.warn(
              'mock exam',
              'pending answer store failed: ${error.runtimeType}',
            );
            return fallback;
          },
        );
    _lastOperation = result.then((_) {});
    return result;
  }

  static Future<Map<int, MockExamPendingAnswer>> _read(
    String memberUuid,
    String attemptUuid,
  ) async {
    final saved = await DevicePreferences.readString(_key(memberUuid));
    if (saved == null) return {};
    try {
      final record = jsonDecode(saved) as Map<String, dynamic>;
      if (record[_attemptUuidField] != attemptUuid) return {};
      final answers = record[_answersField] as Map<String, dynamic>;
      return {
        for (final entry in answers.entries)
          int.parse(entry.key): (
            selectedChoiceKey: entry.value[_choiceField] as String?,
            isFlagged: entry.value[_flagField] as bool,
          ),
      };
    } catch (_) {
      // 깨진 값은 다시 못 씀 > 삭제
      await DevicePreferences.remove(_key(memberUuid));
      return {};
    }
  }

  static Future<void> _write(
    String memberUuid,
    String attemptUuid,
    Map<int, MockExamPendingAnswer> answers,
  ) => answers.isEmpty
      ? DevicePreferences.remove(_key(memberUuid))
      : DevicePreferences.writeString(
          _key(memberUuid),
          jsonEncode({
            _attemptUuidField: attemptUuid,
            _answersField: {
              for (final entry in answers.entries)
                '${entry.key}': {
                  _choiceField: entry.value.selectedChoiceKey,
                  _flagField: entry.value.isFlagged,
                },
            },
          }),
        );

  static String _key(String memberUuid) =>
      '${StorageKeys.mockExamPendingAnswersPrefix}$memberUuid';
}
