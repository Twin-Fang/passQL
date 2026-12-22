package com.passql.web.controller;

import com.passql.application.service.LockScreenQuestionService;
import com.passql.common.dto.Author;
import com.passql.member.auth.presentation.annotation.AuthMember;
import com.passql.member.auth.presentation.security.LoginMember;
import com.passql.question.dto.ExecuteResult;
import com.passql.question.dto.ExecuteSqlRequest;
import com.passql.question.dto.LockScreenQuestionResponse;
import com.passql.question.dto.QuestionDetail;
import com.passql.question.dto.QuestionSummary;
import com.passql.question.dto.RecommendationsRequest;
import com.passql.question.dto.RecommendationsResponse;
import com.passql.question.dto.SubmitRequest;
import com.passql.question.dto.SubmitResult;
import com.passql.submission.dto.HardestQuestionsResponse;
import com.passql.submission.service.HardestQuestionService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import kr.suhsaechan.suhapilog.annotation.ApiLog;
import kr.suhsaechan.suhapilog.annotation.ApiLogs;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.util.List;
import java.util.UUID;

@Tag(name = "Question", description = "문제 조회 / SQL 실행 / 제출")
public interface QuestionControllerDocs {

  @ApiLogs({
      @ApiLog(date = "2026.04.07", author = Author.SUHSAECHAN, issueNumber = 1, description = "문제 목록 조회 API 추가"),
      @ApiLog(date = "2026.04.08", author = Author.SUHSAECHAN, issueNumber = 22, description = "Entity UUID 통일 재작성: questionUuid/topicUuid 기반으로 응답 전환 (Long id → UUID)"),
      @ApiLog(date = "2026.10.18", author = Author.SUHSAECHAN, issueNumber = 523, description = "latestTrend 필터·응답 isLatestTrend 추가 (최신 출제 경향 문제만 풀기, '최신 경향' 배지)"),
      @ApiLog(date = "2026.11.07", author = Author.SUHSAECHAN, issueNumber = 860, description = "필터 유무와 관계없이 프로 전용(TOPIC_PRACTICE, 무료 403 PRO_REQUIRED), 페이지 크기 최대 50"),
  })
  @Operation(summary = "문제 목록 조회", description = "토픽 골라 풀기 전용 (결제 켜짐 무료 회원 403 PRO_REQUIRED). " +
      "latestTrend=true 면 최신 출제 경향 문제만. 응답 isLatestTrend 는 '최신 경향' 배지 표시 여부. size 최대 50 으로 보정.")
  ResponseEntity<Page<QuestionSummary>> getQuestions(
      @AuthMember LoginMember loginMember,
      @RequestParam(required = false) String topic,
      @RequestParam(required = false) String subtopic,
      @RequestParam(required = false) Integer difficulty,
      @RequestParam(required = false) String mode,
      @RequestParam(required = false) Boolean latestTrend,
      Pageable pageable
  );

  @ApiLogs({
      @ApiLog(date = "2026.10.22", author = Author.SUHSAECHAN, issueNumber = 576, description = "랜덤 풀기 목록 API 추가 (안 푼 문제 우선)"),
      @ApiLog(date = "2026.12.03", author = Author.SUHSAECHAN, issueNumber = 1269, description = "잠금화면 문제 난이도 상한 maxDifficulty 파라미터 추가 (기본 5 = 제한 없음)"),
  })
  @Operation(summary = "랜덤 풀기 문제 목록",
      description = "활성 문제 중 안 푼 문제를 우선해 무작위로 고르고, 부족하면 푼 문제로 채운다. " +
          "size 기본 10, 1~10 으로 보정. 목록만 내려주며 하루 문제 수 제한은 문제 상세 열기(GET /questions/{id})와 제출에서 적용.")
  ResponseEntity<List<QuestionSummary>> getRandomQuestions(
      @AuthMember LoginMember loginMember,
      @RequestParam(defaultValue = "10") int size
  );

