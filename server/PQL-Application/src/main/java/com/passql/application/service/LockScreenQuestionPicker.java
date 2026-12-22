package com.passql.application.service;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.Random;
import java.util.Set;
import java.util.UUID;
import java.util.stream.Stream;

/**
 * 잠금화면 문제 1개 고르기 (#1308): 최근에 본 것 제외 > 안 푼 짧은 문제 > 안 푼 문제 > 푼 짧은 문제 > 푼 문제
 * 후보를 다 봤으면 최근 제외를 풀고 같은 순서로 다시 고름 (빈 화면 없음)
 */
public final class LockScreenQuestionPicker {

    private LockScreenQuestionPicker() {
    }

    public static Optional<UUID> pick(List<UUID> candidates, Set<UUID> shortCandidates, Set<UUID> solved,
                                      Set<UUID> recent, Random random) {
        List<UUID> fresh = candidates.stream().filter(uuid -> !recent.contains(uuid)).toList();
        return pickByPriority(fresh, shortCandidates, solved, random)
                .or(() -> pickByPriority(candidates, shortCandidates, solved, random));
    }

    // 우선순위 묶음 4개 중 첫 번째로 비어 있지 않은 곳에서 무작위 1개
    private static Optional<UUID> pickByPriority(List<UUID> candidates, Set<UUID> shortCandidates, Set<UUID> solved,
                                                 Random random) {
        return Stream.of(
                        candidates.stream().filter(uuid -> !solved.contains(uuid) && shortCandidates.contains(uuid)),
                        candidates.stream().filter(uuid -> !solved.contains(uuid)),
                        candidates.stream().filter(shortCandidates::contains),
                        candidates.stream())
                .map(Stream::toList)
                .filter(group -> !group.isEmpty())
                .findFirst()
                .map(group -> new ArrayList<>(group).get(random.nextInt(group.size())));
    }
}
