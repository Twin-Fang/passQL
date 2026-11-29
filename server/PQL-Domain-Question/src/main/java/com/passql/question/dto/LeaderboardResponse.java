package com.passql.question.dto;

import io.swagger.v3.oas.annotations.media.Schema;
import java.time.LocalDate;
import java.util.List;

public record LeaderboardResponse(
    @Schema(nullable = true) LocalDate date,
    List<LeaderboardEntry> entries,
    @Schema(nullable = true) LeaderboardEntry myEntry,
    // 순위 대상 전체 인원 (entries 는 상위만 담으므로 인원 표시는 이 값으로, #1200)
    int totalParticipants
) {}
