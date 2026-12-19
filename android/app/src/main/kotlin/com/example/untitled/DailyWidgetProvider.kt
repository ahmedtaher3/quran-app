package com.tarik.al.quran

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider
import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Locale

/**
 * "Ayah of the day" home-screen widget, with today's khatma portion when one
 * is running. Data: a week of ayahs keyed by date, written by DailyWidget
 * (lib/features/daily/daily_widget.dart); one non-waking alarm turns the
 * page at midnight.
 */
class DailyWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        val data = try {
            JSONObject(widgetData.getString(KEY, null) ?: "")
        } catch (_: Exception) {
            null
        }
        val today = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(Calendar.getInstance().time)
        val days = data?.optJSONArray("days")
        val day = (0 until (days?.length() ?: 0)).map { days!!.getJSONObject(it) }
            .firstOrNull { it.optString("d") == today }
        for (id in appWidgetIds) {
            val v = RemoteViews(context.packageName, R.layout.daily_widget)
            v.setOnClickPendingIntent(
                R.id.dw_root,
                HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java),
            )
            v.setTextViewText(R.id.dw_title, data?.optString("title") ?: "")
            if (day == null) {
                // never opened, or a week went by without the app
                v.setTextViewText(R.id.dw_text, data?.optString("open") ?: context.getString(R.string.prayer_widget_stale))
                v.setViewVisibility(R.id.dw_ref, View.GONE)
            } else {
                v.setTextViewText(R.id.dw_text, day.optString("text"))
                v.setTextViewText(R.id.dw_ref, day.optString("ref"))
                v.setViewVisibility(R.id.dw_ref, View.VISIBLE)
            }
            val wird = data?.optString("wird")?.takeIf { it.isNotEmpty() && it != "null" }
            v.setTextViewText(R.id.dw_wird, wird ?: "")
            v.setViewVisibility(R.id.dw_wird, if (wird == null) View.GONE else View.VISIBLE)
            appWidgetManager.updateAppWidget(id, v)
        }
        scheduleMidnight(context)
    }

    override fun onReceive(context: Context, intent: Intent) {
        when (intent.action) {
            ACTION_REFRESH, Intent.ACTION_DATE_CHANGED, Intent.ACTION_TIME_CHANGED,
            Intent.ACTION_TIMEZONE_CHANGED -> {
                val m = AppWidgetManager.getInstance(context)
                val ids = m.getAppWidgetIds(android.content.ComponentName(context, DailyWidgetProvider::class.java))
                if (ids.isNotEmpty()) onUpdate(context, m, ids)
            }
            else -> super.onReceive(context, intent)
        }
    }

    private fun scheduleMidnight(context: Context) {
        val at = Calendar.getInstance().apply {
            add(Calendar.DAY_OF_YEAR, 1)
            set(Calendar.HOUR_OF_DAY, 0); set(Calendar.MINUTE, 0)
            set(Calendar.SECOND, 5); set(Calendar.MILLISECOND, 0)
        }.timeInMillis
        val pi = PendingIntent.getBroadcast(
            context, 1,
            Intent(context, DailyWidgetProvider::class.java).setAction(ACTION_REFRESH),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        // RTC: never wakes the device; a late page turn is harmless
        (context.getSystemService(Context.ALARM_SERVICE) as AlarmManager).set(AlarmManager.RTC, at, pi)
    }

    companion object {
        const val KEY = "daily_widget"
        const val ACTION_REFRESH = "com.tarik.al.quran.DAILY_WIDGET_REFRESH"
    }
}
