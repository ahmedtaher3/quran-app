import 'package:flutter/material.dart';

import 'package:just_audio_background/just_audio_background.dart';
import 'package:untitled/features/audio/quran_player.dart';
import 'package:untitled/features/audio/audio_downloads.dart';
import 'package:untitled/features/daily/daily_ayah.dart';
import 'package:untitled/core/app_nav.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/core/app_update.dart';
import 'package:untitled/core/notifications.dart';
import 'package:untitled/core/review_prompt.dart';
import 'package:untitled/features/prayer/adhan_scheduler.dart';
import 'package:untitled/features/azkar/azkar_reminders.dart';
import 'package:untitled/features/prayer/prayer_background.dart';
import 'package:untitled/features/prayer/prayer_launch.dart';
import 'package:untitled/features/prayer/widget_sync.dart';
import 'package:untitled/features/ramadan/ramadan.dart';
import 'package:home_widget/home_widget.dart';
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
  await Ramadan.refresh(); // so the home opens in the right mode
  await AudioDownloads.instance.init();
  QuranPlayer.instance.startLogging();
  Notifications.onTap = PrayerLaunch.handlePayload;
  // the splash only exists for the one-time import on first launch
  final ready = !await DBHelper.isDatabaseEmpty();
  runApp(MyApp(ready: ready));
  // no splash: the home screen is up after the first frame
  if (ready) {
    WidgetsBinding.instance.addPostFrameCallback((_) => PrayerLaunch.homeReady());
  }
  PrayerWidget.init();
  DailyAyahPrefs.reschedule(); // keeps the next 7 days planned
  AdhanScheduler.reschedule(); // same for the adhan window
  AzkarReminders.refillSalawat(); // and the next salawat batch
  PrayerBackground.init(); // and keeps it rolling while the app is closed
  ReviewPrompt.recordFirstLaunch(); // the rating prompt waits a week from here
  Notifications.launchPayload().then(PrayerLaunch.handlePayload);
  // home-screen widget: cold start, and taps while the app is running
  HomeWidget.initiallyLaunchedFromHomeWidget().then(_openFromWidget);
  HomeWidget.widgetClicked.listen(_openFromWidget);
}

void _openFromWidget(Uri? uri) {
  if (WidgetSync.isPrayerUri(uri)) PrayerLaunch.open();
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
    AdhanScheduler.reschedule(); // prayer names in the new language
    rescheduleLocalizedNotifications();
  }

  @override
  void didChangePlatformBrightness() => AppSettings.instance.platformChanged();

  @override
  void didChangeLocales(List<Locale>? locales) =>
      AppSettings.instance.localeChanged();

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // picks up an exact-alarm grant from system settings, or a stale window
    if (state == AppLifecycleState.resumed) {
      AdhanScheduler.ensureFresh(); // also rolls the Ramadan alerts
      Ramadan.refresh(); // Ramadan may have started or ended overnight
      AzkarReminders.refillSalawat(); // cheap: at most 20 to replace
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppSettings.instance,
      builder: (context, _) {
        final settings = AppSettings.instance;
        return MaterialApp(
          navigatorKey: appNavigatorKey,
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
