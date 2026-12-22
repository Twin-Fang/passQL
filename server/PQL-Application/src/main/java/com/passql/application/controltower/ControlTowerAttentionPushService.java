package com.passql.application.controltower;

import com.passql.ai.dto.AiStats;
import com.passql.ai.service.AiCallLogService;
import com.passql.application.statistics.AdminAiStatisticsService;
import com.passql.application.statistics.dto.AiUsageTotal;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

/**
 * 확인할 일 + AI 비용 > 관제소 push (#1317): 오늘·이번 달 추정 비용, 오늘 호출, 실패율, 비용 급증
 * 개인정보 없음 (합계만). 급증 상한 = max(지난 7일 하루 평균의 3배, 1달러), 이번 달 상한 = 월 예산 설정값
 */
@Service
@RequiredArgsConstructor
public class ControlTowerAttentionPushService {

    private static final int SPIKE_BASE_DAYS = 7;
    private static final double SPIKE_MULTIPLE = 3.0;
    private static final double SPIKE_FLOOR_USD = 1.0;

    private final ControlTowerAttentionService attentionService;
    private final AdminAiStatisticsService aiStatisticsService;
    private final AiCallLogService aiCallLogService;
    private final ControlTowerPushClient client;

    public void push() {
        if (!client.isConfigured()) {
            return;
        }
        ControlTowerAttentionResponse snapshot = attentionService.buildSnapshot();
        List<Object> items = new ArrayList<>(snapshot.items());
        items.addAll(buildAiItems());
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("schema", snapshot.schema());
        body.put("version", snapshot.version());
        body.put("source", snapshot.source());
        body.put("generated_at", snapshot.generatedAt().truncatedTo(ChronoUnit.MILLIS).toString());
        body.put("items", items);
        client.sendAttentionSnapshot(body);
    }

    private List<Map<String, Object>> buildAiItems() {
        LocalDate today = LocalDate.now();
        double costToday = costBetween(today, today.plusDays(1));
        double costMonth = costBetween(today.withDayOfMonth(1), today.plusDays(1));
        double dailyAverage = costBetween(today.minusDays(SPIKE_BASE_DAYS), today) / SPIKE_BASE_DAYS;
        double spikeLimit = Math.max(dailyAverage * SPIKE_MULTIPLE, SPIKE_FLOOR_USD);
        AiStats todayStats = aiCallLogService.getStatsSince(today.atStartOfDay());
        double failureRate = todayStats.totalCallCount() == 0
            ? 0 : todayStats.failureCount() * 100.0 / todayStats.totalCallCount();
        double monthlyBudget = aiStatisticsService.getMonthlyBudgetUsd();
        return List.of(
            gauge("ai.cost_today", "AI 오늘 비용", costToday, null, "USD"),
            gauge("ai.cost_month", "AI 이번 달 비용", costMonth, monthlyBudget > 0 ? monthlyBudget : null, "USD"),
            gauge("ai.calls_today", "AI 오늘 호출", todayStats.totalCallCount(), null, "회"),
            gauge("ai.failure_rate", "AI 오늘 실패율", failureRate, null, "%"),
            gauge("ai.cost_spike", "AI 비용 급증", costToday, spikeLimit, "USD"));
    }

    private double costBetween(LocalDate startInclusive, LocalDate endExclusive) {
        AiUsageTotal total = aiStatisticsService.summarizeUsage(
            startInclusive.atStartOfDay(), endExclusive.atStartOfDay());
        return total.estimatedCostUsd();
    }

    // limit 이 있고 값이 넘으면 warning (관제소 기준 알림)
    private static Map<String, Object> gauge(String key, String label, double value, Double limit, String unit) {
        Map<String, Object> item = new LinkedHashMap<>();
        item.put("key", key);
        item.put("label", label);
        item.put("kind", "gauge");
        item.put("level", limit != null && value > limit ? "warning" : "ok");
        item.put("value", value);
        if (limit != null) {
            item.put("limit", limit);
        }
        item.put("unit", unit);
        return item;
    }
}
