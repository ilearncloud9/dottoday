package app.dottoday.planner.alarms

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import app.dottoday.planner.MainActivity
import org.json.JSONArray
import org.json.JSONObject

/**
 * One task alert set to Alarm as the app hands it over (ED-526, M21.4 part
 * 4; lib/data/notifications/os_alarm_gateway.dart `_taskToChannel`): the
 * task's words for the ringing screen, its sound and snooze length, and
 * what happened to it here ([state]). [fireAtMs] moves on with a snooze.
 */
data class TaskAlarm(
    val id: String,
    val notificationId: Int,
    val occurrenceId: String,
    val fireAtMs: Long,
    val sound: String,
    val title: String,
    /** "until 10:30 AM · 1 h 30". */
    val line: String,
    val start: String,
    /** "Snooze 5 min". */
    val snooze: String,
    val notToday: String,
    val snoozeMin: Int,
    val minimal: Boolean,
    val state: String = ARMED,
) {
    /** The Task alarms page's test: its buttons only close it. */
    val isTest: Boolean get() = id == TEST_ID

    fun toJson(): JSONObject = JSONObject()
        .put("id", id).put("notificationId", notificationId).put("occurrenceId", occurrenceId)
        .put("fireAtMs", fireAtMs).put("sound", sound).put("title", title).put("line", line)
        .put("start", start).put("snoozeFor", snooze).put("notToday", notToday)
        .put("snoozeMin", snoozeMin).put("minimal", minimal).put("state", state)

    companion object {
        const val ARMED = "armed"
        const val RINGING = "ringing"
        const val SNOOZED = "snoozed"
        const val TEST_ID = "task:test"

        fun fromMap(m: Map<*, *>): TaskAlarm = TaskAlarm(
            id = m["id"] as String,
            notificationId = (m["notificationId"] as Number).toInt(),
            occurrenceId = m["occurrenceId"] as String,
            fireAtMs = (m["fireAtMs"] as Number).toLong(),
            sound = m["sound"] as String,
            title = m["title"] as String,
            line = m["line"] as? String ?: "",
            start = m["start"] as String,
            snooze = m["snoozeFor"] as String,
            notToday = m["notToday"] as String,
            snoozeMin = (m["snoozeMin"] as Number).toInt(),
            minimal = m["minimal"] == true,
        )

        fun fromJson(o: JSONObject): TaskAlarm = TaskAlarm(
            id = o.getString("id"),
            notificationId = o.getInt("notificationId"),
            occurrenceId = o.getString("occurrenceId"),
            fireAtMs = o.getLong("fireAtMs"),
            sound = o.getString("sound"),
            title = o.getString("title"),
            line = o.optString("line"),
            start = o.getString("start"),
            snooze = o.getString("snoozeFor"),
            notToday = o.getString("notToday"),
            snoozeMin = o.getInt("snoozeMin"),
            minimal = o.optBoolean("minimal"),
            state = o.getString("state"),
        )
    }
}

/**
 * The armed task alarms (ED-526): their own preferences and ids
 * (`task:<notification id>`), so a Wake Up sync never touches them and
 * theirs never touches a Wake Up. Scheduled with `setAlarmClock`, as Wake
 * Up's (exact, runs in Doze); without exact alarms nothing is armed and the
 * app rings the alert as a loud notification instead.
 */
object TaskAlarms {
    private const val PREFS = "dottoday_task_alarms"
    private const val KEY = "alarms"
    private const val EVENTS = "events"

    /** How late an alarm may still ring after a restart: the ring's own cap. */
    private const val LATE_MS = 10 * 60 * 1000L
    private const val SOON_MS = 2000L

    /**
     * Makes [incoming] the armed set; returns the notification ids armed,
     * which the app then leaves off the notification path (R-10). One
     * ringing or snoozed, and the test, stay until they end.
     */
    fun sync(context: Context, incoming: List<TaskAlarm>): List<Int> {
        val (keep, armed) = load(context).partition { it.state != TaskAlarm.ARMED || it.isTest }
        val exact = exactAllowed(context)
        val unchanged = if (exact) armed.filter { it in incoming } else emptyList()
        (armed - unchanged.toSet()).forEach { alarms(context).cancel(ring(context, it.id)) }
        if (!exact) {
            save(context, keep)
            return emptyList()
        }
        val fresh = incoming.filter { a -> keep.none { it.id == a.id } && a !in unchanged }
        fresh.forEach { schedule(context, it) }
        save(context, keep + unchanged + fresh)
        return (unchanged + fresh).map { it.notificationId }
    }

