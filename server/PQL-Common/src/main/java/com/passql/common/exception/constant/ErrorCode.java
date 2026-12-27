package com.passql.common.exception.constant;

import lombok.AllArgsConstructor;
import lombok.Getter;
import org.springframework.http.HttpStatus;

@Getter
@AllArgsConstructor
public enum ErrorCode {

    // Global
    INTERNAL_SERVER_ERROR(HttpStatus.INTERNAL_SERVER_ERROR, "서버에 문제가 발생했습니다."),
    INVALID_REQUEST(HttpStatus.BAD_REQUEST, "잘못된 요청입니다."),
    INVALID_INPUT_VALUE(HttpStatus.BAD_REQUEST, "유효하지 않은 입력값입니다."),
    REQUEST_TOO_LARGE(HttpStatus.PAYLOAD_TOO_LARGE, "요청 용량이 너무 커요."),
    UNAUTHORIZED(HttpStatus.UNAUTHORIZED, "로그인이 필요합니다."),
    ACCESS_DENIED(HttpStatus.FORBIDDEN, "접근이 거부되었습니다."),
    RESOURCE_NOT_FOUND(HttpStatus.NOT_FOUND, "요청한 리소스를 찾을 수 없습니다."),
    METHOD_NOT_ALLOWED(HttpStatus.METHOD_NOT_ALLOWED, "지원하지 않는 HTTP 메소드입니다."),
    UNSUPPORTED_MEDIA_TYPE(HttpStatus.UNSUPPORTED_MEDIA_TYPE, "지원하지 않는 미디어 타입입니다."),
    DATABASE_ERROR(HttpStatus.INTERNAL_SERVER_ERROR, "데이터베이스 오류가 발생했습니다."),

    // Request (GlobalExceptionHandler 프레임워크 예외 변환용, 와이어 코드는 앱·웹이 파싱)
    ILLEGAL_ARGUMENT(HttpStatus.BAD_REQUEST, "잘못된 인자입니다."),
    VALIDATION_ERROR(HttpStatus.BAD_REQUEST, "입력값 검증에 실패했습니다."),
    MESSAGE_NOT_READABLE(HttpStatus.BAD_REQUEST, "요청 본문을 읽을 수 없습니다. 형식을 확인해주세요"),
    MISSING_PARAMETER(HttpStatus.BAD_REQUEST, "필수 파라미터가 누락되었습니다"),
    TYPE_MISMATCH(HttpStatus.BAD_REQUEST, "파라미터 형식이 올바르지 않습니다."),
    DATA_INTEGRITY_VIOLATION(HttpStatus.CONFLICT, "데이터 무결성 제약을 위반했습니다"),

    // External
    EXTERNAL_API_ERROR(HttpStatus.BAD_GATEWAY, "외부 API 호출 중 오류가 발생했습니다."),
    NETWORK_ERROR(HttpStatus.SERVICE_UNAVAILABLE, "네트워크 통신 오류가 발생했습니다."),

    // Sandbox
    SQL_SYNTAX(HttpStatus.BAD_REQUEST, "SQL 문법 오류입니다."),
    SQL_SEMANTIC(HttpStatus.BAD_REQUEST, "존재하지 않는 컬럼 또는 테이블입니다."),
    NOT_SELECT(HttpStatus.BAD_REQUEST, "SELECT 또는 WITH 구문만 허용됩니다."),
    MULTIPLE_STATEMENTS(HttpStatus.BAD_REQUEST, "여러 개의 SQL 문은 허용되지 않습니다."),
    TOO_LONG(HttpStatus.BAD_REQUEST, "SQL이 허용된 최대 길이를 초과했습니다."),
    SQL_NOT_ALLOWED(HttpStatus.BAD_REQUEST, "연습에서 쓸 수 없는 함수나 시스템 정보가 들어 있습니다."),
    SANDBOX_TIMEOUT(HttpStatus.REQUEST_TIMEOUT, "쿼리 실행 시간이 초과되었습니다."),
    ROW_LIMIT_EXCEEDED(HttpStatus.BAD_REQUEST, "결과 행 수가 최대 한도를 초과했습니다."),
    RATE_LIMITED(HttpStatus.TOO_MANY_REQUESTS, "잠시 후 다시 시도해 주세요."),

