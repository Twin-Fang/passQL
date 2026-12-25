package com.passql.question.service;

import com.passql.common.util.UuidUtils;
import com.passql.meta.constant.AppSettingKeys;
import com.passql.common.exception.CustomException;
import com.passql.common.exception.constant.ErrorCode;
import com.passql.meta.service.AppSettingService;
import jakarta.annotation.PostConstruct;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.jdbc.DataSourceBuilder;
import org.springframework.stereotype.Component;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Properties;
import java.util.UUID;
import java.util.concurrent.Semaphore;
import java.util.concurrent.TimeUnit;
import java.util.function.Function;

/**
 * 샌드박스 임시 DB 풀 (MVP: create/drop 방식).
 * <p>
 * Semaphore로 동시 실행 수를 제한하여 PostgreSQL 연결 한도 초과를 방지한다.
 * concurrency/wait_seconds 값은 app_setting 테이블에서 실시간으로 읽는다.
 * <p>
 * acquire() — 슬롯 획득 후 임시 DB 생성
 * release(dbName) — DROP DATABASE 후 슬롯 반환
 * 외부 진입점은 runWithTemporaryDatabase 하나 (획득 > 작업 > 반납, 반납은 성공·실패 공통)
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class SandboxPool {

    @Value("${sandbox.datasource.url-template}")
    private String urlTemplate;

    @Value("${sandbox.datasource.username}")
    private String username;

    @Value("${sandbox.datasource.password}")
    private String password;

    private final AppSettingService appSettingService;

    // 실행 1회가 받을 수 있는 결과 크기 상한 (20MB)
    private static final String MAX_RESULT_BUFFER = "20M";
    // 임시 DB 원본 (운영에서 관리자가 만든 실행 전용 템플릿, 없으면 서버 기본 템플릿)
    private static final String TEMPLATE_DATABASE_NAME = "passql_sandbox_template";

    private Semaphore semaphore;
    private DataSource adminDataSource;

    @PostConstruct
    public void init() {
        int concurrency = appSettingService.getInt(AppSettingKeys.SANDBOX_POOL_CONCURRENCY);
        this.semaphore = new Semaphore(concurrency, true);
        this.adminDataSource = buildAdminDataSource();
        log.info("[SandboxPool] initialized — concurrency={}", concurrency);
    }

    /** 임시 DB 1개로 작업 실행: 획득 > 작업(dbName) > 반납 (성공·실패 공통) */
    public <T> T runWithTemporaryDatabase(Function<String, T> databaseTask) {
        String dbName = acquire();
        try {
            return databaseTask.apply(dbName);
        } finally {
            release(dbName);
        }
    }

    /**
     * 슬롯을 획득하고 임시 샌드박스 DB를 생성한 뒤 dbName을 반환한다.
     * 슬롯이 없으면 app_setting의 sandbox.pool.wait_seconds 초 대기한다.
     */
    String acquire() {
        int waitSeconds = appSettingService.getInt(AppSettingKeys.SANDBOX_POOL_WAIT_SECONDS);

        try {
            boolean acquired = semaphore.tryAcquire(waitSeconds, TimeUnit.SECONDS);
            if (!acquired) {
                throw new CustomException(ErrorCode.SANDBOX_SETUP_FAILED,
                        "샌드박스 슬롯 대기 시간 초과 (" + waitSeconds + "s) — 잠시 후 다시 시도해주세요.");
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new CustomException(ErrorCode.SANDBOX_SETUP_FAILED, "샌드박스 슬롯 획득 중 인터럽트 발생");
        }

        String dbName = "sandbox_" + UuidUtils.toShortForm(UUID.randomUUID());
        try {
            // PostgreSQL은 CREATE DATABASE를 트랜잭션 밖(autocommit=true)에서 실행해야 한다
            try (Connection conn = adminDataSource.getConnection()) {
                conn.setAutoCommit(true);
                String templateClause = hasTemplateDatabase(conn) ? " TEMPLATE " + TEMPLATE_DATABASE_NAME : "";
                try (Statement stmt = conn.createStatement()) {
                    stmt.execute("CREATE DATABASE \"" + dbName + "\"" + templateClause);
                }
            }
            log.debug("[SandboxPool] acquired: {} (permits left={})", dbName, semaphore.availablePermits());
            return dbName;
        } catch (Exception e) {
            semaphore.release(); // DB 생성 실패 시 슬롯 즉시 반환
            // 원인 메시지는 로그에만 (응답 detail 은 고정 문구)
            log.error("[SandboxPool] acquire 실패: {}", e.getMessage());
            throw new CustomException(ErrorCode.SANDBOX_SETUP_FAILED, "샌드박스 DB 생성 실패", e);
        }
    }

    /** 실행 전용 템플릿 존재 여부 (매번 확인: 운영에서 만들면 재시동 없이 적용) */
    private boolean hasTemplateDatabase(Connection conn) throws SQLException {
        try (PreparedStatement query = conn.prepareStatement("SELECT 1 FROM pg_database WHERE datname = ? AND datistemplate")) {
            query.setString(1, TEMPLATE_DATABASE_NAME);
            try (ResultSet rows = query.executeQuery()) {
                return rows.next();
            }
        }
    }

    /**
     * 임시 샌드박스 DB를 삭제하고 슬롯을 반환한다.
     */
    void release(String dbName) {
        try {
            // PostgreSQL: DROP DATABASE도 autocommit=true 필요, IF EXISTS 지원
            try (Connection conn = adminDataSource.getConnection()) {
                conn.setAutoCommit(true);
                try (Statement stmt = conn.createStatement()) {
                    stmt.execute("DROP DATABASE IF EXISTS \"" + dbName + "\"");
                }
            }
        } catch (Exception e) {
            log.warn("[SandboxPool] release 실패 (무시): db={}, error={}", dbName, e.getMessage());
        } finally {
            semaphore.release();
            log.debug("[SandboxPool] released: {} (permits left={})", dbName, semaphore.availablePermits());
        }
    }

    /**
     * 샌드박스 DB 연결 1개 (실행 1회용): 커넥션 풀 없이 직접 연결 (#497)
     * 매 실행마다 Hikari 풀을 만들고 닫던 비용(풀 스레드·검증 연결) 제거
     */
    public Connection openConnection(String dbName) throws SQLException {
        Properties properties = new Properties();
        properties.setProperty("user", username);
        properties.setProperty("password", password);
        // 결과가 상한을 넘으면 드라이버가 SQLException 으로 중단 (API 서버 메모리 고갈 방지, #1294)
        properties.setProperty("maxResultBuffer", MAX_RESULT_BUFFER);
        return DriverManager.getConnection(toDatabaseUrl(dbName), properties);
    }

    private DataSource buildAdminDataSource() {
        // admin 연결은 postgres 기본 DB를 사용한다.
        return DataSourceBuilder.create()
                .url(toDatabaseUrl("postgres"))
                .username(username)
                .password(password)
                .driverClassName("org.postgresql.Driver")
                .build();
    }

    /**
     * urlTemplate("jdbc:postgresql://host:port/sandbox_{id}?params") > 지정 DB 주소
     * 파라미터 안의 "/" 를 잘못 가리키지 않게 "?" 앞 경로에서만 마지막 "/" 를 찾는다.
     */
    private String toDatabaseUrl(String dbName) {
        int queryIndex = urlTemplate.indexOf("?");
        String urlWithoutParams = queryIndex >= 0 ? urlTemplate.substring(0, queryIndex) : urlTemplate;
        String params = queryIndex >= 0 ? urlTemplate.substring(queryIndex) : "";
        String baseUrl = urlWithoutParams.substring(0, urlWithoutParams.lastIndexOf("/") + 1);
        return baseUrl + dbName + params;
    }
}
