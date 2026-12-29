import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/error/app_exception.dart';
import '../../../core/utils/relative_time.dart';
import '../../../data/models/bookmark/question_bookmark_models.dart';
import '../../../router/app_routes.dart';
import '../../design/design.dart';
import '../../providers/bookmark_providers.dart';
import '../../widgets/bookmark/bookmark_swipe_to_remove.dart';
import '../../widgets/common/app_toast.dart';
import '../../widgets/mock_exam/mock_exam_number_grid.dart';
import '../../widgets/question/question_preview_row.dart';

/// 즐겨찾기 화면 (#1082): 즐겨찾기 풀기 버튼 > 최근 추가 순 목록 (누르면 그 문제 풀기, 밀면 해제 #1433)
/// 프로필 즐겨찾기 행에서 진입, 등급 제한 없음
class BookmarksPage extends ConsumerWidget {
  const BookmarksPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmarksAsync = ref.watch(bookmarksProvider);
    // 이번 실행에서 해제한 문제는 서버 응답을 기다리지 않고 뺌 (실패하면 값이 되돌아와 줄이 돌아옴)
    final overrides = ref.watch(questionBookmarkOverridesProvider);
    return Scaffold(
      appBar: PassqlNavBar(title: '즐겨찾기', leading: PassqlNavLeading.back),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            PassqlSpacing.md,
            PassqlSpacing.xs,
            PassqlSpacing.md,
            PassqlSpacing.xl,
          ),
          // 로딩 자리 스켈레톤 > 목록·빈·오류 페이드 교체
          child: PassqlAsyncSwitcher(
            value: bookmarksAsync,
            loadingBuilder: () => const PassqlListSkeleton(),
            onRetry: () => ref.invalidate(bookmarksProvider),
            failureTargetWithParticle: '즐겨찾기를',
            dataBuilder: (response) {
              final items = [
                for (final bookmark in response.items)
                  if (overrides[bookmark.questionUuid] != false) bookmark,
              ];
              if (items.isEmpty && !response.hasNext) {
                return PassqlStatusView.empty(
                  icon: CupertinoIcons.star,
                  title: '즐겨찾기한 문제가 없어요',
                  message: '풀이 화면 위 별을 누르면 여기에 모여요',
                );
              }
              return _BookmarkContent(
                items: items,
                totalCount:
                    response.totalCount -
                    (response.items.length - items.length),
                hasNext: response.hasNext,
                onRemove: (questionUuid) =>
                    _removeBookmark(context, ref, questionUuid),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// 해제: 화면에서 먼저 뺌 > 되돌리기 토스트. 실패하면 줄이 돌아오고 오류 토스트
/// 화면 context 를 받음 (마지막 줄을 지우면 목록 위젯이 사라짐)
Future<void> _removeBookmark(
  BuildContext context,
  WidgetRef ref,
  String questionUuid,
) async {
  // 화면을 나간 뒤 되돌리기를 눌러도 동작하게 notifier 를 미리 잡음
  final overrides = ref.read(questionBookmarkOverridesProvider.notifier);

  Future<void> change({required bool isBookmarked}) async {
    try {
      await overrides.toggle(questionUuid, isBookmarked: isBookmarked);
    } catch (error) {
      if (context.mounted) showAppToast(context, error.asAppException.message);
    }
  }

  PassqlHaptics.playSelection();
  showAppToast(
    context,
    '해제했어요',
    actionLabel: '되돌리기',
    onAction: () => change(isBookmarked: true),
  );
  await change(isBookmarked: false);
}

/// 풀기 버튼 > 목록 > (더 있으면) 안내 한 줄
class _BookmarkContent extends StatelessWidget {
  const _BookmarkContent({
    required this.items,
    required this.totalCount,
    required this.hasNext,
    required this.onRemove,
  });

  final List<QuestionBookmarkItem> items;
  final int totalCount;
  final bool hasNext;
  final void Function(String questionUuid) onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.passqlColors;
    final practiceCount = totalCount < bookmarkPracticeSetSize
        ? totalCount
        : bookmarkPracticeSetSize;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PassqlButton(
          label: '즐겨찾기 $practiceCount문제 풀기',
          icon: CupertinoIcons.play_fill,
          onPressed: () => context.push(AppRoutes.bookmarkPractice),
        ),
        const SizedBox(height: PassqlSpacing.md),
        PassqlGroupedSection(
          header: '최근 추가한 순 $totalCount문제',
          children: [
            for (final bookmark in items)
              BookmarkSwipeToRemove(
                key: ValueKey(bookmark.questionUuid),
                onRemove: () => onRemove(bookmark.questionUuid),
                child: _BookmarkRow(bookmark: bookmark),
              ),
          ],
        ),
        if (hasNext) ...[
          const SizedBox(height: PassqlSpacing.xs),
          Text(
            '최근 추가한 $bookmarkListPageSize문제까지 보여요',
            textAlign: TextAlign.center,
            style: PassqlTypography.footnote.copyWith(
              color: colors.secondaryLabel,
            ),
          ),
        ],
      ],
    );
  }
}

class _BookmarkRow extends StatelessWidget {
  const _BookmarkRow({required this.bookmark});

  final QuestionBookmarkItem bookmark;

  @override
  Widget build(BuildContext context) {
    return QuestionPreviewRow(
      leading: Icon(
        PassqlSemanticIcons.bookmark,
        size: PassqlIconSize.lg,
        color: context.passqlColors.warning,
      ),
      leadingSemanticLabel: '즐겨찾기',
      stemPreview: bookmark.stemPreview,
      // 메타 한 줄: 토픽 | 과목 | 추가 시점
      metaParts: [
        bookmark.topicName ?? '',
        mockExamSubjectShortName(bookmark.subject),
        formatRelativeDay(bookmark.bookmarkedAt),
      ],
      onTap: () =>
          context.push(AppRoutes.questionDetail(bookmark.questionUuid)),
    );
  }
}