    /** Arms the page's test alarm; false when exact alarms are off. */
    fun test(context: Context, alarm: TaskAlarm): Boolean {
        if (!exactAllowed(context)) return false
        val test = alarm.copy(id = TaskAlarm.TEST_ID)
        schedule(context, test)
        put(context, test)
        return true
    }

    /** Stops and forgets every task alarm (a change of owner). */
    fun disarmAll(context: Context) {
        load(context).forEach { alarms(context).cancel(ring(context, it.id)) }
        save(context, emptyList())
        TaskRingService.stop(context)
    }

    /**
     * After a reboot or an update: arms again what is still ahead. One that
     * fell due while the phone was off or starting up (Android can take a
     * minute after boot to say so; found on the emulator) rings now if it
     * is under [LATE_MS] late, rather than being lost.
     */
    fun rearm(context: Context) {
        val now = System.currentTimeMillis()
        val kept = load(context).mapNotNull {
            when {
                it.state == TaskAlarm.RINGING -> null
                it.fireAtMs > now -> it
                now - it.fireAtMs < LATE_MS -> it.copy(fireAtMs = now + SOON_MS, state = TaskAlarm.ARMED)
                else -> null
            }
        }
        if (exactAllowed(context)) kept.forEach { schedule(context, it) }
        save(context, kept)
    }

    /**
     * Notes a choice the app has to carry out (`start`: open the task in
     * Focus; `notToday`: move it to the Inbox, with Undo). The app may be
     * closed: it drains them on launch and resume.
     */
    fun record(context: Context, occurrenceId: String, kind: String) {
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val events = runCatching { JSONArray(prefs.getString(EVENTS, "[]")) }.getOrDefault(JSONArray())
        events.put(JSONObject().put("occurrenceId", occurrenceId).put("kind", kind))
        prefs.edit().putString(EVENTS, events.toString()).apply()
    }

    /** The choices noted since the last drain, oldest first; clears them. */
    fun drainEvents(context: Context): List<Map<String, String>> {
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val events = runCatching { JSONArray(prefs.getString(EVENTS, "[]")) }.getOrDefault(JSONArray())
        prefs.edit().remove(EVENTS).apply()
        return (0 until events.length()).mapNotNull { i ->
            runCatching {
                val o = events.getJSONObject(i)
                mapOf("occurrenceId" to o.getString("occurrenceId"), "kind" to o.getString("kind"))
            }.getOrNull()
        }
    }

    fun find(context: Context, id: String): TaskAlarm? = load(context).firstOrNull { it.id == id }

    fun all(context: Context): List<TaskAlarm> = load(context)

    fun put(context: Context, alarm: TaskAlarm) {
        save(context, load(context).filter { it.id != alarm.id } + alarm)
    }

    /** Forgets [id] and calls off its pending ring. */
    fun disarm(context: Context, id: String) {
        alarms(context).cancel(ring(context, id))
        save(context, load(context).filter { it.id != id })
    }

    /** Arms [alarm] at its [TaskAlarm.fireAtMs] (a snooze re-arms through here). */
    fun schedule(context: Context, alarm: TaskAlarm) {
        val show = PendingIntent.getActivity(
            context, alarm.id.hashCode(),
            Intent(context, MainActivity::class.java),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        alarms(context).setAlarmClock(AlarmManager.AlarmClockInfo(alarm.fireAtMs, show), ring(context, alarm.id))
    }

    private fun ring(context: Context, id: String): PendingIntent = PendingIntent.getBroadcast(
        context, id.hashCode(),
        Intent(context, WakeUpAlarmReceiver::class.java)
            .setAction(TaskAlarmActions.RING)
            .putExtra(WakeUpAlarmReceiver.EXTRA_ID, id),
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
    )

    private fun exactAllowed(context: Context): Boolean =
        android.os.Build.VERSION.SDK_INT < android.os.Build.VERSION_CODES.S ||
            alarms(context).canScheduleExactAlarms()

    private fun alarms(context: Context) = context.getSystemService(AlarmManager::class.java)

    private fun load(context: Context): List<TaskAlarm> {
        val raw = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getString(KEY, null)
            ?: return emptyList()
        val array = runCatching { JSONArray(raw) }.getOrNull() ?: return emptyList()
        return (0 until array.length()).mapNotNull {
            runCatching { TaskAlarm.fromJson(array.getJSONObject(it)) }.getOrNull()
        }
    }

    private fun save(context: Context, alarms: List<TaskAlarm>) {
        val array = JSONArray().apply { alarms.forEach { put(it.toJson()) } }
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
            .putString(KEY, array.toString()).apply()
    }
}
