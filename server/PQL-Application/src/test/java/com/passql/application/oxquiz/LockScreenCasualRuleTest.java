package com.passql.application.oxquiz;

import com.passql.application.oxquiz.OxCardCatalog.OxCard;
import com.passql.application.service.LockScreenQuestionPicker;
import com.passql.meta.entity.OxCardReview;
import com.passql.meta.service.oxquiz.LeitnerSchedule;
import org.junit.jupiter.api.Test;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;

/**
 * 사용자 4유형 30일 출제 (#1308): 처음, 매일 1개, 복습 밀림, 거의 다 푼 사람
 * 하루 표시 2번(문제, OX)을 새 규칙과 예전 규칙으로 돌려 build/lockscreen-30days.md 에 표로 남김
 */
class LockScreenCasualRuleTest {

    private static final int DAYS = 30;
    private static final int CARD_COUNT = 40;
    private static final int RECENT_LIMIT = 30;

    private static List<OxCard> cards() {
        List<OxCard> cards = new ArrayList<>();
        for (int i = 1; i <= CARD_COUNT; i++) {
            cards.add(new OxCard("c%02d".formatted(i), UUID.randomUUID(), "개념", "단원", "문장 " + i, true, ""));
        }
        return cards;
    }

    private static OxCardReview review(String key, int box, LocalDate due, LocalDate answered) {
        OxCardReview review = OxCardReview.builder().cardKey(key).memberUuid(UUID.randomUUID()).build();
        review.setBox(box);
        review.setDueAt(due.atStartOfDay());
        review.setLastAnsweredAt(answered.atStartOfDay());
        return review;
    }

    // 유형별 시작 상태: 미리 답한 카드 (앞에서 answeredCount 장)
    private static Map<String, OxCardReview> history(List<OxCard> cards, int answeredCount, LocalDate today) {
        Map<String, OxCardReview> reviews = new HashMap<>();
        for (int i = 0; i < answeredCount; i++) {
            LocalDate answered = today.minusDays(10);
            reviews.put(cards.get(i).cardKey(), review(cards.get(i).cardKey(), 1, today.minusDays(9), answered));
        }
        return reviews;
    }

    /** 30일 OX 카드 목록 (매일 1장, 맞힘). isNewRule=false 는 예전 규칙(기한 지난 복습 > 새 카드) */
    private static List<String> run(List<OxCard> cards, Map<String, OxCardReview> reviews, boolean isNewRule) {
        LocalDate start = LocalDate.of(2026, 12, 22);
        ArrayDeque<String> recent = new ArrayDeque<>();
        List<String> shown = new ArrayList<>();
        int oxCount = 0;
        for (int day = 0; day < DAYS; day++) {
            LocalDate today = start.plusDays(day);
            LocalDateTime now = today.atTime(12, 0);
            OxCard card;
            if (isNewRule) {
                boolean isReviewTurn = oxCount % 4 == 3;
                card = OxLockScreenCardPicker.pick(cards, reviews, new HashSet<>(recent), isReviewTurn, now).orElseThrow();
            } else {
                card = cards.stream().filter(c -> reviews.containsKey(c.cardKey()) && !reviews.get(c.cardKey()).getDueAt().isAfter(now))
                        .min(Comparator.comparing((OxCard c) -> reviews.get(c.cardKey()).getDueAt()))
                        .orElseGet(() -> cards.stream().filter(c -> !reviews.containsKey(c.cardKey())).findFirst()
                                .orElse(cards.get(0)));
            }
            oxCount++;
            boolean isReview = reviews.containsKey(card.cardKey());
            shown.add(card.cardKey() + (isReview ? " 복습" : " 새"));
            recent.addFirst(card.cardKey());
            if (recent.size() > RECENT_LIMIT) recent.removeLast();
            Integer box = isReview ? reviews.get(card.cardKey()).getBox() : null;
            LeitnerSchedule.NextReview next = LeitnerSchedule.next(box, true, today);
            reviews.put(card.cardKey(), review(card.cardKey(), next.box(), next.dueDate(), today));
        }
        return shown;
    }

    @Test
    void 유형_4가지_30일_복습은_가끔이고_연속되지_않으며_며칠_안에_같은_카드가_없다() throws IOException {
        Map<String, Integer> answeredByType = new LinkedHashMap<>();
        answeredByType.put("처음", 0);
        answeredByType.put("매일 1개(5장 답함)", 5);
        answeredByType.put("복습 밀림(25장)", 25);
        answeredByType.put("거의 다 품(39장)", 39);
        StringBuilder report = new StringBuilder("| 유형 | 규칙 | 30일 OX 카드 (1일~30일) | 복습 수 | 새 수 |\n|---|---|---|---|---|\n");
        List<OxCard> cards = cards();
        for (Map.Entry<String, Integer> type : answeredByType.entrySet()) {
            for (boolean isNewRule : new boolean[]{false, true}) {
                List<String> shown = run(cards, history(cards, type.getValue(), LocalDate.of(2026, 12, 22)), isNewRule);
                long reviewCount = shown.stream().filter(s -> s.endsWith("복습")).count();
                report.append("| ").append(type.getKey()).append(" | ").append(isNewRule ? "새" : "예전").append(" | ")
                        .append(String.join(", ", shown)).append(" | ").append(reviewCount).append(" | ")
                        .append(DAYS - reviewCount).append(" |\n");
                if (!isNewRule) continue;
                List<String> keys = shown.stream().map(s -> s.split(" ")[0]).toList();
                for (int i = 0; i < keys.size(); i++) {
                    assertThat(keys.subList(Math.max(0, i - 5), i)).as("%s %d일 반복", type.getKey(), i + 1)
                            .doesNotContain(keys.get(i));
                }
                // 새 카드가 남아 있는 동안은 복습이 연속되지 않음
                int newLeft = CARD_COUNT - type.getValue();
                for (int i = 0; i < shown.size(); i++) {
                    if (shown.get(i).endsWith("새")) newLeft--;
                    if (i > 0 && newLeft > 0) {
                        assertThat(shown.get(i).endsWith("복습") && shown.get(i - 1).endsWith("복습"))
                                .as("%s %d일 복습 연속", type.getKey(), i + 1).isFalse();
                    }
                }
            }
        }
        Path out = Path.of("build/lockscreen-30days.md");
        Files.createDirectories(out.getParent());
        Files.writeString(out, report);
    }

    @Test
    void 문제는_최근_것을_빼고_안_푼_짧은_문제부터_낸다() {
        UUID shortSolved = UUID.randomUUID();
        UUID longUnsolved = UUID.randomUUID();
        UUID shortUnsolved = UUID.randomUUID();
        assertThat(LockScreenQuestionPicker.pick(List.of(shortSolved, longUnsolved, shortUnsolved),
                Set.of(shortSolved, shortUnsolved), Set.of(shortSolved), Set.of(), new Random(1)))
                .contains(shortUnsolved);
    }
}
