import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/core/notifications.dart';
import 'package:untitled/l10n/l10n.dart';

/// Messages sent from the Firebase console (Eid greetings, announcements).
/// Each install sits in one topic per app language — `lang_ar`, `lang_en`…
/// — so a campaign can go to one language; target the app itself for all.
class Push {
  /// Also named in AndroidManifest.xml as FCM's default channel, so
  /// messages that arrive while the app is closed land here too.
  static const channelId = 'news_v1';
  static const _topicKey = 'push_topic';
  static const _askedKey = 'notif_permission_asked';

  static Future<void> init() async {
    try {
      final m = FirebaseMessaging.instance;
      // iOS hides pushes while the app is open unless told otherwise
      await m.setForegroundNotificationPresentationOptions(
          alert: true, sound: true);
      // Android never shows them while open: draw them ourselves
      if (Platform.isAndroid) {
        await Notifications.ensureChannel(channelId, l10n.notifNewsChannel);
        FirebaseMessaging.onMessage.listen(_showOpen);
      }
      await _askOnce();
      // iOS: the APNs token arrives after the permission; topics need it.
      // ponytail: the token stream, not register()/onRegistered: topics are
      // all we use, and they still ride on the token
      // ignore: deprecated_member_use
      m.onTokenRefresh.listen((_) => syncTopic());
      await syncTopic();
    } catch (e) {
      debugPrint('push off: $e'); // never blocks the app
    }
  }

  /// The notification prompt on the first launch (and once for people
  /// updating from a version that only asked when a reminder was turned on).
  /// Asked once: the OS remembers the answer, and Android would show its
  /// dialog again on every launch until refused twice.
  static Future<void> _askOnce() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_askedKey) == true) return;
    await prefs.setBool(_askedKey, true);
    await Notifications.requestPermission();
  }

  /// Moves the install to the topic of the current app language. Safe to
  /// call often: does nothing when already there. A failure (offline, iOS
  /// without an APNs token yet) is retried on the next call.
  static Future<void> syncTopic() async {
    try {
      final topic = 'lang_${AppSettings.instance.locale.languageCode}';
      final prefs = await SharedPreferences.getInstance();
      final old = prefs.getString(_topicKey);
      if (old == topic) return;
      final m = FirebaseMessaging.instance;
      // iOS topics need the APNs token, which a simulator never gets
      if (Platform.isIOS && await m.getAPNSToken() == null) {
        debugPrint('push topic: no APNs token yet');
        return;
      }
      await m.subscribeToTopic(topic);
      if (old != null) await m.unsubscribeFromTopic(old);
      await prefs.setString(_topicKey, topic);
      debugPrint('push topic: $topic');
    } catch (e) {
      debugPrint('push topic: $e');
    }
  }

  static void _showOpen(RemoteMessage msg) {
    final n = msg.notification;
    if (n == null) return;
    Notifications.show(
      id: msg.messageId.hashCode,
      title: n.title ?? '',
      body: n.body ?? '',
      details: NotificationDetails(
        android: AndroidNotificationDetails(channelId, l10n.notifNewsChannel,
            importance: Importance.high,
            priority: Priority.high,
            styleInformation: const BigTextStyleInformation('')),
      ),
    );
  }
}
