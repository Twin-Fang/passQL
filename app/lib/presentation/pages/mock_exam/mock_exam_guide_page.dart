import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/error/error_code.dart';
import '../../../data/models/mock_exam/mock_exam_enums.dart';
import '../../../data/models/mock_exam/mock_exam_round_list.dart';
import '../../../router/app_routes.dart';
import '../../design/design.dart';
import '../../providers/mock_exam_countdown.dart';
import '../../providers/mock_exam_providers.dart';
import '../../widgets/common/app_toast.dart';
import '../../widgets/mock_exam/mock_exam_past_exam_notice.dart';
import '../../widgets/mock_exam/mock_exam_rule_rows.dart';
import '../../widgets/pro/pro_access_feedback.dart';
import '../../widgets/pro/pro_offer_sheet.dart';

/// 시험 안내 (#866): 형식·합격 기준·과락·자동 제출·이어 풀기·풀이 중 정답 없음 > 시작 확인 > 풀이
/// 풀이 중 회차면 남은 시간·답한 문항 안내 > 확인 없이 이어 풀기 (#902)
/// 무료 체험 회차면 "체험 1회", 무료 기출 회차면 "무료" 안내. 기출 복원 회차는 맨 아래 면책 한 줄 (#1079)
/// 시작 판정은 서버 (거부되면 이용권 안내·문구)
/// 모드 2개 (#1084): 실전 모드(시작하기), 학습 모드(바로 정답·해설, 학습 가능 회차가 아니면 이용권 안내)
/// 실전을 못 시작하는 학습 가능 회차(체험 1회 뒤)는 학습 모드 버튼 하나 + 지난 결과 링크 (#1184)
/// 강조 상자는 무료 안내 하나, 풀이 중·학습 모드 설명은 회색 한 줄
class MockExamGuidePage extends ConsumerStatefulWidget {
  const MockExamGuidePage({super.key, required this.roundUuid});

  final String roundUuid;

  @override
  ConsumerState<MockExamGuidePage> createState() => _MockExamGuidePageState();
}

class _MockExamGuidePageState extends ConsumerState<MockExamGuidePage> {
  bool _isStarting = false;

  /// 시작(확인 창 > 시작) 또는 이어 풀기(확인 없이) > 풀이 화면
  Future<void> _startOrResume({
    required int durationMinutes,
    required bool isResuming,
  }) async {
    if (!isResuming) {
      final isConfirmed = await showPassqlConfirmDialog(
        context,
        title: '시험을 시작할까요?',
        message: '시작하면 $durationMinutes분 타이머가 바로 돌아가요.',
        confirmLabel: '시작',
        isDestructive: false,
      );
      if (!isConfirmed || !mounted) return;
    }
    setState(() => _isStarting = true);
    try {
      final attemptUuid = await startOrResumeMockExam(ref, widget.roundUuid);
      if (!mounted) return;
      context.pushReplacement(AppRoutes.mockExamAttempt(attemptUuid));
    } catch (error) {
      if (!mounted) return;
      setState(() => _isStarting = false);
      final exception = error.asAppException;
      if (exception.code == ErrorCode.mockExamFreeTrialUsed) {
        showProOfferSheet(context, ref);
        return;
      }
      final feedbackResult = await showProAccessFeedback(context, ref, error);
      if (feedbackResult == ProAccessFeedbackResult.notHandled && mounted) {
        showAppToast(context, exception.message);
      }
    }
  }