    // AI
    AI_UNAVAILABLE(HttpStatus.SERVICE_UNAVAILABLE, "AI 기능이 일시적으로 사용 불가합니다."),
    AI_TIMEOUT(HttpStatus.REQUEST_TIMEOUT, "AI 응답 시간이 초과되었습니다."),

    // Domain
    QUESTION_NOT_FOUND(HttpStatus.NOT_FOUND, "문제를 찾을 수 없습니다."),
    SANDBOX_DB_NOT_FOUND(HttpStatus.NOT_FOUND, "샌드박스 DB를 찾을 수 없습니다."),
    SETTING_NOT_FOUND(HttpStatus.NOT_FOUND, "설정값을 찾을 수 없습니다."),
    SETTING_SENSITIVE_UPDATE_FORBIDDEN(HttpStatus.FORBIDDEN, "민감 설정은 이 경로로 수정할 수 없습니다."),
    SETTING_SECRET_DECRYPT_FAILED(HttpStatus.INTERNAL_SERVER_ERROR, "저장된 비밀 설정을 복호화할 수 없습니다."),
    EMBEDDING_INDEX_TARGET_EMPTY(HttpStatus.BAD_REQUEST, "색인할 문제가 선택되지 않았습니다."),
    EMBEDDING_INDEX_ALREADY_RUNNING(HttpStatus.CONFLICT, "이미 색인이 진행 중입니다. 끝난 뒤 다시 시도해 주세요."),
    PROMPT_NOT_FOUND(HttpStatus.NOT_FOUND, "프롬프트 템플릿을 찾을 수 없습니다."),
    PROMPT_HISTORY_NOT_FOUND(HttpStatus.NOT_FOUND, "프롬프트 변경 이력을 찾을 수 없습니다."),
    PROMPT_ACTIVE_DELETE_FORBIDDEN(HttpStatus.CONFLICT, "활성 상태인 프롬프트는 삭제할 수 없습니다. 다른 버전을 활성화한 뒤 삭제해 주세요."),
    TOPIC_NOT_FOUND(HttpStatus.NOT_FOUND, "토픽을 찾을 수 없습니다."),
    CONCEPT_NOT_FOUND(HttpStatus.NOT_FOUND, "개념을 찾을 수 없습니다."),
    CONCEPT_CHECK_QUESTION_NOT_FOUND(HttpStatus.NOT_FOUND, "확인 문제를 찾을 수 없습니다."),
    OX_CARD_NOT_FOUND(HttpStatus.NOT_FOUND, "OX 카드를 찾을 수 없습니다."),
    TOPIC_DUPLICATE(HttpStatus.CONFLICT, "이미 있는 토픽 코드입니다."),
    TOPIC_HAS_QUESTIONS(HttpStatus.CONFLICT, "소속 문제가 있는 토픽·서브토픽은 삭제할 수 없습니다."),
    EXAM_SCHEDULE_NOT_FOUND(HttpStatus.NOT_FOUND, "시험 일정을 찾을 수 없습니다."),
    EXAM_SCHEDULE_DUPLICATE(HttpStatus.CONFLICT, "이미 등록된 시험 회차입니다."),
    // 회차별 가답안·OMR 가채점 (#1075)
    EXAM_ANSWER_ROUND_NOT_FOUND(HttpStatus.NOT_FOUND, "가답안 회차를 찾을 수 없습니다."),
    EXAM_ANSWER_ROUND_DUPLICATE(HttpStatus.CONFLICT, "이미 등록된 가답안 회차입니다."),
    EXAM_ANSWER_ROUND_CLOSED(HttpStatus.CONFLICT, "답안 제출이 마감된 회차입니다."),
    EXAM_ANSWER_SHEET_NOT_FOUND(HttpStatus.NOT_FOUND, "제출한 답안이 없습니다."),
    DAILY_CHALLENGE_QUESTION_INACTIVE(HttpStatus.UNPROCESSABLE_ENTITY, "비활성 문제는 일일 챌린지로 배정할 수 없습니다."),
    DAILY_CHALLENGE_RANGE_INVALID(HttpStatus.BAD_REQUEST, "기간이 올바르지 않습니다. 시작일이 종료일보다 늦거나 62일을 넘을 수 없습니다."),
    DAILY_CHALLENGE_TOO_MANY_QUESTIONS(HttpStatus.BAD_REQUEST, "하루에 배정할 수 있는 문제는 최대 5개입니다."),
    DAILY_SET_ALREADY_COMPLETED(HttpStatus.CONFLICT, "오늘의 데일리 세트를 이미 완료했습니다."),
    DAILY_SET_NOT_FOUND(HttpStatus.NOT_FOUND, "오늘의 데일리 세트가 준비되지 않았습니다."),

