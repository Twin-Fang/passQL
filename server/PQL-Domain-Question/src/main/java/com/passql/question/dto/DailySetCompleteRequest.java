package com.passql.question.dto;

import io.swagger.v3.oas.annotations.media.Schema;

import java.time.LocalDate;
import java.util.UUID;

// challengeDate: 푼 세트의 날짜 (옛 앱은 null > 서버가 제출 기록으로 판정, #1347)
public record DailySetCompleteRequest(int correctCount, UUID sessionUuid,
                                      @Schema(nullable = true) LocalDate challengeDate) {

    public DailySetCompleteRequest(int correctCount, UUID sessionUuid) {
        this(correctCount, sessionUuid, null);
    }
}
