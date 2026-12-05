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
      await syncTopic();
    } catch (e) {
      debugPrint('push off: $e'); // never blocks the app
    }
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
      if (Platform.isIOS && await m.getAPNSToken() == null) return;
      await m.subscribeToTopic(topic);
      if (old != null) await m.unsubscribeFromTopic(old);
      await prefs.setString(_topicKey, topic);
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
