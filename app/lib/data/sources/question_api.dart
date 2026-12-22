import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/home/recommendations_request.dart';
import '../models/home/question_summary.dart';
import '../models/home/recommendations_response.dart';
import '../models/question/hardest_questions_response.dart';
import '../models/question/question_detail.dart';
import '../models/question/question_list_response.dart';
import '../models/question/execute_request.dart';
import '../models/question/execute_result.dart';
import '../models/question/submit_request.dart';
import '../models/question/submit_result.dart';

part 'question_api.g.dart';

@RestApi()
abstract class QuestionApiClient {
  factory QuestionApiClient(Dio dio, {String baseUrl}) = _QuestionApiClient;

  /// 추천 문제 N개.
  ///
  /// 제외 목록이 쿼리스트링으로 누적되면 서버 헤더 한도(8KB)를 넘어 400이 나므로
  /// 서버가 POST 본문으로 받는다.
  @POST('/questions/recommendations')
  Future<RecommendationsResponse> getRecommendations(
    @Body() RecommendationsRequest body,
  );

  /// 문제 목록 조회 (페이지네이션). topic, difficulty, latestTrend(최신 경향만, #523)는 선택 필터.
  @GET('/questions')
  Future<QuestionListResponse> getQuestions(
    @Query('page') int page,
    @Query('size') int size, {
    @Query('topic') String? topic,
    @Query('difficulty') int? difficulty,
    @Query('latestTrend') bool? latestTrend,
  });

  /// 랜덤 풀기 문제 목록: 안 푼 문제 우선, size 1~10 (하루 제한은 상세 열기에서 적용).
  @GET('/questions/random')
  Future<List<QuestionSummary>> getRandomQuestions({@Query('size') int? size});

  /// 잠금화면 문제 1개 (#990): 200 { questionUuid } 또는 204(낼 문제 없음·기능 꺼짐)
  /// 204 는 본문이 없어 모델 대신 응답 그대로 받음 (해석은 lockScreenQuestionUuidOf)
  @GET('/questions/lockscreen')
  Future<HttpResponse<dynamic>> getLockScreenQuestion(
    @Query('isExecutableExcluded') bool isExecutableExcluded, {
    @Query('maxDifficulty') int? maxDifficulty,
    @Query('excludeQuestionUuids') List<String>? excludeQuestionUuids,
  });

  /// 오답률 TOP (#1080): 첫 제출 기준, limit 최대 30, 등급 제한 없음
  @GET('/questions/hardest')
  Future<HardestQuestionsResponse> getHardestQuestions({
    @Query('limit') int? limit,
  });

  /// 문제 상세 조회.
  @GET('/questions/{questionUuid}')
  Future<QuestionDetail> getQuestion(@Path('questionUuid') String questionUuid);

  /// SQL 실행 (EXECUTABLE 모드 전용). body: { sql: "..." }
  @POST('/questions/{questionUuid}/execute')
  Future<ExecuteResult> executeChoice(
    @Path('questionUuid') String questionUuid,
    @Body() ExecuteRequest body,
  );

  /// 답안 제출. 회원은 토큰으로 식별한다.
  @POST('/questions/{questionUuid}/submit')
  Future<SubmitResult> submitAnswer(
    @Path('questionUuid') String questionUuid,
    @Body() SubmitRequest body,
  );
}
