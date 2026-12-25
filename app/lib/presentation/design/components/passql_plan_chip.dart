import 'package:cupertino_ui/cupertino_ui.dart';

import '../tokens/passql_tokens.dart';
import 'passql_badge.dart';
import 'passql_pressable.dart';

/// 등급 칩: 무료는 FREE (누르면 [onTap]), 프로는 보라 점 + PRO (누를 수 없음)
/// 반짝임은 AI 전용이라 PRO 칩에 아이콘 없음 (#1181)
class PassqlPlanChip extends StatelessWidget {
  const PassqlPlanChip({super.key, required this.isPro, this.onTap});

  final bool isPro;

  /// 무료 칩을 눌렀을 때 (프로 칩은 무시)
  final VoidCallback? onTap;

  /// 칩 글자
  static const String freeLabel = 'FREE';
  static const String proLabel = 'PRO';

  @override
  Widget build(BuildContext context) {
    final label = isPro ? proLabel : freeLabel;
    final chip = PassqlBadge(
      text: label,
      kind: isPro ? PassqlBadgeKind.pro : PassqlBadgeKind.neutral,
    );
    final tapHandler = isPro ? null : onTap;
    if (tapHandler == null) return chip;
    return PassqlPressable(
      onTap: tapHandler,
      semanticLabel: label,
      // 작은 칩이라 터치 영역만 최소 크기로 넓힘
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: PassqlSize.minTouchTarget),
        child: Center(widthFactor: 1, child: chip),
      ),
    );
  }
}