    // Member
    MEMBER_NOT_FOUND(HttpStatus.NOT_FOUND, "회원을 찾을 수 없습니다."),
    MEMBER_ALREADY_WITHDRAWN(HttpStatus.GONE, "이미 탈퇴한 회원입니다."),
    MEMBER_SUSPENDED(HttpStatus.FORBIDDEN, "제재된 회원입니다."),
    INVALID_SUSPEND_UNTIL(HttpStatus.BAD_REQUEST, "제재 만료 시각이 유효하지 않습니다."),
    NICKNAME_DUPLICATE(HttpStatus.CONFLICT, "이미 사용 중인 닉네임입니다."),
    NICKNAME_GENERATION_FAILED(HttpStatus.INTERNAL_SERVER_ERROR, "닉네임 생성에 실패했습니다."),
    NICKNAME_COOLDOWN(HttpStatus.BAD_REQUEST, "변경 후 3일간 바꿀 수 없어요"),
    NICKNAME_INVALID(HttpStatus.BAD_REQUEST, "한글, 영문, 숫자만 사용 가능해요 (2~10자)"),
    NICKNAME_FORBIDDEN(HttpStatus.BAD_REQUEST, "사용할 수 없는 닉네임이에요"),

    // === AI Gateway / Choice Set Generation (신규: Sub-plan 1) ===
    AI_SERVER_UNAVAILABLE(HttpStatus.SERVICE_UNAVAILABLE, "AI 서버에 연결할 수 없습니다."),
    // AI 서버가 요청 형식 오류(400·422)로 거부 > 대체 호출·재시도 없음 (#877)
    AI_SERVER_REQUEST_REJECTED(HttpStatus.BAD_GATEWAY, "AI 서버가 요청을 처리할 수 없습니다."),
    AI_FALLBACK_FAILED(HttpStatus.SERVICE_UNAVAILABLE, "AI 서버와 대체 경로 모두 실패했습니다."),
    AI_RESPONSE_PARSE_FAILED(HttpStatus.BAD_GATEWAY, "AI 응답을 해석할 수 없습니다."),
    AI_STRUCTURED_SCHEMA_VIOLATION(HttpStatus.BAD_GATEWAY, "AI가 스키마에 맞지 않는 응답을 반환했습니다."),

