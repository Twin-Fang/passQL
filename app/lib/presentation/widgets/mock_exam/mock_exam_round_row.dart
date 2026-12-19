import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/date_format.dart';
import '../../../core/utils/question_difficulty.dart';
import '../../../data/models/mock_exam/mock_exam_enums.dart';
import '../../../data/models/mock_exam/mock_exam_round_list.dart';
import '../../../router/app_routes.dart';
import '../../design/design.dart';
import '../../providers/mock_exam_providers.dart';
import '../common/app_toast.dart';
import '../pro/pro_offer_sheet.dart';

/// 회차 행 상태 5종 (첫 줄 표시 기준, 위에서부터 우선, freeRound = 무료 체험·무료 기출)
enum _RoundRowState { inProgress, attempted, locked, freeRound, notStarted }

/// 회차 행: 번호 배지 + 첫 줄(최고 점수·합격 글자 / 진행 / 미응시·학습 진도·무료·PRO) + 작은 둘째 줄 + 쉐브론
/// 기출 복원 회차(#1079)는 둘째 줄에 실제 회차·시험일, 무료 배지는 "무료"
/// 학습 모드 진도(#1184): 실전 기록 없으면 첫 줄, 있으면 둘째 줄 앞에 "학습 32/50"·"학습 완료"
/// 제목은 번호 배지와 겹쳐 화면에서 빼고 읽기 문구에만 둠
/// 탭: 풀이 중 > 이어 풀기, 시작·학습 가능 > 안내(학습 모드), 체험 소진·이용권 필요 > (지난 결과 있으면 결과) 아니면 이용권 안내, 다른 회차 풀이 중 > 안내 문구
class MockExamRoundRow extends ConsumerWidget {
  const MockExamRoundRow({
    super.key,
    required this.round,
    required this.rule,
    this.inProgressAttempt,
  });

  final MockExamRoundSummary round;
  final MockExamRule rule;

  /// 응답의 풀이 중 응시 (이 회차가 아니면 무시)
  final MockExamInProgressAttempt? inProgressAttempt;

  /// 묶음 구분선 들여쓰기: 행 좌우 여백 + 배지 + 배지 옆 간격 (제목 시작선에 맞춤)
  static const double separatorIndent =
      PassqlSpacing.md + PassqlSize.mockExamRoundBadge + PassqlSpacing.sm;

  static const String _notStartedText = '아직 안 풀었어요';

  /// 실전·학습 모두 막힘 (학습 가능 회차는 잠금 표시 안 함)
  bool get _isLocked =>
      !round.canStart &&
      !round.canStudy &&
      (round.startBlockReason == MockExamStartBlockReason.proRequired ||
          round.startBlockReason == MockExamStartBlockReason.freeTrialUsed);

  /// 이 회차의 풀이 중 응시 (목록 응답의 풀이 중 응시가 이 회차일 때만)
  MockExamInProgressAttempt? get _ownInProgressAttempt =>
      inProgressAttempt?.roundUuid == round.roundUuid
      ? inProgressAttempt
      : null;

  _RoundRowState get _state {
    if (_ownInProgressAttempt != null ||
        round.lastAttempt?.status == MockExamAttemptStatus.inProgress) {
      return _RoundRowState.inProgress;
    }
    if (round.bestScore != null) return _RoundRowState.attempted;
    if (_isLocked) return _RoundRowState.locked;
    if ((round.isFreeTrialRound || round.isFreePastExamRound) &&
        round.canStart) {
      return _RoundRowState.freeRound;
    }
    return _RoundRowState.notStarted;
  }

  /// 최고 기록 응시 판정 > 끝 상태 글자 (과락이면 사유 붙임, 판정 모르면 null)
  String? get _bestResultText {
    final isPassed = round.bestAttemptIsPassed;
    if (isPassed == null) return null;
    if (isPassed) return '합격';
    return round.bestAttemptFailReason == MockExamFailReason.subjectFail
        ? '불합격 | 과락'
        : '불합격';
  }

