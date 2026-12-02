package app.dottoday.planner.alarms

import android.app.Activity
import android.content.Intent
import android.graphics.Color
import android.os.Build
import android.os.Bundle
import android.view.View
import android.view.WindowInsetsController
import android.view.WindowManager
import app.dottoday.planner.MainActivity
import java.lang.ref.WeakReference

/**
 * A task alarm's ringing screen over the lock screen (ED-526 step 3,
 * Android; [TaskRingLayout]), opened by the ringing notification's
 * full-screen intent. Start now ends it and opens Dottoday on the task
 * once the phone is unlocked; Snooze and Not today end it without opening
 * anything. Native, so it shows at once with the app closed.
 */
class TaskAlarmActivity : Activity() {
    private var id: String? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        overLockScreen()
        edgeToEdge()
        current = WeakReference(this)
        show(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        show(intent)
    }

    override fun onDestroy() {
        if (current?.get() === this) current = null
        super.onDestroy()
    }

    private fun show(intent: Intent) {
        val alarm = intent.getStringExtra(TaskRingService.EXTRA_ID)
            ?.let { TaskAlarms.find(this, it) }
            ?: return finish()
        id = alarm.id
        if (intent.getBooleanExtra(EXTRA_START, false)) return start()
        setContentView(
            TaskRingLayout(this, alarm, onStart = ::start, onSnooze = ::snooze, onNotToday = ::notToday).build(),
        )
    }

    private fun start() {
        val id = id ?: return finish()
        val test = TaskAlarms.find(this, id)?.isTest ?: true
        TaskAlarmActions.start(this, id)
        if (!test) {
            startActivity(Intent(this, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        }
        finish()
    }

    private fun snooze() {
        id?.let { TaskAlarmActions.snooze(this, it) }
        finish()
    }

    private fun notToday() {
        id?.let { TaskAlarmActions.notToday(this, it) }
        finish()
    }

    private fun overLockScreen() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(true)
            setTurnScreenOn(true)
        } else {
            @Suppress("DEPRECATION")
            window.addFlags(
                WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                    WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON,
            )
        }
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
    }

    /** The dark screen runs under the bars, light icons on it. */
    private fun edgeToEdge() {
        window.decorView
        window.addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS)
        window.statusBarColor = Color.TRANSPARENT
        window.navigationBarColor = Color.TRANSPARENT
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            window.setDecorFitsSystemWindows(false)
            window.insetsController?.setSystemBarsAppearance(
                0,
                WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS or WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS,
            )
        } else {
            @Suppress("DEPRECATION")
            window.decorView.systemUiVisibility = View.SYSTEM_UI_FLAG_LAYOUT_STABLE or
                View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN or View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            window.attributes = window.attributes.apply {
                layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES
            }
        }
    }

    companion object {
        private var current: WeakReference<TaskAlarmActivity>? = null

        /** Opened by the notification's Start now: do it and open the app. */
        const val EXTRA_START = "start"

        /** Closes the screen when the ring ends elsewhere (a button, the cap). */
        fun close() {
            current?.get()?.finish()
        }
    }
}
