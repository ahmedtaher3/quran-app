import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/ramadan/imsakiya_view.dart';
import 'package:untitled/features/ramadan/ramadan.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/presentation/view/sura_view.dart';
import 'package:untitled/features/audio/quran_player.dart';
import 'package:untitled/features/azkar/azkar_reminders.dart';
import 'package:untitled/features/azkar/azkar_view.dart';
import 'package:untitled/features/daily/daily_ayah.dart';
import 'package:untitled/features/prayer/adhan_sound/adhan_sound_prefs.dart';
import 'package:untitled/features/prayer/adhan_sound/adhan_sound_store.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/features/prayer/prayer_widget.dart';
import 'package:untitled/features/settings/backup.dart';
import 'package:untitled/l10n/l10n.dart';

const _teal = Color(0xFF00695C);
const _sample = 'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppSettings.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          title: Text(context.l10n.settingsTitle,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          centerTitle: true,
          backgroundColor: _teal,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.teal.shade100),
              ),
              child: Text(_sample,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: s.quranStyle()),
            ),
            const SizedBox(height: 24),
            _label(context.l10n.settingsLanguage),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (code, name) in [
                  (AppSettings.followDevice, context.l10n.settingsLanguageDevice),
                  ...AppSettings.languages.entries.map((e) => (e.key, e.value)),
                ])
                  ChoiceChip(
                    label: Text(name),
                    selected: (s.language ?? 'ar') == code,
                    onSelected: (_) => s.setLanguage(code),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            _label(context.l10n.settingsMode),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (t, name, icon) in [
                  (
                    ThemeChoice.system,
                    context.l10n.settingsThemeSystem,
                    Icons.brightness_auto_rounded
                  ),
                  (
                    ThemeChoice.light,
                    context.l10n.settingsThemeLight,
                    Icons.light_mode_rounded
                  ),
                  (
                    ThemeChoice.dark,
                    context.l10n.settingsThemeDark,
                    Icons.dark_mode_rounded
                  ),
                  (
                    ThemeChoice.sepia,
                    context.l10n.settingsThemeSepia,
                    Icons.menu_book_rounded
                  ),
                ])
                  ChoiceChip(
                    avatar: Icon(icon, size: 18),
                    label: Text(name),
                    selected: s.theme == t,
                    onSelected: (_) => s.update(theme: t),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            _label(context.l10n.settingsQuranFont),
            for (final e in AppSettings.fonts.entries)
              RadioListTile<String>(
                value: e.key,
                groupValue: s.quranFont,
                onChanged: (v) => s.update(quranFont: v),
                title: Text(e.value),
                subtitle: Text("ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَٰلَمِينَ",
                    textDirection: TextDirection.rtl,
                    style: TextStyle(fontFamily: e.key, fontSize: 20)),
              ),
            const SizedBox(height: 16),
            _label(context.l10n.settingsFontSize('${s.quranSize.round()}')),
            Slider(
              value: s.quranSize,
              min: 18,
              max: 44,
              divisions: 13,
              label: "${s.quranSize.round()}",
              onChanged: (v) => s.update(quranSize: v),
            ),
            // only the Arabic UI uses Nabi, whose spaces are narrow
            if (s.isArabic) ...[
              const SizedBox(height: 16),
              _label(context.l10n.settingsWordSpacing),
              Slider(
                value: s.wordSpacing,
                max: 12,
                divisions: 12,
                label: '${s.wordSpacing.round()}',
                onChanged: (v) => s.update(wordSpacing: v),
              ),
              const Text('بسم الله نبدأ رحلتنا مع كتاب الله',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 17)),
            ],
            const SizedBox(height: 16),
            const RamadanSettingsSection(),
            const SizedBox(height: 16),
            // azkar and salawat reminders, one tap from settings too
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.notifications_active_outlined,
                  color: AppColors.heading),
              title: Text(context.l10n.azkarRemindersTitle),
              subtitle: Text(context.l10n.salawatReminder),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const AzkarSettingsView())),
            ),
            const SizedBox(height: 24),
            _label(context.l10n.backupTitle),
            Text(context.l10n.backupHint,
                style: TextStyle(color: AppColors.subtle)),
            Builder(
              // its own context: the iPad share sheet anchors to this tile
              builder: (context) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.ios_share_rounded, color: AppColors.heading),
                title: Text(context.l10n.backupExport),
                subtitle: Text(context.l10n.backupExportHint),
                onTap: () => _export(context),
              ),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.restore_rounded, color: AppColors.heading),
              title: Text(context.l10n.backupRestore),
              subtitle: Text(context.l10n.backupRestoreHint),
              onTap: () => _restore(context),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _export(BuildContext context) async {
    final box = context.findRenderObject() as RenderBox?;
    final origin = box == null ? null : box.localToGlobal(Offset.zero) & box.size;
    final messenger = ScaffoldMessenger.of(context);
    final failed = context.l10n.backupExportFailed;
    try {
      final now = DateTime.now();
      final data = await collectBackup(
          await DBHelper.database, await SharedPreferences.getInstance(),
          appVersion: (await PackageInfo.fromPlatform()).version, now: now);
      final file = File(
          '${(await getTemporaryDirectory()).path}/${backupFileName(now)}');
      await file.writeAsString(data.toJson());
      await SharePlus.instance.share(ShareParams(
        files: [XFile(file.path, mimeType: 'application/json')],
        sharePositionOrigin: origin, // required on iPad
      ));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(failed)));
    }
  }

  Future<void> _restore(BuildContext context) async {
    final t = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final nav = Navigator.of(context);
    void say(String m) => messenger.showSnackBar(SnackBar(content: Text(m)));

    // any type: a file passed through chat apps or drives can lose its .json
    final files = await FilePicker.pickFiles();
    if (files.isEmpty) return;
    final BackupData d;
    try {
      d = BackupData.parse(utf8.decode(await files.first.readAsBytes()));
    } on BackupTooNew {
      return say(t.backupTooNew);
    } catch (_) {
      return say(t.backupInvalid);
    }
    if (!context.mounted) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(t.backupConfirmTitle),
        content: Text(t.backupConfirmBody(d.createdAt, d.bookmarks,
            d.hifzCards, d.readingDays, d.prefs.length)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: Text(MaterialLocalizations.of(c).cancelButtonLabel)),
          FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: Text(t.backupConfirmAction)),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await restoreBackup(
          d, await DBHelper.database, await SharedPreferences.getInstance());
    } catch (_) {
      return say(t.backupRestoreFailed);
    }
    await _reloadAfterRestore();
    // a fresh home reads the restored position, khatma and prayer settings
    nav.pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => SuraView()), (_) => false);
    say(l10n.backupRestored); // in the restored language
  }

  /// What the running app holds in memory from prefs, and the notifications
  /// planned from them (daily ayah, adhan, khatma reminder).
  static Future<void> _reloadAfterRestore() async {
    await AppSettings.instance.reload();
    await QuranPlayer.instance.loadPrefs();
    AdhanSoundStore.instance.sounds = await AdhanSounds.load();
    final prayer = PrayerStore.current.value = await PrayerStore.load();
    if (prayer != null) await PrayerWidget.push(prayer);
    await rescheduleLocalizedNotifications();
    await AzkarReminders.refillSalawat();
    await Ramadan.refresh();
  }

  Widget _label(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(t,
            style: TextStyle(
                fontWeight: FontWeight.bold, color: AppColors.subtle)),
      );
}