  @ApiLogs({
      @ApiLog(date = "2026.11.16", author = Author.SUHSAECHAN, issueNumber = 1080, description = "오답률 TOP API 추가: 회원별 첫 제출 기준 오답률, 첫 제출 20명 미만 제외, 1시간 집계 캐시"),
  })
  @Operation(summary = "오답률 TOP",
      description = """
          ## 인증(JWT): **필요** | 등급 제한 없음 (풀이는 문제 상세 열기의 크레딧 규칙)

          ## 집계
          - 활성 문제별 회원 첫 제출만 셈 (테스트 계정 제외)
          - 오답률 = 첫 제출 오답 회원 수 / 첫 제출 회원 수, 첫 제출 회원 20명 미만 문제 제외
          - 오답률 내림차순 (같으면 첫 제출 회원 많은 순), 서버 메모리 1시간 보관 (기동 후 첫 요청에서 계산)

          ## 요청 파라미터
          - limit (기본 30, 1~30 보정)

          ## 반환값 (HardestQuestionsResponse)
          - items[]: rank, questionUuid, stemPreview(50자), topicName, subject(SUBJECT_ONE | SUBJECT_TWO), wrongRatePercent(소수 1자리), attemptCount
          - aggregatedAt: 집계 기준 시각, minimumAttemptCount: 20
          """)
  ResponseEntity<HardestQuestionsResponse> getHardestQuestions(
      @AuthMember LoginMember loginMember,
      @RequestParam(defaultValue = HardestQuestionService.DEFAULT_LIMIT) int limit
  );

  @ApiLogs({
      @ApiLog(date = "2026.11.12", author = Author.SUHSAECHAN, issueNumber = 990, description = "잠금화면 문제 1개 API 추가 (바로 열 수 있는 문제만, 안 푼 문제 우선)"),
  })
  @Operation(summary = "잠금화면 문제 1개",
      description = """
          ## 인증(JWT): **필요**
          Android 잠금화면 위에 띄울 문제 1개를 고른다.

          ## 요청 파라미터
          - isExecutableExcluded (선택, 기본 false): true 면 실행형(EXECUTABLE) 제외 (앱 "객관식만" 옵션)
          - maxDifficulty (선택, 기본 5, 1~5): 이 난이도 이하 문제만 (5 = 제한 없음). 범위 밖 값은 400 이 아니라 1~5 로 보정
            (앱 3단계: 쉬움 2, 보통 3, 어려움 5)

          ## 선택 규칙
          - 난이도 maxDifficulty 이하 문제만 (안 푼 문제도 이 범위 안에서만 고름)
          - 선택지 세트가 준비된 문제만 (AI 선택지 생성 SSE 대기 없음)
          - 최근에 본 것(excludeQuestionUuids) 제외 > 안 푼 짧은 문제(지문 150자 이하, 표·그림 없음) > 안 푼 문제 > 푼 문제 (#1308)
          - maxDifficulty 기본 3 (보통까지)
          - 관리자 설정 lockscreen.include_executable=false 면 요청과 무관하게 실행형 제외

          ## 반환값
          - 200 LockScreenQuestionResponse { questionUuid }
          - 204: 관리자 설정 lockscreen.enabled=false 이거나 출제할 문제 없음
          - 하루 문제 수 제한은 여기서 판정하지 않음 (GET /questions/{questionUuid}·제출에서 기존대로)
          """)
  ResponseEntity<LockScreenQuestionResponse> getLockScreenQuestion(
      @AuthMember LoginMember loginMember,
      @RequestParam(defaultValue = "false") boolean isExecutableExcluded,
      @RequestParam(defaultValue = LockScreenQuestionService.DEFAULT_MAX_DIFFICULTY) int maxDifficulty,
      @RequestParam(required = false) List<UUID> excludeQuestionUuids
  );

  @ApiLogs({
      @ApiLog(date = "2026.04.08", author = Author.SUHSAECHAN, issueNumber = 6, description = "추천 문제 조회 API 추가"),
      @ApiLog(date = "2026.04.08", author = Author.SUHSAECHAN, issueNumber = 22, description = "네이티브 쿼리를 exclude 유무 기준 2분기로 분리하여 UUID 바인딩 타입 안전성 확보"),
      @ApiLog(date = "2026.04.13", author = Author.SUHSAECHAN, issueNumber = 63, description = "memberUuid 파라미터 추가 — RAG 기반 개인화 추천 도입, RecommendationService 위임, 오답 없거나 AI 실패 시 RANDOM fallback"),
      @ApiLog(date = "2026.04.24", author = Author.SUHSAECHAN, issueNumber = 284, description = "excludeQuestionUuids 복수 파라미터로 변경 — 세션 내 중복 노출 제외 지원"),
      @ApiLog(date = "2026.04.26", author = Author.SUHSAECHAN, issueNumber = 291, description = "GET → POST 전환 — 쿼리스트링 누적 시 Tomcat 8KB 헤더 한도 초과(400) 해결, RequestBody로 변경"),
  })
  @Operation(summary = "추천 문제 조회",
      description = "JWT 인증 회원 기준 RAG 기반 개인화 추천(최근 오답 벡터 평균 → Qdrant 유사도 검색). " +
          "오답 기록 없으면 활성 문제 풀에서 RANDOM 추천. " +
          "size 기본 3, 최대 5. excludeQuestionUuids 미지정 시 오늘의 데일리 챌린지 자동 제외.")
  ResponseEntity<RecommendationsResponse> getRecommendations(
      @AuthMember LoginMember loginMember,
      @RequestBody RecommendationsRequest request
  );

