package com.passql.application.controltower;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.SerializationFeature;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.Map;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

/**
 * 관제소 POST (이벤트·확인할 일 공통): X-Control-Token, 3초 연결·5초 읽기 제한 (#1317)
 * 토큰이 비면 아무것도 보내지 않음. 실패는 상태 코드·예외 이름만 로그 (토큰·본문 남기지 않음)
 */
@Slf4j
@Component
public class ControlTowerPushClient {

    private static final String PROJECT_ID = "passql";
    private static final int TITLE_MAX_LENGTH = 200;

    private final String baseUrl;
    private final String eventToken;
    private final HttpClient httpClient = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(3)).build();
    private final ObjectMapper objectMapper = new ObjectMapper()
        .registerModule(new JavaTimeModule())
        .disable(SerializationFeature.WRITE_DATES_AS_TIMESTAMPS);

    public ControlTowerPushClient(
        @Value("${control-tower.push.base-url:https://ai.suhsaechan.kr/api/flask/control}") String baseUrl,
        @Value("${control-tower.push.event-token:}") String eventToken) {
        this.baseUrl = baseUrl.trim();
        this.eventToken = eventToken.trim();
    }

    public boolean isConfigured() {
        return baseUrl.startsWith("https://") && !eventToken.isEmpty();
    }

    /** 장애 알림 1건 > 디스코드 #에러, 접수 성공 true */
    public boolean sendErrorEvent(String message) {
        String title = message.length() <= TITLE_MAX_LENGTH ? message : message.substring(0, TITLE_MAX_LENGTH);
        return post("/events", Map.of("project", PROJECT_ID, "kind", "error", "severity", "warning", "title", title));
    }

    /** 확인할 일 스냅샷 1건 (소스 api) */
    public boolean sendAttentionSnapshot(Object snapshot) {
        return post("/attention/" + PROJECT_ID + "/api", snapshot);
    }

    private boolean post(String path, Object body) {
        if (!isConfigured()) {
            return false;
        }
        try {
            HttpRequest request = HttpRequest.newBuilder(URI.create(baseUrl + path))
                .timeout(Duration.ofSeconds(5))
                .header("Content-Type", "application/json; charset=UTF-8")
                .header("X-Control-Token", eventToken)
                .POST(HttpRequest.BodyPublishers.ofString(objectMapper.writeValueAsString(body)))
                .build();
            int status = httpClient.send(request, HttpResponse.BodyHandlers.discarding()).statusCode();
            if (status / 100 != 2) {
                log.warn("[control tower] rejected : path={}, status={}", path, status);
                return false;
            }
            return true;
        } catch (InterruptedException interruptedException) {
            Thread.currentThread().interrupt();
            return false;
        } catch (Exception exception) {
            log.warn("[control tower] send failed : path={}, error={}", path, exception.getClass().getSimpleName());
            return false;
        }
    }
}
