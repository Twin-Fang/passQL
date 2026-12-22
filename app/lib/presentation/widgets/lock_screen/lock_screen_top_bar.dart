import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/app_clock.dart';
import '../../../core/utils/date_format.dart';
import '../../design/design.dart';
import '../../providers/plan_providers.dart';
import '../practice/remaining_solves_pill.dart';

/// 잠금화면 상단: 버튼 줄(메모·크레딧 알약 또는 PRO 마크·설정·닫기) > 큰 시각 > 날짜
/// [onClose]·[onOpenSettings] 없으면 해당 버튼 없음 (미리보기)
class LockScreenTopBar extends ConsumerStatefulWidget {
  const LockScreenTopBar({
    super.key,
    this.onClose,
    this.onOpenSettings,
    this.memoToggle,
  });

  final VoidCallback? onClose;
  final VoidCallback? onOpenSettings;

  /// 문제 단계의 메모 펜 (그 외 단계는 null)
  final Widget? memoToggle;

  @override
  ConsumerState<LockScreenTopBar> createState() => _LockScreenTopBarState();
}

class _LockScreenTopBarState extends ConsumerState<LockScreenTopBar> {
  // 시계 다시 그리는 주기 (분 단위 표시라 30초면 늦어도 30초 안에 맞음)
  static const Duration _clockRefreshInterval = Duration(seconds: 30);

  Timer? _clockTimer;

  @override
  void initState() {
    super.initState();
    _clockTimer = Timer.periodic(_clockRefreshInterval, (_) => setState(() {}));
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final now = AppClock.now();
    final isPro = ref.watch(isProProvider);
    final onClose = widget.onClose;
    final onOpenSettings = widget.onOpenSettings;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        PassqlSpacing.md,
        PassqlSpacing.xs,
        PassqlSpacing.xs,
        PassqlSpacing.xxs,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ?widget.memoToggle,
              if (isPro)
                const _ProMarkPill()
              else
                const RemainingSolvesPill(isCompact: true),
              const SizedBox(width: PassqlSpacing.xxs),
              if (onOpenSettings != null)
                PassqlIconButton(
                  icon: PassqlSemanticIcons.settings,
                  semanticLabel: '잠금화면 설정',
                  onPressed: onOpenSettings,
                ),
              if (onClose != null)
                PassqlNavButton(kind: PassqlNavLeading.close, onTap: onClose)
              else
                const SizedBox(width: PassqlSpacing.xs),
            ],
          ),
          // 잠금화면처럼 큰 시각 (상태 표시줄은 네이티브에서 숨겨 두 번 보이지 않음)
          Text(
            formatClockTime(now),
            style: PassqlTypography.largeTitle.copyWith(
              color: colors.label,
              fontFeatures: PassqlTypography.tabular,
            ),
          ),
          Text(
            formatMonthDayWeekday(now),
            style: PassqlTypography.footnote.copyWith(
              color: colors.secondaryLabel,
            ),
          ),
        ],
      ),
    );
  }
}

/// 프로 표시 알약: 옅은 강조 바탕 + PRO 마크·글자
class _ProMarkPill extends StatelessWidget {
  const _ProMarkPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: PassqlSpacing.xs,
        vertical: PassqlSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: context.passqlColors.accentTint,
        borderRadius: BorderRadius.circular(PassqlRadius.capsule),
      ),
      child: const PassqlProMark(shouldShowLabel: true),
    );
  }
}