  /// 학습 모드 진도 > "학습 32/50"·"학습 완료" (진도 없으면 null, 이번 바퀴 진행이 완료보다 우선)
  String? _studyProgressTextOf(MockExamStudyProgress? studyProgress) {
    if (studyProgress == null) return null;
    if (studyProgress.answeredCount > 0) {
      return '학습 ${studyProgress.answeredCount}/${rule.questionCount}';
    }
    return studyProgress.isCompleted ? '학습 완료' : null;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = _state;
    final studyProgressText = _studyProgressTextOf(
      ref.watch(mockExamStudyProgressProvider(round.roundUuid)).valueOrNull,
    );
    // 실전 기록 없는 행: 첫 줄 "아직 안 풀었어요" 자리에 학습 진도
    final hasExamRecord =
        state == _RoundRowState.inProgress || state == _RoundRowState.attempted;
    final notStartedText = hasExamRecord
        ? _notStartedText
        : studyProgressText ?? _notStartedText;
    final subtitle = [
      if (hasExamRecord) ?studyProgressText,
      _subtitleOf(state),
    ].join(' | ');
    return PassqlListRow(
      title: round.title,
      titleContent: _headlineOf(state, notStartedText),
      subtitle: subtitle,
      semanticLabel:
          '${round.title}, ${_headlineSemanticOf(state, notStartedText)}, $subtitle',
      leading: _RoundNumberBadge(
        roundNumber: round.roundNumber,
        isLocked: _isLocked,
      ),
      hasChevron: true,
      onTap: () => _onTap(context, ref),
    );
  }

  /// 상태 > 첫 줄 (최고 점수+합격 글자 / 풀이 중 진행 / 미응시·학습 진도+무료·PRO)
  Widget _headlineOf(_RoundRowState state, String notStartedText) =>
      switch (state) {
        _RoundRowState.inProgress => _InProgressHeadline(
          answeredCount: _ownInProgressAttempt?.answeredCount,
          questionCount: rule.questionCount,
        ),
        // 합격 여부는 끝 글자 한 번만 (점수 색·배지로 겹쳐 말하지 않음)
        _RoundRowState.attempted => _HeadlineLine(
          text: '최고 ',
          score: round.bestScore,
          trailing: _bestResultText == null
              ? null
              : _ResultStatusText(
                  text: _bestResultText!,
                  isPassed: round.bestAttemptIsPassed!,
                ),
        ),
        // 누르면 행 탭이 PRO 안내를 띄움
        _RoundRowState.locked => _HeadlineLine(
          text: notStartedText,
          trailing: const PassqlPlanChip(isPro: true),
        ),
        _RoundRowState.freeRound => _HeadlineLine(
          text: notStartedText,
          trailing: PassqlBadge(
            text: _freeBadgeText,
            kind: PassqlBadgeKind.success,
          ),
        ),
        _RoundRowState.notStarted => _HeadlineLine(text: notStartedText),
      };

  /// 상태 > 첫 줄 읽기 문구 (화면 첫 줄과 같은 정보)
  String _headlineSemanticOf(
    _RoundRowState state,
    String notStartedText,
  ) => switch (state) {
    _RoundRowState.inProgress =>
      _ownInProgressAttempt == null
          ? '풀이 중'
          : '풀이 중 ${_ownInProgressAttempt!.answeredCount}/${rule.questionCount}',
    _RoundRowState.attempted => [
      '최고 ${round.bestScore}점',
      ?_bestResultText,
    ].join(' '),
    _RoundRowState.locked => '$notStartedText, PRO',
    _RoundRowState.freeRound => '$notStartedText, $_freeBadgeText',
    _RoundRowState.notStarted => notStartedText,
  };

  /// 무료 배지: 무료 기출은 횟수 제한 없음, 무료 체험은 1회
  String get _freeBadgeText => round.isFreePastExamRound ? '무료' : '무료 1회';

