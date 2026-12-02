package app.dottoday.planner.alarms

import android.app.PendingIntent
import android.content.Context
import android.content.Intent

/**
 * A ringing task alarm's three choices (ED-526 step 3, Android), from its
 * screen or its notification. Start now and Not today end the alarm and
 * note the choice for the app, which carries it out when it next runs
 * (Focus; the Inbox with Undo); Snooze rings again `snoozeMin` later with
 * the app closed. The test alarm's choices only end it.
 */
object TaskAlarmActions {
    const val RING = "app.dottoday.planner.TASK_ALARM_RING"
    const val SNOOZE = "app.dottoday.planner.TASK_ALARM_SNOOZE"
    const val NOT_TODAY = "app.dottoday.planner.TASK_ALARM_NOT_TODAY"

    /** Notes for the app (lib/features/timeline/alarm/task_alarm_card.dart). */
    const val START_EVENT = "start"
    const val NOT_TODAY_EVENT = "notToday"

    fun start(context: Context, id: String) = end(context, id, START_EVENT)

    fun notToday(context: Context, id: String) = end(context, id, NOT_TODAY_EVENT)

    fun snooze(context: Context, id: String) {
        val alarm = TaskAlarms.find(context, id) ?: return TaskRingService.stop(context)
        val next = alarm.copy(
            state = TaskAlarm.SNOOZED,
            fireAtMs = System.currentTimeMillis() + alarm.snoozeMin * 60_000L,
        )
        TaskAlarms.put(context, next)
        TaskAlarms.schedule(context, next)
        TaskRingService.stop(context)
    }

    /** Ten minutes unanswered: it stops and the task stays as it is. */
    fun timeOut(context: Context, id: String) {
        TaskAlarms.disarm(context, id)
        TaskRingService.stop(context)
    }

    private fun end(context: Context, id: String, event: String) {
        val alarm = TaskAlarms.find(context, id)
        if (alarm != null && !alarm.isTest) TaskAlarms.record(context, alarm.occurrenceId, event)
        TaskAlarms.disarm(context, id)
        TaskRingService.stop(context)
    }

    /** A notification button's broadcast, handled by [WakeUpAlarmReceiver]. */
    fun pending(context: Context, action: String, id: String): PendingIntent = PendingIntent.getBroadcast(
        context, (action + id).hashCode(),
        Intent(context, WakeUpAlarmReceiver::class.java)
            .setAction(action)
            .putExtra(WakeUpAlarmReceiver.EXTRA_ID, id),
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
    )

    /**
     * The ringing screen, or with [startNow] its Start now: Android 12+
     * won't let a broadcast open the app, so the notification's Start now
     * goes through the screen, which then opens Dottoday.
     */
    fun screen(context: Context, alarm: TaskAlarm, startNow: Boolean = false): PendingIntent =
        PendingIntent.getActivity(
            context, (alarm.id + startNow).hashCode(),
            Intent(context, TaskAlarmActivity::class.java)
                .putExtra(WakeUpAlarmReceiver.EXTRA_ID, alarm.id)
                .putExtra(TaskAlarmActivity.EXTRA_START, startNow)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_NO_USER_ACTION),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
}
