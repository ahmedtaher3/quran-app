// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String tafsirGrouped(String keys) {
    return 'এই আয়াতের তাফসীর $keys আয়াতগুলোর সাথে একত্রে বর্ণিত হয়েছে।';
  }

  @override
  String get tafsirNone => 'এখনো কোনো তাফসীর পাওয়া যায়নি';

  @override
  String tafsirAyah(int n) {
    return 'আয়াত $n';
  }

  @override
  String tafsirOf(String name) {
    return 'তাফসীর $name';
  }

  @override
  String get tafsirSmaller => 'ছোট লেখা';

  @override
  String get tafsirBigger => 'বড় লেখা';

  @override
  String get tafsirLoadFailed =>
      'তাফসীর লোড করা যায়নি। ইন্টারনেট সংযোগ পরীক্ষা করুন।';

  @override
  String get tafsirRetry => 'আবার চেষ্টা করুন';

  @override
  String get tafsirCopy => 'কপি করুন';

  @override
  String get tafsirCopied => 'কপি হয়েছে';

  @override
  String get translationTitle => 'অনুবাদ';

  @override
  String get translationOffline =>
      'প্রথমবার অনুবাদ দেখতে ইন্টারনেট সংযোগ প্রয়োজন।';

  @override
  String get wordsTitle => 'আয়াতের শব্দসমূহ';

  @override
  String get wordsHint => 'কোনো শব্দে ট্যাপ করে তা শুনুন ও অর্থ দেখুন';

  @override
  String get wordsSpecial => 'বিশেষ শব্দ';

  @override
  String get wordsGotIt => 'বুঝেছি';

  @override
  String get wordsClose => 'বন্ধ করুন';

  @override
  String get wordsMeaning => 'অর্থ';

  @override
  String get widgetNext => 'পরবর্তী নামাজ';

  @override
  String get widgetIn => 'বাকি';

  @override
  String get widgetOpenApp => 'নামাজের সময় হালনাগাদ করতে অ্যাপটি খুলুন';

  @override
  String get widgetPrayerNames => 'ফজর,যোহর,আসর,মাগরিব,এশা';

  @override
  String get appTitle => 'কুরআনের পথ';

  @override
  String get settingsLanguage => 'ভাষা';

  @override
  String get settingsLanguageDevice => 'ডিভাইসের ভাষা';

  @override
  String get audioChannelName => 'কুরআন তিলাওয়াত';

  @override
  String get khatmaTitle => 'খতম ও দৈনিক তিলাওয়াত';

  @override
  String get khatmaReminderTitle => 'আপনার আজকের তিলাওয়াত';

  @override
  String khatmaReminderBody(int n) {
    return 'কুরআন তিলাওয়াতের সময় হয়েছে: $n পৃষ্ঠা আপনার অপেক্ষায়';
  }

  @override
  String get khatmaFinishedTitle => 'অভিনন্দন! আপনি কুরআন খতম করেছেন';

  @override
  String get khatmaFinishedDua =>
      'হে আল্লাহ, কুরআনের উসিলায় আমার প্রতি রহম করুন এবং একে আমার জন্য পথপ্রদর্শক, নূর, হিদায়াত ও রহমত বানিয়ে দিন';

  @override
  String get khatmaAmeen => 'আমিন';

  @override
  String get khatmaCancel => 'খতম বাতিল করুন';

  @override
  String get khatmaCancelConfirm =>
      'এই খতমে আপনার অগ্রগতি মুছে যাবে। আপনি কি নিশ্চিত?';

  @override
  String get khatmaGoBack => 'ফিরে যান';

  @override
  String get khatmaReminderTime => 'রিমাইন্ডারের সময়';

  @override
  String get khatmaChangeReminderTime => 'রিমাইন্ডারের সময় পরিবর্তন করুন';

  @override
  String get khatmaReminderOff => 'রিমাইন্ডার বন্ধ করুন';

  @override
  String khatmaBehind(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'পরিকল্পনা থেকে $n পৃষ্ঠা পিছিয়ে',
      one: 'পরিকল্পনা থেকে 1 পৃষ্ঠা পিছিয়ে',
    );
    return '$_temp0';
  }

  @override
  String khatmaAhead(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'পরিকল্পনা থেকে $n পৃষ্ঠা এগিয়ে',
      one: 'পরিকল্পনা থেকে 1 পৃষ্ঠা এগিয়ে',
    );
    return '$_temp0';
  }

  @override
  String get khatmaOnTrack => 'ঠিক পরিকল্পনা অনুযায়ী চলছে';

  @override
  String khatmaInDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n দিনে খতম',
      one: '1 দিনে খতম',
    );
    return '$_temp0';
  }

  @override
  String khatmaDayOf(int day, int total) {
    return '$total দিনের মধ্যে $dayতম দিন';
  }

  @override
  String khatmaPagesOf(int done, int total) {
    return '$total পৃষ্ঠার মধ্যে $done পৃষ্ঠা';
  }

  @override
  String khatmaDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'আর $n দিন বাকি',
      one: 'আর 1 দিন বাকি',
    );
    return '$_temp0';
  }

  @override
  String get khatmaNextWird => 'পরবর্তী তিলাওয়াত';

  @override
  String get khatmaTodayWird => 'আজকের তিলাওয়াত';

  @override
  String khatmaPageRange(int from, int to) {
    return 'পৃষ্ঠা $from - $to';
  }

  @override
  String get khatmaDoneToday =>
      'আজকের তিলাওয়াত শেষ করেছেন, আল্লাহ আপনাকে বরকত দিন';

  @override
  String get khatmaFrom => 'থেকে';

  @override
  String get khatmaTo => 'পর্যন্ত';

  @override
  String khatmaEdgeAyah(String sura, int n) {
    return '$sura • আয়াত $n';
  }

  @override
  String get khatmaStartReading => 'তিলাওয়াত শুরু করুন';

  @override
  String get khatmaCompleteWird => 'আজকের তিলাওয়াত শেষ করেছি';

  @override
  String get khatmaNoReminder => 'দৈনিক কোনো রিমাইন্ডার নেই';

  @override
  String khatmaReminderAt(String time) {
    return 'প্রতিদিন $time-এ রিমাইন্ডার';
  }

  @override
  String khatmaCompletedCount(int n) {
    return 'সম্পন্ন খতম: $n';
  }

  @override
  String get khatmaStartNew => 'নতুন খতম শুরু করুন';

  @override
  String get khatmaSetupHint =>
      'একটি সময়সীমা বেছে নিন, আমরা কুরআনকে দৈনিক অংশে ভাগ করে দেব';

  @override
  String khatmaCompletedBefore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'আপনি এর আগে $n বার কুরআন খতম করেছেন',
      one: 'আপনি এর আগে একবার কুরআন খতম করেছেন',
    );
    return '$_temp0';
  }

  @override
  String khatmaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n দিন',
      one: '1 দিন',
    );
    return '$_temp0';
  }

  @override
  String khatmaPagesPerDay(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'দিনে প্রায় $n পৃষ্ঠা',
      one: 'দিনে প্রায় 1 পৃষ্ঠা',
    );
    return '$_temp0';
  }

  @override
  String get khatmaDailyReminder => 'দৈনিক রিমাইন্ডার';

  @override
  String get khatmaChangeTime => 'সময় পরিবর্তন করুন';

  @override
  String get khatmaStart => 'খতম শুরু করুন';

  @override
  String get khatmaOpen => 'উন্মুক্ত';

  @override
  String get khatmaOpenTitle => 'উন্মুক্ত খতম';

  @override
  String get khatmaOpenHint =>
      'কোনো শেষ তারিখ ছাড়া নিজের গতিতে পড়ুন; আপনার জায়গা সংরক্ষিত থাকবে';

  @override
  String get khatmaReminderBodyOpen => 'আপনার কুরআন তিলাওয়াত অপেক্ষায় আছে';

  @override
  String khatmaFromPage(int n) {
    return 'পৃষ্ঠা $n থেকে';
  }

  @override
  String get hijriTitle => 'হিজরি ক্যালেন্ডার';

  @override
  String get hijriToday => 'আজ';

  @override
  String hijriDate(int day, String month, int year) {
    return '$day $month $year হিজরি';
  }

  @override
  String hijriGregorianDate(String date) {
    return '$date';
  }

  @override
  String get hijriMonth1 => 'মুহাররম';

  @override
  String get hijriMonth2 => 'সফর';

  @override
  String get hijriMonth3 => 'রবিউল আউয়াল';

  @override
  String get hijriMonth4 => 'রবিউস সানি';

  @override
  String get hijriMonth5 => 'জমাদিউল আউয়াল';

  @override
  String get hijriMonth6 => 'জমাদিউস সানি';

  @override
  String get hijriMonth7 => 'রজব';

  @override
  String get hijriMonth8 => 'শাবান';

  @override
  String get hijriMonth9 => 'রমজান';

  @override
  String get hijriMonth10 => 'শাওয়াল';

  @override
  String get hijriMonth11 => 'জিলকদ';

  @override
  String get hijriMonth12 => 'জিলহজ';

  @override
  String get hijriGregorianMonth1 => 'জানুয়ারি';

  @override
  String get hijriGregorianMonth2 => 'ফেব্রুয়ারি';

  @override
  String get hijriGregorianMonth3 => 'মার্চ';

  @override
  String get hijriGregorianMonth4 => 'এপ্রিল';

  @override
  String get hijriGregorianMonth5 => 'মে';

  @override
  String get hijriGregorianMonth6 => 'জুন';

  @override
  String get hijriGregorianMonth7 => 'জুলাই';

  @override
  String get hijriGregorianMonth8 => 'আগস্ট';

  @override
  String get hijriGregorianMonth9 => 'সেপ্টেম্বর';

  @override
  String get hijriGregorianMonth10 => 'অক্টোবর';

  @override
  String get hijriGregorianMonth11 => 'নভেম্বর';

  @override
  String get hijriGregorianMonth12 => 'ডিসেম্বর';

  @override
  String get hijriWeekday1 => 'সোমবার';

  @override
  String get hijriWeekday2 => 'মঙ্গলবার';

  @override
  String get hijriWeekday3 => 'বুধবার';

  @override
  String get hijriWeekday4 => 'বৃহস্পতিবার';

  @override
  String get hijriWeekday5 => 'শুক্রবার';

  @override
  String get hijriWeekday6 => 'শনিবার';

  @override
  String get hijriWeekday7 => 'রবিবার';

  @override
  String get hijriShortSat => 'শনি';

  @override
  String get hijriShortSun => 'রবি';

  @override
  String get hijriShortMon => 'সোম';

  @override
  String get hijriShortTue => 'মঙ্গল';

  @override
  String get hijriShortWed => 'বুধ';

  @override
  String get hijriShortThu => 'বৃহঃ';

  @override
  String get hijriShortFri => 'শুক্র';

  @override
  String get hijriOccasionNewYear => 'হিজরি নববর্ষ';

  @override
  String get hijriOccasionAshura => 'আশুরার দিন';

  @override
  String get hijriOccasionMawlid => 'মিলাদুন্নবী';

  @override
  String get hijriOccasionIsraMiraj => 'ইসরা ও মিরাজ';

  @override
  String get hijriOccasionMidShaban => 'শবে বরাত (মধ্য শাবানের রাত)';

  @override
  String get hijriOccasionRamadanStart => 'রমজানের প্রথম দিন';

  @override
  String get hijriOccasionQadr => 'লাইলাতুল কদর (সম্ভাব্য)';

  @override
  String get hijriOccasionFitr => 'ঈদুল ফিতর';

  @override
  String get hijriOccasionArafah => 'আরাফার দিন';

  @override
  String get hijriOccasionAdha => 'ঈদুল আযহা';

  @override
  String get prayerFajr => 'ফজর';

  @override
  String get prayerSunrise => 'সূর্যোদয়';

  @override
  String get prayerDhuhr => 'যোহর';

  @override
  String get prayerAsr => 'আসর';

  @override
  String get prayerMaghrib => 'মাগরিব';

  @override
  String get prayerIsha => 'এশা';

  @override
  String get prayerMethodEgyptian => 'মিশরীয় জেনারেল অথরিটি অব সার্ভে';

  @override
  String get prayerMethodUmmAlQura => 'উম্মুল কুরা (মক্কা)';

  @override
  String get prayerMethodMwl => 'মুসলিম ওয়ার্ল্ড লীগ';

  @override
  String get prayerMethodSingapore => 'সিঙ্গাপুর, মালয়েশিয়া, ইন্দোনেশিয়া';

  @override
  String get prayerMethodKarachi => 'ইউনিভার্সিটি অব ইসলামিক সায়েন্সেস, করাচি';

  @override
  String get prayerMethodDubai => 'দুবাই';

  @override
  String get prayerMethodKuwait => 'কুয়েত';

  @override
  String get prayerMethodQatar => 'কাতার';

  @override
  String get prayerMethodTurkey => 'তুরস্ক';

  @override
  String get prayerMethodNorthAmerica => 'উত্তর আমেরিকা';

  @override
  String get prayerLocationOff =>
      'লোকেশন সার্ভিস বন্ধ আছে। ডিভাইসের সেটিংস থেকে চালু করুন';

  @override
  String get prayerLocationPermission =>
      'নামাজের সময় ও কিবলার দিক নির্ণয়ের জন্য লোকেশনের অনুমতি প্রয়োজন';

  @override
  String get prayerLocationFailed =>
      'এই মুহূর্তে আপনার লোকেশন পাওয়া যায়নি। আবার চেষ্টা করুন';

  @override
  String prayerSoonTitle(String prayer) {
    return '$prayer-এর আর 5 মিনিট বাকি';
  }

  @override
  String get prayerSoonBody => 'নামাজের প্রস্তুতি নিন ও অজু করুন';

  @override
  String prayerNowTitle(String prayer) {
    return '$prayer-এর সময় হয়েছে';
  }

  @override
  String get prayerNowBody => 'নামাজের দিকে আসুন, কল্যাণের দিকে আসুন';

  @override
  String get prayerTitle => 'নামাজের সময়';

  @override
  String get prayerUpdateLocation => 'লোকেশন হালনাগাদ করুন';

  @override
  String get prayerTabTimes => 'সময়সূচি';

  @override
  String get prayerTabQibla => 'কিবলা';

  @override
  String get prayerLocating => 'আপনার লোকেশন খোঁজা হচ্ছে…';

  @override
  String get prayerTryAgain => 'আবার চেষ্টা করুন';

  @override
  String get prayerNotifySwitch =>
      'প্রতি নামাজের 5 মিনিট আগে এবং ওয়াক্ত শুরু হলে সতর্কবার্তা';

  @override
  String get prayerTryNotification => 'নোটিফিকেশন দেখে নিন';

  @override
  String get prayerCalcMethod => 'হিসাব পদ্ধতি';

  @override
  String get prayerHanafiAsr => 'হানাফি মাযহাব অনুযায়ী আসর';

  @override
  String get prayerQiblaAligned => 'আপনি কিবলামুখী আছেন ✓';

  @override
  String get prayerQiblaTurn => 'তীর কাবার দিকে না আসা পর্যন্ত ফোন ঘোরান';

  @override
  String prayerNoCompass(String deg) {
    return 'এই ডিভাইসে কম্পাস নেই। কিবলা উত্তর থেকে $deg°';
  }

  @override
  String prayerQiblaBearing(String deg) {
    return 'কিবলার দিক: প্রকৃত উত্তর থেকে $deg°';
  }

  @override
  String prayerHeading(String deg) {
    return 'ফোনের দিক: $deg°';
  }

  @override
  String get prayerCalibrate =>
      'সঠিকতার জন্য ফোনটি ধাতু ও চুম্বক থেকে দূরে রাখুন এবং কম্পাস ক্যালিব্রেট করতে 8 আকারে ঘোরান';

  @override
  String get prayerDialNorth => 'উ';

  @override
  String get prayerDialEast => 'পূ';

  @override
  String get prayerDialSouth => 'দ';

  @override
  String get prayerDialWest => 'প';

  @override
  String prayerNext(String prayer) {
    return 'পরবর্তী নামাজ: $prayer';
  }

  @override
  String get prayerRowNoLocation =>
      'নামাজের সময় ও কিবলার দিকের জন্য আপনার অবস্থান ঠিক করুন';

  @override
  String get prayerRowNoLocationHint =>
      'আপনার অবস্থান ব্যবহার করতে বা শহর বেছে নিতে এখানে ট্যাপ করুন';

  @override
  String get prayerRowRefresh => 'লোকেশন ও সময় হালনাগাদ করুন';

  @override
  String get notifChannelDaily => 'দৈনিক রিমাইন্ডার';

  @override
  String get notifChannelPrayer => 'নামাজের সময়';

  @override
  String get notifChannelDailyAyah => 'আজকের আয়াত';

  @override
  String dailyAyahTitle(String sura, int n) {
    return 'আজকের আয়াত • $sura $n';
  }

  @override
  String audioVerseTitle(String sura, String ayah) {
    return '$sura - আয়াত $ayah';
  }

  @override
  String audioSuraNumber(String n) {
    return 'সূরা $n';
  }

  @override
  String get audioReciterAlafasy => 'মিশারি আল-আফাসি';

  @override
  String get audioReciterAbdulBasitMurattal => 'আব্দুল বাসিত (মুরাত্তাল)';

  @override
  String get audioReciterHusary => 'মাহমুদ খলিল আল-হুসারি';

  @override
  String get audioReciterHusaryMujawwad => 'আল-হুসারি (মুজাওয়াদ)';

  @override
  String get audioReciterMinshawi => 'মুহাম্মদ সিদ্দিক আল-মিনশাভি';

  @override
  String get audioReciterMinshawiMujawwad => 'আল-মিনশাভি (মুজাওয়াদ)';

  @override
  String get audioReciterSudais => 'আব্দুর রহমান আস-সুদাইস';

  @override
  String get audioReciterShuraim => 'সাউদ আশ-শুরাইম';

  @override
  String get audioReciterMuaiqly => 'মাহির আল-মুআইকলি';

  @override
  String get audioReciterShatri => 'আবু বকর আশ-শাতরি';

  @override
  String get audioReciterAjamy => 'আহমাদ আল-আজমি';

  @override
  String get audioReciterHudhaify => 'আলী আল-হুযাইফি';

  @override
  String get audioReciterAyyoub => 'মুহাম্মদ আইয়ুব';

  @override
  String get audioReciterJibreel => 'মুহাম্মদ জিবরীল';

  @override
  String get audioReciterBasfar => 'আব্দুল্লাহ বাসফার';

  @override
  String get audioReciterRifai => 'হানি আর-রিফাঈ';

  @override
  String get audioReciterHusaryTeacher => 'আল-হুসারি (শিক্ষামূলক)';

  @override
  String get audioReciterMinshawiKids => 'আল-মিনশাভি (শিশুদের সাথে শিক্ষামূলক)';

  @override
  String get audioReciterSowaid => 'আয়মান সুওয়াইদ (শিক্ষামূলক)';

  @override
  String get playerDefaultTitle => 'আয়াত তিলাওয়াত';

  @override
  String get playerSpeed => 'তিলাওয়াতের গতি';

  @override
  String get playerRepeatEach => 'প্রতিটি আয়াত পুনরাবৃত্তি';

  @override
  String playerTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n বার',
      one: 'একবার',
    );
    return '$_temp0';
  }

  @override
  String get playerLoopRange => 'পুরো অংশটি পুনরাবৃত্তি';

  @override
  String get playerLoopRangeHint => 'শেষ হলে আবার শুরু থেকে বাজবে';

  @override
  String get playerReciter => 'ক্বারী';

  @override
  String get playerDownloadsHint => 'ইন্টারনেট ছাড়া শুনুন';

  @override
  String get playerPlaySequential => 'এই আয়াত থেকে একটানা শুনুন';

  @override
  String get playerPrevious => 'আগের আয়াত';

  @override
  String get playerNext => 'পরের আয়াত';

  @override
  String get downloadsTitle => 'ডাউনলোড';

  @override
  String downloadsFailedSura(String sura) {
    return '$sura ডাউনলোড করা যায়নি। ইন্টারনেট সংযোগ পরীক্ষা করুন।';
  }

  @override
  String get downloadsFailed =>
      'ডাউনলোড ব্যর্থ হয়েছে। ইন্টারনেট সংযোগ পরীক্ষা করুন।';

  @override
  String get downloadsDeleteAllTitle => 'সব ডাউনলোড মুছুন';

  @override
  String downloadsDeleteAllBody(String size) {
    return '$size অডিও ফাইল মুছে যাবে।';
  }

  @override
  String get downloadsKeep => 'বাতিল';

  @override
  String get downloadsDelete => 'মুছুন';

  @override
  String get downloadsDeleteAll => 'সব মুছুন';

  @override
  String downloadsReciter(String name) {
    return 'ক্বারী: $name';
  }

  @override
  String downloadsUsedSpace(String size) {
    return 'ব্যবহৃত জায়গা: $size';
  }

  @override
  String get downloadsCancel => 'বাতিল';

  @override
  String get downloadsDownload => 'ডাউনলোড';

  @override
  String get downloadsComplete => 'সম্পূর্ণ ডাউনলোড হয়েছে';

  @override
  String downloadsPartial(String done, String total) {
    return '$total আয়াতের মধ্যে $doneটি';
  }

  @override
  String downloadsAyahs(String n) {
    return '$n আয়াত';
  }

  @override
  String get downloadsCancelSura => 'ডাউনলোড বাতিল করুন';

  @override
  String get downloadsSuraOffline =>
      'ইন্টারনেট ছাড়া শুনতে সূরাটি ডাউনলোড করুন';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get settingsMode => 'থিম';

  @override
  String get settingsThemeSystem => 'স্বয়ংক্রিয়';

  @override
  String get settingsThemeLight => 'লাইট';

  @override
  String get settingsThemeDark => 'ডার্ক';

  @override
  String get settingsThemeSepia => 'সেপিয়া';

  @override
  String get settingsQuranFont => 'মুসহাফের ফন্ট';

  @override
  String get settingsWordSpacing => 'শব্দের মাঝে ফাঁকা';

  @override
  String settingsFontSize(String size) {
    return 'ফন্টের আকার: $size';
  }

  @override
  String get settingsFontHafs => 'হাফস';

  @override
  String get settingsFontMajeed => 'আল-মাজীদ';

  @override
  String get settingsFontNabi => 'নাবি';

  @override
  String loadingPreparing(String percent) {
    return 'কুরআন প্রস্তুত করা হচ্ছে... $percent%';
  }

  @override
  String get loadingNow => 'লোড হচ্ছে...';

  @override
  String get reciteTitle => 'মুখস্থ তিলাওয়াত';

  @override
  String get reciteModeMemory => 'মুখস্থ তিলাওয়াত';

  @override
  String get reciteModeTalqeen => 'তালকীন (শুনুন ও পুনরাবৃত্তি করুন)';

  @override
  String get reciteTalqeenDesc =>
      'ক্বারী আয়াতটি পড়বেন, তারপর শিশু তা পুনরাবৃত্তি করবে। ভুল হলে বা দেরি হলে আয়াতটি আবার বাজবে';

  @override
  String get reciteMemoryDesc =>
      'শিশু মুখস্থ থেকে তিলাওয়াত করবে, আর প্রতিটি শব্দ সঠিকভাবে বললে তা দেখা যাবে';

  @override
  String reciteStartFromAyah(int n) {
    return 'আয়াত $n থেকে শুরু';
  }

  @override
  String get reciteHelp => 'সহায়তা';

  @override
  String get reciteHelpDesc =>
      'তিলাওয়াতকারী থেমে গেলে পরের শব্দটি বলে দেওয়া হবে, যাতে সে নিজে চালিয়ে যেতে পারে';

  @override
  String get reciteReciter => 'ক্বারী';

  @override
  String get reciteTalqeenDelayPrompt =>
      'শিশু এই সময়ের মধ্যে শুরু না করলে আয়াতটি আবার বাজবে:';

  @override
  String get reciteHelpDelayPrompt => 'কত সেকেন্ড নীরব থাকলে?';

  @override
  String reciteSeconds(int n) {
    return '$n সেকেন্ড';
  }

  @override
  String get reciteLenient => 'উচ্চারণে শিথিলতা';

  @override
  String get reciteLenientDesc => 'শিশুদের জন্য বা অস্পষ্ট উচ্চারণের ক্ষেত্রে';

  @override
  String get reciteStart => 'তিলাওয়াত শুরু করুন';

  @override
  String get reciteSearchHint => 'সূরার নাম বা নম্বর দিয়ে খুঁজুন';

  @override
  String get reciteNoSura => 'এই নামে কোনো সূরা নেই';

  @override
  String reciteAyahCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n আয়াত',
      one: '1 আয়াত',
    );
    return '$_temp0';
  }

  @override
  String get reciteListenError =>
      'শোনা যায়নি। মাইক্রোফোনে ট্যাপ করে আবার চেষ্টা করুন';

  @override
  String get reciteSpeechUnavailable =>
      'এই ডিভাইসে কণ্ঠস্বর শনাক্তকরণ সুবিধা নেই';

  @override
  String get reciteFinished => 'তিলাওয়াত সম্পন্ন';

  @override
  String reciteAccuracy(int pct) {
    return 'নির্ভুলতা: $pct%';
  }

  @override
  String reciteHelpedWords(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'আমি আপনাকে $nটি শব্দে সাহায্য করেছি',
      one: 'আমি আপনাকে 1টি শব্দে সাহায্য করেছি',
    );
    return '$_temp0';
  }

  @override
  String get reciteOk => 'ঠিক আছে';

  @override
  String get reciteShowText => 'লেখা দেখান';

  @override
  String get reciteHideText => 'লেখা লুকান';

  @override
  String reciteAyahOf(String n, int total) {
    return '$total আয়াতের মধ্যে আয়াত $n';
  }

  @override
  String get reciteSkipAyah => 'আয়াত বাদ দিন';

  @override
  String talqeenTitle(String sura) {
    return 'তালকীন • $sura';
  }

  @override
  String get talqeenListening => 'শুনছি…';

  @override
  String get talqeenChecking => 'আপনার তিলাওয়াত যাচাই করা হচ্ছে…';

  @override
  String get talqeenCloudUnreachable =>
      'কণ্ঠস্বর শনাক্তকরণ সার্ভিসে সংযোগ করা যায়নি';

  @override
  String get talqeenCloudFallback =>
      'ক্লাউড সার্ভিস ব্যর্থ হয়েছে, ডিভাইসের নিজস্ব শনাক্তকরণ ব্যবহার করা হচ্ছে';

  @override
  String get talqeenFinished => 'মাশাআল্লাহ! তালকীন সম্পন্ন';

  @override
  String get talqeenFirstTry => 'আপনি প্রতিটি আয়াত প্রথম চেষ্টাতেই পড়েছেন';

  @override
  String talqeenRepeats(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'আয়াতগুলো আয়ত্ত না হওয়া পর্যন্ত $n বার আবার বাজানো হয়েছে',
      one: 'আয়াতগুলো আয়ত্ত না হওয়া পর্যন্ত একবার আবার বাজানো হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String talqeenHeard(String text) {
    return 'শোনা গেছে: $text';
  }

  @override
  String talqeenMic(String note) {
    return 'মাইক্রোফোন: $note';
  }

  @override
  String get talqeenIdle => 'ক্বারী আয়াতটি পড়বেন, শুরু করতে ট্যাপ করুন';

  @override
  String get talqeenQari => 'ক্বারীর তিলাওয়াত শুনুন…';

  @override
  String get talqeenYourTurn => 'এবার আপনার পালা! আয়াতটি পড়ুন';

  @override
  String get talqeenWellDone => 'মাশাআল্লাহ!';

  @override
  String get talqeenRetry => 'চলুন আবার শুনি';

  @override
  String get talqeenReplay => 'আবার বাজান';

  @override
  String get talqeenNext => 'পরবর্তী';

  @override
  String get hifzTitle => 'হিফজ ও মুরাজাআ';

  @override
  String hifzAdded(int n, String sura) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$sura থেকে $nটি আয়াত মুরাজাআর জন্য যোগ হয়েছে',
      one: '$sura থেকে 1টি আয়াত মুরাজাআর জন্য যোগ হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get hifzAdd => 'হিফজে যোগ করুন';

  @override
  String get hifzMine => 'আমার হিফজ';

  @override
  String hifzDueToday(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'আজ মুরাজাআর জন্য $nটি আয়াত',
      one: 'আজ মুরাজাআর জন্য 1টি আয়াত',
    );
    return '$_temp0';
  }

  @override
  String get hifzNoneDue => 'আজ মুরাজাআর কিছু নেই';

  @override
  String get hifzSrsTip =>
      'নির্দিষ্ট বিরতিতে মুরাজাআ কম পরিশ্রমে হিফজ মজবুত করে';

  @override
  String get hifzAddTip => 'হিফজ শুরু করতে একটি সূরা বা অংশ যোগ করুন';

  @override
  String get hifzStartReview => 'মুরাজাআ শুরু করুন';

  @override
  String get hifzEmpty => 'আপনি এখনো হিফজের জন্য কিছু যোগ করেননি';

  @override
  String hifzProgress(int count, int total) {
    return '$total আয়াতের মধ্যে $countটি';
  }

  @override
  String get hifzRemove => 'হিফজ থেকে সরিয়ে দিন';

  @override
  String get hifzSearchSura => 'সূরা খুঁজুন';

  @override
  String hifzRange(int from, int to) {
    return 'আয়াত $from থেকে আয়াত $to পর্যন্ত';
  }

  @override
  String hifzAddCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$nটি আয়াত যোগ করুন',
      one: '1টি আয়াত যোগ করুন',
    );
    return '$_temp0';
  }

  @override
  String get hifzReviewDone => 'মাশাআল্লাহ! মুরাজাআ সম্পন্ন';

  @override
  String hifzReviewSummary(int n, int again) {
    String _temp0 = intl.Intl.pluralLogic(
      again,
      locale: localeName,
      other: 'মুরাজাআ করা আয়াত: $n · পুনরাবৃত্ত: $again',
      zero: 'মুরাজাআ করা আয়াত: $n',
    );
    return '$_temp0';
  }

  @override
  String hifzCounter(int n, int total) {
    return '$total-এর মধ্যে $n';
  }

  @override
  String hifzVerseRef(String sura, String n) {
    return '$sura • আয়াত $n';
  }

  @override
  String get hifzRecallPrompt => 'আয়াতটি মুখস্থ থেকে পড়ুন';

  @override
  String get hifzNextAyahPrompt => 'পরের আয়াত কোনটি?';

  @override
  String get hifzHint => 'ইঙ্গিত';

  @override
  String get hifzReveal => 'আয়াত দেখান';

  @override
  String get hifzListen => 'শুনে যাচাই করুন';

  @override
  String get hifzGradeAgain => 'ভুলে গেছি';

  @override
  String get hifzGradeHard => 'কঠিন';

  @override
  String get hifzGradeGood => 'ভালো';

  @override
  String get hifzGradeEasy => 'সহজ';

  @override
  String get quizTitle => 'আপনার হিফজ যাচাই করুন';

  @override
  String get quizNotEnough =>
      'কুইজের জন্য যথেষ্ট আয়াত নেই। আরও বড় অংশ বেছে নিন';

  @override
  String get quizIntro =>
      '10টি প্রশ্ন: আয়াত পূর্ণ করুন, পরের আয়াত বলুন এবং কোন সূরা তা চিনুন';

  @override
  String quizBest(int n) {
    return 'সেরা স্কোর: 10-এর মধ্যে $n';
  }

  @override
  String get quizFromMine => 'আমার হিফজ থেকে';

  @override
  String get quizFromMineDesc => 'আপনার মুখস্থ করা আয়াত থেকে প্রশ্ন';

  @override
  String get quizOneSura => 'নির্দিষ্ট একটি সূরা';

  @override
  String get quizOneSuraDesc => 'একটি সূরা বেছে নিয়ে নিজেকে যাচাই করুন';

  @override
  String get quizJuzAmma => 'আমপারা';

  @override
  String get quizJuzAmmaDesc => 'সূরা আন-নাবা থেকে সূরা আন-নাস পর্যন্ত';

  @override
  String get quizWhole => 'সম্পূর্ণ কুরআন';

  @override
  String get quizWholeDesc => 'পুরো মুসহাফ থেকে চ্যালেঞ্জ';

  @override
  String get quizCompleteAyah => 'আয়াতটি পূর্ণ করুন';

  @override
  String get quizWhichSura => 'এই আয়াতটি কোন সূরার?';

  @override
  String get quizPerfect => 'চমৎকার! 🌟';

  @override
  String get quizOver => 'কুইজ শেষ';

  @override
  String quizScore(int score, int total) {
    return 'আপনার স্কোর: $total-এর মধ্যে $score';
  }

  @override
  String quizRoundTitle(String title, int n, int total) {
    return '$title • $total-এর মধ্যে $n';
  }

  @override
  String get quizNextQuestion => 'পরের প্রশ্ন';

  @override
  String get quizResult => 'ফলাফল';

  @override
  String quizSuraFallback(int n) {
    return 'সূরা $n';
  }

  @override
  String get statsTitle => 'আমার পরিসংখ্যান';

  @override
  String get statsTodayVerses => 'আজকের আয়াত';

  @override
  String get statsLongest => 'সবচেয়ে দীর্ঘ ধারাবাহিকতা';

  @override
  String statsDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n দিন',
      one: '1 দিন',
    );
    return '$_temp0';
  }

  @override
  String get statsVersesRead => 'পঠিত আয়াত';

  @override
  String get statsOfMushaf => 'মুসহাফের';

  @override
  String get statsLast7Days => 'গত 7 দিন';

  @override
  String get statsAchievements => 'অর্জন';

  @override
  String get statsStreakStart =>
      'আজ একটি আয়াত পড়ে আপনার ধারাবাহিকতা শুরু করুন';

  @override
  String get statsStreakActive => 'ধারাবাহিকতা চলছে, মাশাআল্লাহ!';

  @override
  String get statsStreakKeep => 'ধারাবাহিকতা ধরে রাখতে আজ তিলাওয়াত করুন';

  @override
  String get statsAchFirst => 'প্রথম পদক্ষেপ';

  @override
  String get statsAchFirstHint => 'আপনার প্রথম আয়াত পড়ুন';

  @override
  String get statsAchWeek => 'এক সপ্তাহের ধারাবাহিকতা';

  @override
  String get statsAchWeekHint => 'টানা 7 দিন';

  @override
  String get statsAchMonth => 'এক মাসের ধারাবাহিকতা';

  @override
  String get statsAchMonthHint => 'টানা 30 দিন';

  @override
  String get statsAchThousand => '1,000 আয়াত';

  @override
  String get statsAchThousandHint => '1,000 আয়াত পড়ুন';

  @override
  String get statsAchAllSuras => 'সব সূরা';

  @override
  String get statsAchAllSurasHint => '114টি সূরার প্রতিটি থেকে পড়ুন';

  @override
  String get statsAchKhatma => 'প্রথম খতম';

  @override
  String get statsAchKhatmaHint => 'একটি পূর্ণ খতম সম্পন্ন করুন';

  @override
  String get homeHijriCalendar => 'হিজরি ক্যালেন্ডার';

  @override
  String get homeAppearance => 'সেটিংস';

  @override
  String get homeSearchHint => 'সূরা ও আয়াত খুঁজুন...';

  @override
  String get homeSuraIndex => 'সূরার তালিকা';

  @override
  String homeGregorianDate(String date) {
    return '$date';
  }

  @override
  String homeSuraNumber(int n) {
    return 'সূরা নং $n';
  }

  @override
  String get homeContinueReading => 'তিলাওয়াত চালিয়ে যান';

  @override
  String homeLastReadAyah(int n) {
    return 'আয়াত $n';
  }

  @override
  String get homeContinue => 'চালিয়ে যান';

  @override
  String get homeDailyAyahTime => 'আজকের আয়াতের নোটিফিকেশনের সময়';

  @override
  String homeDailyAyahScheduled(String time) {
    return 'প্রতিদিন $time-এ একটি আয়াত পাবেন';
  }

  @override
  String get homeDailyAyah => 'আজকের আয়াত';

  @override
  String get homeDailyAyahOff => 'দৈনিক নোটিফিকেশন বন্ধ করুন';

  @override
  String get homeDailyAyahOn => 'দৈনিক নোটিফিকেশন';

  @override
  String get homeQuickPrayer => 'নামাজ';

  @override
  String get homeQuickQibla => 'কিবলা';

  @override
  String get homeQuickKhatma => 'খতম';

  @override
  String get homeQuickHifz => 'হিফজ';

  @override
  String get homeQuickQuiz => 'কুইজ';

  @override
  String get homeQuickRecite => 'তিলাওয়াত';

  @override
  String get homeQuickStats => 'পরিসংখ্যান';

  @override
  String get homeQuickDownloads => 'ডাউনলোড';

  @override
  String get homeQuickLibrary => 'লাইব্রেরি';

  @override
  String get homeQuickAccess => 'দ্রুত প্রবেশ';

  @override
  String get homeStartReading => 'পড়া শুরু করুন';

  @override
  String get homeStart => 'শুরু করুন';

  @override
  String get homeQuickHifzRecite => 'হিফজ ও শোনানো';

  @override
  String get homeKhatmaYours => 'আপনার খতম';

  @override
  String get homeKhatmaContinue => 'খতম চালিয়ে যান';

  @override
  String get homeKhatmaStart => 'নতুন খতম শুরু করুন';

  @override
  String get homeKhatmaDoneToday => 'আজকের অংশ শেষ ✓';

  @override
  String get homeKhatmaToday => 'আজকের অংশ';

  @override
  String get homeKhatmaPitch =>
      'দৈনিক রিমাইন্ডারসহ কুরআনকে কয়েক দিনে ভাগ করুন';

  @override
  String homeKhatmaProgress(int start, int end, String percent) {
    return 'পৃষ্ঠা $start - $end • খতমের $percent%';
  }

  @override
  String get homeMeccan => 'মাক্কী';

  @override
  String get homeMedinan => 'মাদানী';

  @override
  String readerAyahCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count আয়াত',
      one: '1 আয়াত',
    );
    return '$_temp0';
  }

  @override
  String readerSuraAyah(String sura, String aya) {
    return '$sura • আয়াত $aya';
  }

  @override
  String readerSuraNumber(int n) {
    return 'সূরা $n';
  }

  @override
  String get readerNotice => 'লক্ষ্য করুন';

  @override
  String get readerStopOrBackground =>
      'তিলাওয়াত বন্ধ করবেন, নাকি ব্যাকগ্রাউন্ডে চলতে থাকবে?';

  @override
  String get readerStop => 'বন্ধ করুন';

  @override
  String get readerKeepPlaying => 'চালু থাকুক';

  @override
  String get readerShowCards => 'আয়াতগুলো কার্ড আকারে দেখান';

  @override
  String get readerShowFlow => 'মুসহাফের মতো একটানা দেখুন';

  @override
  String get readerSuraAyat => 'সূরার আয়াতসমূহ';

  @override
  String get readerQuranSura => 'কুরআনের সূরা';

  @override
  String get readerContinuePrompt =>
      'যেখানে থেমেছিলেন সেখান থেকে তিলাওয়াত চালিয়ে যাবেন?';

  @override
  String get readerYesContinue => 'হ্যাঁ, চালিয়ে যান';

  @override
  String get readerStartOver => 'শুরু থেকে পড়ুন';

  @override
  String get readerStopPlayback => 'তিলাওয়াত বন্ধ করুন';

  @override
  String get readerPlayAll => 'সব বাজান';

  @override
  String readerMiniTitle(String sura, int aya) {
    return '$sura - আয়াত $aya';
  }

  @override
  String get readerPrevAyah => 'আগের আয়াত';

  @override
  String get readerNextAyah => 'পরের আয়াত';

  @override
  String get readerZoomOut => 'ছোট লেখা';

  @override
  String get readerZoomIn => 'বড় লেখা';

  @override
  String get readerSourceMuyassar => 'তাফসীরে মুয়াসসার';

  @override
  String get readerSourceMukhtasar => 'আল-মুখতাসার ফী তাফসীরিল কুরআন';

  @override
  String get readerSourceSaadi => 'তাফসীরে সাদী';

  @override
  String get readerMeaning => 'অর্থ';

  @override
  String readerSource(String source) {
    return 'উৎস: $source';
  }

  @override
  String get readerTranslation => 'অনুবাদ';

  @override
  String get readerReplayWord => 'আবার শুনুন';

  @override
  String get readerAyahTafsir => 'আয়াতের তাফসীর';

  @override
  String get bookmarkTitle => 'বুকমার্ক';

  @override
  String get bookmarkAll => 'সব';

  @override
  String get bookmarkEmpty => 'এখনো কোনো বুকমার্ক নেই';

  @override
  String get bookmarkEmptyHint =>
      'যেকোনো আয়াতের পাশের বুকমার্ক আইকনে ট্যাপ করুন';

  @override
  String get bookmarkSaved => 'সংরক্ষিত বুকমার্ক';

  @override
  String get bookmarkAdd => 'বুকমার্ক যোগ করুন';

  @override
  String get bookmarkEdit => 'বুকমার্ক সম্পাদনা';

  @override
  String get bookmarkNoteHint => 'নোট (ঐচ্ছিক)';

  @override
  String get bookmarkDelete => 'মুছুন';

  @override
  String get bookmarkSave => 'সংরক্ষণ করুন';

  @override
  String get shareStyleEmerald => 'পান্না';

  @override
  String get shareStyleNight => 'রাত';

  @override
  String get shareStylePaper => 'কাগজ';

  @override
  String get shareStylePattern => 'নকশা';

  @override
  String get shareText => 'লেখা';

  @override
  String get shareAsImage => 'ছবি হিসেবে শেয়ার করুন';

  @override
  String get searchHint => 'আরবি শব্দ বা আয়াতের অংশ লিখে খুঁজুন…';

  @override
  String get searchScopeText => 'আয়াতের পাঠ';

  @override
  String get searchScopeTafsir => 'বিষয় অনুযায়ী (তাফসীর)';

  @override
  String get searchAllSuras => 'সব সূরা';

  @override
  String get searchAllJuz => 'সব পারা';

  @override
  String searchJuz(int n) {
    return 'পারা $n';
  }

  @override
  String get searchTips =>
      'হরকত ছাড়া আরবিতে লিখুন, শব্দের ক্রম যেকোনো হতে পারে; অথবা আয়াতের অর্থে খুঁজতে “বিষয় অনুযায়ী” বেছে নিন';

  @override
  String get searchNoResults => 'কোনো ফলাফল নেই';

  @override
  String get searchSuras => 'সূরা';

  @override
  String get searchCapped =>
      'প্রথম 300টি ফলাফল দেখানো হচ্ছে; অনুসন্ধান আরও নির্দিষ্ট করুন';

  @override
  String searchHitRef(String sura, int aya, int juz) {
    return '$sura • আয়াত $aya • পারা $juz';
  }

  @override
  String get updateRequiredTitle => 'আপডেট প্রয়োজন';

  @override
  String get updateRequiredBody =>
      'এই সংস্করণটি আর সমর্থিত নয়। চালিয়ে যেতে অনুগ্রহ করে আপডেট করুন।';

  @override
  String get updateAvailableTitle => 'নতুন আপডেট এসেছে';

  @override
  String get updateAvailableBody => 'সর্বশেষ ফিচার ও সংশোধন পেতে আপডেট করুন।';

  @override
  String get updateNow => 'এখনই আপডেট করুন';

  @override
  String get updateLater => 'পরে';

  @override
  String get audioPlayFailed =>
      'তিলাওয়াত চালানো যায়নি। ইন্টারনেট সংযোগ পরীক্ষা করুন অথবা সূরাটি ডাউনলোড করুন।';

  @override
  String get audioClipFailed =>
      'শব্দের অডিও চালানো যায়নি। ইন্টারনেট সংযোগ পরীক্ষা করুন।';

  @override
  String homeLastReadAyahPage(int n, int page) {
    return 'আয়াত $n • পৃষ্ঠা $page';
  }

  @override
  String get prayerSettingsTitle => 'নামাজের সেটিংস';

  @override
  String get prayerAlertsSection => 'সতর্কবার্তা';

  @override
  String get prayerAlertOnTime => 'ওয়াক্ত শুরু হলে সতর্কবার্তা';

  @override
  String get prayerAlertOnTimeHint =>
      'পাঁচ ওয়াক্ত নামাজ; সূর্যোদয়ে কোনো সতর্কবার্তা নেই';

  @override
  String get prayerTryAdhan => 'আজান পরীক্ষা করুন';

  @override
  String get prayerTryAdhanHint =>
      'কয়েক সেকেন্ডের মধ্যে একটি পরীক্ষামূলক সতর্কবার্তা আসবে';

  @override
  String get prayerTryAdhanSent =>
      'কয়েক সেকেন্ডের মধ্যে পরীক্ষামূলক আজান বাজবে';

  @override
  String get prayerExactOn => 'সঠিক সময়ের অ্যালার্ম চালু আছে';

  @override
  String get prayerExactOnHint => 'আজান ঠিক সময়মতো বাজবে';

  @override
  String get prayerExactOff => 'সঠিক সময়ের অ্যালার্ম বন্ধ আছে';

  @override
  String get prayerExactOffHint =>
      'আজান দেরিতে বাজতে পারে। চালু করতে ট্যাপ করুন';

  @override
  String get prayerPerPrayerSection => 'প্রতিটি নামাজের সতর্কবার্তা';

  @override
  String get prayerCalcSection => 'হিসাব';

  @override
  String get prayerAsrTime => 'আসরের সময়';

  @override
  String get prayerAsrHanafiHint => 'হানাফি (ছায়া বস্তুর দ্বিগুণ)';

  @override
  String get prayerAsrStandardHint => 'সাধারণ (ছায়া বস্তুর সমান)';

  @override
  String get prayerAsrStandard => 'সাধারণ';

  @override
  String get prayerAsrHanafi => 'হানাফি';

  @override
  String get prayerAsrStandardShort => 'সাধারণ আসর';

  @override
  String get prayerAsrHanafiShort => 'হানাফি আসর';

  @override
  String get prayerHijriSection => 'হিজরি তারিখ';

  @override
  String get prayerHijriAdjustHint =>
      'আপনার দেশের চাঁদ দেখার সাথে মেলাতে এক বা দুই দিন সমন্বয় করুন';

  @override
  String get prayerHijriMinusDay => 'এক দিন কম';

  @override
  String get prayerHijriPlusDay => 'এক দিন বেশি';

  @override
  String get prayerHomeScreenSection => 'হোম স্ক্রিন';

  @override
  String get prayerAddWidget => 'নামাজের সময়ের উইজেট যোগ করুন';

  @override
  String get prayerAddWidgetHint => 'হোম স্ক্রিনে পরবর্তী নামাজ ও কাউন্টডাউন';

  @override
  String get prayerLocationSection => 'লোকেশন';

  @override
  String get prayerCurrentLocation => 'আপনার বর্তমান লোকেশন';

  @override
  String get prayerUpdateFromCurrent =>
      'আমার বর্তমান লোকেশন থেকে হালনাগাদ করুন';

  @override
  String get prayerPickCity => 'নিজে শহর বেছে নিন';

  @override
  String get prayerMovedTitle => 'মনে হচ্ছে আপনি অন্য জায়গায় আছেন';

  @override
  String get prayerMovedBody =>
      'এখানে নামাজের সময় ও কিবলার দিক সঠিক রাখতে আপনার লোকেশন হালনাগাদ করুন।';

  @override
  String get prayerMovedAction => 'হালনাগাদ করুন';

  @override
  String get prayerLateTitle => 'আজান কয়েক মিনিট দেরিতে বাজতে পারে';

  @override
  String get prayerLateBody =>
      'আজান ঠিক সময়ে বাজাতে “অ্যালার্ম ও রিমাইন্ডার” অনুমতি দিন।';

  @override
  String get prayerLateAction => 'চালু করুন';

  @override
  String get prayerHide => 'লুকান';

  @override
  String prayerHeroSemantics(
      String prayer, String time, int hours, int minutes) {
    return 'পরবর্তী নামাজ $prayer $time-এ, আর $hours ঘণ্টা $minutes মিনিট বাকি';
  }

  @override
  String get prayerTomorrow => 'আগামীকাল';

  @override
  String prayerSince(String prayer, String time) {
    return '$prayer $time থেকে';
  }

  @override
  String prayerElapsed(int pct) {
    return 'সময়ের $pct% পেরিয়ে গেছে';
  }

  @override
  String get prayerAdhanOn => 'আজানের সতর্কবার্তা চালু';

  @override
  String get prayerAdhanOff => 'আজানের সতর্কবার্তা বন্ধ';

  @override
  String get prayerRemaining => 'বাকি';

  @override
  String get prayerSunriseNote => 'শুধু জানার জন্য, নামাজের সময় নয়';

  @override
  String get prayerUpcoming => 'পরবর্তী';

  @override
  String prayerAlertTooltip(String prayer, String mode) {
    return '$prayer-এর সতর্কবার্তা: $mode';
  }

  @override
  String prayerAlertTitle(String prayer) {
    return '$prayer-এর সতর্কবার্তা';
  }

  @override
  String get prayerAlertAllOff =>
      'নামাজের সতর্কবার্তা বন্ধ আছে। এই পছন্দটি কাজ করাতে সেটিংস থেকে চালু করুন।';

  @override
  String get prayerAlertType => 'সতর্কবার্তার ধরন';

  @override
  String get prayerAlertAdhan => 'আজান';

  @override
  String get prayerAlertNotify => 'নোটিফিকেশন';

  @override
  String get prayerAlertOff => 'বন্ধ';

  @override
  String get prayerReminderBefore => 'নামাজের আগে রিমাইন্ডার';

  @override
  String get prayerReminderNone => 'নেই';

  @override
  String prayerMinutesShort(int n) {
    return '$n মিনিট';
  }

  @override
  String get prayerReminderOnly =>
      'শুধু রিমাইন্ডার পাবেন, ওয়াক্ত শুরু হলে কোনো সতর্কবার্তা আসবে না।';

  @override
  String prayerAlertSummaryReminder(String mode, int n) {
    return '$mode · $n মিনিট আগে রিমাইন্ডার';
  }

  @override
  String prayerReminderTitle(int n, String prayer) {
    return '$prayer-এর আর $n মিনিট বাকি';
  }

  @override
  String get prayerIntroTitle => 'আপনার অবস্থান অনুযায়ী সঠিক সময়';

  @override
  String get prayerIntroBody =>
      'নামাজের সময় ও কিবলার দিক নির্ণয়ে আমরা আপনার আনুমানিক লোকেশন ব্যবহার করি। আপনার লোকেশন আপনার ডিভাইসেই থাকে, কোথাও পাঠানো হয় না।';

  @override
  String get prayerUseMyLocation => 'আমার লোকেশন ব্যবহার করুন';

  @override
  String get prayerSearchCity => 'শহর খুঁজুন';

  @override
  String get prayerNoCity => 'এই নামে কোনো শহর নেই';

  @override
  String get adhanName => 'আজান';

  @override
  String get adhanFajr => 'ফজরের আজান';

  @override
  String get adhanTestTitle => 'পরীক্ষামূলক আজান';

  @override
  String get adhanTestBody =>
      'নামাজের সময়ের সতর্কবার্তা এভাবেই আপনার কাছে আসবে';

  @override
  String get notifAdhanChannelDesc => 'প্রতি ওয়াক্ত শুরু হলে সতর্কবার্তা';

  @override
  String get notifStopAdhan => 'আজান বন্ধ করুন';

  @override
  String get notifPrayerNotifyChannel => 'নামাজের সময় (নোটিফিকেশন)';

  @override
  String get notifPrayerNotifyChannelDesc =>
      '“নোটিফিকেশন” হিসেবে সেট করা নামাজের জন্য সাধারণ টোনের নোটিফিকেশন';

  @override
  String get notifReminderChannelDesc =>
      'নামাজের সময়ের কয়েক মিনিট আগে রিমাইন্ডার';

  @override
  String get adhanSoundTitle => 'আজানের শব্দ';

  @override
  String get adhanSoundAllPrayers => 'সব নামাজ';

  @override
  String get adhanSoundFajrHint =>
      'ফজরের আজানে «الصلاة خير من النوم» আছে, তাই এর জন্য আলাদা শব্দ বেছে নিতে পারেন।';

  @override
  String get adhanSoundAllHint => 'প্রতি ওয়াক্ত শুরু হলে আজানের শব্দ।';

  @override
  String get adhanSoundOnPhone => 'আপনার ফোনে';

  @override
  String get adhanSoundSame => 'আজানের মতোই';

  @override
  String get adhanSoundBuiltin => 'মক্কার আজান · আবদুল মালিক আল-মুল্লা';

  @override
  String get adhanSoundBuiltinHint => 'অ্যাপেই আছে, ইন্টারনেট ছাড়াই চলে';

  @override
  String get adhanSoundDefaultTone => 'ডিফল্ট নোটিফিকেশন টোন';

  @override
  String get adhanSoundDefaultToneHint => 'আপনার ফোনের সাধারণ টোন';

  @override
  String get adhanSoundFile => 'আপনার ফোনের একটি ফাইল';

  @override
  String get adhanSoundFileHint => 'আপনার কাছে থাকা যেকোনো অডিও ফাইল বেছে নিন';

  @override
  String get adhanSoundDownloadable => 'একবার ডাউনলোড করার মতো শব্দ';

  @override
  String get adhanSoundCatalogTip =>
      'যেকোনো শব্দে ট্যাপ করলে তা একবার ডাউনলোড হয়ে আজান হিসেবে সেট হবে; এরপর ইন্টারনেট ছাড়াই কাজ করবে। প্লে বোতাম দিয়ে আগে নমুনা শুনে নিতে পারেন।';

  @override
  String get adhanSoundLoadingList => 'শব্দের তালিকা লোড হচ্ছে…';

  @override
  String get adhanSoundListFailed => 'শব্দের তালিকা লোড করা যায়নি';

  @override
  String get adhanSoundListFailedHint =>
      'ইন্টারনেট সংযোগ পরীক্ষা করে আবার চেষ্টা করুন';

  @override
  String get retryAction => 'আবার চেষ্টা করুন';

  @override
  String get adhanSoundComingSoon => 'মুয়াজ্জিনদের কণ্ঠ শীঘ্রই আসছে';

  @override
  String get adhanSoundComingSoonHint =>
      'অ্যাপ আপডেট ছাড়াই এগুলো এখানে দেখা যাবে';

  @override
  String get adhanSoundStopSample => 'নমুনা বন্ধ করুন';

  @override
  String get adhanSoundPlaySample => 'নমুনা শুনুন';

  @override
  String adhanSoundPlaySampleOf(String name) {
    return '$name-এর নমুনা শুনুন';
  }

  @override
  String get adhanSoundFajrVersion => 'ফজরের সংস্করণ';

  @override
  String get adhanSoundSample => 'নমুনা';

  @override
  String get adhanSoundLoading => 'লোড হচ্ছে…';

  @override
  String get adhanSoundDownloaded => 'ডাউনলোড করা শব্দ';

  @override
  String get adhanSoundFailed => 'কিছু একটা সমস্যা হয়েছে, আবার চেষ্টা করুন';

  @override
  String get adhanSoundDenied =>
      'ফোনে শব্দটি বাজানোর জন্য স্টোরেজের অনুমতি প্রয়োজন';

  @override
  String get adhanSoundDownloadStopped =>
      'ডাউনলোড থেমে গেছে। সংযোগ পরীক্ষা করে আবার চেষ্টা করুন';

  @override
  String get adhanSoundTooBig =>
      'ফাইলটি 20 MB-এর চেয়ে বড়, ছোট একটি ফাইল বেছে নিন';

  @override
  String get adhanSoundPreviewFailed =>
      'নমুনা চালানো যায়নি। সংযোগ পরীক্ষা করে আবার চেষ্টা করুন';

  @override
  String adhanSoundSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'এটি এখন ফজরের আজানের শব্দ',
        'other': 'এটি এখন আজানের শব্দ',
      },
    );
    return '$_temp0';
  }

  @override
  String adhanSoundDownloadedSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'ডাউনলোড হয়েছে, এটি এখন ফজরের আজানের শব্দ',
        'other': 'ডাউনলোড হয়েছে, এটি এখন আজানের শব্দ',
      },
    );
    return '$_temp0';
  }

  @override
  String adhanSoundCopiedSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'ফাইলটি অ্যাপে কপি করা হয়েছে এবং এটি এখন ফজরের আজানের শব্দ',
        'other': 'ফাইলটি অ্যাপে কপি করা হয়েছে এবং এটি এখন আজানের শব্দ',
      },
    );
    return '$_temp0';
  }

  @override
  String qiblaAccuracy(String level) {
    return 'কম্পাসের নির্ভুলতা: $level';
  }

  @override
  String get qiblaAccHigh => 'উচ্চ';

  @override
  String get qiblaAccMedium => 'মাঝারি';

  @override
  String get qiblaAccLow => 'নিম্ন';

  @override
  String get qiblaAccUnknown => 'অজানা';

  @override
  String get qiblaCalibrate => 'ক্যালিব্রেট করুন';

  @override
  String get qiblaLowAccuracy => 'কম্পাসের নির্ভুলতা কম, তাই দিক ভুল হতে পারে।';

  @override
  String get qiblaCalibrateTitle => 'কম্পাস ক্যালিব্রেট করুন';

  @override
  String get qiblaCalibrateTip1 => 'ফোনটি বাতাসে 8 আকারে 3 থেকে 4 বার ঘোরান।';

  @override
  String get qiblaCalibrateTip2 =>
      'ধাতব বস্তু, চুম্বক ও চুম্বকযুক্ত কভার থেকে দূরে থাকুন।';

  @override
  String get qiblaCalibrateTip3 =>
      'দিক দেখার সময় ফোনটি মাটির সমান্তরালে সমতল করে ধরুন।';

  @override
  String get qiblaNoSensor =>
      'এই ডিভাইসে কম্পাস সেন্সর নেই, তাই দিক খুঁজে পাওয়ার অন্য উপায়গুলো দেখুন।';

  @override
  String qiblaToward(String dir) {
    return 'প্রকৃত উত্তর থেকে $dir দিকে';
  }

  @override
  String get qiblaBySun => 'সূর্যের সাহায্যে';

  @override
  String get qiblaRight => 'ডানে';

  @override
  String get qiblaLeft => 'বামে';

  @override
  String qiblaSunTurn(String dir, int deg) {
    return 'সূর্যের দিকে মুখ করুন, তারপর প্রায় $deg° $dir ঘুরলে কিবলামুখী হবেন।';
  }

  @override
  String get qiblaSunDown =>
      'এখন সূর্য দেখা যাচ্ছে না। ডিগ্রির হিসাব বা নিকটস্থ মসজিদের মিহরাব ব্যবহার করুন।';

  @override
  String get qiblaAroundYou => 'আপনার আশেপাশে';

  @override
  String get qiblaMihrab => 'কাছের যেকোনো মসজিদের মিহরাব কিবলার দিকে থাকে।';

  @override
  String get qiblaReading => 'কম্পাস পড়া হচ্ছে…';

  @override
  String qiblaTurn(String dir, int deg) {
    return '$dir $deg° ঘুরুন';
  }

  @override
  String get qiblaYourHeading => 'আপনার দিক';

  @override
  String get qiblaDeclination => 'চৌম্বকীয় বিচ্যুতি';

  @override
  String get qiblaFooter =>
      'কিবলা প্রকৃত উত্তর থেকে মাপা হয়। ফোনটি সমতল করে এবং ধাতু ও চুম্বক থেকে দূরে ধরুন।';

  @override
  String get qiblaDirN => 'উত্তর';

  @override
  String get qiblaDirNE => 'উত্তর-পূর্ব';

  @override
  String get qiblaDirE => 'পূর্ব';

  @override
  String get qiblaDirSE => 'দক্ষিণ-পূর্ব';

  @override
  String get qiblaDirS => 'দক্ষিণ';

  @override
  String get qiblaDirSW => 'দক্ষিণ-পশ্চিম';

  @override
  String get qiblaDirW => 'পশ্চিম';

  @override
  String get qiblaDirNW => 'উত্তর-পশ্চিম';

  @override
  String readerJuzLabel(String n) {
    return 'পারা $n';
  }

  @override
  String readerHizbLabel(String n) {
    return 'হিজব $n';
  }

  @override
  String readerHizbQuarter(String n) {
    return '¼ হিজব $n';
  }

  @override
  String readerHizbHalf(String n) {
    return '½ হিজব $n';
  }

  @override
  String readerHizbThreeQuarters(String n) {
    return '¾ হিজব $n';
  }

  @override
  String get readerPrevSura => 'আগের সূরা';

  @override
  String get readerNextSura => 'পরের সূরা';

  @override
  String get readerMore => 'আরও';

  @override
  String get readerFontSize => 'ফন্টের আকার';

  @override
  String readerCancelDownloadPct(String pct) {
    return 'ডাউনলোড বাতিল করুন ($pct%)';
  }

  @override
  String get readerSuraDownloaded => 'সূরা ডাউনলোড হয়েছে';

  @override
  String get readerDownloadSura => 'সূরা ডাউনলোড করুন';

  @override
  String get readerRecitationSettings => 'তিলাওয়াতের সেটিংস';

  @override
  String get readerPlayAyah => 'আয়াত শুনুন';

  @override
  String get readerPlayFromAyah => 'এই আয়াত থেকে শুনুন';

  @override
  String get readerTafsir => 'তাফসীর';

  @override
  String get readerWordMeanings => 'শব্দার্থ';

  @override
  String get readerShareAyah => 'আয়াত শেয়ার করুন';

  @override
  String get readerAyahOptions => 'আয়াতের অপশন';

  @override
  String get readerSajdaMark => 'সিজদা';

  @override
  String get audioAyahLoadFailed =>
      'আয়াত লোড করা যায়নি। ইন্টারনেট সংযোগ পরীক্ষা করুন অথবা সূরাটি ডাউনলোড করুন।';

  @override
  String get prayerAutoLocation => 'স্বয়ংক্রিয় লোকেশন';

  @override
  String get prayerAutoLocationOn => 'আপনার অবস্থান অনুসরণ করে';

  @override
  String get prayerAutoLocationOff =>
      'আপনার শহরগুলোর একটি বেছে নিন, অথবা নতুন যোগ করুন';

  @override
  String get prayerAddCity => 'শহর যোগ করুন';

  @override
  String get prayerRemoveCity => 'শহর সরিয়ে দিন';

  @override
  String get readerModeTipTitle => 'পড়ার তিনটি উপায়';

  @override
  String get readerModeTipBody =>
      'এই বোতামটি আয়াত কার্ড, একটানা লেখা এবং ছাপা মুসহাফের পৃষ্ঠার মধ্যে পরিবর্তন করে।';

  @override
  String get readerModeTipOk => 'বুঝেছি';

  @override
  String get ramadanMode => 'রমজান মোড';

  @override
  String get ramadanModeAuto => 'স্বয়ংক্রিয়';

  @override
  String get ramadanModeOn => 'চালু';

  @override
  String get ramadanModeOff => 'বন্ধ';

  @override
  String get ramadanModeHint =>
      'স্বয়ংক্রিয়: হিজরি তারিখ অনুযায়ী রমজানে দেখা যাবে। চালু: যেকোনো সময় দেখে নিন।';

  @override
  String get ramadanKareem => 'রমজান কারীম';

  @override
  String ramadanTodayDay(String day) {
    return 'রমজানের $dayতম দিন';
  }

  @override
  String ramadanStartsOn(String date) {
    return 'রমজান শুরু $date';
  }

  @override
  String get ramadanUntilIftar => 'ইফতার পর্যন্ত';

  @override
  String get ramadanUntilImsak => 'সাহরির শেষ সময় পর্যন্ত';

  @override
  String get ramadanImsak => 'সাহরির শেষ';

  @override
  String get ramadanIftar => 'ইফতার';

  @override
  String get ramadanIftarDuaTitle => 'ইফতারের দোয়া';

  @override
  String get ramadanIftarDuaMeaning =>
      '“পিপাসা দূর হয়েছে, শিরাগুলো সিক্ত হয়েছে এবং ইনশাআল্লাহ সওয়াব নির্ধারিত হয়েছে।” (আবু দাউদ)';

  @override
  String get ramadanKhatmaTitle => 'রমজানে কুরআন খতম করুন';

  @override
  String ramadanKhatmaPitch(String days, String pages) {
    return '$days দিন • দিনে $pages পৃষ্ঠা';
  }

  @override
  String get ramadanKhatmaStart => 'শুরু করুন';

  @override
  String get ramadanImsakiya => 'রমজানের সময়সূচি';

  @override
  String ramadanImsakiyaTitle(String year) {
    return 'রমজান $year হিজরির সময়সূচি';
  }

  @override
  String get ramadanNoLocation =>
      'সাহরি ও ইফতারের সময় দেখতে নামাজের সময় স্ক্রিনে আপনার লোকেশন সেট করুন।';

  @override
  String get ramadanOpenPrayer => 'নামাজের সময় খুলুন';

  @override
  String get ramadanDayCol => 'দিন';

  @override
  String get ramadanImsakBefore => 'ফজরের আগে সাহরির শেষ সময়';

  @override
  String get ramadanSuhoorAlert => 'সাহরির রিমাইন্ডার';

  @override
  String ramadanSuhoorAlertHint(String m) {
    return 'সাহরির শেষ সময়ের $m মিনিট আগে, শুধু রমজানে';
  }

  @override
  String get ramadanIftarAlert => 'ইফতারের সতর্কবার্তা';

  @override
  String get ramadanIftarAlertHint => 'মাগরিবের সময়, শুধু রমজানে';

  @override
  String get ramadanSuhoorNotifTitle => 'সাহরি';

  @override
  String ramadanSuhoorNotifBody(String m) {
    return 'সাহরির শেষ সময়ের আর $m মিনিট বাকি। সাহরি খান, কারণ সাহরিতে বরকত রয়েছে।';
  }

  @override
  String get ramadanIftarNotifTitle => 'ইফতারের সময় হয়েছে';

  @override
  String get ramadanIftarNotifBody =>
      'পিপাসা দূর হয়েছে, শিরাগুলো সিক্ত হয়েছে এবং ইনশাআল্লাহ সওয়াব নির্ধারিত হয়েছে।';

  @override
  String get backupTitle => 'ব্যাকআপ';

  @override
  String get backupHint =>
      'আপনার বুকমার্ক, খতম, হিফজ, পড়ার অবস্থান ও সেটিংস একটি ফাইলে সংরক্ষণ করুন, যাতে নতুন ফোনে বা পুনরায় ইনস্টলের পর ফিরিয়ে আনা যায়।';

  @override
  String get backupExport => 'ব্যাকআপ এক্সপোর্ট করুন';

  @override
  String get backupExportHint =>
      'ফাইলটি Files, iCloud Drive বা Google Drive-এ সংরক্ষণ করুন, অথবা নিজেকে পাঠিয়ে দিন';

  @override
  String get backupRestore => 'ফাইল থেকে পুনরুদ্ধার করুন';

  @override
  String get backupRestoreHint =>
      'ফাইলের ডেটা এই ফোনে আপনার বর্তমান ডেটার জায়গা নেবে';

  @override
  String get backupExportFailed => 'ব্যাকআপ এক্সপোর্ট করা যায়নি।';

  @override
  String get backupInvalid => 'এই ফাইলটি এই অ্যাপের ব্যাকআপ নয়।';

  @override
  String get backupTooNew =>
      'এই ব্যাকআপটি অ্যাপের নতুন সংস্করণে তৈরি। অ্যাপ আপডেট করে আবার চেষ্টা করুন।';

  @override
  String get backupConfirmTitle => 'এই ব্যাকআপ পুনরুদ্ধার করবেন?';

  @override
  String backupConfirmBody(
      DateTime date, int bookmarks, int cards, int days, int settings) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString তারিখের ব্যাকআপ\n\nবুকমার্ক: $bookmarks\nমুখস্থ আয়াত: $cards\nতিলাওয়াতের দিন: $days\nসেটিংস: $settings\n\nএটি এই ফোনে আপনার বর্তমান ডেটার জায়গা নেবে। এটি ফিরিয়ে আনা যাবে না।';
  }

  @override
  String get backupConfirmAction => 'পুনরুদ্ধার করুন';

  @override
  String get backupRestored => 'আপনার ডেটা পুনরুদ্ধার হয়েছে।';

  @override
  String get backupRestoreFailed =>
      'পুনরুদ্ধার ব্যর্থ হয়েছে; আপনার ডেটা পরিবর্তন হয়নি।';

  @override
  String get homeQuickAzkar => 'আজকার';

  @override
  String get azkarTitle => 'আজকার';

  @override
  String get azkarMorning => 'সকালের আজকার';

  @override
  String get azkarEvening => 'সন্ধ্যার আজকার';

  @override
  String get azkarAfterPrayer => 'নামাজের পর';

  @override
  String get azkarSleep => 'ঘুমানোর আগে';

  @override
  String azkarProgress(String done, String total) {
    return '$total-এর মধ্যে $done';
  }

  @override
  String azkarRepeat(String count) {
    return 'পুনরাবৃত্তি: $count';
  }

  @override
  String get azkarTapHint => 'গুনতে জিকিরে ট্যাপ করুন';

  @override
  String get azkarAllDone => 'সব সম্পন্ন। আল্লাহ আপনার কাছ থেকে কবুল করুন';

  @override
  String get azkarRemindersTitle => 'আজকারের রিমাইন্ডার';

  @override
  String get azkarMorningReminder => 'সকালের আজকারের রিমাইন্ডার';

  @override
  String get azkarEveningReminder => 'সন্ধ্যার আজকারের রিমাইন্ডার';

  @override
  String get azkarReminderTime => 'রিমাইন্ডারের সময়';

  @override
  String get azkarReminderBody =>
      'আজকারের সময় হয়েছে: আল্লাহর জিকিরে কয়েকটি মিনিট';

  @override
  String get salawatReminder => 'দরুদের রিমাইন্ডার';

  @override
  String get salawatHint =>
      'নবী ﷺ-এর ওপর দরুদ পাঠের জন্য দিনজুড়ে কোমল রিমাইন্ডার';

  @override
  String get salawatEvery => 'প্রতি';

  @override
  String salawatMinutes(String n) {
    return '$n মিনিট';
  }

  @override
  String get salawatHour => '1 ঘণ্টা';

  @override
  String get salawatTwoHours => '2 ঘণ্টা';

  @override
  String get salawatFrom => 'থেকে';

  @override
  String get salawatTo => 'পর্যন্ত';

  @override
  String get salawatSilent => 'ফোন সাইলেন্ট থাকলেও বাজবে';

  @override
  String get salawatSilentHint =>
      'অ্যালার্মের ভলিউমে বাজে, তাই সাইলেন্ট মোডেও শোনা যাবে';

  @override
  String get salawatSilentChannel => 'দরুদ (সাইলেন্টেও)';

  @override
  String get notifAzkarChannel => 'আজকারের রিমাইন্ডার';

  @override
  String get notifSalawatChannel => 'নবী ﷺ-এর ওপর দরুদ';

  @override
  String get notifNewsChannel => 'বিশেষ দিন ও খবর';

  @override
  String get readerModeChoose => 'পড়ার ধরন';

  @override
  String get readerModeCards => 'আয়াত কার্ড';

  @override
  String get readerModeFlow => 'একটানা লেখা';

  @override
  String get readerModeMushaf => 'মুসহাফের পৃষ্ঠা';

  @override
  String get mushafOffline =>
      'এই পৃষ্ঠাটি লোড করা যায়নি। মুসহাফের পৃষ্ঠাগুলো প্রথমবার ডাউনলোড হয়ে পরে সংরক্ষিত থাকে। সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।';

  @override
  String mushafDownloadAll(String size) {
    return 'পুরো মুসহাফ ডাউনলোড করুন ($size)';
  }

  @override
  String mushafDelete(String size) {
    return 'সংরক্ষিত মুসহাফ মুছুন ($size)';
  }

  @override
  String get mushafDeleteTitle => 'সংরক্ষিত মুসহাফের পৃষ্ঠাগুলো মুছবেন?';

  @override
  String mushafDeleteBody(String size) {
    return '$size মুছে যাবে। পড়ার সময় পৃষ্ঠাগুলো আবার ডাউনলোড হবে।';
  }

  @override
  String a11yAyah(String sura, String n) {
    return '$sura, আয়াত $n';
  }

  @override
  String a11yAyahOptionsFor(String sura, String n) {
    return '$sura, আয়াত $n-এর অপশন';
  }

  @override
  String get a11yPlay => 'চালান';

  @override
  String get a11yPause => 'বিরতি';

  @override
  String a11yRemaining(String n) {
    return 'বাকি $n';
  }

  @override
  String get a11yCount => 'গণনা করুন';

  @override
  String get a11yCorrect => 'সঠিক উত্তর';

  @override
  String get a11yWrong => 'ভুল উত্তর';

  @override
  String reciteSetupTitle(String sura) {
    return '$sura শোনান';
  }

  @override
  String get reciteHowTitle => 'কীভাবে শোনাবেন?';

  @override
  String get reciteModeMemoryTitle => 'মুখস্থ থেকে';

  @override
  String get reciteModeMemorySub => 'আপনি পড়বেন, আমরা শব্দে শব্দে অনুসরণ করব';

  @override
  String get reciteModeTalqeenTitle => 'শায়খের পরে';

  @override
  String get reciteModeTalqeenSub => 'শায়খ পড়বেন, আপনি পুনরাবৃত্তি করবেন';

  @override
  String get reciteAyatTitle => 'আয়াত';

  @override
  String get reciteFromAyah => 'আয়াত থেকে';

  @override
  String get reciteToAyah => 'আয়াত পর্যন্ত';

  @override
  String get reciteWholeSura => 'পুরো সূরা';

  @override
  String reciteAyatRange(String from, String to) {
    return 'আয়াত $from–$to';
  }

  @override
  String get reciteRoundsTitle => 'কতবার?';

  @override
  String reciteRounds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n বার',
      one: 'একবার',
    );
    return '$_temp0';
  }

  @override
  String get reciteMoreSettings => 'আরও সেটিংস';

  @override
  String get reciteGo => 'শুরু করুন';

  @override
  String reciteLess(String label) {
    return '$label কমান';
  }

  @override
  String reciteMore(String label) {
    return '$label বাড়ান';
  }

  @override
  String get reciteTypeNumber => 'সংখ্যা লিখতে ট্যাপ করুন';

  @override
  String reciteAyahN(String n) {
    return 'আয়াত $n';
  }

  @override
  String reciteRoundOf(String n, String total) {
    return '$total এর মধ্যে $n নম্বর বার';
  }

  @override
  String get hifzHeroTitle => 'কণ্ঠে শোনান';

  @override
  String get hifzHeroSub => 'সূরা ও আয়াত বাছুন, তারপর শুরু করুন';

  @override
  String get firstRunLocationTitle => 'আপনার এলাকার নামাজের সময়';

  @override
  String get firstRunLocationBody =>
      'আপনার শহরের নামাজের সময় ও কিবলার দিক হিসাব করতে আমাদের আপনার লোকেশন দরকার। আপনার লোকেশন কারও সাথে শেয়ার করা হয় না।';

  @override
  String get firstRunExactTitle => 'ঠিক সময়ে আজান';

  @override
  String get firstRunExactBody =>
      'আজান যেন ঠিক মিনিটে বাজে, সেজন্য পরের পাতায় অ্যাপটিকে “অ্যালার্ম ও রিমাইন্ডার” অনুমতি দিন।';

  @override
  String get firstRunAllow => 'অনুমতি দিন';

  @override
  String get firstRunSkip => 'এড়িয়ে যান';

  @override
  String get notifPromptTitle => 'নোটিফিকেশন বন্ধ';

  @override
  String get notifPromptBody =>
      'নোটিফিকেশন বন্ধ থাকলে আজান, দরুদ ও জিকিরের রিমাইন্ডার আপনার কাছে পৌঁছাবে না। সময়মতো পেতে সেটিংস থেকে চালু করুন।';

  @override
  String get notifPromptOpen => 'সেটিংস খুলুন';

  @override
  String get notifPromptLater => 'পরে মনে করিয়ে দিন';

  @override
  String get notifPromptNever => 'আর মনে করাবেন না';

  @override
  String get readerGoTo => 'পারা বা পৃষ্ঠায় যান';

  @override
  String get goToJuzTab => 'পারা';

  @override
  String get goToHizbTab => 'হিজব';

  @override
  String get goToPageTab => 'পৃষ্ঠা';

  @override
  String get goToPageHint => 'পৃষ্ঠা নম্বর, ১ থেকে ৬০৪';

  @override
  String get goToOpen => 'খুলুন';

  @override
  String get tafsirDownload => 'অফলাইনে পড়ার জন্য পুরো তাফসির ডাউনলোড করুন';

  @override
  String get tafsirDownloaded => 'অফলাইনে উপলব্ধ';

  @override
  String tafsirDownloading(String pct) {
    return 'ডাউনলোড হচ্ছে $pct% — বাতিল করতে চাপুন';
  }

  @override
  String get hifzRecite => 'মুখস্থ পড়ুন';

  @override
  String get hifzListeningTap => 'শুনছি… শেষ হলে চাপুন';

  @override
  String hifzHeardScore(String ok, String total) {
    return '$totalটির মধ্যে $okটি শব্দ সঠিক — প্রস্তাবিত গ্রেড চিহ্নিত';
  }

  @override
  String get azkarWaking => 'ঘুম থেকে জাগার জিকির';

  @override
  String get azkarHome => 'ঘর থেকে বের হওয়া ও প্রবেশ';

  @override
  String get azkarFood => 'খাবারের জিকির';

  @override
  String get azkarTravel => 'সফরের জিকির';

  @override
  String get azkarIstikhara => 'ইস্তিখারার দোয়া';

  @override
  String get azkarRuqyah => 'রুকইয়াহ';

  @override
  String get azkarAfterPrayerReminder => 'নামাজের পরের জিকিরের রিমাইন্ডার';

  @override
  String get azkarAfterPrayerReminderHint => 'প্রতিটি আজানের দশ মিনিট পর';

  @override
  String get azkarAfterPrayerBody => 'নামাজের পরের জিকির ভুলবেন না';

  @override
  String get seerahArabicOnly => 'লাইব্রেরিটি আপাতত আরবিতে; অনুবাদ আসছে।';

  @override
  String widgetWird(String from, String to) {
    return 'আজকের অংশ: পৃষ্ঠা $from - $to';
  }

  @override
  String get statsWeekGoal => 'সাপ্তাহিক লক্ষ্য';

  @override
  String get statsWeekGoalSet =>
      'প্রতি সপ্তাহে কত আয়াত পড়বেন ঠিক করতে ট্যাপ করুন';

  @override
  String statsWeekGoalProgress(String done, String goal) {
    return 'গত ৭ দিনে $goalটির মধ্যে $doneটি আয়াত';
  }

  @override
  String get statsGoalOff => 'কোনো লক্ষ্য নেই';

  @override
  String get statsHifzSettled => 'মুখস্থে পাকা আয়াত';

  @override
  String get statsListening => 'শোনার সময়';

  @override
  String statsHoursMinutes(String h, String m) {
    return '$h ঘ $m মি';
  }
}
