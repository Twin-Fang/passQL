import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/mock_exam/mock_exam_study_progress_store.dart';
import '../../data/models/mock_exam/mock_exam_result.dart';
import '../../data/models/mock_exam/mock_exam_round_list.dart';
import '../../data/models/progress/expected_pass_response.dart';
import '../../data/sources/api_providers.dart';
import 'pro_ui_providers.dart';
import 'session_reset.dart';

/// 모의고사 회차 목록 (#866): 시험 형식·풀이 중 응시·회차별 시작 판정 (서버가 마감 지난 응시를 먼저 채점)
/// 로그아웃이면 로딩 유지 (API 호출 없음)
final mockExamRoundsProvider =
    FutureProvider.autoDispose<MockExamRoundListResponse>((ref) async {
      if (ref.watch(currentMemberUuidProvider) == null) {
        return waitForSignedInMember();
      }
      return ref.read(mockExamApiProvider).getRounds();
    });

/// 점수 추이 (프로 전용): 무료(결제 켜짐)면 요청 없이 null > 잠금 미리보기
final mockExamHistoryProvider =
    FutureProvider.autoDispose<MockExamHistoryResponse?>((ref) async {
      if (ref.watch(currentMemberUuidProvider) == null) {
        return waitForSignedInMember();
      }
      final mockExamApi = ref.read(mockExamApiProvider);
      if (await watchIsProFeatureLocked(ref)) return null;
      return mockExamApi.getHistory();
    });

/// 예상 합격률 (#1086, 무료 공개): 최근 모의고사 최대 5회 기준 + 공식 합격률
/// 로그아웃이면 로딩 유지 (API 호출 없음)
final expectedPassProvider = FutureProvider.autoDispose<ExpectedPassResponse>((
  ref,
) async {
  if (ref.watch(currentMemberUuidProvider) == null) {
    return waitForSignedInMember();
  }
  return ref.read(progressApiProvider).getExpectedPass();
});

/// 응시 결과 (결과·문항 해설 화면 공용, 조회 시점 등급으로 서버가 잠금 판정)
final mockExamResultProvider = FutureProvider.autoDispose
    .family<MockExamResultResponse, String>((ref, attemptUuid) async {
      return ref.read(mockExamApiProvider).getResult(attemptUuid);
    });

/// 학습 모드 기기 진도 (회차 행 표시): 푼 문항 수(이번 바퀴), 한 번이라도 끝냈는지
typedef MockExamStudyProgress = ({int answeredCount, bool isCompleted});

/// 회차별 학습 모드 진도 (기기 저장, #1184): 학습 흐름이 풀 때마다·끝낼 때 다시 읽게 무효화
final mockExamStudyProgressProvider = FutureProvider.autoDispose
    .family<MockExamStudyProgress, String>((ref, roundUuid) async {
      final memberUuid = ref.watch(currentMemberUuidProvider);
      if (memberUuid == null) return waitForSignedInMember();
      final correctness = await MockExamStudyProgressStore.readCorrectness(
        memberUuid,
        roundUuid,
      );
      final completedRoundUuids =
          await MockExamStudyProgressStore.readCompletedRoundUuids(memberUuid);
      return (
        answeredCount: correctness.length,
        isCompleted: completedRoundUuids.contains(roundUuid),
      );
    });

/// 학습 모드 문항 uuid (#1084, 시험 번호 순서, 학습 가능 판정은 서버)
Future<List<String>> fetchMockExamStudyQuestionUuids(
  WidgetRef ref,
  String roundUuid,
) async {
  final studySet = await ref.read(mockExamApiProvider).getStudySet(roundUuid);
  return studySet.questionUuids;
}

/// 시작 또는 같은 회차 이어 풀기 > 응시 UUID (시작 판정은 서버, 목록은 다시 받음)
Future<String> startOrResumeMockExam(WidgetRef ref, String roundUuid) async {
  final sheet = await ref.read(mockExamApiProvider).startOrResume(roundUuid);
  ref.invalidate(mockExamRoundsProvider);
  return sheet.attemptUuid;
}

/// 응시별: 마감 뒤라 반영되지 않은 답의 수 (결과 화면 안내, 앱을 다시 켜면 0)
final mockExamUnappliedCountProvider = StateProvider.family<int, String>(
  (ref, attemptUuid) => 0,
);
