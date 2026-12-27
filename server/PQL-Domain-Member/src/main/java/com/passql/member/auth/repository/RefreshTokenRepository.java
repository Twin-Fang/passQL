package com.passql.member.auth.repository;

import lombok.RequiredArgsConstructor;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.data.redis.core.script.DefaultRedisScript;
import org.springframework.data.redis.core.script.RedisScript;
import org.springframework.stereotype.Repository;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.Duration;
import java.util.HexFormat;
import java.util.List;
import java.util.UUID;

/**
 * refresh token Redis 저장소 (#516): 기기별 키, 회원별 기기 목록, 옛 단일 키 호환
 * 기기 키: refresh_token:{memberUuid}:{tokenId}, 기기 목록: refresh_token_ids:{memberUuid}, 옛 키: refresh_token:{memberUuid}
 * 회전 기록: refresh_token_rotated:{memberUuid}:{옛 토큰 SHA-256} = 이어받은 토큰 ID (refresh 만료까지, #1348 #1417)
 */
@Repository
@RequiredArgsConstructor
public class RefreshTokenRepository {

    // 옛 키 접두사와 같음 (기기 키는 뒤에 :{tokenId} 추가)
    private static final String KEY_PREFIX = "refresh_token:";
    private static final String TOKEN_ID_SET_KEY_PREFIX = "refresh_token_ids:";
    // 스크립트 결과: 삭제함 1, 값 불일치·키 없음 0
    private static final long SCRIPT_DELETED = 1L;
    private static final String ROTATED_KEY_PREFIX = "refresh_token_rotated:";
    private static final String SCRIPT_ROTATED = "ROTATED";
    private static final String SCRIPT_REPLACED = "REPLACED";

    // 회전 (원자적): 저장값 일치 > 옛 키 삭제·새 키 저장·회전 기록
    // 불일치 > 이어받은 토큰이 아직 안 쓰였을 때만: 유예 안(동시 요청)이면 그 토큰, 지났으면(응답 유실) 폐기하고 새 토큰 저장
    // 유예 판정: 회전 기록 남은 시간 (유예 이하는 만료를 유예로 저장하던 옛 기록)
    // KEYS: 옛 키, 기기 목록, 새 키, 회전 기록 / ARGV: 옛 토큰, 옛 토큰 ID, 새 토큰, 새 토큰 ID, 만료 ms, 유예 ms, 기기 키 접두사
    private static final RedisScript<String> ROTATE_TOKEN = new DefaultRedisScript<>(
            "local function issue() "
                    + "redis.call('SET', KEYS[3], ARGV[3], 'PX', ARGV[5]) "
                    + "redis.call('SADD', KEYS[2], ARGV[4]) redis.call('PEXPIRE', KEYS[2], ARGV[5]) "
                    + "redis.call('SET', KEYS[4], ARGV[4], 'PX', ARGV[5]) "
                    + "end "
                    + "if redis.call('GET', KEYS[1]) == ARGV[1] then "
                    + "redis.call('DEL', KEYS[1]) redis.call('SREM', KEYS[2], ARGV[2]) issue() return 'ROTATED' "
                    + "end "
                    + "local successorId = redis.call('GET', KEYS[4]) "
                    + "if not successorId then return false end "
                    + "local successor = redis.call('GET', ARGV[7] .. successorId) "
                    + "if not successor then return false end "
                    + "local left = redis.call('PTTL', KEYS[4]) "
                    + "if left <= tonumber(ARGV[6]) or left >= tonumber(ARGV[5]) - tonumber(ARGV[6]) then return successor end "
                    + "redis.call('DEL', ARGV[7] .. successorId) redis.call('SREM', KEYS[2], successorId) issue() return 'REPLACED'",
            String.class);
    // 회전된 토큰으로 로그아웃: 이어받은 세션까지 삭제 (KEYS: 회전 기록, 기기 목록 / ARGV: 기기 키 접두사)
    private static final RedisScript<Long> DELETE_SUCCESSOR_TOKEN = new DefaultRedisScript<>(
            "local successorId = redis.call('GET', KEYS[1]) "
                    + "if not successorId then return 0 end "
                    + "redis.call('DEL', ARGV[1] .. successorId, KEYS[1]) redis.call('SREM', KEYS[2], successorId) return 1",
            Long.class);

