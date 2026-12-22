import 'package:flutter/widgets.dart';

/// 잠금화면 본문 배치 (#1309): 위 묶음은 위에, 아래 묶음은 화면 아래(엄지 영역)에, 넘치면 전체가 스크롤
class LockScreenBottomAlignedScroll extends StatelessWidget {
  const LockScreenBottomAlignedScroll({
    super.key,
    required this.top,
    required this.bottom,
  });

  final Widget top;
  final Widget bottom;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [top, bottom],
          ),
        ),
      ),
    );
  }
}
