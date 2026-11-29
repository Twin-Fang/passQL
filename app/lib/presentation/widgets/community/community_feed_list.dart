import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/error/app_exception.dart';
import '../../../data/models/community/community_models.dart';
import '../../../router/app_routes.dart';
import '../../design/design.dart';
import '../common/load_more_status_sliver.dart';
import '../../../router/questions_tab_view.dart';
import '../../providers/community_providers.dart';
import '../../providers/plan_providers.dart';
import 'community_feed_card_tile.dart';

/// 피드 보기 1개의 본문 sliver (#741: 큰 제목 틀 안에 들어가 스크롤·새로고침·더 불러오기는 페이지가 맡음)
/// 상태 4종: 로딩, 오류(다시 시도), 빈 목록, 목록
class CommunityFeedList extends ConsumerWidget {
  const CommunityFeedList({super.key, required this.source});

  final CommunityFeedSource source;

  // 탭별 빈 목록 한 줄 (그림 + 한 줄 + 버튼 하나)
  static const Map<CommunityFeedSource, String> _emptyTitleBySource = {
    CommunityFeedSource.hot: '아직 토론이 없어요',
    CommunityFeedSource.trend: '최신 경향 문제의 의견이 아직 없어요',
    CommunityFeedSource.solved: '푼 문제의 의견이 여기에 모여요',
    CommunityFeedSource.mine: '아직 남긴 의견이 없어요',
  };

  static const String _solveActionLabel = '문제 풀러 가기';
  static const String _latestTrendActionLabel = '최신 경향 보기';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feed = ref.watch(communityFeedProvider(source));
    final feedState = feed.valueOrNull;
    if (feedState == null) {
      return PassqlSliverFillStatus(
        child: feed.hasError
            ? PassqlStatusView.error(
                message: _errorMessageOf(feed.error!),
                onRetry: () => ref.invalidate(communityFeedProvider(source)),
              )
            : const PassqlStatusView.loading(),
      );
    }
    if (feedState.items.isEmpty) {
      // 최신 경향 탭은 PRO 화면이라 무료(잠금 대상)에게는 문제 풀기로 보냄
      final isLatestTrendAction =
          source == CommunityFeedSource.trend &&
          !ref.watch(shouldShowProUiProvider);
      return PassqlSliverFillStatus(
        child: PassqlStatusView.empty(
          icon: CupertinoIcons.chat_bubble_2,
          title: _emptyTitleBySource[source]!,
          actionLabel: isLatestTrendAction
              ? _latestTrendActionLabel
              : _solveActionLabel,
          onAction: () => isLatestTrendAction
              ? context.go(QuestionsTabView.latestTrend.location)
              : context.go(AppRoutes.questions),
        ),
      );
    }
    final colors = context.passqlColors;
    return SliverMainAxisGroup(
      slivers: [
        // 카드 대신 좌우 끝까지 닿는 목록 + 글자 시작선부터 그은 얇은 구분선 (#741)
        SliverList.separated(
          itemCount: feedState.items.length,
          separatorBuilder: (_, _) => ColoredBox(
            color: colors.card,
            child: Padding(
              padding: const EdgeInsets.only(
                left: CommunityFeedCardTile.separatorIndent,
              ),
              child: Container(
                height: PassqlSize.hairline,
                color: colors.separator,
              ),
            ),
          ),
          itemBuilder: (_, index) {
            final card = feedState.items[index];
            return CommunityFeedCardTile(
              key: ValueKey(card.questionUuid),
              card: card,
              shouldShowMyActivity: source == CommunityFeedSource.mine,
              onTap: () =>
                  context.push(AppRoutes.communityQuestion(card.questionUuid)),
            );
          },
        ),
        LoadMoreStatusSliver(
          isLoadingMore: feedState.isLoadingMore,
          hasLoadMoreFailed: feedState.hasLoadMoreFailed,
          onRetry: ref.read(communityFeedProvider(source).notifier).loadMore,
        ),
      ],
    );
  }

  static String _errorMessageOf(Object error) => error is AppException
      ? error.message
      : PassqlLoadFailureCopy.messageOf('토론을');
}
