package com.passql.common.util;

import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

class EmailMaskingTest {

    @Test
    void 아이디_앞_2자만_남기고_도메인은_그대로_둔다() {
        assertThat(EmailMasking.mask("sqld.pass@kakao.com")).isEqualTo("sq***@kakao.com");
        assertThat(EmailMasking.mask("a@b.com")).isEqualTo("a***@b.com");
    }
}
