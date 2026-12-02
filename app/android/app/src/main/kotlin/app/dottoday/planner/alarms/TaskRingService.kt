package app.dottoday.planner.alarms

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Context
import android.content.Intent
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import androidx.core.app.NotificationCompat
import app.dottoday.planner.R

/**
 * Rings one task alarm (ED-526, M21.4 part 4), as [WakeUpRingService] rings
 * Wake Up: a foreground service so the ring outlives the app, the alarm's
 * sound through [AlarmSound], and a notification carrying the full-screen
 * [TaskAlarmActivity] and the same three choices, so a revoked full-screen
 * intent still leaves a ringing heads-up. It stops on a choice or after
 * [CAP_MS], leaving the task as it is.
 */
class TaskRingService : Service() {
    private val handler = Handler(Looper.getMainLooper())
    private val sound = AlarmSound(this, handler)
    private var ringing: String? = null

    /** The task alarm ringing now, if any. */
    val ringingId: String? get() = ringing
    private val cap = Runnable { ringing?.let { TaskAlarmActions.timeOut(this, it) } }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val alarm = intent?.getStringExtra(EXTRA_ID)?.let { TaskAlarms.find(this, it) }
        val current = ringing?.let { TaskAlarms.find(this, it) }
        // startForegroundService promises startForeground, even for an alarm
        // disarmed a moment ago; one already ringing keeps its notification.
        startForeground(current ?: alarm)
        if (alarm == null) {
            if (ringing == null) silence()
            return START_NOT_STICKY
        }
        // A second task alarm while one rings waits its turn (M21.4 part 5):
        // it rings once the first is answered or times out.
        if (current != null && current.id != alarm.id) {
            TaskAlarms.put(this, alarm.copy(state = TaskAlarm.WAITING))
            return START_NOT_STICKY
        }
        take(alarm)
        return START_NOT_STICKY
    }

    /** Rings [alarm] here: its notification, sound and cap. */
    private fun take(alarm: TaskAlarm) {
        instance = this
        ringing = alarm.id
        TaskAlarms.put(this, alarm.copy(state = TaskAlarm.RINGING))
        showNote(alarm)
        sound.start(alarm.sound, RAMP_SEC)
        handler.removeCallbacks(cap)
        handler.postDelayed(cap, CAP_MS)
    }

    /** Stops the sound and the service; the alarm's state is the caller's. */
    fun silence() {
        handler.removeCallbacksAndMessages(null)
        sound.stop()
        ringing = null
        instance = null
        TaskAlarmActivity.close()
        stopForeground(STOP_FOREGROUND_REMOVE)
        stopSelf()
    }

    /**
     * The ringing alarm was answered: the next waiting one rings in this
     * same service (no new start from the background), with its own
     * notification so its full-screen screen opens; else it all stops.
     */
    fun next() {
        val waiting = TaskAlarms.nextWaiting(this) ?: return silence()
        TaskAlarmActivity.close()
        getSystemService(NotificationManager::class.java).cancel(note)
        take(waiting)
    }

    override fun onDestroy() {
        if (instance === this) silence()
        super.onDestroy()
    }

    /** The notification id of what rings now: one per alarm, so each alerts. */
    private var note = RING_NOTE

    private fun startForeground(alarm: TaskAlarm?) {
        ensureChannel(this)
        if (alarm == null) return startRinging(this, note, bare())
        showNote(alarm)
    }

    private fun showNote(alarm: TaskAlarm) {
        note = RING_NOTE xor alarm.id.hashCode()
        startRinging(this, note, ringNote(alarm))
    }

    private fun bare(): Notification = NotificationCompat.Builder(this, CHANNEL)
        .setSmallIcon(R.drawable.ic_stat_dottoday)
        .setSilent(true)
        .build()

    private fun ringNote(alarm: TaskAlarm): Notification {
        val screen = TaskAlarmActions.screen(this, alarm)
        return NotificationCompat.Builder(this, CHANNEL)
            .setSmallIcon(R.drawable.ic_stat_dottoday)
            .setContentTitle(alarm.title)
            .setContentText(alarm.line)
            .setCategory(NotificationCompat.CATEGORY_ALARM)
            .setPriority(NotificationCompat.PRIORITY_MAX)
            .setOngoing(true)
            // Not silent: Android opens no full-screen intent for a silent
            // notification (M20.8 part 4). The channel itself is soundless.
            .setOnlyAlertOnce(true)
            .setContentIntent(screen)
            .setFullScreenIntent(screen, true)
            .addAction(0, alarm.start, TaskAlarmActions.screen(this, alarm, startNow = true))
            .addAction(0, alarm.snooze, TaskAlarmActions.pending(this, TaskAlarmActions.SNOOZE, alarm.id))
            .addAction(0, alarm.notToday, TaskAlarmActions.pending(this, TaskAlarmActions.NOT_TODAY, alarm.id))
            .build()
    }

    companion object {
        const val CHANNEL = "task_alarms"
        const val EXTRA_ID = WakeUpAlarmReceiver.EXTRA_ID
        private const val RING_NOTE = 0x5441534b // "TASK"

        /** The ringing cap, as Wake Up's (15 §4). */
        private const val CAP_MS = 10 * 60 * 1000L

        /** Wake Up's default ramp: loud enough at once, then full. */
        private const val RAMP_SEC = 30

        @Volatile
        var instance: TaskRingService? = null
            private set

        fun ring(context: Context, id: String) {
            context.startForegroundService(Intent(context, TaskRingService::class.java).putExtra(EXTRA_ID, id))
        }

        /** The ringing alarm ended: the next waiting one rings, or all stops. */
        fun stop(context: Context) {
            val service = instance ?: return
            context.getSystemService(NotificationManager::class.java).cancel(service.note)
            service.next()
        }

        /** High importance, silent (the service plays the sound itself). */
        fun ensureChannel(context: Context) {
            val channel = NotificationChannel(
                CHANNEL,
                context.getString(R.string.task_alarms_channel),
                NotificationManager.IMPORTANCE_HIGH,
            ).apply {
                setSound(null, null)
                enableVibration(false)
                setBypassDnd(true)
                lockscreenVisibility = Notification.VISIBILITY_PUBLIC
            }
            context.getSystemService(NotificationManager::class.java).createNotificationChannel(channel)
        }
    }
}