    // 기기 키 비교·삭제 (KEYS: 기기 키, 기기 목록 / ARGV: 토큰, 토큰 ID), 동시 재발급 중 한 요청만 성공
    private static final RedisScript<Long> COMPARE_AND_DELETE_DEVICE_TOKEN = new DefaultRedisScript<>(
            "if redis.call('GET', KEYS[1]) == ARGV[1] then "
                    + "redis.call('DEL', KEYS[1]) redis.call('SREM', KEYS[2], ARGV[2]) return 1 "
                    + "end return 0", Long.class);
    // 옛 단일 키 비교·삭제 (KEYS: 옛 키 / ARGV: 토큰)
    private static final RedisScript<Long> COMPARE_AND_DELETE_LEGACY_TOKEN = new DefaultRedisScript<>(
            "if redis.call('GET', KEYS[1]) == ARGV[1] then redis.call('DEL', KEYS[1]) return 1 end return 0", Long.class);

    // 전체 세션 삭제 (원자적: 목록 읽기와 삭제 사이에 재발급이 못 끼게, #1419) (KEYS: 기기 목록, 옛 키 / ARGV: 기기 키 접두사)
    private static final RedisScript<Long> DELETE_ALL_TOKENS = new DefaultRedisScript<>(
            "for _, tokenId in ipairs(redis.call('SMEMBERS', KEYS[1])) do redis.call('DEL', ARGV[1] .. tokenId) end "
                    + "return redis.call('DEL', KEYS[1], KEYS[2])", Long.class);

    private final StringRedisTemplate stringRedisTemplate;

    /** 기기 키 저장 > 회원별 기기 목록 추가 (목록 만료도 최신 토큰 기준으로 연장) */
    public void save(UUID memberUuid, String tokenId, String refreshToken, long ttlMillis) {
        Duration ttl = Duration.ofMillis(ttlMillis);
        stringRedisTemplate.opsForValue().set(deviceKeyOf(memberUuid, tokenId), refreshToken, ttl);
        stringRedisTemplate.opsForSet().add(tokenIdSetKeyOf(memberUuid), tokenId);
        stringRedisTemplate.expire(tokenIdSetKeyOf(memberUuid), ttl);
    }

    /**
     * 옛 토큰(옛 형식이면 tokenId null) > 새 토큰 회전
     * 바로 앞 토큰 재요청(이어받은 토큰 미사용): 유예 안이면 그 토큰, 지났으면 새 토큰으로 교체
     * 그 외 불일치는 REJECTED
     */
    public Rotation rotate(UUID memberUuid, String oldTokenId, String oldToken,
                           String newTokenId, String newToken, long ttlMillis, long graceMillis) {
        String oldKey = oldTokenId == null ? legacyKeyOf(memberUuid) : deviceKeyOf(memberUuid, oldTokenId);
        String result = stringRedisTemplate.execute(ROTATE_TOKEN,
                List.of(oldKey, tokenIdSetKeyOf(memberUuid), deviceKeyOf(memberUuid, newTokenId), rotatedKeyOf(memberUuid, oldToken)),
                oldToken, oldTokenId == null ? "" : oldTokenId, newToken, newTokenId,
                Long.toString(ttlMillis), Long.toString(graceMillis), deviceKeyPrefixOf(memberUuid));
        if (result == null) {
            return Rotation.REJECTED;
        }
        if (SCRIPT_ROTATED.equals(result)) {
            return Rotation.ROTATED;
        }
        return SCRIPT_REPLACED.equals(result) ? Rotation.REPLACED : new Rotation(false, false, result);
    }

