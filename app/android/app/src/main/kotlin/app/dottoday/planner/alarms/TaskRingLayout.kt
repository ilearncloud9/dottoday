package app.dottoday.planner.alarms

import android.app.Activity
import android.content.Context
import android.content.res.ColorStateList
import android.content.res.Configuration
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Typeface
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.RippleDrawable
import android.os.Build
import android.util.TypedValue
import android.view.Gravity
import android.view.View
import android.view.ViewGroup.LayoutParams.MATCH_PARENT
import android.view.ViewGroup.LayoutParams.WRAP_CONTENT
import android.widget.Button
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextClock
import android.widget.TextView
import app.dottoday.planner.R

/**
 * A task alarm's ringing screen (ED-526 step 3; the Android phone and
 * tablet frames, ED-530 for Minimal): the time, the Dottoday mark, the
 * task and "until 10:30 AM · 1 h 30", then Start now, Snooze and Not today
 * in the thumb zone. Portrait stacks as the phone frame; landscape puts the
 * mark beside the rest, as Wake Up's tablet frame (ED-459); an upright
 * tablet centres one group (ED-461). Minimal mode keeps the time, the mark
 * and one big Start now, with Snooze and Not today as text links.
 *
 * Text is in sp, so it follows the font size up to 200 %, except the time,
 * a display size as in Android's Clock (ED-459 option A).
 */