    // SSE 선택지 생성 중 예상 못 한 실패 (error 이벤트로만 전달)
    GENERATION_FAILED(HttpStatus.INTERNAL_SERVER_ERROR, "선택지 생성에 실패했습니다"),
    CHOICE_SET_GENERATION_FAILED(HttpStatus.UNPROCESSABLE_ENTITY, "선택지 세트 생성에 실패했습니다. 다시 시도해주세요."),
    CHOICE_SET_VALIDATION_NO_CORRECT(HttpStatus.UNPROCESSABLE_ENTITY, "생성된 선택지 중 정답이 없습니다."),
    CHOICE_SET_VALIDATION_MULTIPLE_CORRECT(HttpStatus.UNPROCESSABLE_ENTITY, "생성된 선택지 중 정답이 여러 개입니다."),
    CHOICE_SET_NOT_FOUND(HttpStatus.NOT_FOUND, "선택지 세트를 찾을 수 없습니다."),
    // 관리자가 내렸거나 생성에 실패한 세트로 제출 (앱은 404 로 "찾을 수 없음" 분류, #879)
    CHOICE_SET_UNAVAILABLE(HttpStatus.NOT_FOUND, "더 이상 풀 수 없는 보기입니다. 문제를 다시 열어 주세요."),
    CHOICE_SET_ITEM_NOT_FOUND(HttpStatus.NOT_FOUND, "해당 선택지를 찾을 수 없습니다."),
    CHOICE_SET_POLICY_NOT_IMPLEMENTED(HttpStatus.NOT_IMPLEMENTED, "해당 선택지 정책은 아직 지원되지 않습니다."),

    // === Sandbox Validation (신규: Sub-plan 1) ===
    SANDBOX_SETUP_FAILED(HttpStatus.INTERNAL_SERVER_ERROR, "샌드박스 환경 구성에 실패했습니다."),
    SANDBOX_ANSWER_SQL_FAILED(HttpStatus.UNPROCESSABLE_ENTITY, "기준 정답 SQL 실행에 실패했습니다."),
    INVALID_EXECUTION_MODE(HttpStatus.BAD_REQUEST, "SQL 실행이 지원되지 않는 문제 유형입니다."),

    // === Quiz Session (신규: Sub-plan 1) ===
    QUIZ_SESSION_NOT_FOUND(HttpStatus.NOT_FOUND, "퀴즈 세션을 찾을 수 없습니다."),
    QUIZ_SESSION_ALREADY_COMPLETED(HttpStatus.CONFLICT, "이미 완료된 세션입니다."),
    QUIZ_SESSION_INDEX_OUT_OF_RANGE(HttpStatus.BAD_REQUEST, "잘못된 문제 인덱스입니다."),
    QUIZ_SESSION_CHOICE_SET_MISMATCH(HttpStatus.BAD_REQUEST, "제출한 선택지 세트가 현재 세션과 일치하지 않습니다."),
    QUIZ_SESSION_INSUFFICIENT_QUESTIONS(HttpStatus.UNPROCESSABLE_ENTITY, "세션을 생성할 문제가 부족합니다."),

    // Admin Question Delete
    QUESTION_IN_ACTIVE_SESSION(HttpStatus.CONFLICT, "진행중인 퀴즈 세션에서 사용 중인 문제는 삭제할 수 없습니다."),

    // === Admin Question Generation (신규: Sub-plan 1) ===
    QUESTION_GENERATE_INPUT_INVALID(HttpStatus.BAD_REQUEST, "문제 생성 입력값이 올바르지 않습니다."),
    // 문항 형식 규칙 위반 (#905, 상세에 사유 목록)
    QUESTION_FORMAT_VIOLATION(HttpStatus.BAD_REQUEST, "문항 형식 규칙을 지키지 않았습니다."),

