import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/app_clock.dart';
import '../../providers/failed_load_recovery.dart';
import '../../providers/learning_refresh.dart';
import '../../providers/push_notification_providers.dart';

/// 앱 복귀·네트워크 연결 감시: 연결되면 못 받은 데이터 재요청
/// 포그라운드 복귀(resumed) 시 안 읽은 알림 개수·알림 권한 갱신, 날짜가 바뀌었으면 날짜별 데이터 재조회
/// 탭 쉘을 감싸 로그인 이후 화면에서만 동작
class AppLifecycleRefresher extends ConsumerStatefulWidget {
  const AppLifecycleRefresher({
    super.key,
    required this.child,
    this.readCurrentTime = AppClock.now,
  });

  final Widget child;

  /// 현재 시각 읽기 (테스트에서 날짜 이동용)
  final DateTime Function() readCurrentTime;

  @override
  ConsumerState<AppLifecycleRefresher> createState() =>
      _AppLifecycleRefresherState();
}

class _AppLifecycleRefresherState extends ConsumerState<AppLifecycleRefresher>
    with WidgetsBindingObserver {
  // 마지막으로 데이터를 맞춘 날짜 (기기 현지 날짜 기준)
  late DateTime _lastSyncedCalendarDay;
  StreamSubscription<void>? _connectionSubscription;

  @override
  void initState() {
    super.initState();
    _lastSyncedCalendarDay = _calendarDayOf(widget.readCurrentTime());
    WidgetsBinding.instance.addObserver(this);
    _connectionSubscription = ref
        .read(networkConnectedEventsProvider)
        .listen(
          (_) => reloadFailedShellData(ref),
          // 연결 감시를 못 쓰는 환경 > 복귀·새로고침으로만 재요청
          onError: (Object _) {},
        );
  }

  @override
  void dispose() {
    _connectionSubscription?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    // 복귀할 때마다 안 읽은 알림 개수 갱신, 못 받은 데이터 재요청 (날짜 변경과 무관)
    reloadFailedShellData(ref);
    // 기기 설정에서 알림 권한을 바꾸고 돌아온 경우 토글 맞춤
    ref.read(pushEnabledProvider.notifier).syncWithDevicePermission();
    final today = _calendarDayOf(widget.readCurrentTime());
    if (today == _lastSyncedCalendarDay) return;
    _lastSyncedCalendarDay = today;
    refreshDateDependentData(ref.invalidate);
  }

  /// 시각 > 날짜(시·분·초 제거)
  static DateTime _calendarDayOf(DateTime time) =>
      DateTime(time.year, time.month, time.day);

  @override
  Widget build(BuildContext context) => widget.child;
}
