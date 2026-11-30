package com.passql.common.util;

import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

/** 저장 글 줄 정리 (#1236): CRLF 지문, 끝 줄바꿈 SQL 보기 사례 */
class TextLineNormalizerTest {

    @Test
    void CRLF와_CR은_LF로_바꾸고_글자는_그대로_둔다() {
        assertThat(TextLineNormalizer.toLf("상품\r\n서브타입\r물리 변환")).isEqualTo("상품\n서브타입\n물리 변환");
        assertThat(TextLineNormalizer.toLf(null)).isNull();
    }

    @Test
    void 보기_본문은_앞_빈_줄과_끝_공백을_지우고_들여쓰기는_유지한다() {
        assertThat(TextLineNormalizer.toLfTrimmedBlankEdges("\r\n  SELECT A\r\n    FROM T\r\n\n  "))
                .isEqualTo("  SELECT A\n    FROM T");
        assertThat(TextLineNormalizer.toLfTrimmedBlankEdges("DELETE FROM T\n")).isEqualTo("DELETE FROM T");
    }
}