class TaskRingLayout(
    private val activity: Activity,
    private val alarm: TaskAlarm,
    private val onStart: () -> Unit,
    private val onSnooze: () -> Unit,
    private val onNotToday: () -> Unit,
) {
    private val res = activity.resources
    private val tablet = res.configuration.smallestScreenWidthDp >= TABLET_DP
    private val landscape = res.configuration.orientation == Configuration.ORIENTATION_LANDSCAPE
    private val teal = activity.getColor(R.color.task_alarm_teal)

    fun build(): View = FrameLayout(activity).apply {
        background = ColorDrawable(activity.getColor(R.color.task_alarm_ground))
        addView(if (landscape) row() else column(), FrameLayout.LayoutParams(MATCH_PARENT, MATCH_PARENT))
    }

    /** Portrait: the time, mark and words above, the buttons at the foot. */
    private fun column(): View = ScrollView(activity).apply {
        isFillViewport = true
        addView(LinearLayout(activity).apply {
            orientation = LinearLayout.VERTICAL
            insets(this, side = dp(if (tablet) 0 else SIDE))
            addView(LinearLayout(activity).apply {
                orientation = LinearLayout.VERTICAL
                gravity = Gravity.CENTER_HORIZONTAL
                addView(time(TIME_SP), wrap(top = dp(TIME_TOP)))
                addView(Mark(activity, teal), LinearLayout.LayoutParams(dp(MARK), dp(MARK)).apply { topMargin = dp(MARK_TOP) })
                addView(words(Gravity.CENTER), margins(top = dp(WORDS_TOP)))
            }, LinearLayout.LayoutParams(MATCH_PARENT, 0, 1f))
            val width = if (tablet) dp(COLUMN) else MATCH_PARENT
            addView(buttons(), LinearLayout.LayoutParams(width, WRAP_CONTENT).apply {
                gravity = Gravity.CENTER_HORIZONTAL
                topMargin = dp(WORDS_TO_BUTTONS)
                bottomMargin = dp(FOOT)
            })
        }, FrameLayout.LayoutParams(MATCH_PARENT, MATCH_PARENT))
    }

    /** Landscape: the mark on the left; the time, task and choices on the right. */
    private fun row(): View = ScrollView(activity).apply {
        isFillViewport = true
        addView(LinearLayout(activity).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            insets(this, side = 0)
            val mark = if (tablet) TABLET_MARK else MARK
            addView(Mark(activity, teal), LinearLayout.LayoutParams(dp(mark), dp(mark)))
            addView(LinearLayout(activity).apply {
                orientation = LinearLayout.VERTICAL
                addView(time(if (tablet) TABLET_TIME_SP else ROW_TIME_SP), wrap())
                addView(words(Gravity.START), margins(top = dp(ROW_GAP)))
                addView(buttons(), margins(top = dp(WORDS_TO_BUTTONS / 2)))
            }, LinearLayout.LayoutParams(dp(COLUMN), WRAP_CONTENT).apply { marginStart = dp(ROW_SPACE) })
        }, FrameLayout.LayoutParams(MATCH_PARENT, MATCH_PARENT))
    }

    private fun time(size: Float) = TextClock(activity).apply {
        format12Hour = "h:mm"
        format24Hour = "H:mm"
        setTextSize(TypedValue.COMPLEX_UNIT_DIP, size)
        typeface = Typeface.create("sans-serif-light", Typeface.NORMAL)
        setTextColor(Color.WHITE)
        includeFontPadding = false
    }

    /** The task and its line; Minimal keeps their room, unseen, so nothing moves. */
    private fun words(align: Int): View = LinearLayout(activity).apply {
        orientation = LinearLayout.VERTICAL
        addView(text(alarm.title, TITLE_SP, Manrope.EXTRA_BOLD, align).apply {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) isAccessibilityHeading = true
        })
        if (alarm.line.isNotEmpty()) {
            addView(text(alarm.line, LINE_SP, Manrope.SEMI_BOLD, align).apply { alpha = LINE_ALPHA }, margins(top = dp(2)))
        }
        if (alarm.minimal) visibility = View.INVISIBLE
    }

    private fun buttons(): View = LinearLayout(activity).apply {
        orientation = LinearLayout.VERTICAL
        addView(pill(alarm.start, filled = true).apply { setOnClickListener { onStart() } }, margins())
        if (alarm.minimal) {
            addView(link(alarm.snooze).apply { setOnClickListener { onSnooze() } }, margins(top = dp(GAP)))
            addView(link(alarm.notToday).apply { setOnClickListener { onNotToday() } }, margins())
            return@apply
        }
        addView(pill(alarm.snooze, filled = false).apply { setOnClickListener { onSnooze() } }, margins(top = dp(GAP)))
        addView(link(alarm.notToday).apply { setOnClickListener { onNotToday() } }, margins(top = dp(GAP / 2)))
    }

    /** Start now (filled in the dark teal) or Snooze (outlined). */
    private fun pill(label: String, filled: Boolean) = button(label, BUTTON_HEIGHT).apply {
        val shape = GradientDrawable().apply {
            cornerRadius = PILL
            if (filled) setColor(teal) else setStroke(dp(1.5f), activity.getColor(R.color.task_alarm_outline))
        }
        setTextColor(if (filled) activity.getColor(R.color.task_alarm_on_teal) else Color.WHITE)
        background = ripple(shape)
    }

    /** Not today, and Minimal's Snooze: text in the teal. */
    private fun link(label: String) = button(label, LINK_HEIGHT).apply {
        setTextColor(teal)
        background = ripple(null)
    }

    private fun button(label: String, height: Int) = Button(activity).apply {
        text = label
        isAllCaps = false
        stateListAnimator = null
        setTextSize(TypedValue.COMPLEX_UNIT_SP, BUTTON_SP)
        typeface = Manrope.of(activity, Manrope.BOLD)
        minHeight = dp(height)
        minimumHeight = dp(height)
        val v = dp(PAD)
        setPadding(v, v, v, v)
    }

    private fun text(value: String, sp: Float, weight: Int, align: Int) = TextView(activity).apply {
        text = value
        setTextSize(TypedValue.COMPLEX_UNIT_SP, sp)
        typeface = Manrope.of(activity, weight)
        setTextColor(Color.WHITE)
        gravity = align
    }

    private fun ripple(shape: GradientDrawable?): RippleDrawable {
        val mask = GradientDrawable().apply { cornerRadius = PILL; setColor(Color.WHITE) }
        return RippleDrawable(ColorStateList.valueOf(Color.argb(RIPPLE_ALPHA, 255, 255, 255)), shape, mask)
    }

    private fun insets(view: View, side: Int) {
        view.setOnApplyWindowInsetsListener { v, insets ->
            val bars = SystemInsets.of(insets)
            val sides = maxOf(bars.left, bars.right) + side
            v.setPadding(sides, bars.top, sides, bars.bottom)
            insets
        }
    }

    private fun wrap(top: Int = 0) = LinearLayout.LayoutParams(WRAP_CONTENT, WRAP_CONTENT).apply { topMargin = top }

    private fun margins(top: Int = 0) =
        LinearLayout.LayoutParams(MATCH_PARENT, WRAP_CONTENT).apply { topMargin = top }

    private fun dp(value: Int) = dp(value.toFloat())

    private fun dp(value: Float) = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, value, res.displayMetrics).toInt()

    /** The Dottoday mark (ED-011): the Today ring, 9/96 thick, with its 34/96 centre. */
    private class Mark(context: Context, private val colour: Int) : View(context) {
        private val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = colour }

        init {
            importantForAccessibility = IMPORTANT_FOR_ACCESSIBILITY_NO
        }

        override fun onDraw(canvas: Canvas) {
            val side = minOf(width, height).toFloat()
            val stroke = side * 9f / 96f
            val cx = width / 2f
            val cy = height / 2f
            paint.style = Paint.Style.STROKE
            paint.strokeWidth = stroke
            canvas.drawCircle(cx, cy, (side - stroke) / 2f, paint)
            paint.style = Paint.Style.FILL
            canvas.drawCircle(cx, cy, side * 17f / 96f, paint)
        }
    }

    private companion object {
        const val TABLET_DP = 600
        const val SIDE = 18
        const val TIME_TOP = 54
        const val TIME_SP = 58f
        const val ROW_TIME_SP = 46f
        const val TABLET_TIME_SP = 58f
        const val MARK = 92
        const val TABLET_MARK = 150
        const val MARK_TOP = 30
        const val WORDS_TOP = 14
        const val TITLE_SP = 24f
        const val LINE_SP = 14f
        const val WORDS_TO_BUTTONS = 28
        const val COLUMN = 356
        const val ROW_GAP = 6
        const val ROW_SPACE = 40
        const val FOOT = 30
        const val GAP = 8
        const val BUTTON_HEIGHT = 48
        const val LINK_HEIGHT = 44
        const val BUTTON_SP = 15f
        const val PAD = 12
        const val PILL = 999f
        const val LINE_ALPHA = 0.72f
        const val RIPPLE_ALPHA = 40
    }
}
