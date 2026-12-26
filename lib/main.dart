import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:untitled/firebase_options.dart';

import 'package:just_audio_background/just_audio_background.dart';
import 'package:untitled/features/audio/quran_player.dart';
import 'package:untitled/features/audio/audio_downloads.dart';
import 'package:untitled/features/daily/daily_ayah.dart';
import 'package:untitled/features/khatma/khatma.dart';
import 'package:untitled/core/app_nav.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/core/app_update.dart';
import 'package:untitled/core/notifications.dart';
import 'package:untitled/core/push.dart';
import 'package:untitled/core/review_prompt.dart';
import 'package:untitled/features/prayer/adhan_scheduler.dart';
import 'package:untitled/features/azkar/azkar_reminders.dart';
import 'package:untitled/features/prayer/prayer_background.dart';
import 'package:untitled/features/prayer/prayer_launch.dart';
import 'package:untitled/features/prayer/widget_sync.dart';
import 'package:untitled/features/ramadan/ramadan.dart';
import 'package:home_widget/home_widget.dart';
import 'package:untitled/features/daily/daily_widget.dart';
import 'loading_screen.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/presentation/view/sura_view.dart';
import 'package:untitled/features/prayer/prayer_widget.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/l10n/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _initCrashReports();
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
  DailyWidget.update(); // and the ayah widget's week
  AdhanScheduler.reschedule(); // same for the adhan window
  KhatmaStore.load().then(KhatmaStore.syncReminder); // reinstall, time zone
  AzkarReminders.refillSalawat(); // and the next salawat batch
  PrayerBackground.init(); // and keeps it rolling while the app is closed
  ReviewPrompt.recordFirstLaunch(); // the rating prompt waits a week from here
  Push.init(); // Firebase console messages, by app language
  Notifications.launchPayload().then(PrayerLaunch.handlePayload);
  // home-screen widget: cold start, and taps while the app is running
  HomeWidget.initiallyLaunchedFromHomeWidget().then(_openFromWidget);
  HomeWidget.widgetClicked.listen(_openFromWidget);
}

/// Crashlytics: uncaught Flutter and async errors from release builds.
/// Never blocks the app: a Firebase problem only means no crash reports.
Future<void> _initCrashReports() async {
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    final c = FirebaseCrashlytics.instance;
    await c.setCrashlyticsCollectionEnabled(!kDebugMode); // keep dev noise out
    FlutterError.onError = c.recordFlutterFatalError;
    PlatformDispatcher.instance.onError = (e, s) {
      c.recordError(e, s, fatal: true);
      return true;
    };
  } catch (e) {
    debugPrint('crash reports off: $e');
  }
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
    DailyWidget.update(); // labels in the new language
    Push.syncTopic(); // console messages in the new language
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
      DailyWidget.update(); // today's khatma portion may have moved
      Push.syncTopic(); // retries a subscription that failed offline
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
