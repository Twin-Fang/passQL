import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/app_logger.dart';
import '../../providers/app_config_providers.dart';
import '../../widgets/common/app_toast.dart';
import '../../widgets/app_gate/launch_blocking_view.dart';

/// 점검 차단 화면: 관리자 문구 표시, 다시 확인으로 점검 종료 여부 재조회
/// 점검이 끝나면 라우터가 홈으로 보냄 (AppLaunchGateRouting)
class MaintenancePage extends ConsumerStatefulWidget {
  const MaintenancePage({super.key});

  @override
  ConsumerState<MaintenancePage> createState() => _MaintenancePageState();
}

class _MaintenancePageState extends ConsumerState<MaintenancePage> {
  bool _isChecking = false;

  /// 설정 재조회 > 판정 갱신 > 여전히 점검·실패면 토스트 (화면 유지, 끝났으면 라우터가 이동)
  Future<void> _onRecheckPressed() async {
    setState(() => _isChecking = true);
    ref.invalidate(appConfigProvider);
    String? feedbackMessage;
    try {
      final decision = await ref.read(appLaunchDecisionProvider.future);
      if (decision.gate == AppLaunchGate.maintenance) {
        feedbackMessage = '아직 점검 중이에요';
      }
    } catch (error) {
      AppLogger.warn('maintenance recheck', 'failed : $error');
      feedbackMessage = '확인하지 못했어요. 잠시 후 다시 확인해 주세요';
    } finally {
      if (mounted) setState(() => _isChecking = false);
    }
    if (feedbackMessage != null && mounted) {
      showAppToast(context, feedbackMessage);
    }
  }

  @override
  Widget build(BuildContext context) {
    final decision = ref.watch(appLaunchGateScreenDecisionProvider);
    return LaunchBlockingView(
      icon: CupertinoIcons.wrench_fill,
      title: '서비스 점검 중이에요',
      message:
          decision?.maintenanceMessage ??
          AppLaunchDecision.defaultMaintenanceMessage,
      actionLabel: '다시 확인',
      onActionPressed: _onRecheckPressed,
      isActionLoading: _isChecking,
    );
  }
}
