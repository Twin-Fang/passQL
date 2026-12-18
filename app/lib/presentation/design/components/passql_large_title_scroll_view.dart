import 'package:cupertino_ui/cupertino_ui.dart';

import '../passql_theme.dart';
import '../tokens/passql_tokens.dart';
import 'passql_brand_bar_scroll_view.dart';
import 'passql_refresh_control.dart';

/// 탭 화면 공통 틀 (#971): 탭 첫 화면은 제목과 오른쪽 요소가 같은 줄인 고정 상단 바 (홈 상단 바와 같은 높이·여백)
/// 뒤로 갈 수 있는 화면(설정 등)은 큰 제목이 스크롤하면 작은 제목 + 글래스 바로 접히는 iOS 바 (뒤로 버튼 유지)
class PassqlLargeTitleScrollView extends StatelessWidget {
  const PassqlLargeTitleScrollView({
    super.key,
    required this.title,
    this.largeTitle,
    required this.slivers,
    this.onRefresh,
    this.trailing,
    this.isTrailingIconButton = false,
  });

  final String title;
  final Widget? largeTitle;
  final List<Widget> slivers;
  final Future<void> Function()? onRefresh;
  final Widget? trailing;

  /// true: trailing 이 44pt 아이콘 버튼 > 아이콘 보이는 끝을 홈 상단 바와 같은 위치(화면 끝에서 md)로.
  /// 칩처럼 글자 요소면 false (기본 여백 유지, 화면 끝에 붙지 않게)
  final bool isTrailingIconButton;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    // 탭 첫 화면: 제목 한 줄 상단 바 (큰 제목이 아랫줄로 내려가 오른쪽 요소와 어긋나던 문제)
    if (!(ModalRoute.of(context)?.canPop ?? false)) {
      final trailing = this.trailing;
      return PassqlBrandBarScrollView(
        onRefresh: onRefresh,
        leading: Semantics(
          header: true,
          child:
              largeTitle ??
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: PassqlTypography.title2.copyWith(color: colors.label),
              ),
        ),
        // 칩처럼 글자 요소는 화면 끝에서 md (아이콘 버튼은 바가 맞춰 줌)
        trailing: trailing == null || isTrailingIconButton
            ? trailing
            : Padding(
                padding: const EdgeInsets.only(
                  right:
                      PassqlSpacing.md -
                      PassqlBrandBarScrollView.trailingEdgePadding,
                ),
                child: trailing,
              ),
        slivers: slivers,
      );
    }
    // 화면 배경색을 알려 주면 펼친 상태에선 바 배경·경계선이 투명하고,
    // 접힐 때만 글래스와 헤어라인이 나타난다(iOS scroll-edge 모양).
    return CupertinoPageScaffoldBackgroundColor(
      color: colors.background,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: [
          // 새로고침 표시는 큰 제목 위: 제목 아래에 두면 당길 때 제목과 내용 사이가 벌어짐 (#772)
          if (onRefresh != null)
            PassqlRefreshControl(
              onRefresh: onRefresh!,
              // 점이 큰 제목 바로 위에 오게 상단 바(상태 표시줄 + 바)만큼 내림
              indicatorOffset: MediaQuery.paddingOf(context).top + PassqlSize.navBar,
            ),
          CupertinoSliverNavigationBar(
            transitionBetweenRoutes: false,
            largeTitle:
                largeTitle ??
                Text(title, style: PassqlTypography.largeTitle.copyWith(color: colors.label)),
            middle: Text(
              title,
              style: PassqlTypography.headline.copyWith(color: colors.label),
            ),
            alwaysShowMiddle: false,
            trailing: trailing,
            padding: isTrailingIconButton
                ? const EdgeInsetsDirectional.only(
                    start: PassqlSpacing.md,
                    end: PassqlBrandBarScrollView.trailingEdgePadding,
                  )
                : null,
            backgroundColor: colors.glass,
            border: Border(
              bottom: BorderSide(color: colors.separator, width: PassqlSize.hairline),
            ),
          ),
          ...slivers,
          // 탭 바(extendBody) 뒤로 마지막 콘텐츠가 가려지지 않게 한다.
          SliverToBoxAdapter(child: SizedBox(height: bottomInset + PassqlSpacing.xl)),
        ],
      ),
    );
  }
}