    // Feedback
    FEEDBACK_NOT_FOUND(HttpStatus.NOT_FOUND, "건의사항을 찾을 수 없습니다."),
    FEEDBACK_CONTENT_EMPTY(HttpStatus.BAD_REQUEST, "건의사항 내용을 입력해 주세요."),
    FEEDBACK_CONTENT_TOO_LONG(HttpStatus.BAD_REQUEST, "건의사항은 500자 이하로 입력해 주세요."),
    FEEDBACK_IMAGE_TOO_MANY(HttpStatus.BAD_REQUEST, "사진은 최대 5장까지 보낼 수 있어요."),
    FEEDBACK_IMAGE_INVALID(HttpStatus.BAD_REQUEST, "보낼 수 없는 사진이 있어요. 다른 사진을 선택해 주세요."),
    FEEDBACK_ATTACHMENT_TOO_LARGE(HttpStatus.PAYLOAD_TOO_LARGE, "첨부 용량이 너무 커요."),
    FEEDBACK_ATTACHMENT_INVALID(HttpStatus.BAD_REQUEST, "진단 정보 형식이 올바르지 않아요."),
    FEEDBACK_DAILY_LIMIT_EXCEEDED(HttpStatus.TOO_MANY_REQUESTS, "오늘은 더 이상 의견을 보낼 수 없어요. 내일 다시 보내 주세요."),
    FEEDBACK_STORAGE_UNAVAILABLE(HttpStatus.SERVICE_UNAVAILABLE, "지금은 첨부를 보낼 수 없어요. 사진과 진단 정보를 빼고 다시 보내 주세요."),

    // App Operation (점검·버전·공지)
    SERVICE_UNDER_MAINTENANCE(HttpStatus.SERVICE_UNAVAILABLE, "서비스 점검 중입니다. 잠시 후 다시 이용해 주세요."),
    APP_VERSION_FORMAT_INVALID(HttpStatus.BAD_REQUEST, "버전은 x.y.z 형식의 숫자로 입력해 주세요."),
    APP_NOTICE_NOT_FOUND(HttpStatus.NOT_FOUND, "공지를 찾을 수 없습니다."),
    APP_NOTICE_INPUT_INVALID(HttpStatus.BAD_REQUEST, "공지 제목과 본문을 확인해 주세요."),
    APP_NOTICE_PERIOD_INVALID(HttpStatus.BAD_REQUEST, "공지 종료 시각은 시작 시각 이후여야 합니다."),
    APP_MAINTENANCE_PERIOD_INVALID(HttpStatus.BAD_REQUEST, "점검 종료 시각은 시작 시각 이후여야 하고, 시작 없이 종료만 지정할 수 없습니다."),

    // === Import/Export ===
    IMPORT_LIMIT_EXCEEDED(HttpStatus.BAD_REQUEST, "한 번에 최대 100건까지 가져올 수 있습니다."),
    EXPORT_NO_DATA(HttpStatus.NOT_FOUND, "내보낼 문제가 없습니다."),

    // Report
    REPORT_ALREADY_EXISTS(HttpStatus.CONFLICT, "이미 신고한 제출입니다."),
    REPORT_NOT_FOUND(HttpStatus.NOT_FOUND, "신고를 찾을 수 없습니다."),
    REPORT_ALREADY_RESOLVED(HttpStatus.BAD_REQUEST, "이미 처리된 신고입니다."),
    REPORT_CHOICE_SET_REQUIRED(HttpStatus.BAD_REQUEST, "선택지 세트 기준 보정은 choiceSetUuid가 필요합니다."),

