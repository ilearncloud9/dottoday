package app.dottoday.planner.alarms

import android.app.Notification
import android.app.Service
import android.content.Context
import android.content.pm.ServiceInfo
import android.media.AudioAttributes
import android.media.AudioManager
import android.media.MediaPlayer
import android.os.Build
import android.os.Handler
import android.os.VibrationEffect
import android.os.VibratorManager

/**
 * An alarm's sound and vibration, shared by Wake Up's and the task alarms'
 * ringing services: the cue on the alarm stream (it ignores media volume
 * and rings through Do Not Disturb while "Alarms" is allowed), looping,
 * from 40 % up to the stream's volume over the ramp, with vibration.
 */
class AlarmSound(private val context: Context, private val handler: Handler) {
    private var player: MediaPlayer? = null

    /** Plays [sound] (a `res/raw` name; unknown falls back to the chime). */
    fun start(sound: String, rampSec: Int) {
        player?.release()
        // keep.xml keeps every sound prefix: they are only named at run time.
        @Suppress("DiscouragedApi")
        val res = context.resources.getIdentifier(sound, "raw", context.packageName)
            .takeIf { it != 0 }
            ?: context.resources.getIdentifier("dot_alarm", "raw", context.packageName)
        val attributes = AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_ALARM)
            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
            .build()
        val audio = context.getSystemService(AudioManager::class.java)
        val p = MediaPlayer.create(context, res, attributes, audio.generateAudioSessionId())
        if (p != null) {
            p.isLooping = true
            player = p
            ramp(p, rampSec)
            p.start()
        }
        vibrator().vibrate(VibrationEffect.createWaveform(longArrayOf(0, 600, 400, 600, 1400), 0))
    }

    /** Stops the sound and the vibration. */
    fun stop() {
        player?.run { runCatching { stop() }; release() }
        player = null
        vibrator().cancel()
    }

    /** 40 % to the stream's own volume over [seconds] (15 §4, 0 = at once). */
    private fun ramp(p: MediaPlayer, seconds: Int) {
        if (seconds <= 0) return p.setVolume(1f, 1f)
        val steps = seconds * 2
        for (i in 0..steps) {
            handler.postDelayed({
                val v = START_VOLUME + (1f - START_VOLUME) * i / steps
                runCatching { p.setVolume(v, v) }
            }, i * 500L)
        }
    }

    private fun vibrator() =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            context.getSystemService(VibratorManager::class.java).defaultVibrator
        } else {
            @Suppress("DEPRECATION")
            context.getSystemService(Context.VIBRATOR_SERVICE) as android.os.Vibrator
        }

    private companion object {
        const val START_VOLUME = 0.4f
    }
}

/**
 * Puts a ringing service in the foreground. Android 14+ gets the alarm-app
 * type (systemExempted, allowed by USE_EXACT_ALARM): Android 15 refuses a
 * mediaPlayback service started while the phone finishes restarting, so an
 * alarm due right after a reboot would crash instead of ringing (M21.4
 * part 4). Android 10–13 keep mediaPlayback, which they allow then.
 */
fun startRinging(service: Service, id: Int, note: Notification) {
    when {
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE ->
            service.startForeground(id, note, ServiceInfo.FOREGROUND_SERVICE_TYPE_SYSTEM_EXEMPTED)
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q ->
            service.startForeground(id, note, ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK)
        else -> service.startForeground(id, note)
    }
}
