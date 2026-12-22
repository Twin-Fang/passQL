package com.passql.application.oxquiz;

import com.passql.application.oxquiz.OxCardCatalog.OxCard;
import com.passql.meta.entity.OxCardReview;

import java.time.LocalDateTime;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.stream.Stream;

/**
 * 잠금화면 OX 카드 1장 (#1308): 새 카드 중심, 복습 차례에만 기한 지난 카드 먼저, 최근에 본 카드는 제외
 * 새 카드가 없으면 기한 지난 카드 > 가장 오래전에 답한 카드. 앱의 OX 퀴즈(복습 우선)와 다른 규칙
 */
public final class OxLockScreenCardPicker {

    private OxLockScreenCardPicker() {
    }

    public static Optional<OxCard> pick(List<OxCard> cards, Map<String, OxCardReview> reviewByCardKey,
                                        Set<String> recentCardKeys, boolean isReviewTurn, LocalDateTime now) {
        List<OxCard> fresh = cards.stream().filter(card -> !recentCardKeys.contains(card.cardKey())).toList();
        return pickByPriority(fresh, reviewByCardKey, isReviewTurn, now)
                .or(() -> pickByPriority(cards, reviewByCardKey, isReviewTurn, now));
    }

    private static Optional<OxCard> pickByPriority(List<OxCard> cards, Map<String, OxCardReview> reviewByCardKey,
                                                   boolean isReviewTurn, LocalDateTime now) {
        // 기한 지난 복습 (오래 밀린 순) / 새 카드 (학습 순서) / 아직 기한 남은 카드 (오래전에 답한 순)
        Optional<OxCard> due = cards.stream()
                .filter(card -> isDue(reviewByCardKey.get(card.cardKey()), now))
                .min(Comparator.comparing((OxCard card) -> reviewByCardKey.get(card.cardKey()).getDueAt()));
        Optional<OxCard> unseen = cards.stream()
                .filter(card -> !reviewByCardKey.containsKey(card.cardKey()))
                .findFirst();
        Optional<OxCard> answeredLongAgo = cards.stream()
                .filter(card -> reviewByCardKey.containsKey(card.cardKey()))
                .min(Comparator.comparing((OxCard card) -> reviewByCardKey.get(card.cardKey()).getLastAnsweredAt()));
        return (isReviewTurn ? Stream.of(due, unseen, answeredLongAgo) : Stream.of(unseen, due, answeredLongAgo))
                .flatMap(Optional::stream)
                .findFirst();
    }

    private static boolean isDue(OxCardReview review, LocalDateTime now) {
        return review != null && !review.getDueAt().isAfter(now);
    }
}
