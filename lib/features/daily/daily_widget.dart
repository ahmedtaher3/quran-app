import 'dart:convert';
import 'dart:io';

import 'package:home_widget/home_widget.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/reader_controls.dart'
    show uiNum;
import 'package:untitled/features/daily/daily_ayah.dart';
import 'package:untitled/features/khatma/khatma.dart';
import 'package:untitled/l10n/l10n.dart';

/// Feeds the "Ayah of the day" home-screen widget on Android
/// (DailyWidgetProvider.kt) and iOS (DailyWidget in ios/PrayerWidget): the
/// next [days] days' ayahs, keyed by local date so the widget turns the page
/// at midnight on its own, plus today's khatma portion when one is running.
class DailyWidget {
  static const key = 'daily_widget';
  static const days = 7;

  static String dateKey(DateTime d) =>
      '${d.year}-${'${d.month}'.padLeft(2, '0')}-${'${d.day}'.padLeft(2, '0')}';

  /// Never throws: a widget problem must not break the app.
  static Future<void> update() async {
    try {
      if (!Platform.isAndroid && !Platform.isIOS) return;
      final now = DateTime.now();
      final suras = {for (final s in await DBHelper.getSuras()) s.number: s};
      final out = <Map<String, String>>[];
      for (var i = 0; i < days; i++) {
        final day = DateTime(now.year, now.month, now.day + i);
        final v = await ayahOfDay(day);
        if (v == null) continue;
        final sura = suras[v.sura];
        out.add({
          'd': dateKey(day),
          'text': v.text,
          'ref': '${sura == null ? v.suraName ?? '' : suraTitle(sura)} • ${uiNum(v.ayaNumber ?? 0)}',
        });
      }
      final k = await KhatmaStore.load();
      await HomeWidget.saveWidgetData<String>(
          key,
          jsonEncode({
            'title': l10n.homeDailyAyah,
            'open': l10n.widgetOpenApp,
            'rtl': l10n.localeName == 'ar' || l10n.localeName == 'ur',
            'wird': k == null || k.finished
                ? null
                : k.isOpen
                    ? l10n.khatmaFromPage(k.wirdStart)
                    : l10n.widgetWird(uiNum(k.wirdStart), uiNum(k.wirdEnd)),
            'days': out,
          }));
      await HomeWidget.updateWidget(
          androidName: 'DailyWidgetProvider', iOSName: 'DailyWidget');
    } catch (_) {
      // no widget plugin in this engine, or no widget placed
    }
  }
}
