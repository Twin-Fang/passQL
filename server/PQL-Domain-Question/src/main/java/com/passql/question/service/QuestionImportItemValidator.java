package com.passql.question.service;

import com.passql.common.util.RequestEnumParser;
import com.passql.meta.repository.TopicRepository;
import com.passql.question.constant.ChoiceSetPolicy;
import com.passql.question.constant.ExecutionMode;
import com.passql.question.dto.ExecuteResult;
import com.passql.question.dto.ImportItemResult;
import com.passql.question.dto.PostgresCompatibleSql;
import com.passql.question.dto.QuestionFormatCheckResult;
import com.passql.question.dto.QuestionFormatInput;
import com.passql.question.dto.QuestionExportDto;
import com.passql.question.dto.QuestionInternalTagNormalizeResult;
import com.passql.question.entity.Question;
import com.passql.question.repository.QuestionRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.regex.Pattern;

/**
 * 가져오기 항목 1건 검증: 필수 필드·내부 태그·그림·고정 보기·형식 규칙·토픽·실행 모드 확인, Oracle 문법 치환·감지, 정답 SQL 샌드박스 실행
 * 결과 상태 3개: OK(실행 성공, 행 순서 미정이면 경고 사유), SKIP(개념 문제·Oracle 전용 문법), FAIL(사유 기록)
 */
@Component
@RequiredArgsConstructor
public class QuestionImportItemValidator {

    private final TopicRepository topicRepository;
    private final SandboxExecutor sandboxExecutor;
    private final OracleSqlCompatibilityConverter oracleSqlCompatibilityConverter;
    private final QuestionRepository questionRepository;

    // 괄호 안(서브쿼리·OVER 절) 한 겹, 바깥 ORDER BY 판별 전에 지움
    private static final Pattern INNERMOST_PARENTHESES = Pattern.compile("\\([^()]*\\)");
    private static final Pattern ORDER_BY = Pattern.compile("\\bORDER\\s+BY\\b", Pattern.CASE_INSENSITIVE);
    // 결과 여러 행부터 행 순서가 화면·채점 비교에 드러남
    private static final int MIN_ORDER_SENSITIVE_ROW_COUNT = 2;

    /** 가져오기 항목 1건 검증: 필수 필드 > 내부 태그 > 고정 보기 > 형식 규칙 > 토픽 > 실행 모드 > Oracle 문법 > 샌드박스 실행 */
    public ImportItemResult validate(int index, QuestionExportDto item, String stemPreview, String importAction) {
        // 필수 필드 검증
        if (item.topicCode() == null || item.topicCode().isBlank()
                || item.difficulty() == null
                || item.executionMode() == null || item.executionMode().isBlank()
                || item.stem() == null || item.stem().isBlank()) {
            return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                    item.executionMode(), "FAIL", null, null,
                    "필수 필드 누락 (topicCode, difficulty, executionMode, stem)", importAction);
        }

