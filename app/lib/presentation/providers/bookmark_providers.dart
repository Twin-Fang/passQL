import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/bookmark/question_bookmark_models.dart';
import '../../data/sources/api_providers.dart';
import 'question_providers.dart';
import 'session_reset.dart';

/// 즐겨찾기 목록 한 번에 받는 개수 (서버 최대, #1082)
const bookmarkListPageSize = 50;

/// 즐겨찾기 풀기 한 번에 푸는 문제 수 (서버 최대)
const bookmarkPracticeSetSize = 10;

/// 즐겨찾기 목록 (최근 추가 순 첫 페이지). 로그아웃이면 빈 목록
final bookmarksProvider = FutureProvider.autoDispose<QuestionBookmarksResponse>(
  (ref) async {
    if (ref.watch(currentMemberUuidProvider) == null) {
      return const QuestionBookmarksResponse();
    }
    return ref
        .read(bookmarkApiProvider)
        .getBookmarks(page: 0, size: bookmarkListPageSize);
  },
);

/// 이번 실행에서 바꾼 즐겨찾기 상태 {문제 uuid: 즐겨찾기 여부}
/// 문제 상세 응답(isBookmarked)보다 우선, 회원이 바뀌면 비움
class QuestionBookmarkOverrides extends Notifier<Map<String, bool>> {
  // 문제별 마지막 요청 (값 = 끝난 뒤 서버가 그 요청의 상태인지): 같은 문제는 순서대로 보냄 (#1433)
  final Map<String, Future<bool>> _lastRequests = {};

  @override
  Map<String, bool> build() {
    ref.watch(currentMemberUuidProvider);
    _lastRequests.clear();
    return const {};
  }

  void _set(String questionUuid, bool isBookmarked) =>
      state = {...state, questionUuid: isBookmarked};

  /// 즐겨찾기 바꾸기: 화면 먼저 반영 > 앞 요청 끝나길 기다림 > 서버 요청 > 실패하면 되돌리고 오류 전달
  /// 앞 요청이 실패했으면 서버가 이미 원하는 상태라 보내지 않음, 뒤에 새 요청이 있으면 화면은 그 요청이 정함
  Future<void> toggle(String questionUuid, {required bool isBookmarked}) async {
    _set(questionUuid, isBookmarked);
    final previousRequest = _lastRequests[questionUuid];
    final currentRequest = Completer<bool>();
    _lastRequests[questionUuid] = currentRequest.future;
    bool isLatest() =>
        identical(_lastRequests[questionUuid], currentRequest.future);

    var isServerUpdated = false;
    try {
      if (previousRequest != null && !await previousRequest) {
        isServerUpdated = true;
        return;
      }
      final bookmarkClient = ref.read(bookmarkApiProvider);
      final status = isBookmarked
          ? await bookmarkClient.addBookmark(questionUuid)
          : await bookmarkClient.removeBookmark(questionUuid);
      isServerUpdated = true;
      if (isLatest()) _set(questionUuid, status.isBookmarked);
    } catch (_) {
      if (!isLatest()) return;
      _set(questionUuid, !isBookmarked);
      rethrow;
    } finally {
      currentRequest.complete(isServerUpdated);
      // 마지막 요청이 끝났을 때만 목록을 다시 받음 (중간에 받으면 줄이 잠깐 사라짐, 성공·실패 공통)
      if (isLatest()) {
        _lastRequests.remove(questionUuid);
        ref.invalidate(bookmarksProvider);
      }
    }
  }
}

final questionBookmarkOverridesProvider =
    NotifierProvider<QuestionBookmarkOverrides, Map<String, bool>>(
      QuestionBookmarkOverrides.new,
    );

/// 문제 하나의 즐겨찾기 여부: 바꾼 값 > 상세 응답 값 (상세 불러오기 전이면 null)
final isQuestionBookmarkedProvider = Provider.autoDispose.family<bool?, String>(
  (ref, questionUuid) {
    final overridden = ref.watch(
      questionBookmarkOverridesProvider.select(
        (overrides) => overrides[questionUuid],
      ),
    );
    if (overridden != null) return overridden;
    return ref
        .watch(questionDetailProvider(questionUuid))
        .valueOrNull
        ?.isBookmarked;
  },
);

/// 즐겨찾기 풀기 문제 uuid (무작위 최대 10개)
Future<List<String>> fetchBookmarkPracticeQuestionUuids(WidgetRef ref) async {
  final response = await ref
      .read(bookmarkApiProvider)
      .getPracticeSet(size: bookmarkPracticeSetSize);
  return response.questionUuids;
}
