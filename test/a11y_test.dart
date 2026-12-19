import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/Koran/data/model/ayah.dart';
import 'package:untitled/features/Koran/data/model/sura.dart';
import 'package:untitled/features/Koran/presentation/view/sura_view.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/reader_controls.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/verse_card.dart';
import 'package:untitled/features/azkar/azkar_view.dart';
import 'package:untitled/features/prayer/prayer_row.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/features/prayer/widgets/prayer_hero_card.dart';
import 'package:untitled/features/prayer/widgets/prayer_times_list.dart';
import 'package:untitled/features/ramadan/imsakiya_view.dart';
import 'package:untitled/features/ramadan/ramadan_home.dart';
import 'package:untitled/features/recite/recite_view.dart';
import 'package:untitled/l10n/l10n.dart';

// Cairo
const _cairo = PrayerSettings(
    30.0444, 31.2357, CalculationMethod.egyptian, Madhab.shafi, true);

Widget _host(Widget child, {double textScale = 1, bool scroll = true}) =>
    MaterialApp(
      locale: AppSettings.instance.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: AppSettings.instance.themeData,
      builder: (context, app) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(textScale)),
        child: app!,
      ),
      home:
          scroll ? Scaffold(body: SingleChildScrollView(child: child)) : child,
    );

Verse _verse(int aya, String text) => Verse(
    id: 7 + aya,
    sura: 2,
    suraName: 'البقرة',
    ayaNumber: aya,
    page: 2,
    manzil: 1,
    ruku: 1,
    sajda: 0,
    hizbQuarter: 1,
    text: text,
    audio: '');

/// No overflow; on failure the reason names the widget that overflowed.
void _fits(WidgetTester t) {
  final e = t.takeException();
  expect(e, isNull, reason: e is FlutterError ? e.toStringDeep() : '$e');
}

