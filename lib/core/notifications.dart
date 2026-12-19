import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import 'package:untitled/l10n/l10n.dart';

/// Which prayer channel a notification goes to.
enum PrayerChannel { adhan, notify, reminder }

/// "Stop adhan" is handled natively (the plugin cancels the notification,
/// which stops its sound); the plugin still wants a Dart entry point for
/// actions that arrive while the app is closed.
@pragma('vm:entry-point')
void notificationBackgroundResponse(NotificationResponse response) {}

/// Thin wrapper: daily reminders by fixed id.
class Notifications {
  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _ready = false;

  static const wirdReminderId = 1;
  static const dailyAyahBaseId = 100; // 100..106, one per upcoming day

  /// Adhan gets its own channel so muting "آية اليوم" never mutes it.
  /// Channel sound can't change after creation; a new sound = a new id.
  static const adhanChannelId = 'prayer_adhan_system_v1';
  static const _adhanPrefix = 'prayer_adhan_';

  /// The channel an adhan sound plays on: the default tone keeps the
  /// original channel, each picked sound gets one of its own (a stable id
  /// from its uri, so the scheduler and the background job agree).
  static String adhanChannelFor(String? soundUri) =>
      soundUri == null ? adhanChannelId : '$_adhanPrefix${_fnv1a(soundUri)}';

  static String _fnv1a(String s) {
    var h = 0x811c9dc5;
    for (final c in s.codeUnits) {
      h ^= c;
      h = (h * 0x01000193) & 0xffffffff;
    }
    return h.toRadixString(16).padLeft(8, '0');
  }
  static const prayerPayload = 'prayer';