  /// 안 푼 회차 둘째 줄: 모의고사 "50문항 | 90분 | 보통", 기출 "62회 | 2026.08.22 | 50문항 | 보통", FINAL "2027.03.13 시험 대비 | 어려움"
  /// 끝의 난이도는 회차 문항 평균 (#1084, 없으면 생략)
  String get _ruleText {
    final difficultyLabel = toRoundDifficultyLabel(round.averageDifficulty);
    final examDate = DateTime.tryParse(round.examDate ?? '');
    final parts = switch (round.roundType) {
      MockExamRoundType.pastExam => [
        '${round.examRoundNumber ?? round.roundNumber}회',
        if (examDate != null) formatDottedDate(examDate),
        '${rule.questionCount}문항',
      ],
      MockExamRoundType.finalRound => [
        if (examDate != null) '${formatDottedDate(examDate)} 시험 대비',
        '${rule.questionCount}문항',
      ],
      _ => ['${rule.questionCount}문항', '${rule.durationMinutes}분'],
    };
    return [...parts, ?difficultyLabel].join(' | ');
  }

  /// 상태 > 둘째 줄 (풀이 중 남은 시간 / 마지막 결과·응시 횟수 / 시험 형식)
  String _subtitleOf(_RoundRowState state) {
    final ruleText = _ruleText;
    if (state == _RoundRowState.inProgress) {
      final ownAttempt = _ownInProgressAttempt;
      if (ownAttempt == null) return ruleText;
      // 1분 미만도 0분이 아니라 1분으로 (올림)
      final remainingMinutes = (ownAttempt.remainingSeconds + 59) ~/ 60;
      return '남은 시간 $remainingMinutes분';
    }
    final attemptCount = round.submittedAttemptCount;
    if (attemptCount == 0) return ruleText;
    final countText = '$attemptCount회 응시';
    final lastAttempt = round.lastAttempt;
    // 2회 이상 + 마지막 점수가 최고와 다름: 마지막 결과 + 횟수 (같으면 첫 줄과 겹쳐 생략)
    final lastScore = lastAttempt?.totalScore;
    final isLastPassed = lastAttempt?.isPassed;
    if (attemptCount > 1 &&
        lastScore != null &&
        isLastPassed != null &&
        lastScore != round.bestScore) {
      return '마지막 $lastScore점 ${isLastPassed ? '합격' : '불합격'} | $countText';
    }
    // 그 외: 횟수 + 마지막 응시 날짜
    final submittedAt = DateTime.tryParse(
      lastAttempt?.submittedAt ?? '',
    )?.toLocal();
    return submittedAt == null
        ? countText
        : '$countText | ${formatDottedMonthDay(submittedAt)}';
  }

  void _onTap(BuildContext context, WidgetRef ref) {
    final lastAttempt = round.lastAttempt;
    // 풀이 중 회차: 안내·시작 확인 없이 이어 풀기 (남은 시간은 서버 기준, #902)
    if (lastAttempt != null &&
        lastAttempt.status == MockExamAttemptStatus.inProgress) {
      context.push(AppRoutes.mockExamAttempt(lastAttempt.attemptUuid));
      return;
    }
    // 실전을 못 시작해도 학습 가능하면 안내 화면의 학습 모드로 (체험 1회 뒤, #1184)
    if (round.canStart || round.canStudy) {
      context.push(AppRoutes.mockExamGuide(round.roundUuid));
      return;
    }
    switch (round.startBlockReason) {
      case MockExamStartBlockReason.otherAttemptInProgress:
        showAppToast(context, '풀고 있는 모의고사를 먼저 마쳐 주세요');
      case _
          when lastAttempt != null &&
              lastAttempt.status == MockExamAttemptStatus.submitted:
        context.push(AppRoutes.mockExamResult(lastAttempt.attemptUuid));
      default:
        showProOfferSheet(context, ref);
    }
  }
}

/// 회차 번호 배지: 열림 강조색 옅은 바탕 + 숫자 "1" + "회", 잠김 회색 바탕 + 모서리 자물쇠
class _RoundNumberBadge extends StatelessWidget {
  const _RoundNumberBadge({required this.roundNumber, required this.isLocked});

  final int roundNumber;
  final bool isLocked;

