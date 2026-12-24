/// 컴포넌트 크기 토큰: 버튼·바·행 높이, 아이콘 타일, 흐림, 헤어라인.
abstract final class PassqlSize {
  static const double buttonLarge = 50;
  static const double buttonRegular = 44;
  static const double buttonSmall = 34;
  static const double segmentedControlSegment =
      36; // 세그먼트 알약 높이 (트랙 위아래 여백 4씩 더해 누르는 영역 44, #726)
  static const double tabBar =
      50; // 아이콘 + 라벨 탭 바, 내용은 세로 가운데 > 위아래 여백 같음: 아이콘 24 + 간격 2 + 라벨 12 = 38 > 여백 6씩, 글자 배율 상한 1.4 에서 3.6씩 (#810)
  static const double navBar = 44;
  static const double bottomStrip =
      44; // 탭 바 아래 한 줄 띠 (광고, #527). 띠 전체가 터치 영역이라 최소 터치 높이와 같게
  static const double rowMin = 44; // Apple 최소 터치 영역
  static const double communityImageThumbnail = 112; // 의견 타일 첨부 썸네일 한 변
  static const double communityImageDraftPreview = 72; // 작성 시트 첨부 미리보기 한 변
  static const double communityImageRemoveBadge = 24; // 미리보기 제거(X) 원
  static const double minTouchTarget = 44; // 아이콘 버튼 탭 영역 (Apple HIG 최소)
  static const double progressBarHeight = 4;
  static const double choiceKeyBadge = 24; // 선택지 키(A·B·C·D) 원
  static const double avatar = 40; // 설정 프로필 이니셜 원 (카드 높이를 줄이려고 52 > 40, #687)
  static const double communityAvatar =
      36; // 의견 타일 닉네임 첫 글자 원 (24 > 32 > 36, #741)
  static const double scoreRing = 168; // 결과 점수 고리 지름
  static const double scoreRingStroke = 12;
  static const double scoreRingCompact = 68; // 개념 결과 머리의 작은 고리 (제목 옆, #764)
  static const double scoreRingCompactStroke = 7;
  static const double scoreRingMini = 22; // 머리가 접혔을 때 제목 옆 고리
  static const double scoreRingMiniStroke = 4;
  // 홈 합격 준비도 (#972): 링 하나 지름·두께, 오른쪽 지표 막대 높이
  static const double readinessRing = 132;
  static const double readinessRingStroke = 16;
  static const double readinessMetricBarHeight = 8;
  // 난이도 가로 3칸 띠 한 칸 폭·두께 (납작한 둥근 막대, 칸 사이 hairlineGap, #1147)
  static const double difficultySegmentWidth = 10;
  static const double difficultySegmentHeight = 4;
  static const double unitSegmentHeight = 6; // 단원 진행 칸 막대 (개념 하나 = 칸 하나)
  static const double segmentedProgressHeight =
      8; // 풀이 상단 칸 진행 바 (문제 하나 = 칸 하나, #999)
  static const double rewardGaugeHeight =
      12; // 보상 창 오늘 크레딧 게이지 (기본·보너스 구간, #999)
  static const double loginLogoHeight = 44;
  static const double footerLogoHeight = 20;
  static const double navBarLogoHeight =
      24; // 홈 상단 바 워드마크 (바 높이 44 안, 종 아이콘과 시각 무게 맞춤)
  // 오픈소스 라이선스 화면 상단 로고 높이
  static const double licensePageLogoHeight = 32;
  static const double messageSlotHeight =
      28; // 입력 아래 안내·오류 문구 자리 최소 높이 (PassqlMessageSlot, 긴 문구는 늘어남)
  static const double mockExamRoundBadge = 44; // 모의고사 회차 번호 배지 한 변 (숫자 + "회")
  static const double mockExamRoundLockBadge = 18; // 잠긴 회차 배지 모서리 자물쇠 원
  static const double mockExamRoundProgressWidth =
      56; // 풀이 중 회차 진행 막대 폭 ("23/50" 글자 폭 정도)
  // 시험 일정 (#991): 가로 단계 점·진행선, 세로 타임라인 점(시험은 한 단계 크게)·날짜 칸 폭("10.12" 굵은 글자 폭)
  static const double examStepDot = 14;
  static const double examStepLine = 2;
  static const double examTimelineDot = 12;
  static const double examTimelineExamDot = 14;
  static const double examTimelineDateColumn = 40;
  static const double examPhaseDot = 6; // 단계 칩 앞 깜빡이는 점
  // 가답안·가채점 (#1075)
  static const double examAnswerOmrBubble = 44; // OMR 보기 동그라미 (손가락 터치 최소 영역)
  static const double examAnswerNumberColumn = 32; // OMR·가답안 행 앞 문항 번호 칸
  // OX 퀴즈 O·X 큰 버튼 높이 (#1083)
  static const double oxQuizAnswerButtonHeight = 88;
  static const double examAnswerCutLineWidth = 2; // 점수 막대 위 과락선·합격선 두께
  static const double examAnswerCutLineOverhang =
      3; // 과락 눈금이 얇은 과목 막대 위아래로 삐져나오는 길이
  static const double examAnswerTallyLabelWidth =
      80; // 보기별 득표 줄 오른쪽 `100% | 1234` 칸
  static const double examAnswerShareCardWidth =
      320; // 공유 이미지 카드 폭 (논리 픽셀, 3배로 저장)
  static const double iconTile = 29;
  static const double iconTileCompact = 26; // 구간 제목 앞 타일 (행 타일보다 한 단계 작게, #726)
  static const double blurSigma = 20;
  static const double lockedPreviewBlurSigma =
      5; // 잠금 미리보기: 글자 모양은 보이되 읽히지 않는 정도
  static const double lockedPreviewPeekHeight =
      220; // 잠금화면 흐린 상세 해설: 위쪽만 살짝 보이는 높이
  static const double lockedPreviewMinHeight =
      132; // 잠금 미리보기: 가운데 문구 + 알약 버튼이 들어갈 최소 높이
  static const double hairline = 1;
  static const double floatingPanelEdge =
      1; // 내용 위에 떠 있는 판 아래 경계 (다크 검정 바탕에서도 끝이 보이게, 펼친 지문)
  static const double floatingPanelFadeHeight =
      32; // 떠 있는 판 안 스크롤 내용 아래 끝 페이드 (더 있음 표시)
  static const double notificationBadge =
      18; // 안 읽은 개수 배지 높이·한 자리 지름 (PassqlCountBadge)
  static const double badgeDot = 6; // 배지 앞 색 점
  static const double unreadDot = 8; // 알림 항목 앞 안 읽음 점
  static const double sheetHeroCircle = 64; // 안내 시트 맨 위 대표 아이콘 원
  static const double welcomeIllustration =
      168; // 환영 안내 3D 일러스트 (assets 1x 크기와 같음)

  // 로딩 표시 반지름 3단계: 버튼·행 안, 섹션·시트, 화면 잠금
  static const double loadingIndicatorInlineRadius = 10;
  static const double loadingIndicatorSectionRadius = 12;
  static const double loadingIndicatorBlockingRadius = 14;

  // SQLD 역대 통계 차트 (#1077): 그림 영역 높이, 합격률 선 굵기·점 반지름, 과목 비중 막대 높이
  static const double examStatisticsChartHeight = 180;
  static const double examStatisticsLineStroke = 2.5;
  static const double examStatisticsPointRadius = 3.5;

  // 문제 그림 최대 폭 (태블릿에서 그림이 지나치게 커지지 않게, #1132)
  static const double questionFigureMaxWidth = 520;
  static const double examSubjectShareBarHeight = 12;
}
