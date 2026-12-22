import 'package:cupertino_ui/cupertino_ui.dart';

import '../passql_theme.dart';
import '../tokens/passql_tokens.dart';
import 'passql_semantic_button.dart';

/// 상단 줄 아이콘 버튼: 바탕 없는 아이콘 하나 (닫기 버튼과 같은 크기, 탭 영역 최소 44)
class PassqlIconButton extends StatelessWidget {
  const PassqlIconButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return PassqlSemanticButton(
      label: semanticLabel,
      onTap: onPressed,
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        minimumSize: const Size(PassqlSize.navBar, PassqlSize.navBar),
        onPressed: onPressed,
        child: Icon(
          icon,
          size: PassqlIconSize.xl,
          color: context.passqlColors.label,
        ),
      ),
    );
  }
}
