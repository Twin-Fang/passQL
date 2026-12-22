import '../../core/config/app_build_flavor.dart';
import '../../data/models/ox_quiz/ox_quiz_models.dart';
import '../../data/models/question/choice_item.dart';
import '../../data/models/question/question_detail.dart';
import 'lock_screen_question_state.dart';

/// 개발자 도구에서 잠금화면에 고정해 띄우는 상태 (#1308): 서버·크레딧과 무관한 예시 값
enum DevLockScreenState {
  question('question', '문제'),
  oxNew('ox-new', 'OX 새 카드'),
  oxReview('ox-review', 'OX 복습'),
  exhausted('exhausted', '크레딧 없음'),
  loadFailed('load-failed', '받기 실패');

  const DevLockScreenState(this.storageName, this.label);

  /// 저장 값·도구 식별자 (자동화가 좌표 없이 누름)
  final String storageName;

  /// 개발자 도구 표시 이름
  final String label;

  static DevLockScreenState? fromStorageName(String? storageName) {
    if (!AppBuildFlavor.canUseDevTools) return null;
    for (final state in values) {
      if (state.storageName == storageName) return state;
    }
    return null;
  }

  OxCardItem? get sampleOxCard => switch (this) {
    DevLockScreenState.oxNew => _sampleCard(null),
    DevLockScreenState.oxReview => _sampleCard(2),
    _ => null,
  };

  LockScreenQuestionState toQuestionState() => switch (this) {
    DevLockScreenState.question => const LockScreenQuestionState(
      phase: LockScreenPhase.question,
      question: _sampleQuestion,
      choiceSetId: 'dev-sample',
      choices: _sampleChoices,
    ),
    DevLockScreenState.oxNew || DevLockScreenState.oxReview =>
      const LockScreenQuestionState(phase: LockScreenPhase.oxCard),
    DevLockScreenState.exhausted => const LockScreenQuestionState(
      phase: LockScreenPhase.exhausted,
    ),
    DevLockScreenState.loadFailed => const LockScreenQuestionState(
      phase: LockScreenPhase.loadFailed,
      loadFailureMessage: '문제를 불러오지 못했어요',
      canRetryLoad: true,
    ),
  };

  static OxCardItem _sampleCard(int? box) => OxCardItem(
    cardKey: 'dev-sample',
    conceptUuid: 'dev-sample',
    conceptTitle: 'NULL',
    topicName: 'SQL 기본',
    statement: 'NULL 과 0 은 같은 값이다',
    isTrue: false,
    reason: 'NULL 은 값이 없다는 뜻이라 0 과 달라요',
    box: box,
  );

  static const QuestionDetail _sampleQuestion = QuestionDetail(
    questionUuid: 'dev-sample',
    topicName: 'SQL 기본',
    difficulty: 1,
    executionMode: 'CONCEPT_ONLY',
    stem: 'DDL에 해당하지 않는 것은?',
  );
  static const List<ChoiceItem> _sampleChoices = [
    ChoiceItem(key: 'A', kind: 'TEXT', body: 'CREATE'),
    ChoiceItem(key: 'B', kind: 'TEXT', body: 'ALTER'),
    ChoiceItem(key: 'C', kind: 'TEXT', body: 'TRUNCATE'),
    ChoiceItem(key: 'D', kind: 'TEXT', body: 'UPDATE'),
  ];
}
