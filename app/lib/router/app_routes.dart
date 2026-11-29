/// 앱 내 모든 라우트 경로 상수.
///
/// 문자열 경로를 직접 사용하는 대신 이 클래스를 참조한다 — 오타 방지.
/// 화면 코드의 경로 문자열 직접 사용은 test/architecture 규칙 테스트가 막는다.
abstract final class AppRoutes {
  // 경로·쿼리 파라미터 이름 (라우터 정의 <-> 화면 읽기 공통)
  static const String legalTypeParameter = 'type';
  static const String questionUuidParameter = 'questionUuid';
  static const String noticeUuidParameter = 'noticeUuid';
  static const String topicUuidParameter = 'topicUuid';
  static const String conceptUuidParameter = 'conceptUuid';
  static const String mockExamRoundUuidParameter = 'roundUuid';
  static const String mockExamAttemptUuidParameter = 'attemptUuid';
  static const String mockExamQuestionNumberQuery = 'number';
  // 해설 처음 필터: true 면 틀린 문항만 (#1197)
  static const String mockExamWrongOnlyQuery = 'wrongOnly';
  static const String examAnswerCertTypeParameter = 'certType';
  static const String examAnswerRoundParameter = 'round';
  // 커뮤니티 피드 시작 탭 (값은 CommunityFeedSource.serverValue)
  static const String communitySourceQuery = 'source';
  static const String topicCodeQuery = 'topic';
  static const String topicNameQuery = 'topicName';
  static const String conceptTitleQuery = 'title';
  // 최신 출제 경향 문제만 풀기 (값 'true', #523)
  static const String latestTrendQuery = 'latestTrend';
  static const String latestTrendQueryValue = 'true';
  // 문제 탭 보기 (값은 QuestionsTabView.queryValue)
  static const String questionsViewQuery = 'view';
  // 문제 상세 진입 경로: 오답 노트 다시 풀기면 보기 방식 칩 숨김 (#907)
  static const String questionEntryQuery = 'entry';
  static const String wrongNoteEntryQueryValue = 'wrong-note';

  // 인증
  static const String login = '/login';

  /// 약관 경로 접두사. 로그인 전에도 접근할 수 있어 redirect 예외 판정에 쓴다.
  static const String legalPrefix = '/legal/';

  /// 라우터 정의용 약관 경로 패턴: /legal/:type
  static const String legalPattern = '$legalPrefix:$legalTypeParameter';

  /// 약관 열람. [type] 은 LegalType.serverValue. 로그인 전에도 접근할 수 있다.
  static String legal(String type) => '$legalPrefix$type';

  // 앱 시작 차단 화면 (점검·강제 업데이트, 로그인 여부와 무관)
  static const String forceUpdate = '/force-update';
  static const String maintenance = '/maintenance';

  // 탭 루트
  static const String home = '/home';
  static const String concepts = '/concepts';
  static const String questions = '/questions';
  static const String stats = '/stats';
  static const String settings = '/settings';

  /// 문제 탭을 [viewQueryValue] 보기로 열기: /questions?view=VALUE
  static String questionsOf(String viewQueryValue) =>
      '$questions?$questionsViewQuery=$viewQueryValue';

  /// 하단 탭 순서(홈·개념·문제·토론·프로필). 탭 인덱스 <-> 경로 변환 기준
  /// 프로필 탭은 [stats] 경로, 설정은 톱니바퀴로 여는 푸시 화면(탭 아님)
  /// 개념 탭은 이용 가능할 때만 보이지만 브랜치 순서는 고정 (#577)
  static const List<String> tabRoots = [
    home,
    concepts,
    questions,
    community,
    stats,
  ];

  // 개념 학습 (#577)
  /// 라우터 정의용 단원 상세 경로 패턴: /concept-topics/:topicUuid
  static const String conceptTopicPattern =
      '/concept-topics/:$topicUuidParameter';

  /// 단원 상세(개념 목록). 개념 탭에서 진입
  static String conceptTopic(String topicUuid) => '/concept-topics/$topicUuid';

  /// 라우터 정의용 개념 학습 경로 패턴: /concept-study/:conceptUuid
  static const String conceptStudyPattern =
      '/concept-study/:$conceptUuidParameter';

  /// 개념 학습(읽기·풀기). 단원 상세·이어서 학습에서 진입
  static String conceptStudy(String conceptUuid) =>
      '/concept-study/$conceptUuid';

