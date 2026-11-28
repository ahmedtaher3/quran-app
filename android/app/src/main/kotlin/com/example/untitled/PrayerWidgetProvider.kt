package com.tarik.al.quran

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.graphics.Color
import android.os.SystemClock
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider
import java.text.DateFormat
import java.util.Date
import java.util.Locale

/**
 * Five prayers in one row; the next one is highlighted with a live countdown.
 * Data comes from Dart (PrayerWidget.push): epoch seconds, 5 per day.
 * Dart also schedules an update at every prayer time to move the highlight.
 */
class PrayerWidgetProvider : HomeWidgetProvider() {
    private val cells = intArrayOf(R.id.cell0, R.id.cell1, R.id.cell2, R.id.cell3, R.id.cell4)
    private val nameIds = intArrayOf(R.id.name0, R.id.name1, R.id.name2, R.id.name3, R.id.name4)
    private val timeIds = intArrayOf(R.id.time0, R.id.time1, R.id.time2, R.id.time3, R.id.time4)
    private val countIds = intArrayOf(R.id.count0, R.id.count1, R.id.count2, R.id.count3, R.id.count4)

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        val times = widgetData.getString("prayer_times", null)
            ?.split(',')?.mapNotNull { it.toLongOrNull()?.times(1000) } ?: emptyList()
        val now = System.currentTimeMillis()
        val i = times.indexOfFirst { it > now }
        // labels in the app's language, saved by Dart; Arabic until then
        val lang = widgetData.getString("widget_lang", null) ?: "ar"
        val names = (widgetData.getString("widget_names", null)
            ?: "الفجر,الظهر,العصر,المغرب,العشاء").split(',')
        val fmt = DateFormat.getTimeInstance(DateFormat.SHORT, Locale(lang))

        // Same intent as the launcher icon, so an open app is brought to front
        // instead of stacking a second MainActivity on top of it.
        val launch = context.packageManager.getLaunchIntentForPackage(context.packageName)!!
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED)
        val open = PendingIntent.getActivity(context, 0, launch,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)

        for (id in appWidgetIds) {
            val v = RemoteViews(context.packageName, R.layout.prayer_widget)
            v.setOnClickPendingIntent(R.id.root, open)

            if (i < 0) {
                // no location yet, or the 30-day window ran out
                v.setViewVisibility(R.id.empty, View.VISIBLE)
                for (c in cells) v.setViewVisibility(c, View.GONE)
            } else {
                val next = i % 5
                val day = i - next
                for (p in 0 until 5) {
                    val on = p == next
                    v.setTextViewText(nameIds[p], names[p])
                    v.setTextViewText(timeIds[p], fmt.format(Date(times[day + p])))
                    v.setInt(cells[p], "setBackgroundResource", if (on) R.drawable.prayer_widget_pill else 0)
                    v.setTextColor(nameIds[p], Color.parseColor(if (on) "#E6FFFFFF" else "#99FFFFFF"))
                    // the next prayer keeps its time and adds a countdown under it
                    v.setViewVisibility(countIds[p], if (on) View.VISIBLE else View.GONE)
                }
                v.setChronometer(countIds[next], SystemClock.elapsedRealtime() + (times[i] - now), null, true)
                v.setChronometerCountDown(countIds[next], true)
            }
            appWidgetManager.updateAppWidget(id, v)
        }
    }
}
