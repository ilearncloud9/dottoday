package app.dottoday.planner.system

import android.content.Context
import android.database.ContentObserver
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

/**
 * Android's high-contrast text, on `dottoday/reduce_transparency` (the
 * channel iOS and macOS answer with Reduce Transparency), so the frosted
 * bar and + go solid with their outline (handoff box 172, ED-248 C).
 * Flutter reports high contrast only on iOS; Android keeps it in a secure
 * setting the app may read but not change.
 */
object HighContrastBridge {
    private const val KEY = "high_text_contrast_enabled"
    private var observer: ContentObserver? = null
    private var context: Context? = null

    fun attach(context: Context, messenger: BinaryMessenger) {
        detach()
        val app = context.applicationContext
        this.context = app
        val channel = MethodChannel(messenger, "dottoday/reduce_transparency")
        channel.setMethodCallHandler { call, result ->
            if (call.method == "get") result.success(isOn(app)) else result.notImplemented()
        }
        val watch = object : ContentObserver(Handler(Looper.getMainLooper())) {
            override fun onChange(selfChange: Boolean) {
                channel.invokeMethod("changed", isOn(app))
            }
        }
        val uri: Uri = Settings.Secure.getUriFor(KEY)
        app.contentResolver.registerContentObserver(uri, false, watch)
        observer = watch
    }

    fun detach() {
        val watch = observer ?: return
        context?.contentResolver?.unregisterContentObserver(watch)
        observer = null
    }

    private fun isOn(context: Context): Boolean =
        Settings.Secure.getInt(context.contentResolver, KEY, 0) == 1
}
