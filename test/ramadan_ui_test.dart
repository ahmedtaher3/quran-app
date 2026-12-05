import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/features/ramadan/imsakiya_view.dart';
import 'package:untitled/features/ramadan/ramadan_home.dart';
import 'package:untitled/l10n/l10n.dart';

Widget _host(Widget home) => MaterialApp(
      locale: AppSettings.instance.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: AppSettings.instance.themeData,
      home: home,
    );

void main() {
  setUpAll(() => AppSettings.instance.language = 'ar');
  tearDownAll(() => AppSettings.instance.language = null);
  tearDown(() => PrayerStore.current.value = null);

  // narrow phone, larger text, light and dark: no overflow
  for (final theme in [ThemeChoice.light, ThemeChoice.dark]) {
    testWidgets('Ramadan home fits at 360dp, ${theme.name}', (tester) async {
      AppSettings.instance.theme = theme;
      SharedPreferences.setMockInitialValues({});
      PrayerStore.current.value = const PrayerSettings(
          30.0444, 31.2357, CalculationMethod.egyptian, Madhab.shafi, false);
      tester.view.physicalSize = const Size(360, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_host(const Scaffold(
          body: SingleChildScrollView(
              child: MediaQuery(
                  data: MediaQueryData(textScaler: TextScaler.linear(1.3)),
                  child: RamadanHome())))));
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(find.text(l10n.ramadanKareem), findsOneWidget);
      expect(find.text(l10n.ramadanImsak), findsOneWidget);
      expect(find.text(l10n.ramadanKhatmaTitle), findsOneWidget);
      await tester.pumpWidget(const SizedBox()); // stop the 1s ticker
    });
  }

  testWidgets('imsakiya lists the month, or asks for a location',
      (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(_host(const ImsakiyaView()));
    await tester.pumpAndSettle();
    expect(find.text(l10n.ramadanOpenPrayer), findsOneWidget);

    SharedPreferences.setMockInitialValues(
        {'prayer_lat': 30.0444, 'prayer_lng': 31.2357});
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(_host(const ImsakiyaView()));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text(l10n.ramadanImsak), findsOneWidget);
    expect(find.text(prayerNames[Prayer.maghrib]!), findsOneWidget);
  });
}
