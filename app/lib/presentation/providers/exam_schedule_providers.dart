import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/app_clock.dart';
import '../../data/models/exam/sqld_exam_schedule_overview_response.dart';
import '../../data/sources/api_providers.dart';

/// SQLD 한 해 시험 일정 (#991, 시험 일정 화면): GET /exam-schedules/sqld?year=올해
/// 로그인 무관(서버 인증 불필요). 연도는 앱 시각(AppClock) 기준
/// 성공한 응답만 앱이 살아 있는 동안 캐시 (일정은 거의 안 바뀜, 실패는 다시 열면 재요청)
final sqldExamScheduleOverviewProvider =
    FutureProvider.autoDispose<SqldExamScheduleOverviewResponse>((ref) async {
      final scheduleOverview = await ref
          .read(examScheduleApiProvider)
          .getSqldOverview(AppClock.now().year);
      ref.keepAlive();
      return scheduleOverview;
    });