void main() {
  // Arabic is the default UI language
  setUpAll(() => AppSettings.instance.language = 'ar');
  tearDownAll(() => AppSettings.instance.language = null);
  tearDown(() => PrayerStore.current.value = null);

  Future<void> phone(WidgetTester t) async {
    t.view.physicalSize = const Size(360, 800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
  }

  testWidgets('ayah card: one unit with its number in words, labelled actions',
      (t) async {
    final h = t.ensureSemantics();
    await phone(t);
    await t.pumpWidget(_host(
        VerseCard(verse: _verse(5, 'أُولَٰئِكَ عَلَىٰ هُدًى مِنْ رَبِّهِمْ'))));
    expect(
        find.bySemanticsLabel(RegExp(
            '^${RegExp.escape(l10n.a11yAyah('البقرة', uiNum(5)))}\\nأُولَٰئِكَ')),
        findsOneWidget);
    // the ornate number is not read
    expect(find.bySemanticsLabel(RegExp('﴿')), findsNothing);
    for (final tip in [
      l10n.readerShareAyah,
      l10n.readerWordMeanings,
      l10n.readerTafsir,
      l10n.bookmarkAdd,
      l10n.readerPlayAyah,
    ]) {
      expect(find.byTooltip(tip), findsOneWidget, reason: tip);
    }
    await expectLater(t, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(t, meetsGuideline(androidTapTargetGuideline));
    h.dispose();
  });

  testWidgets('flow / mushaf text: numbers spoken, a menu action per ayah',
      (t) async {
    final h = t.ensureSemantics();
    final opened = <int>[];
    await t.pumpWidget(_host(Builder(
      builder: (context) => ayahsSemantics(
        context,
        [
          (sura: 'البقرة', aya: 1, text: 'الم', open: () => opened.add(1)),
          (sura: 'البقرة', aya: 2, text: 'ذَٰلِكَ', open: () => opened.add(2)),
        ],
        const Text.rich(TextSpan(text: 'الم ﴿١﴾ ذَٰلِكَ ﴿٢﴾')),
      ),
    )));
    final finder = find.bySemanticsLabel(
        'الم (${l10n.tafsirAyah(1)}) ذَٰلِكَ (${l10n.tafsirAyah(2)})');
    expect(finder, findsOneWidget);
    final data = t.getSemantics(finder).getSemanticsData();
    expect(data.customSemanticsActionIds, hasLength(2));
    h.dispose();
  });

  testWidgets('recite setup fits at 2x text; steppers move the range',
      (t) async {
    await phone(t);
    SharedPreferences.setMockInitialValues({});
    await t.pumpWidget(_host(
        ReciteSetupView(
            sura: Sura(
                number: 2,
                name: 'البقرة',
                englishName: 'Al-Baqara',
                englishNameTranslation: 'The Cow',
                ayahs: 286,
                revelationType: 'Medinan'),
            initial: const ReciteOptions()),
        textScale: 2,
        scroll: false));
    await t.pumpAndSettle();
    _fits(t);
    // at 2x the steppers are below the fold of the lazy list
    await t.scrollUntilVisible(find.text(l10n.reciteFromAyah), 100);
    await t.pumpAndSettle();
    // a long sura starts on ayat 1-10
    expect(find.text(uiNum(10)), findsOneWidget);
    await t.tap(find.byTooltip(l10n.reciteMore(l10n.reciteFromAyah)));
    await t.pumpAndSettle();
    expect(find.text(uiNum(2)), findsOneWidget);
    _fits(t);
  });

  testWidgets('home sura item reads its number, fits at 2x text', (t) async {
    final h = t.ensureSemantics();
    await phone(t);
    await t.pumpWidget(_host(
        SuraItemCard(
            sura: Sura(
                number: 2,
                name: 'البقرة',
                englishName: 'Al-Baqara',
                englishNameTranslation: 'The Cow',
                ayahs: 286,
                revelationType: 'Medinan')),
        textScale: 2));
    await t.pumpAndSettle();
    _fits(t);
    expect(find.bySemanticsLabel(RegExp(l10n.readerSuraNumber(2))),
        findsOneWidget);
    h.dispose();
  });

  group('prayer', () {
    final times = _cairo.timesFor(DateTime(2026, 3, 1));
    final now = times.fajr.add(const Duration(minutes: 5));

    testWidgets('times rows read "Dhuhr, time, Next" with the alert',
        (t) async {
      final h = t.ensureSemantics();
      await phone(t);
      await t.pumpWidget(_host(
          PrayerTimesList(settings: _cairo, now: now, onAlertTap: (_) {})));
      final dhuhr = find.bySemanticsLabel(
          RegExp('^${prayerNames[Prayer.dhuhr]!}, .+, ${l10n.prayerUpcoming}'));
      expect(dhuhr, findsOneWidget);
      // merged with its bell: one node, one tap
      final data = t.getSemantics(dhuhr).getSemanticsData();
      expect(data.tooltip, contains(prayerNames[Prayer.dhuhr]!));
      expect(data.hasAction(SemanticsAction.tap), isTrue);
      await expectLater(t, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(t, meetsGuideline(androidTapTargetGuideline));
      h.dispose();
    });

    testWidgets('hero card: no ticking seconds, alert chip still a button',
        (t) async {
      final h = t.ensureSemantics();
      await phone(t);
      await t.pumpWidget(_host(PrayerHeroCard(
          settings: _cairo, clock: () => now, onAlertTap: () {})));
      expect(find.bySemanticsLabel(RegExp(prayerNames[Prayer.dhuhr]!)),
          findsOneWidget);
      expect(find.bySemanticsLabel(RegExp(r'\d\d:\d\d:\d\d')), findsNothing);
      final chip = find.bySemanticsLabel(l10n.prayerAdhanOn);
      expect(chip, findsOneWidget);
      expect(
          t
              .getSemantics(chip)
              .getSemanticsData()
              .hasAction(SemanticsAction.tap),
          isTrue);
      await t.pumpWidget(const SizedBox()); // stop the 1s ticker
      h.dispose();
    });

    for (final scale in [1.3, 2.0]) {
      testWidgets('home prayer strip: cells read in words, fits at x$scale',
          (t) async {
        final h = t.ensureSemantics();
        await phone(t);
        SharedPreferences.setMockInitialValues({});
        PrayerStore.current.value = _cairo;
        await t.pumpWidget(_host(const PrayerRow(), textScale: scale));
        await t.pump();
        _fits(t);
        expect(
            find.bySemanticsLabel(
                RegExp('${prayerNames[Prayer.maghrib]!}, \\d')),
            findsOneWidget);
        expect(find.bySemanticsLabel(RegExp(r'\d\d:\d\d:\d\d')), findsNothing);
        await expectLater(t, meetsGuideline(labeledTapTargetGuideline));
        await t.pumpWidget(const SizedBox());
        h.dispose();
      });

      testWidgets('prayer list and hero fit at x$scale', (t) async {
        await phone(t);
        await t.pumpWidget(_host(
            Column(children: [
              PrayerHeroCard(settings: _cairo, clock: () => now),
              PrayerTimesList(settings: _cairo, now: now, onAlertTap: (_) {}),
            ]),
            textScale: scale));
        _fits(t);
        await t.pumpWidget(const SizedBox());
      });
    }

    testWidgets('Ramadan home and an ayah card fit at x2', (t) async {
      await phone(t);
      SharedPreferences.setMockInitialValues({});
      PrayerStore.current.value = _cairo;
      await t.pumpWidget(_host(
          Column(children: [
            const RamadanHome(),
            VerseCard(verse: _verse(255, 'ٱللَّهُ لَآ إِلَٰهَ إِلَّا هُوَ')),
          ]),
          textScale: 2));
      await t.pump();
      _fits(t);
      await t.pumpWidget(const SizedBox()); // stop the 1s ticker
    });

    testWidgets('imsakiya rows read as one line, fit at x2', (t) async {
      final h = t.ensureSemantics();
      await phone(t);
      SharedPreferences.setMockInitialValues(
          {'prayer_lat': 30.0444, 'prayer_lng': 31.2357});
      await t
          .pumpWidget(_host(const ImsakiyaView(), textScale: 2, scroll: false));
      await t.pumpAndSettle();
      _fits(t);
      expect(
          find.bySemanticsLabel(RegExp(
              '^${l10n.ramadanDayCol} .*${l10n.ramadanImsak} .*${prayerNames[Prayer.isha]!} ')),
          findsWidgets);
      h.dispose();
    });
  });

  testWidgets('azkar: a dhikr says what is left, counts on tap, announces',
      (t) async {
    final h = t.ensureSemantics();
    await phone(t);
    final said = <String>[];
    t.binding.defaultBinaryMessenger.setMockDecodedMessageHandler<dynamic>(
        SystemChannels.accessibility, (m) async {
      if (m['type'] == 'announce') said.add(m['data']['message'] as String);
      return null;
    });
    addTearDown(() => t.binding.defaultBinaryMessenger
        .setMockDecodedMessageHandler<dynamic>(
            SystemChannels.accessibility, null));
    // salawat is on by default; its open options would push the list down
    SharedPreferences.setMockInitialValues({'salawat_on': false});
    await t.pumpWidget(_host(const AzkarView(), textScale: 2, scroll: false));
    await t.pumpAndSettle();
    _fits(t);
    // the salawat card sits above it: at 2x text it may be below the fold
    await t.ensureVisible(find.text(l10n.azkarMorning));
    await t.pumpAndSettle();
    await t.tap(find.text(l10n.azkarMorning));
    await t.pumpAndSettle();
    _fits(t);

    final first =
        find.bySemanticsLabel(RegExp('${l10n.a11yRemaining(uiNum(1))}\$'));
    expect(first, findsWidgets);
    final node = t.getSemantics(first.first);
    expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
    // a screen reader's double tap
    t.semantics.tap(find.semantics
        .byLabel(RegExp('${l10n.a11yRemaining(uiNum(1))}\$'))
        .first);
    await t.pumpAndSettle();
    expect(said, [l10n.a11yRemaining(uiNum(0))]);
    expect(find.bySemanticsLabel(RegExp('${l10n.a11yRemaining(uiNum(0))}\$')),
        findsOneWidget);
    // the ornate ayah numbers in Quran adhkar are spoken in words
    expect(find.bySemanticsLabel(RegExp('﴿')), findsNothing);
    h.dispose();
  });
}
