package com.passql.question.repository;

import java.util.UUID;

/** 오늘의 세트 순위 한 행: 회원, 닉네임, 정답 수 */
public interface DailySetLeaderboardRow {

    UUID getMemberUuid();

    String getNickname();

    Integer getCorrectCount();
}
