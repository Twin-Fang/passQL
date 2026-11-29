package com.passql.application.notification;

import com.passql.common.audit.AdminAuditEvent;
import com.passql.common.audit.constant.AdminAuditAction;
import com.passql.common.audit.constant.AdminAuditTargetType;
import com.passql.common.exception.CustomException;
import com.passql.common.exception.constant.ErrorCode;
import com.passql.member.constant.AutoNotificationRuleType;
import com.passql.member.constant.MemberNotificationType;
import com.passql.member.constant.PushLinkTarget;
import com.passql.member.entity.AutoNotificationRule;
import com.passql.member.entity.MemberNotification;
import com.passql.member.entity.PushSendHistory;
import com.passql.member.repository.AutoNotificationRuleRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;

/**
 * 재방문 자동 알림: 규칙 조회·수정(관리자), 대상 수 미리보기, 시각이 된 규칙 발송
 * 발송 = 규칙별 대상 조회 > 회원당 하루 상한(app_setting, 기본 1건) 선점 > 알림함 저장·푸시 > 기록에 알림 연결
 */
@Slf4j
@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class AutoNotificationService {

    // 최근 발송 건수 집계 기간 (일)
    public static final int RECENT_SENT_DAYS = 7;
    // 제목·본문의 미접속 일수 치환 자리
    private static final String DAYS_PLACEHOLDER = "{days}";

    private final AutoNotificationRuleRepository autoNotificationRuleRepository;
    private final AutoNotificationTargetQueryRepository autoNotificationTargetQueryRepository;
    private final ExamNotificationOccasionFinder examNotificationOccasionFinder;
    private final MemberNotificationService memberNotificationService;
    private final NotificationSettingService notificationSettingService;
    private final ApplicationEventPublisher eventPublisher;

    /** 관리자 화면 한 줄: 규칙 + 최근 7일 발송·열람·복귀 */
    public record RuleView(AutoNotificationRule rule, AutoNotificationTargetQueryRepository.DeliveryStats recentStats) {
    }

    public List<RuleView> findRuleViews(LocalDate today) {
        LocalDate sinceDate = today.minusDays(RECENT_SENT_DAYS - 1L);
        return autoNotificationRuleRepository.findAllByOrderByRuleTypeAsc().stream()
                .map(rule -> new RuleView(rule,
                        autoNotificationTargetQueryRepository.summarizeDeliverySince(rule.getRuleType(), sinceDate)))
                .toList();
    }

    /** 회원당 하루 자동 알림 상한 (관리자 화면 표시·발송 공통) */
    public int getDailyLimitPerMember() {
        return notificationSettingService.getAutoDailyLimitPerMember();
    }

    /** 하루 상한 저장 (범위 검증·감사 로그는 NotificationSettingService > AppSettingService) */
    @Transactional
    public void updateDailyLimitPerMember(Integer dailyLimitPerMember) {
        notificationSettingService.updateAutoDailyLimitPerMember(dailyLimitPerMember);
        log.info("[auto notification] daily limit updated : limit={}", dailyLimitPerMember);
    }

    /** 수정: 값 검증 > 반영 > 감사 로그 */
    @Transactional
    public AutoNotificationRule updateRule(AutoNotificationRuleType ruleType, boolean isEnabled, Integer sendHour,
                                           Integer thresholdDays, String title, String body, PushLinkTarget linkTarget) {
        AutoNotificationRule rule = autoNotificationRuleRepository.findByRuleType(ruleType)
                .orElseThrow(() -> new CustomException(ErrorCode.RESOURCE_NOT_FOUND));
        int validatedSendHour = requireSendHour(sendHour);
        Integer validatedThresholdDays = ruleType.hasThresholdDays() ? requireThresholdDays(thresholdDays) : null;
        String validatedTitle = requireText(title, PushSendHistory.MAX_TITLE_LENGTH, "title");
        String validatedBody = requireText(body, PushSendHistory.MAX_BODY_LENGTH, "body");
        PushLinkTarget validatedLinkTarget = requireLinkTarget(linkTarget);

        rule.update(isEnabled, validatedSendHour, validatedThresholdDays, validatedTitle, validatedBody, validatedLinkTarget);
        eventPublisher.publishEvent(AdminAuditEvent.of(AdminAuditTargetType.NOTIFICATION, "auto:" + ruleType.name(),
                AdminAuditAction.UPDATE, null, AdminAuditEvent.summary("ruleType", ruleType, "isEnabled", isEnabled,
                        "sendHour", validatedSendHour, "thresholdDays", validatedThresholdDays, "linkTarget", validatedLinkTarget)));
        log.info("[auto notification] rule updated : type={}, enabled={}, hour={}, days={}",
                ruleType, isEnabled, validatedSendHour, validatedThresholdDays);
        return rule;
    }

    /** 지금 기준 대상 수 (발송 없음). 시험 규칙은 오늘이 발송일(D-30·7·1, 접수·수험표·발표일 등)이 아니면 0 */
    public int countTargets(AutoNotificationRuleType ruleType, LocalDate today) {
        AutoNotificationRule rule = autoNotificationRuleRepository.findByRuleType(ruleType)
                .orElseThrow(() -> new CustomException(ErrorCode.RESOURCE_NOT_FOUND));
        if (examNotificationOccasionFinder.findTodayOccasion(ruleType, today).isEmpty()) {
            return 0;
        }
        return autoNotificationTargetQueryRepository
                .findTargetMemberUuids(ruleType, today, rule.getThresholdDays(), getDailyLimitPerMember()).size();
    }

    /**
     * 시각이 된 규칙 발송 (스케줄러가 매시 정각 호출): 켜진 규칙 > 대상 > 선점 > 발송
     * 규칙·회원 단위로 실패를 가둠 (한 건 실패가 나머지를 막지 않음)
     */
    @Transactional(propagation = Propagation.NOT_SUPPORTED)
    public int dispatchDueRules(LocalDateTime now) {
        LocalDate today = now.toLocalDate();
        int sentTotal = 0;
        for (AutoNotificationRule rule : autoNotificationRuleRepository.findAllByIsEnabledTrueAndSendHour(now.getHour())) {
            try {
                sentTotal += dispatchRule(rule, today);
            } catch (Exception e) {
                log.error("[auto notification] rule failed : type={}, cause={}", rule.getRuleType(), e.getClass().getSimpleName(), e);
            }
        }
        return sentTotal;
    }

    private int dispatchRule(AutoNotificationRule rule, LocalDate today) {
        AutoNotificationRuleType ruleType = rule.getRuleType();
        // 시험 규칙은 오늘이 발송일일 때만 (문구 치환 값: 남은 일수·회차·날짜·연도), 그 외 규칙은 항상
        Optional<ExamNotificationOccasionFinder.Occasion> occasion = examNotificationOccasionFinder.findTodayOccasion(ruleType, today);
        if (occasion.isEmpty()) {
            log.info("[auto notification] skipped : type={}, reason=not a dispatch day", ruleType);
            return 0;
        }
        Map<String, String> placeholderValues = new HashMap<>(occasion.get().placeholderValues());
        if (rule.getThresholdDays() != null) {
            placeholderValues.putIfAbsent(DAYS_PLACEHOLDER, String.valueOf(rule.getThresholdDays()));
        }
        String title = fillPlaceholders(rule.getTitle(), placeholderValues);
        String body = fillPlaceholders(rule.getBody(), placeholderValues);

        int dailyLimit = getDailyLimitPerMember();
        List<UUID> targetMemberUuids = autoNotificationTargetQueryRepository
                .findTargetMemberUuids(ruleType, today, rule.getThresholdDays(), dailyLimit);
        List<UUID> savedMemberUuids = new ArrayList<>();
        for (UUID memberUuid : targetMemberUuids) {
            try {
                // 선점 > 알림함 저장 > 기록에 알림 연결 (열람·복귀 통계)
                UUID autoNotificationLogUuid = UUID.randomUUID();
                if (!autoNotificationTargetQueryRepository.tryClaim(autoNotificationLogUuid, memberUuid, ruleType, today, dailyLimit)) {
                    continue;
                }
                MemberNotification notification = memberNotificationService.saveInboxNotification(memberUuid,
                        MemberNotificationType.DAILY_SET_REMINDER, title, body, rule.getLinkTarget(), null);
                savedMemberUuids.add(memberUuid);
                autoNotificationTargetQueryRepository.linkMemberNotification(autoNotificationLogUuid,
                        notification.getMemberNotificationUuid());
            } catch (Exception e) {
                log.warn("[auto notification] member failed : type={}, cause={}", ruleType, e.getClass().getSimpleName());
            }
        }
        // 푸시는 규칙당 1건으로 묶어 요청 (저장된 회원 전체)
        memberNotificationService.requestPushToMembers(savedMemberUuids, MemberNotificationType.DAILY_SET_REMINDER,
                title, body, rule.getLinkTarget());
        examNotificationOccasionFinder.markDispatched(occasion.get());
        log.info("[auto notification] dispatched : type={}, targets={}, sent={}", ruleType, targetMemberUuids.size(), savedMemberUuids.size());
        return savedMemberUuids.size();
    }

    // 치환 자리("{round}" 등) > 값
    private static String fillPlaceholders(String text, Map<String, String> placeholderValues) {
        String filledText = text;
        for (Map.Entry<String, String> placeholder : placeholderValues.entrySet()) {
            filledText = filledText.replace(placeholder.getKey(), placeholder.getValue());
        }
        return filledText;
    }

    private static int requireSendHour(Integer sendHour) {
        if (sendHour == null || sendHour < AutoNotificationRule.MIN_SEND_HOUR || sendHour > AutoNotificationRule.MAX_SEND_HOUR) {
            throw new CustomException(ErrorCode.INVALID_INPUT_VALUE, "sendHour");
        }
        return sendHour;
    }

    private static Integer requireThresholdDays(Integer thresholdDays) {
        if (thresholdDays == null || thresholdDays < AutoNotificationRule.MIN_THRESHOLD_DAYS
                || thresholdDays > AutoNotificationRule.MAX_THRESHOLD_DAYS) {
            throw new CustomException(ErrorCode.INVALID_INPUT_VALUE, "thresholdDays");
        }
        return thresholdDays;
    }

    private static String requireText(String text, int maxLength, String fieldName) {
        String trimmed = text == null ? "" : text.trim();
        if (trimmed.isEmpty() || trimmed.length() > maxLength) {
            throw new CustomException(ErrorCode.INVALID_INPUT_VALUE, fieldName);
        }
        return trimmed;
    }

    // 문제 상세는 문제 UUID 가 있어야 열려서 자동 알림 이동 대상에서 제외
    private static PushLinkTarget requireLinkTarget(PushLinkTarget linkTarget) {
        if (linkTarget == null || linkTarget.isQuestionUuidRequired()) {
            throw new CustomException(ErrorCode.INVALID_INPUT_VALUE, "linkTarget");
        }
        return linkTarget;
    }
}