    /** 회전된 옛 토큰으로 이어받은 세션 삭제 (이어받은 토큰 미사용일 때의 로그아웃), 삭제했으면 true */
    public boolean deleteSuccessorOf(UUID memberUuid, String oldToken) {
        Long result = stringRedisTemplate.execute(DELETE_SUCCESSOR_TOKEN,
                List.of(rotatedKeyOf(memberUuid, oldToken), tokenIdSetKeyOf(memberUuid)), deviceKeyPrefixOf(memberUuid));
        return result != null && result == SCRIPT_DELETED;
    }

    /** 저장값 일치 시에만 기기 키 삭제 + 목록 제거 (원자적), 삭제했으면 true */
    public boolean deleteIfMatches(UUID memberUuid, String tokenId, String refreshToken) {
        Long result = stringRedisTemplate.execute(COMPARE_AND_DELETE_DEVICE_TOKEN,
                List.of(deviceKeyOf(memberUuid, tokenId), tokenIdSetKeyOf(memberUuid)), refreshToken, tokenId);
        return result != null && result == SCRIPT_DELETED;
    }

    /** 옛 단일 키: 저장값 일치 시에만 삭제 (원자적, 기기별 저장 전 발급분), 삭제했으면 true */
    public boolean deleteLegacyIfMatches(UUID memberUuid, String refreshToken) {
        Long result = stringRedisTemplate.execute(COMPARE_AND_DELETE_LEGACY_TOKEN,
                List.of(legacyKeyOf(memberUuid)), refreshToken);
        return result != null && result == SCRIPT_DELETED;
    }

    /** 회원 기기 목록에 남아 있는 토큰 ID 인지 (회전·로그아웃되면 목록에서 빠짐) */
    public boolean isActiveTokenId(UUID memberUuid, String tokenId) {
        return Boolean.TRUE.equals(stringRedisTemplate.opsForSet().isMember(tokenIdSetKeyOf(memberUuid), tokenId));
    }

    /** 회원 전체 세션 삭제 (탈퇴): 모든 기기 키 + 옛 키 + 기기 목록 */
    public void deleteAllByMemberUuid(UUID memberUuid) {
        stringRedisTemplate.execute(DELETE_ALL_TOKENS,
                List.of(tokenIdSetKeyOf(memberUuid), legacyKeyOf(memberUuid)), deviceKeyPrefixOf(memberUuid));
    }

    private static String deviceKeyOf(UUID memberUuid, String tokenId) {
        return deviceKeyPrefixOf(memberUuid) + tokenId;
    }

    private static String deviceKeyPrefixOf(UUID memberUuid) {
        return KEY_PREFIX + memberUuid + ":";
    }

    // 토큰 원문은 키 이름에 남기지 않음
    private static String rotatedKeyOf(UUID memberUuid, String oldToken) {
        try {
            byte[] digest = MessageDigest.getInstance("SHA-256").digest(oldToken.getBytes(StandardCharsets.UTF_8));
            return ROTATED_KEY_PREFIX + memberUuid + ":" + HexFormat.of().formatHex(digest);
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
    }

    private static String legacyKeyOf(UUID memberUuid) {
        return KEY_PREFIX + memberUuid;
    }

    private static String tokenIdSetKeyOf(UUID memberUuid) {
        return TOKEN_ID_SET_KEY_PREFIX + memberUuid;
    }

    /** 회전 결과 4가지: 회전함, 미사용 토큰 교체(응답 유실), 유예 안의 재요청(이어받은 토큰), 거절 */
    public record Rotation(boolean isRotated, boolean isSuccessorReplaced, String successorToken) {
        static final Rotation ROTATED = new Rotation(true, false, null);
        static final Rotation REPLACED = new Rotation(true, true, null);
        static final Rotation REJECTED = new Rotation(false, false, null);

        public boolean isReplayedWithinGrace() {
            return successorToken != null;
        }
    }
}
