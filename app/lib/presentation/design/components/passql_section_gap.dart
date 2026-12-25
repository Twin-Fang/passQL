import 'package:flutter/widgets.dart';

import '../passql_theme.dart';
import '../tokens/passql_tokens.dart';

/// 구간 판 사이 간격: 화면 배경색 8
class PassqlSectionGap extends StatelessWidget {
  const PassqlSectionGap({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.passqlColors.background,
      child: const SizedBox(height: PassqlSpacing.xs, width: double.infinity),
    );
  }
}
