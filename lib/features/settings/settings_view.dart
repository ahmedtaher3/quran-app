import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/ramadan/imsakiya_view.dart';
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
            const SizedBox(height: 16),
            const RamadanSettingsSection(),
          ],
        ),
      ),
    );
  }

  Widget _label(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(t,
            style: TextStyle(
                fontWeight: FontWeight.bold, color: AppColors.subtle)),
      );
}
