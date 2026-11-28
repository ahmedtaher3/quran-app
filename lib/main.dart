import 'package:flutter/material.dart';

import 'package:just_audio_background/just_audio_background.dart';
import 'package:untitled/features/audio/quran_player.dart';
import 'package:untitled/features/audio/audio_downloads.dart';
import 'package:untitled/features/daily/daily_ayah.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/core/app_update.dart';
import 'loading_screen.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/presentation/view/sura_view.dart';
import 'package:untitled/features/prayer/prayer_widget.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/l10n/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppSettings.instance.load();
  await JustAudioBackground.init(
    androidNotificationChannelId: 'com.tarik.al.quran.audio',
    androidNotificationChannelName: l10n.audioChannelName,
    androidNotificationOngoing: true,
  );
  await QuranPlayer.instance.loadPrefs();
  await AudioDownloads.instance.init();
  QuranPlayer.instance.startLogging();
  // the splash only exists for the one-time import on first launch
  final ready = !await DBHelper.isDatabaseEmpty();
  runApp(MyApp(ready: ready));
  PrayerWidget.init();
  DailyAyahPrefs.reschedule(); // keeps the next 7 days planned
}
//  Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => const SearchScreen()),
//               );

class MyApp extends StatefulWidget {
  final bool ready;
  const MyApp({super.key, this.ready = false});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  late String _lang = AppSettings.instance.locale.languageCode;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    AppSettings.instance.addListener(_onSettings);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    AppSettings.instance.removeListener(_onSettings);
    super.dispose();
  }

  /// Scheduled notifications and the home widget carry text fixed at
  /// scheduling time, so redo them in the new language.
  void _onSettings() {
    final lang = AppSettings.instance.locale.languageCode;
    if (lang == _lang) return;
    _lang = lang;
    PrayerStore.load().then((s) => s == null ? null : PrayerWidget.push(s));
    rescheduleLocalizedNotifications();
  }

  @override
  void didChangePlatformBrightness() => AppSettings.instance.platformChanged();

  @override
  void didChangeLocales(List<Locale>? locales) =>
      AppSettings.instance.localeChanged();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppSettings.instance,
      builder: (context, _) {
        final settings = AppSettings.instance;
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: settings.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          onGenerateTitle: (context) => context.l10n.appTitle,
          builder: (context, child) => UpdateGate(child: child!),
          theme: settings.themeData,
          home: widget.ready ? SuraView() : const LoadingScreen(),
        );
      },
    );
  }
}
