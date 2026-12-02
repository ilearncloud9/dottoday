package app.dottoday.planner.alarms

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import androidx.core.app.NotificationCompat
import app.dottoday.planner.R

/**
 * Rings one Wake Up alarm (docs/15 W1b): a foreground service so the ring
 * outlives the app, playing the alarm's cue through [AlarmSound]. Its
 * notification carries the full-screen [WakeUpAlarmActivity] and the same
 * two buttons, so a revoked full-screen intent still leaves a ringing
 * heads-up (15 §2). It stops on "I'm up", on Snooze and after [CAP_MS];
 * on a mission morning (15 §8) "I'm up" opens the mission and the ring
 * comes back each minute it is left alone, for 10 minutes at most.
 */
class WakeUpRingService : Service() {
    private val handler = Handler(Looper.getMainLooper())
    private val sound = AlarmSound(this, handler)
    private var ringing: String? = null

    /** The alarm ringing now, if any. */
    val ringingId: String? get() = ringing
    private val cap = Runnable { ringing?.let { WakeUpActions.dismiss(this, it) } }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val alarm = intent?.getStringExtra(EXTRA_ID)?.let { WakeUpAlarms.find(this, it) }
        // startForegroundService promises startForeground, even for an alarm
        // that was disarmed a moment ago; one already ringing goes on.
        startForeground(alarm ?: ringing?.let { WakeUpAlarms.find(this, it) })
        if (alarm == null) {
            if (ringing == null) silence()
            return START_NOT_STICKY
        }
        val now = System.currentTimeMillis()
        // A mission's 10 minutes are up (15 §8): it stops, as "I'm up" would.
        if (WakeUpActions.missionOver(alarm, now)) {
            WakeUpActions.dismiss(this, alarm.id)
            if (ringing == null) silence()
            return START_NOT_STICKY
        }
        ringing?.takeIf { it != alarm.id }?.let { WakeUpAlarms.remove(this, it) }
        instance = this
        ringing = alarm.id
        WakeUpAlarms.put(this, alarm.copy(state = WakeUpAlarm.RINGING))
        WakeUpAlarms.record(this, alarm.id, "rang")
        notes().cancel(WakeUpActions.SNOOZED_NOTE)
        sound.start(alarm.sound, alarm.rampSec)
        handler.removeCallbacks(cap)
        // A mission morning's re-ring stops at the mission's own cap.
        val left = if (alarm.missionSinceMs > 0) alarm.missionSinceMs + WakeUpActions.MISSION_CAP_MS - now else CAP_MS
        handler.postDelayed(cap, minOf(CAP_MS, left))
        return START_NOT_STICKY
    }

    /** Stops the sound and the service; the alarm's state is the caller's. */
    fun silence() {
        handler.removeCallbacksAndMessages(null)
        sound.stop()
        ringing = null
        instance = null
        WakeUpAlarmActivity.close()
        stopForeground(STOP_FOREGROUND_REMOVE)
        stopSelf()
    }

    override fun onDestroy() {
        if (instance === this) silence()
        super.onDestroy()
    }

    private fun startForeground(alarm: WakeUpAlarm?) {
        ensureChannel(this)
        val note = if (alarm == null) bare() else ringNote(alarm)
        startRinging(this, RING_NOTE, note)
    }

    private fun bare(): Notification = NotificationCompat.Builder(this, CHANNEL)
        .setSmallIcon(R.drawable.ic_stat_dottoday)
        .setSilent(true)
        .build()

    private fun ringNote(alarm: WakeUpAlarm): Notification {
        val screen = PendingIntent.getActivity(
            this, alarm.id.hashCode(),
            Intent(this, WakeUpAlarmActivity::class.java)
                .putExtra(EXTRA_ID, alarm.id)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_NO_USER_ACTION),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        val builder = NotificationCompat.Builder(this, CHANNEL)
            .setSmallIcon(R.drawable.ic_stat_dottoday)
            .setContentTitle(alarm.title)
            .setContentText(alarm.body)
            .setCategory(NotificationCompat.CATEGORY_ALARM)
            .setPriority(NotificationCompat.PRIORITY_MAX)
            .setOngoing(true)
            // Not setSilent: Android doesn't open the full-screen intent of a
            // silent notification, so the ringing screen never showed over
            // a sleeping phone (found on the emulator, M20.8 part 4). The
            // channel is already soundless; the service plays the alarm.
            .setOnlyAlertOnce(true)
            .setContentIntent(screen)
            .setFullScreenIntent(screen, true)
        if (alarm.canSnooze) {
            builder.addAction(0, alarm.snooze, WakeUpActions.pending(this, WakeUpActions.SNOOZE, alarm.id))
        }
        return builder.addAction(0, alarm.stop, WakeUpActions.upIntent(this, alarm)).build()
    }

    private fun notes() = getSystemService(NotificationManager::class.java)

    companion object {
        const val CHANNEL = "wake_up"
        const val EXTRA_ID = "id"
        private const val RING_NOTE = 0x57414b45 // "WAKE"

        /** The ringing cap (15 §4): it stops itself after 10 minutes. */
        private const val CAP_MS = 10 * 60 * 1000L

        /** The one ringing service, if any (same process as its callers). */
        @Volatile
        var instance: WakeUpRingService? = null
            private set

        fun ring(context: Context, id: String) {
            context.startForegroundService(
                Intent(context, WakeUpRingService::class.java).putExtra(EXTRA_ID, id),
            )
        }

        fun stop(context: Context) {
            instance?.silence()
            context.getSystemService(NotificationManager::class.java).cancel(RING_NOTE)
        }

        /** High importance, silent (the service plays the sound itself). */
        fun ensureChannel(context: Context) {
            val channel = NotificationChannel(
                CHANNEL,
                context.getString(R.string.wake_up_channel),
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
