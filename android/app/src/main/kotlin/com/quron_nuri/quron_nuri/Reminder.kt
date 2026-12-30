package com.quron_nuri.quron_nuri

import android.app.AlarmManager
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import java.util.Calendar

/** Kunlik eslatma. Aniq soniya shart emas, shuning uchun noaniq (inexact) signal. */
object Reminder {
    private fun prefs(context: Context) =
        context.getSharedPreferences("reminder", Context.MODE_PRIVATE)

    private fun alarm(context: Context) = PendingIntent.getBroadcast(
        context, 0, Intent(context, ReminderReceiver::class.java),
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
    )

    fun save(context: Context, hour: Int, minute: Int) {
        prefs(context).edit().putInt("hour", hour).putInt("minute", minute).apply()
        schedule(context)
    }

    fun schedule(context: Context) {
        val saved = prefs(context)
        if (!saved.contains("hour")) return
        val next = Calendar.getInstance().apply {
            set(Calendar.HOUR_OF_DAY, saved.getInt("hour", 0))
            set(Calendar.MINUTE, saved.getInt("minute", 0))
            set(Calendar.SECOND, 0)
            if (timeInMillis <= System.currentTimeMillis()) add(Calendar.DATE, 1)
        }
        context.getSystemService(AlarmManager::class.java).setInexactRepeating(
            AlarmManager.RTC_WAKEUP, next.timeInMillis,
            AlarmManager.INTERVAL_DAY, alarm(context),
        )
    }

    fun cancel(context: Context) {
        prefs(context).edit().clear().apply()
        context.getSystemService(AlarmManager::class.java).cancel(alarm(context))
    }
}

class ReminderReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        // Telefon qayta yoqilganda signal o'chib ketadi.
        if (intent.action == Intent.ACTION_BOOT_COMPLETED) {
            Reminder.schedule(context)
            return
        }
        val manager = context.getSystemService(NotificationManager::class.java)
        val builder = if (Build.VERSION.SDK_INT >= 26) {
            manager.createNotificationChannel(
                NotificationChannel("daily", "Kunlik eslatma", NotificationManager.IMPORTANCE_DEFAULT),
            )
            Notification.Builder(context, "daily")
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(context)
        }
        val open = PendingIntent.getActivity(
            context, 0, Intent(context, MainActivity::class.java),
            PendingIntent.FLAG_IMMUTABLE,
        )
        manager.notify(
            1,
            builder.setSmallIcon(R.drawable.ic_notification)
                .setContentTitle("Qur'on Nuri")
                .setContentText("Bugungi yodlash vaqti keldi")
                .setContentIntent(open)
                .setAutoCancel(true)
                .build(),
        )
    }
}
