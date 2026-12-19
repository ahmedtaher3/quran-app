import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart' show openAppSettings;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/core/app_nav.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/core/notifications.dart';
import 'package:untitled/l10n/l10n.dart';

enum _Choice { open, later, never }

/// Notifications refused (the system won't ask again after two refusals on
/// Android, or one on iOS): on every launch our own dialog offers the
/// settings page, "later" (next launch) or "never".
class NotifPrompt {
  static const _never = 'notif_prompt_never';
  static const _asked = 'notif_permission_asked'; // set by Push

  static Future<void> maybeShow() async {
    final sp = await SharedPreferences.getInstance();
    if (sp.getBool(_never) ?? false) return;
    if (!(sp.getBool(_asked) ?? false)) return; // the system hasn't asked yet
    if (await Notifications.enabled()) return;
    final ctx = appNavigatorKey.currentContext;
    if (ctx == null || !ctx.mounted) return;
    final c = await showDialog<_Choice>(
      context: ctx,
      builder: (d) => AlertDialog(
        icon: Icon(Icons.notifications_off_rounded,
            size: 40, color: AppColors.heading),
        title: Text(l10n.notifPromptTitle, textAlign: TextAlign.center),
        content: Text(l10n.notifPromptBody, textAlign: TextAlign.center),
        actions: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FilledButton(
                  onPressed: () => Navigator.pop(d, _Choice.open),
                  child: Text(l10n.notifPromptOpen)),
              TextButton(
                  onPressed: () => Navigator.pop(d, _Choice.later),
                  child: Text(l10n.notifPromptLater)),
              TextButton(
                  onPressed: () => Navigator.pop(d, _Choice.never),
                  child: Text(l10n.notifPromptNever)),
            ],
          ),
        ],
      ),
    );
    switch (c) {
      case _Choice.open:
        await _openSettings();
      case _Choice.never:
        await sp.setBool(_never, true);
      case _Choice.later || null:
        break; // shown again on the next launch
    }
  }

  static Future<void> _openSettings() async {
    if (Platform.isAndroid) {
      try {
        return await const MethodChannel('tarik/prayer')
            .invokeMethod('notificationSettings');
      } catch (_) {} // falls back to the app's settings page
    }
    await openAppSettings();
  }
}