  /// Called with the payload when the user taps one of our notifications
  /// while the app is running. Cold starts go through [launchPayload].
  static void Function(String? payload)? onTap;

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
      onDidReceiveNotificationResponse: (r) {
        if (r.actionId == stopAdhanAction) return; // just silence it
        onTap?.call(r.payload);
      },
      onDidReceiveBackgroundNotificationResponse: notificationBackgroundResponse,
    );
    _ready = true;
  }

  static AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

  /// Payload of the notification that cold-started the app, if any.
  static Future<String?> launchPayload() async {
    await init();
    final d = await _plugin.getNotificationAppLaunchDetails();
    if (d == null || !d.didNotificationLaunchApp) return null;
    return d.notificationResponse?.payload;
  }

  /// Android 12+: whether "Alarms & reminders" is allowed (denied by
  /// default for new installs on 14+). Other platforms: always true.
  static Future<bool> canScheduleExact() async {
    await init();
    return await _android?.canScheduleExactNotifications() ?? true;
  }

  /// Whether the app may show notifications now (the user can turn them
  /// off in system settings after granting).
  static Future<bool> enabled() async {
    await init();
    final a = _android;
    if (a != null) return await a.areNotificationsEnabled() ?? true;
    final ios = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    return (await ios?.checkPermissions())?.isEnabled ?? true;
  }

  /// Opens the system "Alarms & reminders" page for this app.
  static Future<void> requestExactAlarms() async {
    await init();
    await _android?.requestExactAlarmsPermission();
  }

  static AndroidScheduleMode scheduleModeFor({required bool exact}) => exact
      ? AndroidScheduleMode.exactAllowWhileIdle
      : AndroidScheduleMode.inexactAllowWhileIdle;

  static const stopAdhanAction = 'stop_adhan';

  static AndroidNotificationDetails _adhanAndroid(String? soundUri, String name) =>
      AndroidNotificationDetails(
        adhanChannelFor(soundUri),
        name,
        channelDescription: l10n.notifAdhanChannelDesc,
        importance: Importance.max,
        priority: Priority.high,
        category: AndroidNotificationCategory.reminder,
        visibility: NotificationVisibility.public,
        sound: soundUri == null ? null : UriAndroidNotificationSound(soundUri),
        // dismissing the notification stops its sound; this does it
        // without opening the app
        actions: [
          AndroidNotificationAction(stopAdhanAction, l10n.notifStopAdhan,
              cancelNotification: true),
        ],
      );

  static NotificationDetails _prayerDetails(PrayerChannel c,
          {String? soundUri, String? adhanName}) =>
      switch (c) {
        PrayerChannel.adhan => NotificationDetails(
            android: _adhanAndroid(soundUri, adhanName ?? l10n.adhanName),
            // iOS has no sound picker and caps notification sounds at 30 s:
            // the bundled adhan's first 30 s
            iOS: const DarwinNotificationDetails(sound: 'adhan_mulla.caf'),
          ),
        PrayerChannel.notify => NotificationDetails(
            android: AndroidNotificationDetails(
              'prayer_notify_v1',
              l10n.notifPrayerNotifyChannel,
              channelDescription: l10n.notifPrayerNotifyChannelDesc,
              importance: Importance.high,
              priority: Priority.high,
              category: AndroidNotificationCategory.reminder,
              visibility: NotificationVisibility.public,
            ),
            iOS: const DarwinNotificationDetails(),
          ),
        PrayerChannel.reminder => NotificationDetails(
            android: AndroidNotificationDetails(
              'prayer_reminder_v1',
              l10n.prayerReminderBefore,
              channelDescription: l10n.notifReminderChannelDesc,
              importance: Importance.defaultImportance,
              category: AndroidNotificationCategory.reminder,
              visibility: NotificationVisibility.public,
            ),
            iOS: const DarwinNotificationDetails(),
          ),
      };

  /// One prayer notification at [at]; tapping opens the prayer screen.
  /// Falls back to inexact if the exact permission was revoked between the
  /// check and this call. [soundUri] (adhan channel only): the picked
  /// sound, null for the default tone.
  static Future<void> scheduleAdhan({
    required int id,
    required DateTime at,
    required String title,
    required String body,
    required bool exact,
    PrayerChannel channel = PrayerChannel.adhan,
    String? soundUri,
    String? adhanName,
  }) async {
    await init();
    final when = tz.TZDateTime.from(at, tz.local);
    if (!when.isAfter(tz.TZDateTime.now(tz.local))) return;
    final details = _prayerDetails(channel, soundUri: soundUri, adhanName: adhanName);
    Future<void> go(AndroidScheduleMode mode) => _plugin.zonedSchedule(
          id: id,
          scheduledDate: when,
          title: title,
          body: body,
          notificationDetails: details,
          androidScheduleMode: mode,
          payload: prayerPayload,
        );
    try {
      await go(scheduleModeFor(exact: exact));
    } on PlatformException {
      if (!exact) rethrow;
      await go(scheduleModeFor(exact: false));
    }
  }

  /// Creates the channel for [soundUri] now, so it exists before older
  /// ones are dropped and before the first adhan fires.
  static Future<void> ensureAdhanChannel(String? soundUri, {String? name}) async {
    await init();
    final d = _adhanAndroid(soundUri, name ?? l10n.adhanName);
    await _android?.createNotificationChannel(AndroidNotificationChannel(
      d.channelId,
      d.channelName,
      description: d.channelDescription,
      importance: d.importance,
      sound: d.sound,
    ));
  }

  /// Deletes adhan channels left behind by earlier sound choices. The
  /// default-tone channel always stays.
  static Future<void> dropAdhanChannelsExcept(Set<String> keep) async {
    await init();
    final android = _android;
    if (android == null) return;
    for (final ch in await android.getNotificationChannels() ?? const <AndroidNotificationChannel>[]) {
      if (ch.id.startsWith(_adhanPrefix) && ch.id != adhanChannelId && !keep.contains(ch.id)) {
        await android.deleteNotificationChannel(channelId: ch.id);
      }
    }
  }

  /// Cancels only notifications still waiting in [from]..[to]. A shown
  /// notification is left alone, so a replan never cuts an adhan short.
  static Future<void> cancelPendingInRange(int from, int to) async {
    await init();
    for (final r in await _plugin.pendingNotificationRequests()) {
      if (r.id >= from && r.id <= to) await _plugin.cancel(id: r.id);
    }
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

  static Future<void> scheduleDaily({
    required int id,
    required int hour,
    required int minute,
    required String title,
    required String body,
    NotificationDetails? details,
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
      notificationDetails: details ?? NotificationDetails(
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

  /// One-shot notification at [at] (local time); skipped if in the past.
  static Future<void> scheduleAt({
    required int id,
    required DateTime at,
    required String title,
    required String body,
    NotificationDetails? details,
  }) async {
    await init();
    final when = tz.TZDateTime.from(at, tz.local);
    if (!when.isAfter(tz.TZDateTime.now(tz.local))) return;
    await _plugin.zonedSchedule(
      id: id,
      scheduledDate: when,
      title: title,
      body: body,
      notificationDetails: details ?? NotificationDetails(
        android: AndroidNotificationDetails(
          'daily_ayah',
          l10n.notifChannelDailyAyah,
          importance: Importance.defaultImportance,
          styleInformation: const BigTextStyleInformation(''),
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  /// Morning/evening azkar reminders.
  static NotificationDetails get azkarDetails => NotificationDetails(
        android: AndroidNotificationDetails(
          'azkar_v1',
          l10n.notifAzkarChannel,
          importance: Importance.high,
          priority: Priority.high,
          category: AndroidNotificationCategory.reminder,
        ),
        iOS: const DarwinNotificationDetails(),
      );

  /// Salawat gets its own quieter channel: it fires many times a day, so
  /// people can mute or silence it without losing the azkar reminders.
  /// It says "صلي على محمد" (res/raw/salawat.mp3, ios/Runner/salawat.caf)
  /// instead of the system tone; a channel's sound is fixed once created,
  /// hence v2.
  ///
  /// [evenSilent] (Android, the user's opt-in): plays on the alarm stream,
  /// which a silent or vibrate ringer doesn't mute. It's a channel setting,
  /// so it gets a channel of its own. iOS has no way short of Apple's
  /// critical-alert entitlement.
  static NotificationDetails salawatDetails({bool evenSilent = false}) =>
      NotificationDetails(
        android: AndroidNotificationDetails(
          evenSilent ? 'salawat_alarm_v1' : 'salawat_v2',
          evenSilent ? l10n.salawatSilentChannel : l10n.notifSalawatChannel,
          importance: Importance.defaultImportance,
          category: AndroidNotificationCategory.reminder,
          sound: const RawResourceAndroidNotificationSound('salawat'),
          audioAttributesUsage: evenSilent
              ? AudioAttributesUsage.alarm
              : AudioAttributesUsage.notification,
        ),
        iOS: const DarwinNotificationDetails(sound: 'salawat.caf'),
      );

  /// The v1 salawat channel played the system tone; drop it so settings
  /// don't list two salawat channels.
  static Future<void> dropOldSalawatChannel() async {
    await init();
    await _android?.deleteNotificationChannel(channelId: 'salawat_v1');
  }

  static Future<void> cancel(int id) async {
    await init();
    await _plugin.cancel(id: id);
  }

  /// Android: a channel that must exist before something outside the
  /// plugin (FCM) posts to it.
  static Future<void> ensureChannel(String id, String name) async {
    await init();
    await _android?.createNotificationChannel(
        AndroidNotificationChannel(id, name, importance: Importance.high));
  }

  static Future<void> show({
    required int id,
    required String title,
    required String body,
    NotificationDetails? details,
  }) async {
    await init();
    await _plugin.show(
        id: id, title: title, body: body, notificationDetails: details);
  }
}
