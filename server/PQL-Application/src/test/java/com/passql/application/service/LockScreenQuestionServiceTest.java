package com.passql.application.service;

import com.passql.meta.service.LockScreenSettingService;
import com.passql.question.dto.LockScreenQuestionResponse;
import com.passql.question.service.QuestionService;
import com.passql.submission.repository.SubmissionRepository;
import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.anyBoolean;
import static org.mockito.ArgumentMatchers.anyInt;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/**
 * 잠금화면 출제 (#990, #1269, #1308): 스위치 꺼짐 empty > 실행형 제외(관리자·요청) > 최근 제외 > 안 푼 짧은 문제 우선
 */
class LockScreenQuestionServiceTest {

    private final LockScreenSettingService lockScreenSettingService = mock(LockScreenSettingService.class);
    private final QuestionService questionService = mock(QuestionService.class);
    private final SubmissionRepository submissionRepository = mock(SubmissionRepository.class);
    private final LockScreenQuestionService lockScreenQuestionService = new LockScreenQuestionService(
            lockScreenSettingService, questionService, submissionRepository);

    private final UUID memberUuid = UUID.randomUUID();

    @Test
    void 스위치가_꺼지면_후보를_조회하지_않고_비어_있다() {
        when(lockScreenSettingService.isEnabled()).thenReturn(false);

        assertThat(lockScreenQuestionService.findLockScreenQuestion(memberUuid, false, 5, null)).isEmpty();
        verify(questionService, never()).findReadyActiveQuestionUuids(anyBoolean(), anyInt(), anyBoolean());
    }

    @Test
    void 안_푼_문제_가운데_짧은_것을_먼저_고른다() {
        UUID longQuestionUuid = UUID.randomUUID();
        UUID shortQuestionUuid = UUID.randomUUID();
        when(lockScreenSettingService.isEnabled()).thenReturn(true);
        when(lockScreenSettingService.isExecutableIncluded()).thenReturn(true);
        when(questionService.findReadyActiveQuestionUuids(false, 3, false)).thenReturn(List.of(longQuestionUuid, shortQuestionUuid));
        when(questionService.findReadyActiveQuestionUuids(true, 3, true)).thenReturn(List.of(shortQuestionUuid));

        Optional<LockScreenQuestionResponse> response =
                lockScreenQuestionService.findLockScreenQuestion(memberUuid, false, null, null);

        assertThat(response).map(LockScreenQuestionResponse::questionUuid).contains(shortQuestionUuid);
    }

    @Test
    void 최근에_본_문제는_다시_내지_않고_다_봤으면_제외를_푼다() {
        UUID seenQuestionUuid = UUID.randomUUID();
        UUID newQuestionUuid = UUID.randomUUID();
        when(lockScreenSettingService.isEnabled()).thenReturn(true);
        when(lockScreenSettingService.isExecutableIncluded()).thenReturn(true);
        when(questionService.findReadyActiveQuestionUuids(false, 3, false)).thenReturn(List.of(seenQuestionUuid, newQuestionUuid));

        assertThat(lockScreenQuestionService.findLockScreenQuestion(memberUuid, false, 3, List.of(seenQuestionUuid)))
                .map(LockScreenQuestionResponse::questionUuid).contains(newQuestionUuid);
        assertThat(lockScreenQuestionService.findLockScreenQuestion(memberUuid, false, 3, List.of(seenQuestionUuid, newQuestionUuid)))
                .isPresent();
    }

    @Test
    void 난이도_상한은_후보_조회에_전달되고_범위_밖_값은_1에서_5로_보정한다() {
        when(lockScreenSettingService.isEnabled()).thenReturn(true);
        when(lockScreenSettingService.isExecutableIncluded()).thenReturn(true);

        lockScreenQuestionService.findLockScreenQuestion(memberUuid, false, 9, null);
        lockScreenQuestionService.findLockScreenQuestion(memberUuid, false, 0, null);

        verify(questionService).findReadyActiveQuestionUuids(false, 5, false);
        verify(questionService).findReadyActiveQuestionUuids(false, 1, false);
    }
}