    // Community (#525, 앱·웹이 코드명으로 안내 문구를 고름)
    COMMUNITY_POST_NOT_FOUND(HttpStatus.NOT_FOUND, "글을 찾을 수 없습니다."),
    COMMUNITY_SOLVE_REQUIRED(HttpStatus.BAD_REQUEST, "문제를 풀고 나서 의견을 볼 수 있어요."),
    COMMUNITY_CONTENT_INVALID(HttpStatus.BAD_REQUEST, "내용은 1자 이상 500자 이하로 입력해 주세요."),
    COMMUNITY_CONTENT_FORBIDDEN_WORD(HttpStatus.BAD_REQUEST, "사용할 수 없는 표현이 포함되어 있어요."),
    COMMUNITY_POST_DUPLICATE(HttpStatus.CONFLICT, "같은 내용을 방금 작성했어요."),
    COMMUNITY_POST_RATE_LIMITED(HttpStatus.TOO_MANY_REQUESTS, "글을 너무 빠르게 쓰고 있어요. 잠시 후 다시 시도해 주세요."),
    COMMUNITY_POST_DAILY_LIMIT_EXCEEDED(HttpStatus.TOO_MANY_REQUESTS, "하루에 쓸 수 있는 글 수를 넘었어요."),
    COMMUNITY_POST_FORBIDDEN(HttpStatus.FORBIDDEN, "본인 글만 삭제할 수 있어요."),
    COMMUNITY_SELF_REPORT_FORBIDDEN(HttpStatus.BAD_REQUEST, "내 글은 신고할 수 없어요."),
    COMMUNITY_SELF_BLOCK_FORBIDDEN(HttpStatus.BAD_REQUEST, "나 자신은 차단할 수 없어요."),
    COMMUNITY_BLOCK_NOT_FOUND(HttpStatus.NOT_FOUND, "차단 내역을 찾을 수 없습니다."),

    // Community Image (#525, 3단계)
    COMMUNITY_IMAGE_STORAGE_UNAVAILABLE(HttpStatus.SERVICE_UNAVAILABLE, "지금은 이미지를 사용할 수 없어요. 잠시 후 다시 시도해 주세요."),
    COMMUNITY_IMAGE_INVALID_FORMAT(HttpStatus.BAD_REQUEST, "WebP 이미지만 올릴 수 있어요."),
    COMMUNITY_IMAGE_TOO_LARGE(HttpStatus.PAYLOAD_TOO_LARGE, "이미지 용량이 너무 커요."),
    COMMUNITY_IMAGE_DIMENSION_EXCEEDED(HttpStatus.BAD_REQUEST, "이미지 크기가 너무 커요."),
    COMMUNITY_IMAGE_UPLOAD_RATE_LIMITED(HttpStatus.TOO_MANY_REQUESTS, "이미지를 너무 빠르게 올리고 있어요. 잠시 후 다시 시도해 주세요."),
    COMMUNITY_IMAGE_DAILY_LIMIT_EXCEEDED(HttpStatus.TOO_MANY_REQUESTS, "하루에 올릴 수 있는 이미지 수를 넘었어요."),
    COMMUNITY_IMAGE_QUOTA_EXCEEDED(HttpStatus.BAD_REQUEST, "올릴 수 있는 이미지 총용량을 넘었어요."),
    COMMUNITY_IMAGE_NOT_FOUND(HttpStatus.NOT_FOUND, "이미지를 찾을 수 없습니다."),
    COMMUNITY_IMAGE_TOO_MANY(HttpStatus.BAD_REQUEST, "이미지는 글당 최대 2장까지 첨부할 수 있어요."),
    COMMUNITY_IMAGE_INVALID_ATTACHMENT(HttpStatus.BAD_REQUEST, "첨부할 수 없는 이미지가 포함되어 있어요."),