  /// 학습 모드: 학습 가능 회차면 풀이로, 아니면 이용권 안내
  void _openStudyMode(MockExamRoundSummary round) {
    if (!round.canStudy) {
      showProOfferSheet(context, ref);
      return;
    }
    context.push(AppRoutes.mockExamStudy(round.roundUuid), extra: round.title);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final roundsAsync = ref.watch(mockExamRoundsProvider);
    final roundList = roundsAsync.valueOrNull;
    final round = roundList?.rounds
        .where((round) => round.roundUuid == widget.roundUuid)
        .firstOrNull;
    final resumableAttempt = _resumableAttemptOf(roundList, round);
    final isResuming = resumableAttempt != null;
    // 실전 버튼: 이어 풀기·시작 가능, 또는 학습도 못 하는 회차(누르면 서버 판정 > 이용권 안내)
    final canStartExam =
        isResuming || round == null || round.canStart || !round.canStudy;
    final lastAttempt = round?.lastAttempt;
    final lastSubmittedAttempt =
        lastAttempt?.status == MockExamAttemptStatus.submitted
        ? lastAttempt
        : null;
    return Scaffold(
      appBar: PassqlNavBar(
        title: round?.title ?? '모의고사',
        leading: PassqlNavLeading.back,
      ),
      body: SafeArea(
        // 목록 없음: 실패면 오류 + 다시 시도, 그 외 로딩 (#1221)
        child: roundList == null
            ? roundsAsync.hasError
                  ? PassqlStatusView.error(
                      message: loadFailureMessageOf(
                        roundsAsync.error!,
                        '시험 정보를',
                      ),
                      onRetry: () => ref.invalidate(mockExamRoundsProvider),
                    )
                  : const PassqlStatusView.loading()
            : Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(
                        PassqlSpacing.md,
                        PassqlSpacing.xs,
                        PassqlSpacing.md,
                        PassqlSpacing.xl,
                      ),
                      children: [
                        Text(
                          '실제 SQLD와 같은 형식이에요',
                          style: PassqlTypography.title2.copyWith(
                            color: colors.label,
                          ),
                        ),
                        if (resumableAttempt != null) ...[
                          const SizedBox(height: PassqlSpacing.xs),
                          _ResumeNotice(attempt: resumableAttempt),
                        ],
                        if (lastSubmittedAttempt != null) ...[
                          const SizedBox(height: PassqlSpacing.xs),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: PassqlSectionLink(
                              label: '지난 결과 보기',
                              semanticLabel: '이 회차 지난 결과 열기',
                              onTap: () => context.push(
                                AppRoutes.mockExamResult(
                                  lastSubmittedAttempt.attemptUuid,
                                ),
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: PassqlSpacing.lg),
                        MockExamRuleRows(
                          rule: roundList.examRule,
                          isDetailed: true,
                        ),
                        if (_freeNoticeOf(round) case (
                          final label,
                          final message,
                        )) ...[
                          const SizedBox(height: PassqlSpacing.lg),
                          PassqlCallout(
                            kind: PassqlCalloutKind.accent,
                            label: label,
                            child: Text(message),
                          ),
                        ],
                        if (round?.roundType == MockExamRoundType.pastExam) ...[
                          const SizedBox(height: PassqlSpacing.lg),
                          const MockExamPastExamNotice(),
                        ],
                      ],
                    ),
                  ),
                  PassqlBottomActionBar(
                    // 학습 모드 설명 한 줄 (#1084, 버튼 바로 옆 회색 글)
                    top: round != null && !isResuming
                        ? const _StudyModeCaption()
                        : null,
                    actions: [
                      // 풀이 중 응시가 없을 때만 학습 모드 (실전 이어 풀기 우선)
                      if (round != null && !isResuming)
                        PassqlButton(
                          label: '학습 모드',
                          variant: canStartExam
                              ? PassqlButtonVariant.tinted
                              : PassqlButtonVariant.filled,
                          onPressed: () => _openStudyMode(round),
                        ),
                      if (canStartExam)
                        PassqlButton(
                          label: isResuming ? '이어서 풀기' : '실전 시작',
                          isLoading: _isStarting,
                          onPressed: () => _startOrResume(
                            durationMinutes: roundList.examRule.durationMinutes,
                            isResuming: isResuming,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }

  /// 무료 안내 (라벨, 문구): 안 푼 무료 체험 회차·무료 기출 회차, 그 외 null
  static (String, String)? _freeNoticeOf(MockExamRoundSummary? round) {
    if (round == null) return null;
    if (round.isFreeTrialRound && round.lastAttempt == null) {
      return (
        '무료 1회',
        '무료 체험은 1회예요. 점수와 합격 여부는 바로 보이고, 과목별 분석과 문항 해설은 PRO로 볼 수 있어요.',
      );
    }
    if (round.isFreePastExamRound) {
      return ('무료', '가장 최근 기출 회차는 무료로 풀 수 있어요. 과목별 분석과 문항 해설은 PRO로 볼 수 있어요.');
    }
    return null;
  }

  /// 이 회차의 풀이 중 응시 (회차 목록 응답의 풀이 중 응시, 없으면 null)
  static MockExamInProgressAttempt? _resumableAttemptOf(
    MockExamRoundListResponse? roundList,
    MockExamRoundSummary? round,
  ) {
    final inProgressAttempt = roundList?.inProgressAttempt;
    final isRoundInProgress =
        round?.lastAttempt?.status == MockExamAttemptStatus.inProgress;
    if (inProgressAttempt == null || !isRoundInProgress) return null;
    return inProgressAttempt.roundUuid == round!.roundUuid
        ? inProgressAttempt
        : null;
  }
}

/// 풀이 중 안내 한 줄: 남은 시간(목록을 받은 시점 서버 기준)·답한 문항 수
class _ResumeNotice extends StatelessWidget {
  const _ResumeNotice({required this.attempt});

  final MockExamInProgressAttempt attempt;

  @override
  Widget build(BuildContext context) {
    return Text(
      '풀이 중 | 남은 시간 ${formatMockExamRemaining(attempt.remainingSeconds)} | '
      '${attempt.answeredCount}문항 답함',
      style: PassqlTypography.subheadline.copyWith(
        color: context.passqlColors.accentText,
      ),
    );
  }
}

/// 학습 모드 설명 한 줄 (하단 버튼 위 회색 글)
class _StudyModeCaption extends StatelessWidget {
  const _StudyModeCaption();

  @override
  Widget build(BuildContext context) {
    return Text(
      '학습 모드: 시간 제한 없이 바로 정답과 해설 확인, 점수 기록 제외',
      textAlign: TextAlign.center,
      style: PassqlTypography.footnote.copyWith(
        color: context.passqlColors.secondaryLabel,
      ),
    );
  }
}
