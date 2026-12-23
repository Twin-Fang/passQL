import 'dart:convert';

import '../../core/logging/app_logger.dart';
import '../../core/storage/device_preferences.dart';
import '../../core/storage/storage_keys.dart';
import '../../data/models/question/choice_item.dart';
import '../../data/models/question/submit_result.dart';

/// 잠금화면에서 채점한 1건: 문제, 고른 보기, 보인 순서의 보기, 채점 결과 (#1342)
/// 잠금 엔진이 저장 > 앱 엔진이 한 번 꺼내 문제 화면을 채점된 상태로 열기 (재제출·크레딧 사용 없음)
class LockScreenGradedSnapshot {
  const LockScreenGradedSnapshot({
    required this.questionUuid,
    required this.selectedKey,
    required this.choiceSetId,
    required this.choices,
    required this.result,
  });

  final String questionUuid;
  final String selectedKey;
  final String choiceSetId;
  final List<ChoiceItem> choices;
  final SubmitResult result;

  static const String _questionField = 'questionUuid';
  static const String _selectedField = 'selectedKey';
  static const String _choiceSetField = 'choiceSetId';
  static const String _choicesField = 'choices';
  static const String _resultField = 'result';

  /// 기기에 저장 (앱이 꺼져 있어도 남음)
  Future<void> save() => DevicePreferences.writeString(
    StorageKeys.lockScreenGradedSnapshot,
    jsonEncode({
      _questionField: questionUuid,
      _selectedField: selectedKey,
      _choiceSetField: choiceSetId,
      _choicesField: choices,
      _resultField: result,
    }),
  );

  /// 저장분을 꺼내고 지움. 없거나 다른 문제·깨진 값이면 null (일반 문제 화면)
  static Future<LockScreenGradedSnapshot?> take(String questionUuid) async {
    try {
      // 잠금 엔진이 쓴 값
      await DevicePreferences.reload();
      final saved = await DevicePreferences.readString(
        StorageKeys.lockScreenGradedSnapshot,
      );
      if (saved == null) return null;
      await DevicePreferences.remove(StorageKeys.lockScreenGradedSnapshot);
      final fields = jsonDecode(saved) as Map<String, dynamic>;
      if (fields[_questionField] != questionUuid) return null;
      final choiceSetId = fields[_choiceSetField] as String;
      return LockScreenGradedSnapshot(
        questionUuid: questionUuid,
        selectedKey: fields[_selectedField] as String,
        choiceSetId: choiceSetId,
        choices: [
          for (final choice in fields[_choicesField] as List<dynamic>)
            ChoiceItem.fromJson(choice as Map<String, dynamic>),
        ],
        // 세트 ID 는 채점 JSON 에 없어 다시 붙임 (해설 조회 키)
        result: SubmitResult.fromJson(
          fields[_resultField] as Map<String, dynamic>,
        ).copyWith(choiceSetUuid: choiceSetId),
      );
    } catch (error) {
      AppLogger.warn('lock screen', 'graded snapshot unreadable : $error');
      return null;
    }
  }
}
