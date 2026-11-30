import 'dart:math' as math;

import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';

import '../passql_haptics.dart';
import '../passql_theme.dart';
import '../tokens/passql_tokens.dart';
import 'passql_button.dart';
import 'passql_fade_switcher.dart';
import 'passql_memo_canvas.dart';
import 'passql_memo_controller.dart';
import 'passql_pressable.dart';
import 'passql_semantic_button.dart';
import 'passql_svg_path.dart';

// 메모 틀 조각 3개: 상단 바 펜 버튼, 도구 막대(켬), 직접 그린 도구 아이콘
part 'memo/memo_toggle_button.dart';
part 'memo/memo_toolbar.dart';
part 'memo/memo_tool_icon.dart';

/// 풀이 화면 메모 틀: 켬이면 끌어서 옮기는 작은 도구 막대를 문항 영역 위에 띄움
/// 켜고 끄는 펜은 상단 바의 [PassqlMemoToggleButton] (어디까지 스크롤해도 바로 닿고 보기 카드를 가리지 않음, #1233)
/// 안쪽 [PassqlMemoCanvas] 가 이 상태로 그림. 화면은 컨트롤러를 State 에 두고(응시 동안 유지) 문항 영역을 감싸기만 함
class PassqlMemoScope extends StatefulWidget {
  const PassqlMemoScope({
    super.key,
    required this.controller,
    required this.activePageKey,
    required this.child,
  });

  final PassqlMemoController controller;

  /// 지금 보이는 문항 (되돌리기 대상)
  final Object activePageKey;
  final Widget child;

  /// 메모 켬 스크린리더 안내 (화면 글자로는 띄우지 않음)
  static const String memoModeHint = '메모 중이에요. 보기를 고르려면 완료를 누르세요';

  /// 가장 가까운 메모 틀의 컨트롤러 (없으면 null, 상태가 바뀌면 다시 그림)
  static PassqlMemoController? maybeControllerOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<_PassqlMemoInheritedController>()
          ?.notifier;

  /// 켬·끔 전환 + 햅틱, 켤 때 스크린리더에 안내 문구 (펜 버튼·완료 공통)
  static void toggleMemoMode(
    BuildContext context,
    PassqlMemoController controller,
  ) {
    PassqlHaptics.playSelection();
    controller.toggleMemoMode();
    if (controller.isMemoMode) {
      SemanticsService.sendAnnouncement(
        View.of(context),
        memoModeHint,
        TextDirection.ltr,
      );
    }
  }

  @override
  State<PassqlMemoScope> createState() => _PassqlMemoScopeState();
}

class _PassqlMemoScopeState extends State<PassqlMemoScope> {
  /// 끌어 옮긴 도구 막대 왼쪽 위 (null: 아래 가운데 기본 자리)
  Offset? _toolbarTopLeft;

  /// 도구 막대 크기 (끌 때 틀 안으로 가두는 데 씀)
  final GlobalKey _toolbarKey = GlobalKey();

  PassqlMemoController get controller => widget.controller;

  @override
  Widget build(BuildContext context) {
    // 하단 바 뒤로 본문이 이어지는 화면(extendBody)은 바 높이가 padding 에 들어 있음
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return _PassqlMemoInheritedController(
      notifier: controller,
      // 문항 영역이 받던 제약 그대로 (크기·배치 변화 없음)
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          widget.child,
          Positioned.fill(
            child: LayoutBuilder(
              builder: (context, constraints) => ListenableBuilder(
                listenable: controller,
                builder: (context, _) => _buildToolbarLayer(
                  context,
                  constraints.biggest,
                  bottomInset,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 켬: 도구 막대 (기본 아래 가운데, 끌면 그 자리) / 끔: 없음. 빈 곳은 터치를 받지 않음
  Widget _buildToolbarLayer(
    BuildContext context,
    Size areaSize,
    double bottomInset,
  ) {
    final toolbar = controller.isMemoMode
        ? GestureDetector(
            key: const ValueKey('memoToolbar'),
            onPanUpdate: (details) => _moveToolbar(details.delta, areaSize),
            child: _PassqlMemoToolbar(
              key: _toolbarKey,
              controller: controller,
              activePageKey: widget.activePageKey,
              onDone: () => PassqlMemoScope.toggleMemoMode(context, controller),
            ),
          )
        : const SizedBox.shrink(key: ValueKey('memoToolbarHidden'));
    final topLeft = _toolbarTopLeft;
    return Stack(
      children: [
        if (topLeft == null)
          Positioned(
            left: PassqlSpacing.md,
            right: PassqlSpacing.md,
            bottom: bottomInset + PassqlSpacing.sm,
            child: Center(child: PassqlFadeSwitcher(child: toolbar)),
          )
        else
          Positioned(
            left: topLeft.dx,
            top: topLeft.dy,
            child: PassqlFadeSwitcher(child: toolbar),
          ),
      ],
    );
  }

  /// 끈 만큼 옮김, 틀 가장자리 [_toolbarEdgeInset] 안으로 가둠 (첫 끌기는 지금 그려진 자리에서 출발)
  void _moveToolbar(Offset delta, Size areaSize) {
    final toolbarBox =
        _toolbarKey.currentContext?.findRenderObject() as RenderBox?;
    final areaBox = context.findRenderObject() as RenderBox?;
    if (toolbarBox == null || areaBox == null || !toolbarBox.hasSize) return;
    final currentTopLeft =
        _toolbarTopLeft ??
        areaBox.globalToLocal(toolbarBox.localToGlobal(Offset.zero));
    final maximumLeft = math.max(
      _toolbarEdgeInset,
      areaSize.width - toolbarBox.size.width - _toolbarEdgeInset,
    );
    final maximumTop = math.max(
      _toolbarEdgeInset,
      areaSize.height - toolbarBox.size.height - _toolbarEdgeInset,
    );
    final movedTopLeft = currentTopLeft + delta;
    setState(() {
      _toolbarTopLeft = Offset(
        movedTopLeft.dx.clamp(_toolbarEdgeInset, maximumLeft),
        movedTopLeft.dy.clamp(_toolbarEdgeInset, maximumTop),
      );
    });
  }

  // 끌어 옮긴 도구 막대와 틀 가장자리 사이 최소 틈
  static const double _toolbarEdgeInset = PassqlSpacing.xs;
}

class _PassqlMemoInheritedController
    extends InheritedNotifier<PassqlMemoController> {
  const _PassqlMemoInheritedController({
    required super.notifier,
    required super.child,
  });
}

/// 도구 막대 바탕: 떠 있는 카드색 + 헤어라인 + 옅은 그림자, 알약 모양
/// 반투명 유리는 그림자가 비쳐 아래쪽이 탁해져 불투명 cardElevated 를 씀
class _PassqlMemoFloatingSurface extends StatelessWidget {
  const _PassqlMemoFloatingSurface({required this.child});

  final Widget child;

  // 그림자 퍼짐·아래 이동·진하기 (떠 있는 크롬을 내용과 떼어 보이는 정도만)
  static const double _shadowBlurRadius = 12;
  static const Offset _shadowOffset = Offset(0, 2);
  static const double _shadowOpacityFactor = 0.5;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.cardElevated,
        borderRadius: BorderRadius.circular(PassqlRadius.capsule),
        border: Border.all(color: colors.separator, width: PassqlSize.hairline),
        boxShadow: [
          BoxShadow(
            color: colors.separator.withValues(
              alpha: colors.separator.a * _shadowOpacityFactor,
            ),
            blurRadius: _shadowBlurRadius,
            offset: _shadowOffset,
          ),
        ],
      ),
      child: child,
    );
  }
}