        // 내부 관리 태그 검증 (형식·길이·개수, #1117)
        QuestionInternalTagNormalizeResult tagResult = QuestionInternalTagRule.normalizeTags(item.internalTags());
        if (!tagResult.isValid()) {
            return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                    item.executionMode(), "FAIL", null, null, "내부 태그 규칙 위반: " + tagResult.rejectReason(), importAction);
        }

        // 그림 검증 (SVG 모양·크기·금지 요소, #1132)
        String figureRejectReason = QuestionFigureSvgRule.findRejectReason(item.figureSvg());
        if (figureRejectReason != null) {
            return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                    item.executionMode(), "FAIL", null, null, "그림 규칙 위반: " + figureRejectReason, importAction);
        }

        // 지문이 가리키는 그림 확인 (#1236)
        String missingFigureReason = findMissingFigureReason(item);
        if (missingFigureReason != null) {
            return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                    item.executionMode(), "FAIL", null, null, "그림 규칙 위반: " + missingFigureReason, importAction);
        }

        // 고정 보기 검증 (CURATED_ONLY 필수, #511, 개념 문제는 CURATED_ONLY 만 #1236)
        ChoiceSetPolicy policy = RequestEnumParser.parseOrNull(ChoiceSetPolicy.class, item.choiceSetPolicy());
        ExecutionMode requestedMode = RequestEnumParser.parseOrNull(ExecutionMode.class, item.executionMode());
        String choiceRejectReason = CuratedChoiceValidator.findRejectReason(policy, requestedMode, item.choices());
        if (choiceRejectReason != null) {
            return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                    item.executionMode(), "FAIL", null, null, choiceRejectReason, importAction);
        }

        // 문항 형식 규칙 (#905, 사유별 목록은 가져오기 검증 화면에 표시)
        QuestionFormatCheckResult formatResult = QuestionFormatRule.check(QuestionFormatInput.from(item));
        if (!formatResult.isPassed()) {
            return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                    item.executionMode(), "FAIL", null, null,
                    "형식 규칙 위반 " + formatResult.violations().size() + "건", importAction, formatResult.violations());
        }

        // topicCode 유효성
        if (topicRepository.findByCode(item.topicCode()).isEmpty()) {
            return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                    item.executionMode(), "FAIL", null, null,
                    "존재하지 않는 토픽: " + item.topicCode(), importAction);
        }

        // executionMode 유효성
        ExecutionMode mode = RequestEnumParser.parseOrNull(ExecutionMode.class, item.executionMode());
        if (mode == null) {
            return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                    item.executionMode(), "FAIL", null, null,
                    "유효하지 않은 실행 모드: " + item.executionMode(), importAction);
        }

        // CONCEPT_ONLY → Sandbox 스킵
        if (mode == ExecutionMode.CONCEPT_ONLY) {
            return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                    item.executionMode(), "SKIP", null, null, null, importAction);
        }

        // Oracle 문법 치환(NVL→COALESCE, SYSDATE→NOW()) > 남은 Oracle 전용 문법 감지 시 CONCEPT_ONLY 전환
        // (CONNECT BY, ROWNUM, NVL2, DECODE 등 단순 치환 불가 문법)
        PostgresCompatibleSql compatibleSql = oracleSqlCompatibilityConverter.toPostgresCompatible(
                item.schemaDdl(), item.schemaSampleData(), item.answerSql(), item.stem());
        if (compatibleSql.hasOracleOnlySyntax()) {
            // 개념형으로 바뀌면 고정 보기 필수 (#1236)
            String conceptPolicyRejectReason = CuratedChoiceValidator.findConceptPolicyRejectReason(ExecutionMode.CONCEPT_ONLY, policy);
            if (conceptPolicyRejectReason != null) {
                return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                        "CONCEPT_ONLY", "FAIL", null, null,
                        "[Oracle 전용 문법 " + compatibleSql.oracleOnlyKeyword() + " > CONCEPT_ONLY 전환] " + conceptPolicyRejectReason,
                        importAction);
            }
            return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                    "CONCEPT_ONLY", "SKIP", null, null,
                    "[Oracle 전용 문법 감지 → CONCEPT_ONLY 자동 전환] 키워드: " + compatibleSql.oracleOnlyKeyword(), importAction);
        }
        String translatedDdl       = compatibleSql.schemaDdl();
        String translatedSample    = compatibleSql.schemaSampleData();
        String translatedAnswerSql = compatibleSql.answerSql();

        // EXECUTABLE 추가 필수 필드
        if (translatedDdl == null || translatedDdl.isBlank()
                || translatedAnswerSql == null || translatedAnswerSql.isBlank()) {
            return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                    item.executionMode(), "FAIL", null, null,
                    "EXECUTABLE 문제: schemaDdl, answerSql 필수", importAction);
        }

        // Sandbox 실행 테스트 (치환된 SQL로 실행)
        return executeSandboxTest(index, item, stemPreview, importAction,
                translatedDdl, translatedSample, translatedAnswerSql);
    }

    private ImportItemResult executeSandboxTest(int index, QuestionExportDto item, String stemPreview,
                                                String importAction,
                                                String schemaDdl, String schemaSampleData, String answerSql) {
        try {
            ExecuteResult execResult = sandboxExecutor.runInTemporarySandbox(schemaDdl, schemaSampleData,
                    dbName -> sandboxExecutor.execute(dbName, answerSql));

            if ("OK".equals(execResult.status())) {
                return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                        item.executionMode(), "OK", execResult.rowCount(), execResult.elapsedMs(),
                        findRowOrderWarning(answerSql, execResult.rowCount()), importAction);
            } else {
                return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                        item.executionMode(), "FAIL", null, execResult.elapsedMs(),
                        execResult.errorMessage(), importAction);
            }
        } catch (Exception e) {
            // 관리자 가져오기 검증 화면 전용 사유: DDL 오류 원문 포함 (/admin 세션 인증 경로만 호출)
            return new ImportItemResult(index, stemPreview, item.topicCode(), item.difficulty(),
                    item.executionMode(), "FAIL", null, null,
                    "Sandbox 오류: " + SandboxExecutor.toAdminFailureReason(e), importAction);
        }
    }

    /**
     * 지문이 그림을 가리키는데 가져온 뒤 그림이 없음 > 거부 사유 (통과 null, #1236)
     * 그림 칸 없음(null)인 갱신은 저장된 그림 유지 > 저장본 기준 (전체 등록 재확인 공통)
     */
    public String findMissingFigureReason(QuestionExportDto item) {
        boolean hasFigure;
        if (item.figureSvg() != null) {
            hasFigure = !item.figureSvg().isBlank();
        } else {
            hasFigure = item.questionUuid() != null && questionRepository.findById(item.questionUuid())
                    .map(Question::getFigureSvg)
                    .filter(savedFigure -> !savedFigure.isBlank())
                    .isPresent();
        }
        return QuestionFigureSvgRule.findMissingFigureReason(item.stem(), hasFigure);
    }

    /**
     * 결과 2행 이상인데 정답 SQL 바깥에 ORDER BY 없음 > 경고 사유 (등록은 막지 않음, #1236)
     * 행 순서가 실행마다 달라 결과 표 보기·실행 비교 화면 순서가 어긋남 (f16c23ee 사례)
     */
    static String findRowOrderWarning(String answerSql, Integer rowCount) {
        if (answerSql == null || rowCount == null || rowCount < MIN_ORDER_SENSITIVE_ROW_COUNT) {
            return null;
        }
        String outerSql = answerSql;
        String previousSql;
        do {
            previousSql = outerSql;
            outerSql = INNERMOST_PARENTHESES.matcher(outerSql).replaceAll(" ");
        } while (!outerSql.equals(previousSql));
        if (ORDER_BY.matcher(outerSql).find()) {
            return null;
        }
        return "경고: 결과 " + rowCount + "행인데 정답 SQL 에 ORDER BY 없음 (행 순서 미정 > 결과 표 순서가 실행마다 다를 수 있음)";
    }
}