    // Admin Account (#478)
    ADMIN_ACCOUNT_NOT_FOUND(HttpStatus.NOT_FOUND, "관리자 계정을 찾을 수 없습니다."),
    ADMIN_ACCOUNT_DUPLICATE(HttpStatus.CONFLICT, "이미 있는 관리자 아이디입니다."),
    ADMIN_ACCOUNT_ENVIRONMENT_MANAGED(HttpStatus.FORBIDDEN, "환경변수로 관리하는 기본 관리자 계정은 화면에서 바꿀 수 없습니다."),
    ADMIN_ACCOUNT_SELF_CHANGE_FORBIDDEN(HttpStatus.FORBIDDEN, "자기 계정의 역할·사용 여부는 바꿀 수 없습니다."),
    ADMIN_PASSWORD_TOO_WEAK(HttpStatus.BAD_REQUEST, "비밀번호는 10자 이상, 영문과 숫자를 함께 써야 합니다."),
    ADMIN_WRITE_FORBIDDEN(HttpStatus.FORBIDDEN, "조회 전용 관리자는 변경할 수 없습니다."),
    ADMIN_ACCOUNT_SELF_DELETE_FORBIDDEN(HttpStatus.FORBIDDEN, "자기 계정은 삭제할 수 없습니다."),
    ADMIN_ACCOUNT_DELETE_REQUIRES_DISABLED(HttpStatus.CONFLICT, "사용 중지한 계정만 삭제할 수 있습니다. 먼저 사용 중지해 주세요."),
    ADMIN_ACCOUNT_LAST_ADMIN_FORBIDDEN(HttpStatus.CONFLICT, "마지막 ADMIN 계정은 삭제할 수 없습니다."),
    // Push
    PUSH_TARGET_MEMBER_REQUIRED(HttpStatus.BAD_REQUEST, "특정 회원 발송은 올바른 회원 UUID가 필요합니다."),
    PUSH_LINK_QUESTION_REQUIRED(HttpStatus.BAD_REQUEST, "문제 상세 이동은 올바른 문제 UUID가 필요합니다."),
    PUSH_INACTIVE_DAYS_INVALID(HttpStatus.BAD_REQUEST, "미접속 일수는 1일 이상 365일 이하로 입력해 주세요."),
    PUSH_SCHEDULE_TIME_INVALID(HttpStatus.BAD_REQUEST, "예약 시각은 지금부터 1분 뒤 이후, 90일 이내여야 합니다."),
    PUSH_NOT_SCHEDULED(HttpStatus.CONFLICT, "예약 대기 중인 발송이 아닙니다. 이미 발송했거나 취소된 건입니다."),
    PUSH_RETRACT_NOT_DISPATCHED(HttpStatus.CONFLICT, "발송이 시작된 건만 회수할 수 있습니다."),
    PUSH_TEMPLATE_NOT_FOUND(HttpStatus.NOT_FOUND, "푸시 템플릿을 찾을 수 없습니다."),
    // Notification Inbox (#491)
    PUSH_SEND_HISTORY_NOT_FOUND(HttpStatus.NOT_FOUND, "발송 이력을 찾을 수 없습니다."),
    PUSH_ALREADY_RETRACTED(HttpStatus.BAD_REQUEST, "이미 회수한 발송입니다."),

    // Auth
    EXPIRED_FIREBASE_TOKEN(HttpStatus.UNAUTHORIZED, "Firebase 토큰이 만료되었습니다."),
    INVALID_FIREBASE_TOKEN(HttpStatus.UNAUTHORIZED, "유효하지 않은 Firebase 토큰입니다."),
    FIREBASE_SERVER_ERROR(HttpStatus.INTERNAL_SERVER_ERROR, "Firebase 서버 오류가 발생했습니다."),
    ACCESS_TOKEN_EXPIRED(HttpStatus.UNAUTHORIZED, "액세스 토큰이 만료되었습니다."),
    REFRESH_TOKEN_EXPIRED(HttpStatus.UNAUTHORIZED, "리프레시 토큰이 만료되었습니다."),
    INVALID_TOKEN(HttpStatus.UNAUTHORIZED, "유효하지 않은 토큰입니다."),
    UNAUTHENTICATED_REQUEST(HttpStatus.UNAUTHORIZED, "인증이 필요합니다."),
    UNSUPPORTED_AUTH_PROVIDER(HttpStatus.BAD_REQUEST, "지원하지 않는 소셜 플랫폼입니다."),
    SOCIAL_LOGIN_UNAVAILABLE(HttpStatus.SERVICE_UNAVAILABLE, "이 소셜 로그인은 아직 준비 중입니다."),
    INVALID_SOCIAL_AUTHORIZATION_CODE(HttpStatus.UNAUTHORIZED, "소셜 로그인 인증이 만료되었거나 올바르지 않습니다."),
    // 다른 앱에서 발급됐거나 제공자가 다른 소셜 토큰 (#516)
    INVALID_SOCIAL_TOKEN(HttpStatus.UNAUTHORIZED, "소셜 로그인 인증 정보가 올바르지 않습니다."),

