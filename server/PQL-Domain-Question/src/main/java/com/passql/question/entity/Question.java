package com.passql.question.entity;

import com.passql.common.entity.BaseEntity;
import com.passql.common.util.TextLineNormalizer;
import com.passql.question.constant.ChoiceSetPolicy;
import com.passql.question.constant.Dialect;
import com.passql.question.constant.ExecutionMode;
import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

import java.util.UUID;

@Entity
@Table(
    name = "question",
    indexes = {
        @Index(name = "idx_question_topic_uuid", columnList = "topic_uuid"),
        @Index(name = "idx_question_subtopic_uuid", columnList = "subtopic_uuid"),
        @Index(name = "idx_question_active", columnList = "is_active"),
        @Index(name = "idx_question_latest_trend", columnList = "is_latest_trend")
    }
)
@Getter
@Setter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@AllArgsConstructor(access = AccessLevel.PRIVATE)
@Builder
public class Question extends BaseEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(updatable = false, nullable = false)
    private UUID questionUuid;

    @Column(nullable = false)
    private UUID topicUuid;

    
    private UUID subtopicUuid;

    @Column(nullable = false)
    private Integer difficulty;

    @Enumerated(EnumType.STRING)
    @Column(length = 50)
    private ExecutionMode executionMode;

    @Enumerated(EnumType.STRING)
    @Column(length = 50)
    private Dialect dialect;

    @Column(length = 255)
    private String sandboxDbName;

    @Column(columnDefinition = "TEXT")
    private String stem;

    // 지문 아래 그림 SVG (ERD 등, 없으면 null, #1132). 저장 전 QuestionFigureSvgRule 검사
    @Column(columnDefinition = "TEXT")
    private String figureSvg;

    @Column(columnDefinition = "TEXT")
    private String schemaDisplay;

    @Column(columnDefinition = "TEXT")
    private String schemaDdl;

    @Column(columnDefinition = "TEXT")
    private String explanationSummary;

    @Column(columnDefinition = "TEXT")
    private String schemaSampleData;

    @Column(columnDefinition = "TEXT")
    private String schemaIntent;

    @Column(columnDefinition = "TEXT")
    private String answerSql;

    @Column(columnDefinition = "TEXT")
    private String hint;

    @Enumerated(EnumType.STRING)
    @Column(length = 20, nullable = false)
    @Builder.Default
    private ChoiceSetPolicy choiceSetPolicy = ChoiceSetPolicy.AI_ONLY;

    @JdbcTypeCode(SqlTypes.JSON)  // Hibernate 6 + PostgreSQL jsonb 컬럼 호환
    @Column(columnDefinition = "JSONB")
    private String extraMetaJson;

    @Column(nullable = false)
    private Boolean isActive = true;

    // 최신 출제 경향 반영 문제 (관리자 일괄 지정, 앱·웹 '최신 경향' 배지·경향 화면 풀기 대상, #523)
    @Column(nullable = false)
    @Builder.Default
    private Boolean isLatestTrend = false;

    public void deactivate() {
        this.isActive = false;
    }

    /** 비활성(삭제 처리) 문제 복구 */
    public void restore() {
        this.isActive = true;
    }

    /** 저장 전 글 정리 (#1236): 줄바꿈 LF 통일, 지문은 앞뒤 빈 줄·끝 공백 제거 (등록·가져오기·AI·자동 정리 공통) */
    @PrePersist
    @PreUpdate
    void normalizeTextLines() {
        this.stem = TextLineNormalizer.toLfTrimmedBlankEdges(stem);
        this.hint = TextLineNormalizer.toLf(hint);
        this.schemaDdl = TextLineNormalizer.toLf(schemaDdl);
        this.schemaSampleData = TextLineNormalizer.toLf(schemaSampleData);
        this.schemaIntent = TextLineNormalizer.toLf(schemaIntent);
        this.answerSql = TextLineNormalizer.toLf(answerSql);
    }
}
