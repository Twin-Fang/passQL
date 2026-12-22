import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:passql_app/presentation/design/design.dart';
import 'package:passql_app/presentation/providers/plan_providers.dart';
import 'package:passql_app/presentation/widgets/lock_screen/lock_screen_top_bar.dart';

/// 잠금화면 상단 줄 설정 버튼 (#1269): 콜백이 있을 때만 표시
void main() {
  testWidgets('설정 콜백이 있으면 버튼 표시, 없으면 숨김(미리보기)', (tester) async {
    Future<void> pumpTopBar({VoidCallback? onOpenSettings}) =>
        tester.pumpWidget(
          ProviderScope(
            overrides: [isProProvider.overrideWithValue(true)],
            child: MaterialApp(
              theme: PassqlTheme.light,
              home: Scaffold(
                body: LockScreenTopBar(onOpenSettings: onOpenSettings),
              ),
            ),
          ),
        );

    var openCount = 0;
    await pumpTopBar(onOpenSettings: () => openCount++);
    await tester.tap(find.byIcon(PassqlSemanticIcons.settings));
    expect(openCount, 1);

    await pumpTopBar();
    expect(find.byIcon(PassqlSemanticIcons.settings), findsNothing);
  });
}
