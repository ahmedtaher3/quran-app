import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import 'package:untitled/l10n/l10n.dart';

/// Thin wrapper: daily reminders by fixed id.
class Notifications {
  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _ready = false;

  static const wirdReminderId = 1;
  static const dailyAyahBaseId = 100; // 100..106, one per upcoming day

  static Future<void> init() async {
    if (_ready) return;
    tzdata.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (_) {
      // unknown zone id: falls back to UTC, reminder may drift by the offset
    }
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    _ready = true;
  }

  static Future<bool> requestPermission() async {
    await init();
    final ios = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    final ok = await ios?.requestPermissions(alert: true, sound: true) ??
        await android?.requestNotificationsPermission() ??
        false;
    return ok;
  }

  static AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

  /// Android 12+: prayer alerts must fire on the minute, which needs the
  /// "Alarms & reminders" access. Opens that settings page if not granted.
  static Future<void> requestExactAlarms() async {
    await init();
    if (await _android?.canScheduleExactNotifications() == false) {
      await _android?.requestExactAlarmsPermission();
    }
  }

  static Future<void> scheduleDaily({
    required int id,
    required int hour,
    required int minute,
    required String title,
    required String body,
  }) async {
    await init();
    final now = tz.TZDateTime.now(tz.local);
    var at =
        tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    if (!at.isAfter(now)) at = at.add(const Duration(days: 1));
    await _plugin.zonedSchedule(
      id: id,
      scheduledDate: at,
      title: title,
      body: body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          'daily_reminders',
          l10n.notifChannelDaily,
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  // getter: the channel name follows the UI language
  static NotificationDetails get _prayerDetails => NotificationDetails(
    android: AndroidNotificationDetails(
      'prayer_times',
      l10n.notifChannelPrayer,
      importance: Importance.high,
      priority: Priority.high,
    ),
    iOS: const DarwinNotificationDetails(
        interruptionLevel: InterruptionLevel.timeSensitive),
  );

  /// Shows a prayer-style notification right away (the "try it" button).
  static Future<void> showPrayerNow(int id, String title, String body) async {
    await init();
    await _plugin.show(
        id: id, title: title, body: body, notificationDetails: _prayerDetails);
  }

  /// One-shot notification at [at] (local time); skipped if in the past.
  /// [prayer] uses the high-priority prayer channel and an exact alarm when
  /// the user granted it (otherwise Android may deliver it minutes late).
  static Future<void> scheduleAt({
    required int id,
    required DateTime at,
    required String title,
    required String body,
    bool prayer = false,
  }) async {
    await init();
    final when = tz.TZDateTime.from(at, tz.local);
    if (!when.isAfter(tz.TZDateTime.now(tz.local))) return;
    await _plugin.zonedSchedule(
      id: id,
      scheduledDate: when,
      title: title,
      body: body,
      notificationDetails: prayer
          ? _prayerDetails
          : NotificationDetails(
              android: AndroidNotificationDetails(
                'daily_ayah',
                l10n.notifChannelDailyAyah,
                importance: Importance.defaultImportance,
                styleInformation: const BigTextStyleInformation(''),
              ),
              iOS: const DarwinNotificationDetails(),
            ),
      androidScheduleMode:
          prayer && await _android?.canScheduleExactNotifications() == true
              ? AndroidScheduleMode.exactAllowWhileIdle
              : AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  static Future<void> cancel(int id) async {
    await init();
    await _plugin.cancel(id: id);
  }
}
