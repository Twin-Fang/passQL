import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notification/notification_permission_prompt_result.dart';
import 'analytics_event_names.dart';

/// 분석 수집 저수준 전송: 이벤트, 화면 조회, 회원 식별자
/// 기본은 아무것도 하지 않는 구현 > main 에서 Firebase 구현으로 교체 (테스트는 Firebase 없이 동작)
abstract class AnalyticsBackend {
  const AnalyticsBackend();

  Future<void> logEvent(String eventName, Map<String, Object> parameters);

  Future<void> logScreenView(String screenName);

  /// null 이면 해제 (회원 UUID 만)
  Future<void> setMemberIdentifier(String? memberUuid);
}

/// 수집하지 않는 구현 (테스트·Firebase 초기화 전)
class NoopAnalyticsBackend extends AnalyticsBackend {
  const NoopAnalyticsBackend();

  @override
  Future<void> logEvent(
    String eventName,
    Map<String, Object> parameters,
  ) async {}

  @override
  Future<void> logScreenView(String screenName) async {}

  @override
  Future<void> setMemberIdentifier(String? memberUuid) async {}
}

/// 앱 분석 공통 지점: 핵심 이벤트 12종·화면 조회·회원 식별자 기록
/// 이벤트 이름·파라미터는 [AnalyticsEventNames]·[AnalyticsParameterNames] 한 곳에서만 씀
class AppAnalytics {
  const AppAnalytics(this._backend);

  final AnalyticsBackend _backend;

  /// 앱 전역 분석기. 라우터처럼 ref 가 없는 곳도 이 값을 씀
  static AppAnalytics current = const AppAnalytics(NoopAnalyticsBackend());

  /// 로그인 완료. [loginMethod]: google, apple
  Future<void> logLoginCompleted(String loginMethod) => _backend.logEvent(
    AnalyticsEventNames.login,
    {AnalyticsParameterNames.method: loginMethod},
  );

  /// 로그인 버튼 누름. [loginMethod]: google, apple, kakao, naver, github
  Future<void> logLoginStarted(String loginMethod) => _backend.logEvent(
    AnalyticsEventNames.loginStarted,
    {AnalyticsParameterNames.method: loginMethod},
  );

  /// 로그인이 끝나지 않음. [outcomeName]: cancelled, failed
  Future<void> logLoginNotCompleted({
    required String loginMethod,
    required String outcomeName,
  }) => _backend.logEvent(AnalyticsEventNames.loginNotCompleted, {
    AnalyticsParameterNames.method: loginMethod,
    AnalyticsParameterNames.outcome: outcomeName,
  });

  /// 문제 답안 제출 결과 (토픽 이름은 알 때만)
  Future<void> logAnswerSubmitted({
    required bool isCorrect,
    String? topicName,
  }) => _backend.logEvent(AnalyticsEventNames.answerSubmitted, {
    AnalyticsParameterNames.isCorrect: isCorrect ? 1 : 0,
    AnalyticsParameterNames.topicName: ?topicName,
  });

  Future<void> logDailySetCompleted({
    required int correctCount,
    required int questionCount,
  }) => _backend.logEvent(AnalyticsEventNames.dailySetCompleted, {
    AnalyticsParameterNames.correctCount: correctCount,
    AnalyticsParameterNames.questionCount: questionCount,
  });

  Future<void> logChapterCompleted({
    required String topicCode,
    required int correctCount,
    required int questionCount,
  }) => _backend.logEvent(AnalyticsEventNames.chapterCompleted, {
    AnalyticsParameterNames.topicCode: topicCode,
    AnalyticsParameterNames.correctCount: correctCount,
    AnalyticsParameterNames.questionCount: questionCount,
  });

  Future<void> logWrongNotesOpened() =>
      _backend.logEvent(AnalyticsEventNames.wrongNotesOpened, const {});

  /// 건의 전송 성공 (본문은 보내지 않음)
  Future<void> logFeedbackSent() =>
      _backend.logEvent(AnalyticsEventNames.feedbackSent, const {});

  /// 문제 신고 성공 (사유·상세 내용은 보내지 않음)
  Future<void> logQuestionReported() =>
      _backend.logEvent(AnalyticsEventNames.questionReported, const {});

  /// AI 해설 요청. [isErrorExplanation] true: SQL 실행 오류, false: 오답
  Future<void> logAiExplanationRequested({required bool isErrorExplanation}) =>
      _backend.logEvent(AnalyticsEventNames.aiExplanationRequested, {
        AnalyticsParameterNames.explanationType: isErrorExplanation
            ? _sqlErrorExplanationType
            : _wrongAnswerExplanationType,
      });

  /// 알림함 열림. [tabName]: general, notice
  Future<void> logNotificationInboxOpened(String tabName) => _backend.logEvent(
    AnalyticsEventNames.notificationInboxOpened,
    {AnalyticsParameterNames.inboxTab: tabName},
  );

  /// 알림함 항목 열림 (제목·본문은 보내지 않음)
  Future<void> logNotificationItemOpened(String notificationType) =>
      _backend.logEvent(AnalyticsEventNames.notificationItemOpened, {
        AnalyticsParameterNames.notificationType: notificationType,
      });

  /// 알림 권한 안내 결과: accepted, later, denied
  Future<void> logNotificationPermissionPrompt(
    NotificationPermissionPromptResult promptResult,
  ) => _backend.logEvent(AnalyticsEventNames.notificationPermissionPrompt, {
    AnalyticsParameterNames.promptResult: promptResult.name,
  });