  /// 라우터 정의용 개념 관련 문제 경로 패턴: /concept-study/:conceptUuid/related?title=제목
  static const String conceptRelatedPattern =
      '/concept-study/:$conceptUuidParameter/related';

  /// 개념 관련 문제 풀이. 개념 풀기 결과에서 진입 (제목은 풀이 화면 앱바용)
  static String conceptRelated(String conceptUuid, String conceptTitle) => Uri(
    path: '/concept-study/$conceptUuid/related',
    queryParameters: {conceptTitleQuery: conceptTitle},
  ).toString();

  // 설정 서브 라우트
  /// 건의사항 작성/내역.
  static const String feedback = '/settings/feedback';

  static const String wrongNotes = '/settings/wrong-notes';

  /// 오답 다시 풀기 풀이 (#1081). 오답 노트 상단 버튼에서 진입, subject 쿼리: 과목 서버 값(없으면 전체)
  static const String wrongNoteRetrySet = '/settings/wrong-notes/retry';

  /// 과목 필터 쿼리 키 (값은 서버 MockExamSubject 이름)
  static const String subjectQuery = 'subject';

  /// 오답 다시 풀기 진입: /settings/wrong-notes/retry(?subject=SUBJECT_ONE)
  static String wrongNoteRetrySetOf(String? subjectQueryValue) => Uri(
    path: wrongNoteRetrySet,
    queryParameters: subjectQueryValue == null
        ? null
        : {subjectQuery: subjectQueryValue},
  ).toString();

  /// 차단한 사용자 관리 (#525). 설정에서 진입
  static const String blockedMembers = '/settings/blocked-members';

  /// 앱 정보: 버전, 빌드 번호, 사업자 정보, 오픈소스 라이선스 (#658). 설정 > 정보에서 진입
  static const String appInfo = '/settings/app-info';

  /// 계정·이용권 관리 (#816). 프로필 계정 줄 `관리`·프로모션 코드 행에서 진입
  static const String account = '/account';

  /// 크레딧 내역: 날짜별 받은·쓴 크레딧 (#974). 프로필 오늘 크레딧 `내역`에서 진입
  static const String creditHistory = '/account/credit-history';

  /// 오답률 TOP 30 목록 (#1080). 문제 탭 오답률 TOP 행에서 진입 (/questions/:questionUuid 와 겹치지 않게 별도 경로)
  static const String hardestQuestions = '/hardest-questions';

  /// 오답률 TOP 한 번에 풀기 풀이. 오답률 TOP 화면 버튼에서 진입
  static const String hardestPractice = '/hardest-questions/practice';

  /// OX 퀴즈: 개념 바로 확인 문장 간격 반복 (#1083)
  static const String oxQuiz = '/ox-quiz';

  /// 즐겨찾기 목록 (#1082). 프로필 즐겨찾기 행에서 진입
  static const String bookmarks = '/bookmarks';

  /// 즐겨찾기 풀기 풀이 (무작위 최대 10문제). 즐겨찾기 화면 버튼에서 진입
  static const String bookmarkPractice = '/bookmarks/practice';

  /// 알림함 (알림·공지 탭). 홈 종 아이콘에서 진입
  static const String notificationInbox = '/notifications';

  // 공지 (#529)
  /// 공지 목록 (지난 공지 포함). 공지 상세·알림함 공지 탭에서 진입
  static const String notices = '/notices';

  /// 라우터 정의용 공지 상세 경로 패턴: /notices/:noticeUuid
  static const String noticeDetailPattern = '$notices/:$noticeUuidParameter';

  /// 공지 상세. 홈 공지 배너·알림함 공지 항목·공지 목록에서 진입
  static String noticeDetail(String noticeUuid) => '$notices/$noticeUuid';

  // 커뮤니티 (#525)
  /// 커뮤니티 피드 (뜨는 토론·최신 경향·내가 푼 문제·내 의견). 토론 탭 루트. 홈 '오늘의 토론'은 go 로 탭 전환
  static const String community = '/community';

  /// 피드를 '내 의견' 칩으로 열기 (탭 안에서 go)
  static const String communityMine = '$community?$communitySourceQuery=mine';

  /// 라우터 정의용 문제별 의견 경로 패턴: /community/questions/:questionUuid
  static const String communityQuestionPattern =
      '$community/questions/:$questionUuidParameter';

  /// 문제별 의견 목록. [questionUuid]는 문제 UUID
  static String communityQuestion(String questionUuid) =>
      '$community/questions/$questionUuid';

