package com.passql.submission.service;

import com.passql.submission.constant.MockExamRoundStatus;
import com.passql.submission.constant.MockExamRoundType;
import com.passql.submission.dto.mockexam.MockExamStartBlockReason;
import com.passql.submission.entity.MockExamRound;
import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;

/**
 * 모의고사 시작 판정 (#866): 무료는 체험 회차 1회, 프로는 전체, 풀이 중 응시는 동시에 1개
 * 기출 회차 (#1079): 가장 최근 기출 1개는 무료, 체험 횟수와 별개
 */
class MockExamAccessRuleTest {

    private static final UUID ROUND_UUID = UUID.fromString("00000000-0000-0000-0000-000000000001");
    private static final UUID OTHER_ROUND_UUID = UUID.fromString("00000000-0000-0000-0000-000000000002");

    @Test
    void 무료_첫_응시는_체험_회차만_시작() {
        assertThat(MockExamAccessRule.findStartBlockReason(false, true, false, false, ROUND_UUID, null)).isNull();
        assertThat(MockExamAccessRule.findStartBlockReason(false, false, false, false, ROUND_UUID, null))
            .isEqualTo(MockExamStartBlockReason.PRO_REQUIRED);
    }

    @Test
    void 무료는_응시_기록이_있으면_체험_소진() {
        assertThat(MockExamAccessRule.findStartBlockReason(false, true, false, true, ROUND_UUID, null))
            .isEqualTo(MockExamStartBlockReason.FREE_TRIAL_USED);
    }
}
