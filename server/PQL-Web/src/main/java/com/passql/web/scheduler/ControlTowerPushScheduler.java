package com.passql.web.scheduler;

import com.passql.application.controltower.ControlTowerAttentionPushService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

/**
 * 5분마다 관제소로 확인할 일·AI 비용 전송 (#1317). 토큰이 없으면 아무것도 하지 않음
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class ControlTowerPushScheduler {

    private final ControlTowerAttentionPushService pushService;

    @Scheduled(fixedDelay = 300_000, initialDelay = 60_000)
    public void push() {
        try {
            pushService.push();
        } catch (RuntimeException exception) {
            log.warn("[control tower] snapshot failed : error={}", exception.getClass().getSimpleName());
        }
    }
}
