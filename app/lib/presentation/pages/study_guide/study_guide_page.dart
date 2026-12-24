import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/study_guide_progress.dart';
import '../../../router/app_routes.dart';
import '../../design/design.dart';
import '../../providers/concept_providers.dart';
import '../../providers/lock_screen_providers.dart';
import '../../providers/study_guide_providers.dart';
import '../../widgets/study_guide/study_guide_entry_row.dart';
import '../../widgets/study_guide/study_guide_stage_row.dart';

/// 합격 로드맵 (#1078, #1158 이름 변경): 제목 > 매일(개념·오늘의 세트·잠금화면) > 단계 4개(진행·지금 할 단계) > 언제나(오답노트·즐겨찾기) > 팁 한 줄
/// 행 타일은 강조색 한 색 (#1184)
/// 단계 진행은 회차 목록(실전 응시) + 기기 학습 모드 완료 기준 (studyGuideProgressProvider)
class StudyGuidePage extends ConsumerWidget {
  const StudyGuidePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.passqlColors;
    final progressAsync = ref.watch(studyGuideProgressProvider);
    return Scaffold(
      appBar: PassqlNavBar(
        title: StudyGuideEntryRow.title,
        leading: PassqlNavLeading.back,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            PassqlSpacing.md,
            PassqlSpacing.xs,
            PassqlSpacing.md,
            PassqlSpacing.xl,
          ),
          child: PassqlRevealColumn(
            children: [
              PassqlKeepAllText(
                '합격까지 이 순서로 공부해요',
                style: PassqlTypography.title2.copyWith(color: colors.label),
              ),
              const SizedBox(height: PassqlSpacing.lg),
              const _DailyHabitSection(),
              const SizedBox(height: PassqlSpacing.xl),
              PassqlAsyncSwitcher(
                value: progressAsync,
                loadingBuilder: () => const PassqlListSkeleton(rowCount: 4),
                onRetry: () => ref.invalidate(studyGuideProgressProvider),
                failureTargetWithParticle: '진행 현황을',
                dataBuilder: (stageProgresses) =>
                    _StageSection(stageProgresses: stageProgresses),
              ),
              const SizedBox(height: PassqlSpacing.xl),
              const _AlwaysSection(),
              // 공부 팁: 목록 아래 회색 설명글
              const SizedBox(height: PassqlSpacing.sm),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: PassqlSpacing.md,
                ),
                child: Text(
                  '기출은 학습 모드로 먼저 익히고, 실전 모드로 90분 안에 푸는 연습을 해요.',
                  style: PassqlTypography.footnote.copyWith(
                    color: colors.secondaryLabel,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 매일: 개념 학습(공개 시), 오늘의 세트, 잠금화면 문제(Android·서버 스위치)
class _DailyHabitSection extends ConsumerWidget {
  const _DailyHabitSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.passqlColors;
    final isConceptAvailable = ref.watch(isConceptLearningAvailableProvider);
    // 개념 학습 행이 이어서 할 단원을 바로 열 수 있게 미리 받아 둠
    if (isConceptAvailable) ref.watch(conceptTopicsProvider);
    return PassqlGroupedSection(
      header: '매일 꾸준히',
      children: [
        if (isConceptAvailable)
          PassqlListRow(
            title: '개념 학습',
            subtitle: '단원 순서대로 핵심 개념 익히기',
            leading: PassqlIconTile(
              icon: CupertinoIcons.book_fill,
              color: colors.accent,
            ),
            hasChevron: true,
            onTap: () => _openConceptLearning(context, ref),
          ),
        PassqlListRow(
          title: '오늘의 세트',
          subtitle: '하루 몇 문제로 감 유지하기',
          leading: PassqlIconTile(
            icon: CupertinoIcons.calendar_today,
            color: colors.accent,
          ),
          hasChevron: true,
          onTap: () => context.push(AppRoutes.dailySet),
        ),
        if (ref.watch(isLockScreenAvailableProvider))
          PassqlListRow(
            title: '잠금화면 문제',
            subtitle: '휴대폰을 켤 때마다 한 문제',
            leading: PassqlIconTile(
              icon: CupertinoIcons.lock_fill,
              color: colors.accent,
            ),
            hasChevron: true,
            onTap: () => context.push(AppRoutes.lockScreenPreview),
          ),
      ],
    );
  }
}

/// 개념 학습: 이어서 할 단원을 쌓아 열기 (다른 행처럼 뒤로 가면 로드맵)
/// 단원 목록이 아직 없거나 모두 끝냈으면 개념 탭으로 전환 (탭 루트는 쌓을 수 없음)
void _openConceptLearning(BuildContext context, WidgetRef ref) {
  final openTopics = ref
      .read(conceptTopicsProvider)
      .valueOrNull
      ?.topics
      .where((topic) => !topic.isLocked);
  final continueTopic = openTopics
      ?.where((topic) => topic.completedCount < topic.conceptCount)
      .firstOrNull;
  if (continueTopic == null) {
    context.go(AppRoutes.concepts);
    return;
  }
  context.push(AppRoutes.conceptTopic(continueTopic.topicUuid));
}

/// 단계 4개: 최신 기출 > 이전 기출 > 모의고사 > FINAL·오답률 TOP 30
class _StageSection extends StatelessWidget {
  const _StageSection({required this.stageProgresses});

  final List<StudyGuideStageProgress> stageProgresses;

  @override
  Widget build(BuildContext context) {
    final currentStage = findCurrentStudyGuideStage(stageProgresses);
    StudyGuideStageProgress progressOf(StudyGuideStage stage) =>
        stageProgresses.firstWhere((progress) => progress.stage == stage);
    return PassqlGroupedSection(
      header: '단계별 순서',
      children: [
        StudyGuideStageRow(
          icon: CupertinoIcons.doc_text_fill,
          title: toStudyGuideStageTitle(StudyGuideStage.latestPastExams),
          description: '$latestSyllabusFirstExamRound회 이후 개정 범위',
          progress: progressOf(StudyGuideStage.latestPastExams),
          isCurrentStage: currentStage == StudyGuideStage.latestPastExams,
          notReadyText: '기출 회차를 준비하고 있어요',
          onTap: () => context.push(AppRoutes.mockExamsPastTab),
        ),
        StudyGuideStageRow(
          icon: CupertinoIcons.archivebox_fill,
          title: toStudyGuideStageTitle(StudyGuideStage.olderPastExams),
          description: '${latestSyllabusFirstExamRound - 1}회 이전 기출',
          progress: progressOf(StudyGuideStage.olderPastExams),
          isCurrentStage: currentStage == StudyGuideStage.olderPastExams,
          notReadyText: '이전 회차를 준비하고 있어요',
          onTap: () => context.push(AppRoutes.mockExamsPastTab),
        ),
        StudyGuideStageRow(
          icon: CupertinoIcons.timer_fill,
          title: toStudyGuideStageTitle(StudyGuideStage.mockExams),
          description: '새 보기로 신유형 대비',
          progress: progressOf(StudyGuideStage.mockExams),
          isCurrentStage: currentStage == StudyGuideStage.mockExams,
          notReadyText: '곧 첫 회차가 열려요',
          onTap: () => context.push(AppRoutes.mockExams),
        ),
        StudyGuideStageRow(
          icon: CupertinoIcons.flag_fill,
          title: toStudyGuideStageTitle(StudyGuideStage.finalCheck),
          description: '고난도 마지막 점검',
          progress: progressOf(StudyGuideStage.finalCheck),
          isCurrentStage: currentStage == StudyGuideStage.finalCheck,
          notReadyText: '시험 3일 전에 열려요',
          onTap: () => context.push(AppRoutes.mockExams),
        ),
        PassqlListRow(
          title: '오답률 TOP 30',
          subtitle: '많이 틀리는 문제로 마무리',
          leading: PassqlIconTile(
            icon: CupertinoIcons.chart_bar_fill,
            color: context.passqlColors.accent,
          ),
          hasChevron: true,
          onTap: () => context.push(AppRoutes.hardestQuestions),
        ),
      ],
    );
  }
}

/// 언제나: 오답노트(자동 적재), 즐겨찾기
class _AlwaysSection extends StatelessWidget {
  const _AlwaysSection();

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return PassqlGroupedSection(
      header: '언제나',
      children: [
        PassqlListRow(
          title: '오답노트',
          subtitle: '틀린 문제가 자동으로 모여요',
          leading: PassqlIconTile(
            icon: PassqlSemanticIcons.wrongAnswer,
            color: colors.accent,
          ),
          hasChevron: true,
          onTap: () => context.push(AppRoutes.wrongNotes),
        ),
        PassqlListRow(
          title: '즐겨찾기',
          subtitle: '별을 누른 문제 다시 풀기',
          leading: PassqlIconTile(
            icon: PassqlSemanticIcons.bookmark,
            color: colors.accent,
          ),
          hasChevron: true,
          onTap: () => context.push(AppRoutes.bookmarks),
        ),
      ],
    );
  }
}
