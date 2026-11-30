package com.passql.question.service;

import com.passql.ai.client.AiChatClient;
import com.passql.ai.dto.GeneratedChoiceDto;
import com.passql.common.exception.CustomException;
import com.passql.common.exception.constant.ErrorCode;
import com.passql.meta.entity.PromptTemplate;
import com.passql.question.entity.Question;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;

import java.util.List;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyFloat;
import static org.mockito.ArgumentMatchers.anyInt;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/**
 * 개념 보기 정답 교차 검증 (#1251): 정답 표시·근거 숨김, 판정 불가·호출 실패 > 풀이 실패
 */
class ConceptAnswerVerifierTest {

    private final AiChatClient aiChatClient = mock(AiChatClient.class);
    private final ConceptAnswerVerifier verifier = new ConceptAnswerVerifier(aiChatClient);
    private final Question question = Question.builder()
            .questionUuid(UUID.randomUUID())
            .stem("CROSS JOIN 에 대한 설명으로 옳지 않은 것은?")
            .build();
    private final List<GeneratedChoiceDto> choices = List.of(
            new GeneratedChoiceDto("A", "두 테이블의 모든 행 조합을 만든다.", false, "옳은 설명"),
            new GeneratedChoiceDto("B", "조인 조건 없이 수행된다.", false, "옳은 설명"),
            new GeneratedChoiceDto("C", "결과 행 수는 두 테이블 행 수의 합이다.", true, "곱이 맞음"),
            new GeneratedChoiceDto("D", "카티션 곱이라고도 한다.", false, "옳은 설명"));

    @Test
    void 정답_표시와_근거_없이_풀게_하고_보기_키를_돌려준다() {
        when(aiChatClient.chatStructured(any(), anyString(), anyString(), anyFloat(), anyInt(), anyString()))
                .thenReturn("{\"answerChoiceKey\":\"C\",\"reason\":\"행 수는 곱이다.\"}");

        ConceptAnswerVerifier.SolvedAnswer solvedAnswer = verifier.solve(question, choices, PromptTemplate.builder().model("claude-test").build());

        ArgumentCaptor<String> userPrompt = ArgumentCaptor.forClass(String.class);
        verify(aiChatClient).chatStructured(any(), anyString(), userPrompt.capture(), anyFloat(), anyInt(), anyString());
        assertThat(userPrompt.getValue()).contains("C. 결과 행 수는").doesNotContain("곱이 맞음", "옳은 설명", "정답");
        assertThat(solvedAnswer.choiceKey()).isEqualTo("C");
    }

    @Test
    void 빈_키나_보기에_없는_키는_판정_불가다() {
        assertThat(ConceptAnswerVerifier.toSolvedAnswer("{\"answerChoiceKey\":\"\",\"reason\":\"\"}", choices).isSolved()).isFalse();
        assertThat(ConceptAnswerVerifier.toSolvedAnswer("{\"answerChoiceKey\":\"E\",\"reason\":\"\"}", choices).isSolved()).isFalse();
        assertThat(ConceptAnswerVerifier.toSolvedAnswer("not json", choices).isSolved()).isFalse();
    }

    @Test
    void 호출_실패는_예외_없이_풀이_실패로_돌려준다() {
        when(aiChatClient.chatStructured(any(), anyString(), anyString(), anyFloat(), anyInt(), anyString()))
                .thenThrow(new CustomException(ErrorCode.AI_UNAVAILABLE));

        ConceptAnswerVerifier.SolvedAnswer solvedAnswer = verifier.solve(question, choices, PromptTemplate.builder().model("claude-test").build());

        assertThat(solvedAnswer.isSolved()).isFalse();
        assertThat(solvedAnswer.failureReason()).isEqualTo("ai call failed");
    }
}