  /// 스토어 평가 시스템 창 요청 (실제 노출 여부는 OS 가 정해 알 수 없음). [triggerName]: daily_set, mock_exam
  Future<void> logStoreReviewRequested(String triggerName) => _backend.logEvent(
    AnalyticsEventNames.storeReviewRequested,
    {AnalyticsParameterNames.reviewTrigger: triggerName},
  );

  /// 이용권 시트 열림 (구매 흐름 첫 단계, #971). [source]: 진입점 (sql_execute 등, 없으면 생략)
  Future<void> logPassSheetOpened({
    required bool isExtending,
    String? source,
  }) => _backend.logEvent(AnalyticsEventNames.passSheetOpened, {
    AnalyticsParameterNames.isExtending: isExtending ? 1 : 0,
    AnalyticsParameterNames.source: ?source,
  });

  /// 이용권 카드 선택
  Future<void> logPassOptionSelected(String productId) => _backend.logEvent(
    AnalyticsEventNames.passOptionSelected,
    {AnalyticsParameterNames.productId: productId},
  );

  /// 구매 버튼 누름 (스토어 결제 창 띄우기 직전)
  Future<void> logPassPurchaseStarted(String productId) => _backend.logEvent(
    AnalyticsEventNames.passPurchaseStarted,
    {AnalyticsParameterNames.productId: productId},
  );

  /// 이용권 시트에서 가격을 못 읽음 (구매 버튼 꺼짐)
  Future<void> logPassPriceUnavailable() =>
      _backend.logEvent(AnalyticsEventNames.passPriceUnavailable, const {});

  /// 결제 결과. [outcomeName]: success, pending, cancelled, failed, unavailable
  Future<void> logPassPurchaseResult({
    required String productId,
    required String outcomeName,
  }) => _backend.logEvent(AnalyticsEventNames.passPurchaseResult, {
    AnalyticsParameterNames.productId: productId,
    AnalyticsParameterNames.outcome: outcomeName,
  });

  /// 문제 더 받기(한도) 시트 열림
  Future<void> logDailyLimitSheetOpened() =>
      _backend.logEvent(AnalyticsEventNames.dailyLimitSheetOpened, const {});

  /// 광고 보너스 결과. [outcomeName]: rewarded, dismissedWithoutReward, unavailable
  Future<void> logAdBonusResult(String outcomeName) => _backend.logEvent(
    AnalyticsEventNames.adBonusResult,
    {AnalyticsParameterNames.outcome: outcomeName},
  );

  /// 잠금화면 소개 시트 노출
  Future<void> logLockScreenIntroShown() =>
      _backend.logEvent(AnalyticsEventNames.lockScreenIntroShown, const {});

  /// 잠금화면 미리보기 풀이 (로컬 채점)
  Future<void> logLockScreenPreviewAnswered({required bool isCorrect}) =>
      _backend.logEvent(AnalyticsEventNames.lockScreenPreviewAnswered, {
        AnalyticsParameterNames.isCorrect: isCorrect ? 1 : 0,
      });

  /// 잠금화면 켜짐
  Future<void> logLockScreenEnabled() =>
      _backend.logEvent(AnalyticsEventNames.lockScreenEnabled, const {});

  /// 권한 단계 확인 결과. [stepName]: overlay, notification, battery, samsung_power
  Future<void> logLockScreenPermissionStep({
    required String stepName,
    required bool isGranted,
  }) => _backend.logEvent(AnalyticsEventNames.lockScreenPermissionStep, {
    AnalyticsParameterNames.permissionStep: stepName,
    AnalyticsParameterNames.isGranted: isGranted ? 1 : 0,
  });

  /// 잠금화면 문제 표시. [tierName]: free, pro
  Future<void> logLockScreenQuestionShown(String tierName) => _backend.logEvent(
    AnalyticsEventNames.lockScreenQuestionShown,
    {AnalyticsParameterNames.tier: tierName},
  );

  /// 잠금화면 문제 채점 결과
  Future<void> logLockScreenAnswered({required bool isCorrect}) =>
      _backend.logEvent(AnalyticsEventNames.lockScreenAnswered, {
        AnalyticsParameterNames.isCorrect: isCorrect ? 1 : 0,
      });

  /// 잠금화면 닫기 (닫기 버튼·잠금 해제)
  Future<void> logLockScreenDismissed() =>
      _backend.logEvent(AnalyticsEventNames.lockScreenDismissed, const {});

  /// 잠금화면 크레딧 소진 화면 노출
  Future<void> logLockScreenExhaustedShown() =>
      _backend.logEvent(AnalyticsEventNames.lockScreenExhaustedShown, const {});

  Future<void> logScreenView(String screenName) =>
      _backend.logScreenView(screenName);

  Future<void> setMemberIdentifier(String? memberUuid) =>
      _backend.setMemberIdentifier(memberUuid);

  // explanation_type 값
  static const String _sqlErrorExplanationType = 'sql_error';
  static const String _wrongAnswerExplanationType = 'wrong_answer';
}

/// 화면·상태 코드용 분석기 (테스트는 가짜 backend 로 override)
final appAnalyticsProvider = Provider<AppAnalytics>(
  (ref) => AppAnalytics.current,
);