  /// 자물쇠 원이 배지 모서리 밖으로 걸치는 정도
  static const double _lockOverhang = PassqlSpacing.xxs;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final textColor = isLocked ? colors.secondaryLabel : colors.accentText;
    final badge = Container(
      width: PassqlSize.mockExamRoundBadge,
      height: PassqlSize.mockExamRoundBadge,
      decoration: BoxDecoration(
        color: isLocked ? colors.fill : colors.accentTint,
        borderRadius: BorderRadius.circular(PassqlRadius.md),
      ),
      alignment: Alignment.center,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '$roundNumber',
              style: PassqlTypography.title3.copyWith(
                color: textColor,
                fontFeatures: PassqlTypography.tabular,
              ),
            ),
            TextSpan(
              text: '회',
              style: PassqlTypography.captionSemibold.copyWith(
                color: textColor,
              ),
            ),
          ],
        ),
        maxLines: 1,
        // 배지 크기 고정이라 큰 글자 배율에서도 넘치지 않게
        textScaler: TextScaler.noScaling,
      ),
    );
    if (!isLocked) return badge;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        badge,
        Positioned(
          right: -_lockOverhang,
          bottom: -_lockOverhang,
          child: Container(
            width: PassqlSize.mockExamRoundLockBadge,
            height: PassqlSize.mockExamRoundLockBadge,
            decoration: BoxDecoration(
              color: colors.card,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(
              CupertinoIcons.lock_fill,
              size: PassqlIconSize.xxs,
              color: colors.iconSecondary,
              semanticLabel: '잠김',
            ),
          ),
        ),
      ],
    );
  }
}

/// 첫 줄 공통: 보조 글자("최고 "·"아직 안 풀었어요") + (선택) 점수 + (선택) 상태 글자·배지·칩
/// 좁은 폭·큰 글자에서는 끝 요소가 다음 줄로 내려감
class _HeadlineLine extends StatelessWidget {
  const _HeadlineLine({required this.text, this.score, this.trailing});

  final String text;
  final int? score;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return Wrap(
      spacing: PassqlSpacing.xs,
      runSpacing: PassqlSpacing.hairlineGap,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text.rich(
          TextSpan(
            text: text,
            style: PassqlTypography.subheadlineSemibold.copyWith(
              color: colors.secondaryLabel,
            ),
            children: [
              if (score != null)
                TextSpan(
                  text: '$score점',
                  style: PassqlTypography.title3.copyWith(
                    color: colors.label,
                    fontFeatures: PassqlTypography.tabular,
                  ),
                ),
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}

/// 최고 기록 판정 글자: 합격 초록, 불합격 빨강 (바탕 없는 글자만)
class _ResultStatusText extends StatelessWidget {
  const _ResultStatusText({required this.text, required this.isPassed});

  final String text;

  /// 그 응시의 실제 합격 여부 (과락이면 총점이 높아도 불합격)
  final bool isPassed;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return Text(
      text,
      style: PassqlTypography.subheadlineSemibold.copyWith(
        color: isPassed ? colors.correctText : colors.wrongText,
      ),
    );
  }
}

/// 풀이 중 첫 줄: "풀이 중" + "23/50" + 짧은 막대 (답한 수 모르면 "풀이 중"만)
class _InProgressHeadline extends StatelessWidget {
  const _InProgressHeadline({
    required this.answeredCount,
    required this.questionCount,
  });

  final int? answeredCount;
  final int questionCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final answered = answeredCount;
    if (answered == null || questionCount <= 0) {
      return const _HeadlineLine(text: '풀이 중');
    }
    return _HeadlineLine(
      text: '풀이 중',
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$answered/$questionCount',
            style: PassqlTypography.footnoteSemibold.copyWith(
              color: colors.accentText,
              fontFeatures: PassqlTypography.tabular,
            ),
          ),
          const SizedBox(width: PassqlSpacing.xs),
          SizedBox(
            width: PassqlSize.mockExamRoundProgressWidth,
            child: PassqlProgressBar(value: answered / questionCount),
          ),
        ],
      ),
    );
  }
}