    // Billing (무료·프로 플랜, #576)
    PRO_REQUIRED(HttpStatus.FORBIDDEN, "이용권이 필요한 기능이에요"),
    FREE_DAILY_LIMIT_REACHED(HttpStatus.FORBIDDEN, "오늘 무료 문제를 다 풀었어요"),
    FAIR_USE_DAILY_LIMIT_REACHED(HttpStatus.TOO_MANY_REQUESTS, "오늘 풀 수 있는 문제를 모두 풀었어요"),
    // 무료 한도 광고 보너스 하루 횟수 소진 (#808)
    // 옛 앱 호환, 더는 내지 않음
    AD_BONUS_DAILY_LIMIT_REACHED(HttpStatus.CONFLICT, "오늘 광고 보너스를 모두 받았어요"),
    // 광고 보너스 서버 검증 콜백 도착 전 (앱이 잠시 뒤 다시 확인, #860)
    AD_BONUS_VERIFICATION_PENDING(HttpStatus.CONFLICT, "광고 시청을 확인하고 있어요. 잠시 뒤 다시 확인해 주세요"),
    // 서버 검증 필수인데 보상 표식 없는 옛 앱 신고 (#860)
    AD_BONUS_APP_UPDATE_REQUIRED(HttpStatus.UPGRADE_REQUIRED, "앱을 업데이트하면 광고 보너스를 받을 수 있어요"),

    // Mock Exam (SQLD 모의고사, #866, 앱·웹이 코드명으로 분기)
    MOCK_EXAM_ROUND_NOT_FOUND(HttpStatus.NOT_FOUND, "모의고사 회차를 찾을 수 없어요"),
    MOCK_EXAM_ATTEMPT_NOT_FOUND(HttpStatus.NOT_FOUND, "모의고사 응시 기록을 찾을 수 없어요"),
    // 다른 회차를 풀고 있음 (진행 중 응시는 회원당 1개)
    MOCK_EXAM_ATTEMPT_IN_PROGRESS(HttpStatus.CONFLICT, "풀고 있는 모의고사가 있어요. 먼저 마치고 시작해 주세요"),
    // 무료 체험 1회 소진 (앱·웹은 이용권 안내)
    MOCK_EXAM_FREE_TRIAL_USED(HttpStatus.FORBIDDEN, "무료 모의고사 체험을 이미 사용했어요"),
    // 마감 + 유예 뒤 답 저장 (서버가 자동 채점 후 거부, 앱·웹은 결과 화면으로)
    MOCK_EXAM_TIME_OVER(HttpStatus.CONFLICT, "시험 시간이 끝나 자동으로 제출했어요"),
    MOCK_EXAM_ALREADY_SUBMITTED(HttpStatus.CONFLICT, "이미 제출한 모의고사예요"),
    MOCK_EXAM_NOT_SUBMITTED(HttpStatus.CONFLICT, "아직 제출하지 않은 모의고사예요"),
    // 관리자: 공개·보관 회차 문항 수정, 응시가 있는 회차 되돌리기
    MOCK_EXAM_ROUND_NOT_EDITABLE(HttpStatus.CONFLICT, "공개했거나 응시 기록이 있는 회차는 고칠 수 없어요"),
    MOCK_EXAM_ROUND_NUMBER_DUPLICATED(HttpStatus.CONFLICT, "이미 있는 회차 번호예요"),
    MOCK_EXAM_PUBLISH_CHECK_FAILED(HttpStatus.BAD_REQUEST, "공개 검사를 통과하지 못했어요");

    private final HttpStatus status;
    private final String message;
}
