import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/app_clock.dart';
import '../../../data/models/exam/sqld_exam_schedule_overview_response.dart';
import '../../../core/utils/external_url_launcher.dart';
import '../../../router/app_routes.dart';
import '../../design/design.dart';
import '../../providers/exam_schedule_providers.dart';
import '../../widgets/common/app_toast.dart';
import '../../widgets/exam_schedule/exam_schedule_content.dart';
import '../../widgets/exam_schedule/sqld_exam_facts.dart';

/// SQLD 시험 일정 화면 (#991): 홈 D-day 배지·푸시(EXAM_SCHEDULE)에서 진입
/// 불러오는 중 > 실패(다시 시도)·일정 없음 안내·본문(ExamScheduleContent)
class ExamSchedulePage extends ConsumerWidget {
  const ExamSchedulePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overviewAsync = ref.watch(sqldExamScheduleOverviewProvider);
    return Scaffold(
      appBar: const PassqlNavBar(
        title: 'SQLD 시험 일정',
        leading: PassqlNavLeading.back,
      ),
      body: SafeArea(
        child: PassqlAsyncSwitcher(
          value: overviewAsync,
          onRetry: () => ref.invalidate(sqldExamScheduleOverviewProvider),
          failureTargetWithParticle: '시험 일정을',
          dataKeyOf: (overview) =>
              _isScheduleEmpty(overview) ? 'empty' : 'data',
          dataBuilder: (overview) => _isScheduleEmpty(overview)
              ? PassqlStatusView.empty(
                  icon: CupertinoIcons.calendar,
                  title: '아직 올라온 시험 일정이 없어요',
                  message: '공식 사이트에서 일정을 확인해 주세요',
                  actionLabel: '공식 사이트 열기',
                  onAction: () => _openExternal(
                    context,
                    overview.officialScheduleUrl ??
                        SqldExamFacts.fallbackOfficialScheduleUrl,
                  ),
                )
              : ExamScheduleContent(
                  overview: overview,
                  today: AppClock.now(),
                  onApplyPressed: () => _openExternal(
                    context,
                    overview.officialScheduleUrl ??
                        SqldExamFacts.fallbackOfficialScheduleUrl,
                  ),
                  onMockExamPressed: () =>
                      unawaited(context.push(AppRoutes.mockExams)),
                  onOfficialGuidePressed: () =>
                      _openExternal(context, SqldExamFacts.officialGuideUrl),
                  onExamGuidePressed: () =>
                      unawaited(context.push(AppRoutes.examGuide)),
                ),
        ),
      ),
    );
  }

  /// 회차 일정도 다음 시험도 없으면 빈 상태
  static bool _isScheduleEmpty(SqldExamScheduleOverviewResponse overview) =>
      overview.schedules.isEmpty && overview.nextSchedule == null;

  /// 공식 사이트 외부 브라우저로 열기 (못 열면 안내)
  static Future<void> _openExternal(BuildContext context, String url) async {
    final isOpened = await launchExternalUrl(url);
    if (!isOpened && context.mounted) {
      showAppToast(context, '링크를 열지 못했어요');
    }
  }
}
