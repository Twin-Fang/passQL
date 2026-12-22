package com.coldredrice.passql.lockscreen

import android.app.Activity
import android.app.KeyguardManager
import android.content.Intent
import android.os.Build
import android.os.Bundle
import android.view.WindowInsets
import android.view.WindowInsetsController
import android.view.WindowManager
import com.coldredrice.passql.MainActivity
import io.flutter.embedding.android.FlutterFragmentActivity
import java.lang.ref.WeakReference

/**
 * 잠금화면 위 문제 화면: 잠금 위 표시(화면은 켜지 않음) > 캐시 엔진(lockScreenMain) 붙이기 > 보일 때마다 Dart 에 알림
 * 해제는 KeyguardManager 로 잠금을 풀고(사용자 인증) 나서 앱 열기 (Play 정책: 광고·결제는 잠금 해제 후 앱에서)
 */
// MainActivity 와 같은 FlutterFragmentActivity: 엔진에 붙는 네이버 로그인 플러그인이 활동을 이 타입으로 캐스팅함 (#1002)
class LockScreenActivity : FlutterFragmentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        showOverKeyguard()
        super.onCreate(savedInstanceState)
        currentActivityReference = WeakReference(this)
        onShown()
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        onShown()
    }

    override fun onDestroy() {
        val isCurrentActivity = current === this
        if (isCurrentActivity) currentActivityReference = null
        super.onDestroy()
        // 켜진 화면에서 기능을 끈 경우: 엔진에서 떨어진 뒤 해제
        if (isCurrentActivity) LockScreenEngine.releaseIfPending()
    }

    // 엔진은 서비스와 함께 사는 캐시 엔진 (활동이 닫혀도 유지)
    // FlutterFragmentActivity 는 캐시 엔진 id 경로에서만 destroyEngineWithFragment(false)를 지킴 > 새 엔진 경로면 닫을 때 엔진 파괴
    override fun getCachedEngineId(): String {
        LockScreenEngine.obtain(this)
        return LockScreenEngine.ENGINE_ID
    }

    override fun shouldDestroyEngineWithHost(): Boolean = false

    // 화면이 앱 안에 큰 시각을 보여 주므로 상태 표시줄은 숨김 (시각이 두 번 보이지 않게, #1309)
    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (hasFocus) hideStatusBar()
    }

    @Suppress("DEPRECATION")
    private fun hideStatusBar() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            window.insetsController?.apply {
                systemBarsBehavior = WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE
                hide(WindowInsets.Type.statusBars())
            }
        } else {
            window.addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN)
        }
    }

    /** 표시 기록(알림 "지금 한 문제" 경로 포함) > Dart 에 새로 보임 알림 */
    private fun onShown() {
        LockScreenPreferences(this).lastShownAtMillis = System.currentTimeMillis()
        LockScreenEngine.notifyShown()
    }

    // 잠금 위 표시만 (화면 켜기 금지: 서비스가 화면 꺼짐 때 미리 띄워 켜면 꺼짐 > 켜짐 반복, #1096)
    @Suppress("DEPRECATION")
    private fun showOverKeyguard() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(true)
        } else {
            window.addFlags(WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED)
        }
    }

    /** 잠금 해제 요청 > 성공하면 [route] 로 앱 열기(null 이면 해제만) > 닫기. 잠겨 있지 않으면 바로 */
    fun unlockAndOpen(route: String?) {
        val keyguardManager = getSystemService(KeyguardManager::class.java)
        if (!keyguardManager.isKeyguardLocked) {
            openAppAndFinish(route)
            return
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            keyguardManager.requestDismissKeyguard(this, object : KeyguardManager.KeyguardDismissCallback() {
                override fun onDismissSucceeded() = openAppAndFinish(route)
            })
        } else {
            @Suppress("DEPRECATION")
            window.addFlags(WindowManager.LayoutParams.FLAG_DISMISS_KEYGUARD)
            openAppAndFinish(route)
        }
    }

    private fun openAppAndFinish(route: String?) {
        if (route != null) {
            val intent = Intent(this, MainActivity::class.java)
                .putExtra(LockScreenRoutes.EXTRA_ROUTE, route)
                .addFlags(
                    Intent.FLAG_ACTIVITY_NEW_TASK or
                        Intent.FLAG_ACTIVITY_SINGLE_TOP or
                        Intent.FLAG_ACTIVITY_CLEAR_TOP,
                )
            startActivity(intent)
        }
        finish()
    }

    companion object {
        private var currentActivityReference: WeakReference<LockScreenActivity>? = null

        /** 지금 떠 있는 잠금화면 (채널 dismiss·unlock 대상) */
        val current: Activity?
            get() = currentActivityReference?.get()
    }
}