  @ApiLogs({
      @ApiLog(date = "2026.04.07", author = Author.SUHSAECHAN, issueNumber = 1, description = "문제 상세 조회 API 추가"),
      @ApiLog(date = "2026.04.08", author = Author.SUHSAECHAN, issueNumber = 22, description = "PathVariable: Long id → UUID questionUuid. 응답 DTO(topicName/subtopicName) UUID 기반으로 변경"),
      @ApiLog(date = "2026.10.16", author = Author.SUHSAECHAN, issueNumber = 503, description = "정답 노출 차단: answerSql·isCorrect·rationale 은 null, choiceSets 는 최신 OK 세트 1개만"),
      @ApiLog(date = "2026.10.18", author = Author.SUHSAECHAN, issueNumber = 520, description = "schemaTables 추가: schemaDdl·schemaSampleData 를 테이블별 컬럼(이름·타입·PK·FK)·샘플 행으로 해석해 제공"),
      @ApiLog(date = "2026.10.18", author = Author.SUHSAECHAN, issueNumber = 523, description = "isLatestTrend 추가: 최신 출제 경향 반영 문제 여부 ('최신 경향' 배지)"),
      @ApiLog(date = "2026.11.07", author = Author.SUHSAECHAN, issueNumber = 879, description = "비활성 문제는 404 QUESTION_NOT_FOUND"),
      @ApiLog(date = "2026.11.12", author = Author.SUHSAECHAN, issueNumber = 992, description = "isDailySetFreeTrial 추가: 무료 회원이 오늘의 세트 문제에서 SQL 실행·AI 해설을 쓸 수 있는지"),
      @ApiLog(date = "2026.11.16", author = Author.SUHSAECHAN, issueNumber = 1082, description = "isBookmarked 추가: 로그인 회원의 즐겨찾기 여부"),
  })
  @Operation(summary = "문제 상세 조회", description = "풀이용 상세. 정답 SQL·정답 여부·해설은 내려가지 않는다(제출 응답에서만 제공).")
  ResponseEntity<QuestionDetail> getQuestion(
      @AuthMember LoginMember loginMember,
      @PathVariable UUID questionUuid
  );

  @ApiLogs({
      @ApiLog(date = "2026.04.07", author = Author.SUHSAECHAN, issueNumber = 1, description = "SQL 실행(테스트) API 추가"),
      @ApiLog(date = "2026.04.08", author = Author.SUHSAECHAN, issueNumber = 22, description = "PathVariable: Long id → UUID questionUuid"),
      @ApiLog(date = "2026.04.10", author = Author.SUHSAECHAN, issueNumber = 70, description = "QuestionExecutionService 경유로 전환: sandboxDbName 기반 실행, CONCEPT_ONLY 에러 처리 추가"),
      @ApiLog(date = "2026.11.07", author = Author.SUHSAECHAN, issueNumber = 879, description = "본문 Map → ExecuteSqlRequest(필드 이름 sql 그대로), 빈 sql 은 400 VALIDATION_ERROR"),
      @ApiLog(date = "2026.11.12", author = Author.SUHSAECHAN, issueNumber = 992, description = "무료 회원도 오늘의 세트 문제는 실행 가능 (그 외 문제는 403 PRO_REQUIRED)"),
  })
  @Operation(summary = "SQL 실행",
      description = "EXECUTABLE 문제만 허용. body: { \"sql\": \"SELECT ...\" }. " +
          "CONCEPT_ONLY 문제에 호출 시 400 INVALID_EXECUTION_MODE 반환. " +
          "결제 켜짐 무료 회원은 오늘의 세트 문제만 실행, 그 외 403 PRO_REQUIRED.")
  ResponseEntity<ExecuteResult> executeChoice(
      @AuthMember LoginMember loginMember,
      @PathVariable UUID questionUuid,
      @RequestBody ExecuteSqlRequest request
  );

