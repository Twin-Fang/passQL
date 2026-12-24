import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/error/app_exception.dart';
import '../../../data/models/notification/notification_models.dart';
import '../../../router/app_routes.dart';
import '../../design/design.dart';
import '../../providers/notification_inbox_providers.dart';
import '../../providers/push_notification_providers.dart';
import '../../providers/unread_notification_providers.dart';
import '../common/app_toast.dart';
import '../common/load_more_status_sliver.dart';
import '../common/load_more_scroll_metrics.dart';
import 'notification_list_row.dart';
import 'notification_permission_flow.dart';
import 'notification_permission_texts.dart';
import 'open_notification_item.dart';

/// 알림함 탭 1개의 본문: 머리글(모두 읽음) + 목록 + 당겨서 새로고침 + 커서 무한 스크롤
/// 공지 탭은 노출 중 공지만 > 아래에 지난 공지 전체 목록 링크 (#529)
/// 상태 4종: 로딩, 오류(다시 시도), 빈 목록, 목록
class NotificationInboxList extends ConsumerStatefulWidget {
  const NotificationInboxList({super.key, required this.category});

  final NotificationCategory category;

  @override
  ConsumerState<NotificationInboxList> createState() =>
      _NotificationInboxListState();
}

class _NotificationInboxListState extends ConsumerState<NotificationInboxList> {
  final _scrollController = ScrollController();

  // 구분선 시작 위치: 행 왼쪽 여백 + 안 읽음 점 + 아이콘 타일까지 (NotificationListRow 배치와 같게)
  static const double _separatorIndent =
      PassqlSpacing.md +
      PassqlSize.unreadDot +
      PassqlSpacing.xs +
      PassqlSize.iconTile +
      PassqlSpacing.sm;

  // 탭별 머리글 (알림: 보관 기간, 공지: 노출 기준)
  static const Map<NotificationCategory, String> _headerTexts = {
    NotificationCategory.general: '최근 90일',
    NotificationCategory.notice: '노출 중인 공지',
  };
  // 읽음 처리는 보고 있는 탭의 항목만 > 버튼 문구에 범위를 드러냄
  static const Map<NotificationCategory, String> _markAllReadLabels = {
    NotificationCategory.general: '알림 모두 읽음',
    NotificationCategory.notice: '공지 모두 읽음',
  };
  static const Map<NotificationCategory, ({String title, String message})>
  _emptyTexts = {
    NotificationCategory.general: (
      title: '아직 알림이 없어요',
      message: '새 소식이 오면 여기에 보관돼요',
    ),
    NotificationCategory.notice: (
      title: '노출 중인 공지가 없어요',
      message: '새 공지가 올라오면 여기에서 볼 수 있어요',
    ),
  };

  static const String _pastNoticesLabel = '지난 공지 전체 보기';

  // 알림 탭 빈 화면, 이 기기 알림이 꺼져 있을 때의 안내
  static const String _pushOffEmptyMessage = '알림을 켜면 시험 일정과 학습 알림을 받아요';