  // 데일리 세트
  /// 오늘의 세트 풀이.
  static const String dailySet = '/daily-set';

  /// 오늘의 세트를 온보딩에서 열었는지 알리는 쿼리 (첫 문제 배지·축하 화면)
  static const String dailySetOnboardingQuery = 'onboarding';

  /// 온보딩 마지막 장에서 여는 오늘의 세트.
  static const String dailySetFromOnboarding =
      '$dailySet?$dailySetOnboardingQuery=true';

  /// 오늘의 세트 결과.
  static const String dailySetResult = '/daily-set/result';

  /// 세트 결과에서 틀린 문제 차례로 다시 풀기 (#1035). questions 쿼리: 문제 uuid 쉼표 구분
  static const String dailySetRetry = '/daily-set/retry';

  /// 다시 풀 문제 uuid 목록 쿼리 키
  static const String dailySetRetryQuestionsQuery = 'questions';

  /// 다시 풀 문제 uuid 구분자
  static const String dailySetRetryQuestionDelimiter = ',';

  /// 틀린 문제 다시 풀기 진입: /daily-set/retry?questions=uuid1,uuid2
  static String dailySetRetryOf(List<String> questionUuids) =>
      '$dailySetRetry?$dailySetRetryQuestionsQuery='
      '${questionUuids.join(dailySetRetryQuestionDelimiter)}';

  // 온보딩
  /// 신규 가입자 온보딩 (탭 셸 밖, 알림 권한 안내가 끼어들지 않게).
  static const String onboarding = '/onboarding';

  /// 온보딩에서 들어온 첫 문제 뒤 축하. extra: OnboardingCelebrationArguments(마지막 문제였는지, 세트 문제 수)
  static const String onboardingCelebration = '/onboarding/celebration';

  // 잠금화면 문제 (#990, Android)
  /// 미리 풀어 보기 (권한 없이 앱 안에서 샘플 1문제). 소개 시트에서 진입
  static const String lockScreenPreview = '/lock-screen/preview';

  /// 켜기 권한 단계 (4단계). 미리 풀어 보기·설정 토글·"권한 필요" 행에서 진입
  static const String lockScreenPermission = '/lock-screen/permission';

  /// 리더보드.
  static const String leaderboard = '/leaderboard';

  // 문제 탭 서브 라우트
  /// 토픽 선택 후 챕터 플로우. topic(topicCode), topicName 쿼리 파라미터.
  static const String questionChapter = '/questions/chapter';

  /// 챕터 플로우 진입: /questions/chapter?topic=CODE&topicName=NAME(&latestTrend=true)
  static String questionChapterOf({
    required String topicCode,
    required String topicName,
    bool isLatestTrendOnly = false,
  }) =>
      '$questionChapter?$topicCodeQuery=$topicCode'
      '&$topicNameQuery=${Uri.encodeComponent(topicName)}'
      '${isLatestTrendOnly ? '&$latestTrendQuery=$latestTrendQueryValue' : ''}';

  /// 랜덤 풀기 풀이 (전 범위 이어 풀기, 홈·문제 탭에서 진입, #576·#963)
  static const String randomPractice = '/random-practice';

  /// 랜덤 풀기 그만두기 요약. 풀이 화면을 대신해 열림. extra: 이번에 푼 결과(ChapterSummary)
  static const String randomPracticeSummary = '/random-practice/summary';

  /// 옛 출제 경향 경로. 문제 탭 '최신 경향' 보기로 리다이렉트 (#523 > #574)
  static const String examTrend = '/exam-trend';

  // 풀스크린
  /// 라우터 정의용 문제 상세 경로 패턴: /questions/:questionUuid
  static const String questionDetailPattern =
      '$questions/:$questionUuidParameter';

  /// 문제 상세. [uuid]는 questionUuid.
  static String questionDetail(String uuid) => '$questions/$uuid';

  /// 오답 노트에서 다시 풀기: 문제 상세와 같은 화면, 보기 방식 칩 없음 (#907)
  static String wrongNoteRetry(String uuid) =>
      '${questionDetail(uuid)}?$questionEntryQuery=$wrongNoteEntryQueryValue';

  /// 상세 화면 아래 결과 하위 경로
  static const String resultSubPath = 'result';

  /// 결과 화면. [uuid]는 questionUuid.
  static String questionResult(String uuid) =>
      '${questionDetail(uuid)}/$resultSubPath';