  @ApiLogs({
      @ApiLog(date = "2026.04.10", author = Author.SUHSAECHAN, issueNumber = 69,
              description = "SSE 선택지 생성 엔드포인트 추가"),
      @ApiLog(date = "2026.10.15", author = Author.SUHSAECHAN, issueNumber = 460,
              description = "error 이벤트에 errorCode 필드 추가 (ErrorCode enum 값, 기존 code 필드는 출시 앱 호환으로 같은 값 유지)")
  })
  @Operation(summary = "AI 선택지 세트 생성 (SSE)",
      description = "AI가 4지선다 선택지를 실시간 생성. SSE 이벤트: status(generating/validating), complete(choiceSetId+choices), error(errorCode, code(구버전 호환), message, retryable). " +
          "생성된 세트는 DB에 저장되어 관리자 화면에서 조회 가능. JWT 인증 필요.")
  SseEmitter generateChoices(
      @PathVariable UUID questionUuid,
      @AuthMember LoginMember loginMember
  );

  @ApiLogs({
      @ApiLog(date = "2026.04.07", author = Author.SUHSAECHAN, issueNumber = 1, description = "문제 제출 API 추가"),
      @ApiLog(date = "2026.04.08", author = Author.SUHSAECHAN, issueNumber = 22, description = "PathVariable: Long id → UUID questionUuid. Header: X-User-UUID(String) → X-Member-UUID(UUID). Body: selectedKey → selectedChoiceKey (구 selectedKey 한시적 fallback 지원)"),
      @ApiLog(date = "2026.04.10", author = Author.SUHSAECHAN, issueNumber = 57, description = "Request Body를 Map → SubmitRequest DTO로 변경하여 Swagger 스키마 정확도 개선"),
      @ApiLog(date = "2026.04.10", author = Author.SUHSAECHAN, issueNumber = 69,
              description = "SubmitRequest에 choiceSetId 추가, SubmitResult에 ExecuteResult 비교 필드(selectedResult/correctResult/correctSql/selectedSql) 추가"),
      @ApiLog(date = "2026.11.07", author = Author.SUHSAECHAN, issueNumber = 860,
              description = "다른 문제의 선택지 세트 제출 400 QUIZ_SESSION_CHOICE_SET_MISMATCH, 하루 문제 수 제한을 제출에도 적용(403 FREE_DAILY_LIMIT_REACHED·429 FAIR_USE_DAILY_LIMIT_REACHED), 무료 회원 같은 세트 재제출은 rationale 없음"),
      @ApiLog(date = "2026.11.07", author = Author.SUHSAECHAN, issueNumber = 879,
              description = "choiceSetId·selectedChoiceKey 필수(없으면 400 VALIDATION_ERROR), 내린 세트 404 CHOICE_SET_UNAVAILABLE, 비활성 문제 404 QUESTION_NOT_FOUND, 실행 결과를 못 보는 회원은 샌드박스 실행 생략"),
      @ApiLog(date = "2026.11.12", author = Author.SUHSAECHAN, issueNumber = 999,
              description = "FULL_EXPLANATION 잠긴 응답에 basicExplanation(정답 보기 저장 근거)·lockedExplanationOutline(상세 해설 섹션 종류·대략 글자 수) 추가"),
  })
  @Operation(summary = "문제 제출",
      description = "선택지 제출 후 정답 여부 + SQL 실행 결과 비교 반환. JWT 인증 필요. " +
          "Body: { \"choiceSetId\": \"uuid\", \"selectedChoiceKey\": \"A\" }. " +
          "EXECUTABLE 문제: selectedResult/correctResult에 양쪽 SQL 실행 결과 포함. CONCEPT_ONLY: null. " +
          "choiceSetId 는 경로 문제의 세트여야 함(아니면 400 QUIZ_SESSION_CHOICE_SET_MISMATCH). " +
          "하루 문제 수 제한은 문제 열기와 같은 판정(오늘의 문제·예전에 푼 문제는 제외).")
  ResponseEntity<SubmitResult> submit(
      @PathVariable UUID questionUuid,
      @AuthMember LoginMember loginMember,
      @RequestBody SubmitRequest request
  );
}