  void _openPastNotices() => context.push(AppRoutes.notices);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_loadMoreNearEnd);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  NotificationInboxNotifier get _notifier =>
      ref.read(notificationInboxProvider(widget.category).notifier);

  void _loadMoreNearEnd() {
    if (_scrollController.position.isNearLoadMoreEnd) {
      _notifier.loadMore();
    }
  }

  Future<void> _reload() async {
    await _notifier.reload();
    await ref.read(unreadNotificationCountProvider.notifier).refresh();
  }

  Future<void> _markAllRead() async {
    try {
      await _notifier.markAllRead();
    } on AppException catch (exception) {
      if (mounted) showAppToast(context, exception.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final inbox = ref.watch(notificationInboxProvider(widget.category));
    final inboxState = inbox.valueOrNull;
    if (inboxState == null) {
      return inbox.hasError
          ? PassqlStatusView.error(
              message: loadFailureMessageOf(inbox.error!, '알림을'),
              onRetry: () =>
                  ref.invalidate(notificationInboxProvider(widget.category)),
            )
          : const PassqlStatusView.loading();
    }
    final unreadCount = ref.watch(
      unreadNotificationCountProvider.select(
        (count) => count.of(widget.category),
      ),
    );
    final colors = context.passqlColors;
    final isNoticeTab = widget.category == NotificationCategory.notice;
    // 알림 탭 빈 화면에서 알림 켜기 버튼을 둘지 (권한 없음·미결정·수신 꺼짐, 확인 중이면 숨김)
    final pushEnabled = ref.watch(pushEnabledProvider);
    final shouldOfferPushEnable =
        !isNoticeTab &&
        !pushEnabled.isLoading &&
        pushEnabled.valueOrNull != true;
    return CustomScrollView(
      controller: _scrollController,
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      slivers: [
        PassqlRefreshControl(onRefresh: _reload),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              PassqlSpacing.lg,
              PassqlSpacing.xs,
              PassqlSpacing.xs,
              PassqlSpacing.xxs,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _headerTexts[widget.category]!,
                    style: PassqlTypography.footnote.copyWith(
                      color: colors.secondaryLabel,
                    ),
                  ),
                ),
                PassqlButton(
                  label: _markAllReadLabels[widget.category]!,
                  onPressed: unreadCount > 0 ? _markAllRead : null,
                  variant: PassqlButtonVariant.plain,
                  size: PassqlButtonSize.small,
                  isFullWidth: false,
                ),
              ],
            ),
          ),
        ),
        // 빈 목록: 공지 탭은 '지난 공지 전체 보기', 알림 탭은 알림이 꺼져 있으면 '알림 받기'
        if (inboxState.items.isEmpty)
          PassqlSliverFillStatus(
            child: PassqlStatusView.empty(
              icon: CupertinoIcons.bell,
              title: _emptyTexts[widget.category]!.title,
              message: shouldOfferPushEnable
                  ? _pushOffEmptyMessage
                  : _emptyTexts[widget.category]!.message,
              actionLabel: isNoticeTab
                  ? _pastNoticesLabel
                  : shouldOfferPushEnable
                  ? NotificationPermissionTexts.acceptLabel
                  : null,
              onAction: isNoticeTab
                  ? _openPastNotices
                  : shouldOfferPushEnable
                  ? () => enablePushNotificationsWithGuide(context, ref)
                  : null,
            ),
          )
        else
          // 보이는 행만 그림 (묶음 모양은 행마다 위·아래 모서리로 이어 붙임)
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: PassqlSpacing.md),
            sliver: SliverList.builder(
              itemCount: inboxState.items.length,
              itemBuilder: (context, index) {
                final item = inboxState.items[index];
                return _GroupedRowSlot(
                  key: ValueKey(item.id),
                  isFirst: index == 0,
                  isLast: index == inboxState.items.length - 1,
                  separatorIndent: _separatorIndent,
                  child: NotificationListRow(
                    item: item,
                    onTap: () => openNotificationItem(context, ref, item),
                  ),
                );
              },
            ),
          ),
        if (isNoticeTab && inboxState.items.isNotEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: PassqlSpacing.xs),
              child: Center(
                child: PassqlButton(
                  label: _pastNoticesLabel,
                  onPressed: _openPastNotices,
                  variant: PassqlButtonVariant.plain,
                  size: PassqlButtonSize.small,
                  isFullWidth: false,
                ),
              ),
            ),
          ),
        LoadMoreStatusSliver(
          isLoadingMore: inboxState.isLoadingMore,
          hasLoadMoreFailed: inboxState.hasLoadMoreFailed,
          onRetry: _notifier.loadMore,
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: MediaQuery.paddingOf(context).bottom + PassqlSpacing.xl,
          ),
        ),
      ],
    );
  }
}

/// 묶음 목록 한 칸: 카드 바탕 + 첫 칸 위·끝 칸 아래 모서리 + 다음 칸과의 구분선 ([PassqlGroupedSection] 과 같은 모양)
class _GroupedRowSlot extends StatelessWidget {
  const _GroupedRowSlot({
    super.key,
    required this.isFirst,
    required this.isLast,
    required this.separatorIndent,
    required this.child,
  });

  final bool isFirst;
  final bool isLast;
  final double separatorIndent;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    const corner = Radius.circular(PassqlRadius.lg);
    const innerCorner = Radius.circular(PassqlRadius.lg - PassqlSize.hairline);
    // 행마다 잘라 그리는 묶음이라 테두리는 선 색 바탕 + 선 두께만큼 안쪽 card 면으로 표현
    return ClipRRect(
      borderRadius: BorderRadius.vertical(
        top: isFirst ? corner : Radius.zero,
        bottom: isLast ? corner : Radius.zero,
      ),
      child: ColoredBox(
        color: colors.separator,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            PassqlSize.hairline,
            isFirst ? PassqlSize.hairline : 0,
            PassqlSize.hairline,
            isLast ? PassqlSize.hairline : 0,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.vertical(
              top: isFirst ? innerCorner : Radius.zero,
              bottom: isLast ? innerCorner : Radius.zero,
            ),
            child: ColoredBox(
              color: colors.card,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  child,
                  if (!isLast)
                    Padding(
                      padding: EdgeInsets.only(left: separatorIndent),
                      child: Container(
                        height: PassqlSize.hairline,
                        color: colors.separator,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
