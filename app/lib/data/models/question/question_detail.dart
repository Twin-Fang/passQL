import 'package:freezed_annotation/freezed_annotation.dart';
import 'choice_set_summary.dart';
import 'question_schema_table.dart';

part 'question_detail.freezed.dart';
part 'question_detail.g.dart';

/// 문제 상세 응답. executionMode에 따라 UI 분기.
/// EXECUTABLE: SQL 실행 + 스키마 표시
/// CONCEPT_ONLY: 텍스트 선택지만 표시
@freezed
abstract class QuestionDetail with _$QuestionDetail {
  const factory QuestionDetail({
    required String questionUuid,
    String? topicName,
    String? subtopicName,
    int? difficulty,
    String? executionMode,
    required String stem,
    // 지문 아래 그림 SVG (ERD 등, 없으면 null, #1132)
    String? figureSvg,
    String? schemaDisplay,
    String? schemaDdl,
    String? schemaSampleData,
    String? schemaIntent,
    // 테이블 미리보기 (구버전 서버면 빈 목록 > 화면이 DDL 원문으로 대체, #520)
    @Default([]) List<QuestionSchemaTable> schemaTables,
    String? answerSql,
    String? hint,
    @Default([]) List<ChoiceSetSummary> choiceSets,
    // 최신 출제 경향 반영 문제 ('최신 경향' 배지, 구버전 서버면 false, #523)
    @Default(false) bool isLatestTrend,
    // 오늘의 세트 무료 체험: 무료 회원도 이 문제에서 SQL 실행·AI 해설 사용 (구버전 서버면 false, #992)
    @Default(false) bool isDailySetFreeTrial,
    // 로그인 회원의 즐겨찾기 여부 (구버전 서버면 false, #1082)
    @Default(false) bool isBookmarked,
  }) = _QuestionDetail;

  factory QuestionDetail.fromJson(Map<String, dynamic> json) =>
      _$QuestionDetailFromJson(json);
}
