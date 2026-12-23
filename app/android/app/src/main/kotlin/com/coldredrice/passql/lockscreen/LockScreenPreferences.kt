package com.coldredrice.passql.lockscreen

import android.content.Context
import android.content.SharedPreferences
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale

/**
 * 잠금화면 문제 설정 원본 (네이티브 SharedPreferences): 켜짐·간격·유형, 표시 기록, 쉬기, 알림 상태
 * Dart 는 채널로만 읽고 씀 (두 엔진·서비스가 같은 값을 보게)
 */
class LockScreenPreferences(context: Context) {
    private val preferences: SharedPreferences =
        context.applicationContext.getSharedPreferences(FILE_NAME, Context.MODE_PRIVATE)

    var isEnabled: Boolean
        get() = preferences.getBoolean(KEY_IS_ENABLED, false)
        set(value) = preferences.edit().putBoolean(KEY_IS_ENABLED, value).apply()

    // 로그아웃 상태 (켜짐 설정은 유지, 서비스·알림만 멈춤 > 다시 로그인하면 이어짐, #1360)
    var isSignedOut: Boolean
        get() = preferences.getBoolean(KEY_IS_SIGNED_OUT, false)
        set(value) = preferences.edit().putBoolean(KEY_IS_SIGNED_OUT, value).apply()

    // 마지막 표시 후 최소 간격 (분, 0 = 화면 켤 때마다)
    var intervalMinutes: Int
        get() = preferences.getInt(KEY_INTERVAL_MINUTES, DEFAULT_INTERVAL_MINUTES)
        set(value) = preferences.edit().putInt(KEY_INTERVAL_MINUTES, value).apply()

    // true = 객관식만 (실행형 SQL 제외)
    var isExecutableExcluded: Boolean
        get() = preferences.getBoolean(KEY_IS_EXECUTABLE_EXCLUDED, false)
        set(value) = preferences.edit().putBoolean(KEY_IS_EXECUTABLE_EXCLUDED, value).apply()

    // 낼 문제 난이도 상한 (2 쉬움만, 3 보통까지, 5 전체)
    var maxDifficulty: Int
        get() = preferences.getInt(KEY_MAX_DIFFICULTY, DEFAULT_MAX_DIFFICULTY)
        set(value) = preferences.edit().putInt(KEY_MAX_DIFFICULTY, value).apply()

    // 선택지 방식: true = AI로 새로 만들기(SSE 대기), false = 기본(준비된 세트 재사용). 앱 보기 방식 설정과 별개
    var isFreshChoiceMode: Boolean
        get() = preferences.getBoolean(KEY_IS_FRESH_CHOICE_MODE, false)
        set(value) = preferences.edit().putBoolean(KEY_IS_FRESH_CHOICE_MODE, value).apply()

    var lastShownAtMillis: Long
        get() = preferences.getLong(KEY_LAST_SHOWN_AT, 0L)
        set(value) = preferences.edit().putLong(KEY_LAST_SHOWN_AT, value).apply()

    // 크레딧 소진 화면을 보인 날 (yyyy-MM-dd, 그날은 다시 안 띄움)
    var exhaustedDate: String?
        get() = preferences.getString(KEY_EXHAUSTED_DATE, null)
        set(value) = preferences.edit().putString(KEY_EXHAUSTED_DATE, value).apply()

    // 알림 "1시간 쉬기" 끝나는 시각 (epoch 밀리초, 0 = 쉬지 않음)
    var pauseUntilMillis: Long
        get() = preferences.getLong(KEY_PAUSE_UNTIL, 0L)
        set(value) = preferences.edit().putLong(KEY_PAUSE_UNTIL, value).apply()

    /** 알림 본문용 상태 저장 (Dart updateStatus): 날짜 함께 저장 > 날짜 바뀌면 0문제로 봄 */
    fun saveStatus(solvedTodayCount: Int, remainingCredits: Int?, isPro: Boolean) {
        preferences.edit()
            .putInt(KEY_SOLVED_TODAY_COUNT, solvedTodayCount)
            .putInt(KEY_REMAINING_CREDITS, remainingCredits ?: UNKNOWN_CREDITS)
            .putBoolean(KEY_IS_PRO, isPro)
            .putString(KEY_STATUS_DATE, today())
            .apply()
    }

    /** 회원별 알림 상태·크레딧 소진 표시 삭제 (다음 계정에 이전 값이 남지 않게) */
    fun clearMemberStatus() {
        preferences.edit()
            .remove(KEY_SOLVED_TODAY_COUNT)
            .remove(KEY_REMAINING_CREDITS)
            .remove(KEY_IS_PRO)
            .remove(KEY_STATUS_DATE)
            .remove(KEY_EXHAUSTED_DATE)
            .apply()
    }

    /** 오늘 푼 문제 수 (저장 날짜가 오늘이 아니면 0) */
    val solvedTodayCount: Int
        get() = if (preferences.getString(KEY_STATUS_DATE, null) == today()) {
            preferences.getInt(KEY_SOLVED_TODAY_COUNT, 0)
        } else {
            0
        }

    /** 남은 크레딧 (모름·프로·날짜 바뀜이면 null) */
    val remainingCredits: Int?
        get() {
            if (preferences.getString(KEY_STATUS_DATE, null) != today()) return null
            val storedCredits = preferences.getInt(KEY_REMAINING_CREDITS, UNKNOWN_CREDITS)
            return if (storedCredits == UNKNOWN_CREDITS) null else storedCredits
        }

    val isPro: Boolean
        get() = preferences.getBoolean(KEY_IS_PRO, false)

    val isExhaustedToday: Boolean
        get() = exhaustedDate == today()

    companion object {
        private const val FILE_NAME = "passql_lock_screen"
        private const val KEY_IS_ENABLED = "is_enabled"
        private const val KEY_IS_SIGNED_OUT = "is_signed_out"
        private const val KEY_INTERVAL_MINUTES = "interval_minutes"
        private const val KEY_IS_EXECUTABLE_EXCLUDED = "is_executable_excluded"
        private const val KEY_MAX_DIFFICULTY = "max_difficulty"
        private const val KEY_IS_FRESH_CHOICE_MODE = "is_fresh_choice_mode"
        private const val KEY_LAST_SHOWN_AT = "last_shown_at_ms"
        private const val KEY_EXHAUSTED_DATE = "exhausted_date"
        private const val KEY_PAUSE_UNTIL = "pause_until_ms"
        private const val KEY_SOLVED_TODAY_COUNT = "solved_today_count"
        private const val KEY_REMAINING_CREDITS = "remaining_credits"
        private const val KEY_IS_PRO = "is_pro"
        private const val KEY_STATUS_DATE = "status_date"

        // 서버 기본값과 같은 값 (Dart 가 enable 때 서버값으로 덮음)
        private const val DEFAULT_INTERVAL_MINUTES = 30
        // 저장값 없는 사용자도 보통까지 (Dart defaultLockScreenMaxDifficulty 와 같은 값)
        private const val DEFAULT_MAX_DIFFICULTY = 3
        private const val UNKNOWN_CREDITS = -1

        /** 내일 0시 (기기 시각, epoch 밀리초) */
        fun startOfTomorrowMillis(): Long = Calendar.getInstance().apply {
            add(Calendar.DAY_OF_YEAR, 1)
            set(Calendar.HOUR_OF_DAY, 0)
            set(Calendar.MINUTE, 0)
            set(Calendar.SECOND, 0)
            set(Calendar.MILLISECOND, 0)
        }.timeInMillis

        /** 기기 날짜 (yyyy-MM-dd) */
        fun today(): String = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(Date())
    }
}