  /// 챕터 결과. 챕터 화면을 대신해 열려 뒤로 가면 챕터 진입 전 화면(문제 목록)으로 돌아간다.
  static const String chapterResult = '/chapter-result';

  /// SQLD 시험 일정 (#991). 홈 D-day 배지·푸시 EXAM_SCHEDULE 에서 진입 (서버 PushLinkTarget.EXAM_SCHEDULE_APP_ROUTE 와 같은 값)
  static const String examSchedule = '/exam-schedule';

  /// SQLD 알아보기 (#1076, #1077): 시험 소개·역대 통계. 시험 일정 화면·홈 첫 방문 안내에서 진입
  static const String examGuide = '/exam-guide';

  // SQLD 모의고사 (#866)
  /// 회차 목록. 홈 모의고사 구간·문제 탭 모의고사 행에서 진입
  static const String mockExams = '/mock-exams';

  /// 회차 목록 처음 탭 쿼리 (#1078): past = 기출 복원 탭 (없으면 모의고사 탭)
  static const String mockExamTabQuery = 'tab';
  static const String mockExamPastTabQueryValue = 'past';

  /// 회차 목록 기출 복원 탭으로 열기. 학습 가이드 1·2단계에서 진입
  static const String mockExamsPastTab =
      '$mockExams?$mockExamTabQuery=$mockExamPastTabQueryValue';

  /// 학습 가이드 (#1078): 단계별 추천 순서와 바로가기. 홈·문제 탭·프로필에서 진입
  static const String studyGuide = '/study-guide';

  /// 라우터 정의용 시험 안내 경로 패턴: /mock-exams/rounds/:roundUuid
  static const String mockExamGuidePattern =
      '$mockExams/rounds/:$mockExamRoundUuidParameter';

  /// 시험 안내 (시작 확인). 회차 목록에서 진입
  static String mockExamGuide(String roundUuid) =>
      '$mockExams/rounds/$roundUuid';

  /// 라우터 정의용 학습 모드 경로 패턴: /mock-exams/rounds/:roundUuid/study (#1084)
  static const String mockExamStudyPattern = '$mockExamGuidePattern/study';

  /// 학습 모드 풀이 (extra: 회차 제목). 시험 안내에서 진입
  static String mockExamStudy(String roundUuid) =>
      '${mockExamGuide(roundUuid)}/study';

  /// 라우터 정의용 풀이 경로 패턴: /mock-exams/attempts/:attemptUuid
  static const String mockExamAttemptPattern =
      '$mockExams/attempts/:$mockExamAttemptUuidParameter';

  /// 풀이 (이어 풀기 포함). 시험 안내·회차 목록 이어 풀기 띠에서 진입
  static String mockExamAttempt(String attemptUuid) =>
      '$mockExams/attempts/$attemptUuid';

  /// 라우터 정의용 결과 경로 패턴: /mock-exams/attempts/:attemptUuid/result
  static const String mockExamResultPattern = '$mockExamAttemptPattern/result';

  /// 결과. 풀이 화면을 대신해 열림, 회차 목록·점수 추이에서도 진입
  static String mockExamResult(String attemptUuid) =>
      '${mockExamAttempt(attemptUuid)}/result';

  /// 라우터 정의용 문항 해설 경로 패턴: /mock-exams/attempts/:attemptUuid/review?number=N(&wrongOnly=true)
  static const String mockExamReviewPattern = '$mockExamAttemptPattern/review';

  /// 문항 해설. 결과 번호판에서 진입 ([questionNumber] 번부터)
  static String mockExamReview(String attemptUuid, int questionNumber) =>
      '${mockExamAttempt(attemptUuid)}/review?$mockExamQuestionNumberQuery=$questionNumber';

  /// 문항 해설 틀린 문항만 (첫 틀린 문항부터). 결과 처방 「틀린 문항 다시 보기」에서 진입 (#1197)
  static String mockExamWrongReview(String attemptUuid) =>
      '${mockExamAttempt(attemptUuid)}/review?$mockExamWrongOnlyQuery=true';

  // 회차별 가답안·OMR 가채점 (#1075)
  /// 라우터 정의용 경로 패턴: /exam-answers/:certType/:round
  static const String examAnswerPattern =
      '/exam-answers/:$examAnswerCertTypeParameter/:$examAnswerRoundParameter';

  /// 회차 가답안·내 가채점. 홈 가답안 구간에서 진입 ([certType] 은 서버 값 SQLD)
  static String examAnswer(String certType, int roundNumber) =>
      '/exam-answers/$certType/$roundNumber';
}
