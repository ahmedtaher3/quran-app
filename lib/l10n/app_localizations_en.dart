// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String tafsirGrouped(String keys) {
    return 'This ayah is explained together with ayahs $keys.';
  }

  @override
  String get tafsirNone => 'No tafsir available yet';

  @override
  String tafsirAyah(int n) {
    return 'Ayah $n';
  }

  @override
  String tafsirOf(String name) {
    return 'Tafsir $name';
  }

  @override
  String get tafsirSmaller => 'Smaller text';

  @override
  String get tafsirBigger => 'Larger text';

  @override
  String get tafsirLoadFailed =>
      'Couldn\'t load the tafsir. Check your internet connection.';

  @override
  String get tafsirRetry => 'Try again';

  @override
  String get tafsirCopy => 'Copy';

  @override
  String get tafsirCopied => 'Copied';

  @override
  String get translationTitle => 'Translation';

  @override
  String get translationOffline =>
      'The translation needs an internet connection the first time.';

  @override
  String get wordsTitle => 'Words of the ayah';

  @override
  String get wordsHint => 'Tap a word to hear it and see its meaning';

  @override
  String get wordsSpecial => 'Notable word';

  @override
  String get wordsGotIt => 'Got it';

  @override
  String get wordsClose => 'Close';

  @override
  String get wordsMeaning => 'Meaning';

  @override
  String get widgetNext => 'Next prayer';

  @override
  String get widgetIn => 'in';

  @override
  String get widgetOpenApp => 'Open the app to update prayer times';

  @override
  String get widgetPrayerNames => 'Fajr,Dhuhr,Asr,Maghrib,Isha';

  @override
  String get appTitle => 'Path to Quran';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageDevice => 'Device language';

  @override
  String get audioChannelName => 'Quran recitation';

  @override
  String get khatmaTitle => 'Khatm & daily reading';

  @override
  String get khatmaReminderTitle => 'Your daily reading';

  @override
  String khatmaReminderBody(int n) {
    return 'Time for your Quran reading: $n pages are waiting';
  }

  @override
  String get khatmaFinishedTitle =>
      'Congratulations! You\'ve completed the Quran';

  @override
  String get khatmaFinishedDua =>
      'O Allah, have mercy on me through the Quran, and make it my guide, a light, guidance and mercy';

  @override
  String get khatmaAmeen => 'Ameen';

  @override
  String get khatmaCancel => 'Cancel khatm';

  @override
  String get khatmaCancelConfirm =>
      'Your progress in this khatm will be deleted. Are you sure?';

  @override
  String get khatmaGoBack => 'Go back';

  @override
  String get khatmaReminderTime => 'Reminder time';

  @override
  String get khatmaChangeReminderTime => 'Change reminder time';

  @override
  String get khatmaReminderOff => 'Turn off reminder';

  @override
  String khatmaBehind(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pages behind schedule',
      one: '1 page behind schedule',
    );
    return '$_temp0';
  }

  @override
  String khatmaAhead(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pages ahead of schedule',
      one: '1 page ahead of schedule',
    );
    return '$_temp0';
  }

  @override
  String get khatmaOnTrack => 'Right on schedule';

  @override
  String khatmaInDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Khatm in $n days',
      one: 'Khatm in 1 day',
    );
    return '$_temp0';
  }

  @override
  String khatmaDayOf(int day, int total) {
    return 'Day $day of $total';
  }

  @override
  String khatmaPagesOf(int done, int total) {
    return '$done of $total pages';
  }

  @override
  String khatmaDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String get khatmaNextWird => 'Next reading';

  @override
  String get khatmaTodayWird => 'Today\'s reading';

  @override
  String khatmaPageRange(int from, int to) {
    return 'Pages $from - $to';
  }

  @override
  String get khatmaDoneToday =>
      'You\'ve finished today\'s reading, may Allah bless you';

  @override
  String get khatmaFrom => 'From';

  @override
  String get khatmaTo => 'To';

  @override
  String khatmaEdgeAyah(String sura, int n) {
    return '$sura • Ayah $n';
  }

  @override
  String get khatmaStartReading => 'Start reading';

  @override
  String get khatmaCompleteWird => 'I finished today\'s reading';

  @override
  String get khatmaNoReminder => 'No daily reminder';

  @override
  String khatmaReminderAt(String time) {
    return 'Daily reminder at $time';
  }

  @override
  String khatmaCompletedCount(int n) {
    return 'Completed khatms: $n';
  }

  @override
  String get khatmaStartNew => 'Start a new khatm';

  @override
  String get khatmaSetupHint =>
      'Choose a duration and we\'ll split the Quran into daily readings';

  @override
  String khatmaCompletedBefore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You\'ve completed the Quran $n times before',
      one: 'You\'ve completed the Quran once before',
    );
    return '$_temp0';
  }

  @override
  String khatmaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String khatmaPagesPerDay(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'About $n pages a day',
      one: 'About 1 page a day',
    );
    return '$_temp0';
  }

  @override
  String get khatmaDailyReminder => 'Daily reminder';

  @override
  String get khatmaChangeTime => 'Change time';

  @override
  String get khatmaStart => 'Start khatm';

  @override
  String get khatmaOpen => 'Open';

  @override
  String get khatmaOpenTitle => 'Open khatm';

  @override
  String get khatmaOpenHint =>
      'Read at your own pace with no end date; your place is kept';

  @override
  String get khatmaReminderBodyOpen => 'Your Quran reading is waiting';

  @override
  String khatmaFromPage(int n) {
    return 'From page $n';
  }

  @override
  String get hijriTitle => 'Hijri calendar';

  @override
  String get hijriToday => 'Today';

  @override
  String hijriDate(int day, String month, int year) {
    return '$day $month $year AH';
  }

  @override
  String hijriGregorianDate(String date) {
    return '$date';
  }

  @override
  String get hijriMonth1 => 'Muharram';

  @override
  String get hijriMonth2 => 'Safar';

  @override
  String get hijriMonth3 => 'Rabi\' al-Awwal';

  @override
  String get hijriMonth4 => 'Rabi\' al-Thani';

  @override
  String get hijriMonth5 => 'Jumada al-Ula';

  @override
  String get hijriMonth6 => 'Jumada al-Akhirah';

  @override
  String get hijriMonth7 => 'Rajab';

  @override
  String get hijriMonth8 => 'Sha\'ban';

  @override
  String get hijriMonth9 => 'Ramadan';

  @override
  String get hijriMonth10 => 'Shawwal';

  @override
  String get hijriMonth11 => 'Dhu al-Qa\'dah';

  @override
  String get hijriMonth12 => 'Dhu al-Hijjah';

  @override
  String get hijriGregorianMonth1 => 'January';

  @override
  String get hijriGregorianMonth2 => 'February';

  @override
  String get hijriGregorianMonth3 => 'March';

  @override
  String get hijriGregorianMonth4 => 'April';

  @override
  String get hijriGregorianMonth5 => 'May';

  @override
  String get hijriGregorianMonth6 => 'June';

  @override
  String get hijriGregorianMonth7 => 'July';

  @override
  String get hijriGregorianMonth8 => 'August';

  @override
  String get hijriGregorianMonth9 => 'September';

  @override
  String get hijriGregorianMonth10 => 'October';

  @override
  String get hijriGregorianMonth11 => 'November';

  @override
  String get hijriGregorianMonth12 => 'December';

  @override
  String get hijriWeekday1 => 'Monday';

  @override
  String get hijriWeekday2 => 'Tuesday';

  @override
  String get hijriWeekday3 => 'Wednesday';

  @override
  String get hijriWeekday4 => 'Thursday';

  @override
  String get hijriWeekday5 => 'Friday';

  @override
  String get hijriWeekday6 => 'Saturday';

  @override
  String get hijriWeekday7 => 'Sunday';

  @override
  String get hijriShortSat => 'Sat';

  @override
  String get hijriShortSun => 'Sun';

  @override
  String get hijriShortMon => 'Mon';

  @override
  String get hijriShortTue => 'Tue';

  @override
  String get hijriShortWed => 'Wed';

  @override
  String get hijriShortThu => 'Thu';

  @override
  String get hijriShortFri => 'Fri';

  @override
  String get hijriOccasionNewYear => 'Islamic New Year';

  @override
  String get hijriOccasionAshura => 'Day of Ashura';

  @override
  String get hijriOccasionMawlid => 'Mawlid an-Nabi';

  @override
  String get hijriOccasionIsraMiraj => 'Isra and Mi\'raj';

  @override
  String get hijriOccasionMidShaban => 'Mid-Sha\'ban night';

  @override
  String get hijriOccasionRamadanStart => 'First of Ramadan';

  @override
  String get hijriOccasionQadr => 'Laylat al-Qadr (most likely)';

  @override
  String get hijriOccasionFitr => 'Eid al-Fitr';

  @override
  String get hijriOccasionArafah => 'Day of Arafah';

  @override
  String get hijriOccasionAdha => 'Eid al-Adha';

  @override
  String get prayerFajr => 'Fajr';

  @override
  String get prayerSunrise => 'Sunrise';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isha';

  @override
  String get prayerMethodEgyptian => 'Egyptian General Authority of Survey';

  @override
  String get prayerMethodUmmAlQura => 'Umm al-Qura (Makkah)';

  @override
  String get prayerMethodMwl => 'Muslim World League';

  @override
  String get prayerMethodSingapore => 'Singapore, Malaysia, Indonesia';

  @override
  String get prayerMethodKarachi => 'University of Islamic Sciences, Karachi';

  @override
  String get prayerMethodDubai => 'Dubai';

  @override
  String get prayerMethodKuwait => 'Kuwait';

  @override
  String get prayerMethodQatar => 'Qatar';

  @override
  String get prayerMethodTurkey => 'Turkey';

  @override
  String get prayerMethodNorthAmerica => 'North America';

  @override
  String get prayerLocationOff =>
      'Location services are off. Turn them on in device settings';

  @override
  String get prayerLocationPermission =>
      'We need location permission to calculate prayer times and the Qibla direction';

  @override
  String get prayerLocationFailed =>
      'Couldn\'t find your location right now. Try again';

  @override
  String prayerSoonTitle(String prayer) {
    return '$prayer in 5 minutes';
  }

  @override
  String get prayerSoonBody => 'Get ready and make wudu';

  @override
  String prayerNowTitle(String prayer) {
    return 'It\'s time for $prayer';
  }

  @override
  String get prayerNowBody => 'Come to prayer, come to success';

  @override
  String get prayerTitle => 'Prayer times';

  @override
  String get prayerUpdateLocation => 'Update location';

  @override
  String get prayerTabTimes => 'Times';

  @override
  String get prayerTabQibla => 'Qibla';

  @override
  String get prayerLocating => 'Finding your location…';

  @override
  String get prayerTryAgain => 'Try again';

  @override
  String get prayerNotifySwitch =>
      'Alert 5 minutes before each prayer and when it begins';

  @override
  String get prayerTryNotification => 'Preview the notification';

  @override
  String get prayerCalcMethod => 'Calculation method';

  @override
  String get prayerHanafiAsr => 'Asr by the Hanafi school';

  @override
  String get prayerQiblaAligned => 'You\'re facing the Qibla ✓';

  @override
  String get prayerQiblaTurn =>
      'Turn the phone until the arrow points to the Kaaba';

  @override
  String prayerNoCompass(String deg) {
    return 'No compass on this device. The Qibla is $deg° from north';
  }

  @override
  String prayerQiblaBearing(String deg) {
    return 'Qibla direction: $deg° from true north';
  }

  @override
  String prayerHeading(String deg) {
    return 'Phone heading: $deg°';
  }

  @override
  String get prayerCalibrate =>
      'For accuracy, keep the phone away from metal and magnets, and move it in a figure 8 to calibrate the compass';

  @override
  String get prayerDialNorth => 'N';

  @override
  String get prayerDialEast => 'E';

  @override
  String get prayerDialSouth => 'S';

  @override
  String get prayerDialWest => 'W';

  @override
  String prayerNext(String prayer) {
    return 'Next prayer: $prayer';
  }

  @override
  String get prayerRowNoLocation =>
      'Set your location for prayer times and the Qibla';

  @override
  String get prayerRowNoLocationHint =>
      'Tap here to use your location or pick your city';

  @override
  String get prayerRowRefresh => 'Update location and times';

  @override
  String get notifChannelDaily => 'Daily reminders';

  @override
  String get notifChannelPrayer => 'Prayer times';

  @override
  String get notifChannelDailyAyah => 'Ayah of the day';

  @override
  String dailyAyahTitle(String sura, int n) {
    return 'Ayah of the day • $sura $n';
  }

  @override
  String audioVerseTitle(String sura, String ayah) {
    return '$sura - Ayah $ayah';
  }

  @override
  String audioSuraNumber(String n) {
    return 'Surah $n';
  }

  @override
  String get audioReciterAlafasy => 'Mishary Alafasy';

  @override
  String get audioReciterAbdulBasitMurattal => 'Abdul Basit (Murattal)';

  @override
  String get audioReciterHusary => 'Mahmoud Khalil Al-Husary';

  @override
  String get audioReciterHusaryMujawwad => 'Al-Husary (Mujawwad)';

  @override
  String get audioReciterMinshawi => 'Mohamed Siddiq Al-Minshawi';

  @override
  String get audioReciterMinshawiMujawwad => 'Al-Minshawi (Mujawwad)';

  @override
  String get audioReciterSudais => 'Abdul Rahman Al-Sudais';

  @override
  String get audioReciterShuraim => 'Saud Al-Shuraim';

  @override
  String get audioReciterMuaiqly => 'Maher Al-Muaiqly';

  @override
  String get audioReciterShatri => 'Abu Bakr Al-Shatri';

  @override
  String get audioReciterAjamy => 'Ahmed Al-Ajmi';

  @override
  String get audioReciterHudhaify => 'Ali Al-Hudhaify';

  @override
  String get audioReciterAyyoub => 'Muhammad Ayyub';

  @override
  String get audioReciterJibreel => 'Muhammad Jibreel';

  @override
  String get audioReciterBasfar => 'Abdullah Basfar';

  @override
  String get audioReciterRifai => 'Hani Ar-Rifai';

  @override
  String get audioReciterHusaryTeacher => 'Al-Husary (Teacher)';

  @override
  String get audioReciterMinshawiKids => 'Al-Minshawi (Teacher with children)';

  @override
  String get audioReciterSowaid => 'Ayman Suwaid (Teaching)';

  @override
  String get playerDefaultTitle => 'Ayah recitation';

  @override
  String get playerSpeed => 'Recitation speed';

  @override
  String get playerRepeatEach => 'Repeat each ayah';

  @override
  String playerTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n times',
      one: 'Once',
    );
    return '$_temp0';
  }

  @override
  String get playerLoopRange => 'Repeat the whole passage';

  @override
  String get playerLoopRangeHint =>
      'Start over from the beginning when finished';

  @override
  String get playerReciter => 'Reciter';

  @override
  String get playerDownloadsHint => 'Listen offline';

  @override
  String get playerPlaySequential => 'Play on from this ayah';

  @override
  String get playerPrevious => 'Previous ayah';

  @override
  String get playerNext => 'Next ayah';

  @override
  String get downloadsTitle => 'Downloads';

  @override
  String downloadsFailedSura(String sura) {
    return 'Couldn\'t download $sura. Check your internet connection.';
  }

  @override
  String get downloadsFailed =>
      'Download failed. Check your internet connection.';

  @override
  String get downloadsDeleteAllTitle => 'Delete all downloads';

  @override
  String downloadsDeleteAllBody(String size) {
    return '$size of audio files will be deleted.';
  }

  @override
  String get downloadsKeep => 'Cancel';

  @override
  String get downloadsDelete => 'Delete';

  @override
  String get downloadsDeleteAll => 'Delete all';

  @override
  String downloadsReciter(String name) {
    return 'Reciter: $name';
  }

  @override
  String downloadsUsedSpace(String size) {
    return 'Storage used: $size';
  }

  @override
  String get downloadsCancel => 'Cancel';

  @override
  String get downloadsDownload => 'Download';

  @override
  String get downloadsComplete => 'Fully downloaded';

  @override
  String downloadsPartial(String done, String total) {
    return '$done of $total ayahs';
  }

  @override
  String downloadsAyahs(String n) {
    return '$n ayahs';
  }

  @override
  String get downloadsCancelSura => 'Cancel download';

  @override
  String get downloadsSuraOffline => 'Download surah to listen offline';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsMode => 'Theme';

  @override
  String get settingsThemeSystem => 'Auto';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsThemeSepia => 'Sepia';

  @override
  String get settingsQuranFont => 'Mushaf font';

  @override
  String get settingsWordSpacing => 'Space between words';

  @override
  String settingsFontSize(String size) {
    return 'Font size: $size';
  }

  @override
  String get settingsFontHafs => 'Hafs';

  @override
  String get settingsFontMajeed => 'Al-Majeed';

  @override
  String get settingsFontNabi => 'Nabi';

  @override
  String loadingPreparing(String percent) {
    return 'Preparing the Quran... $percent%';
  }

  @override
  String get loadingNow => 'Loading...';

  @override
  String get reciteTitle => 'Recite from memory';

  @override
  String get reciteModeMemory => 'Recite from memory';

  @override
  String get reciteModeTalqeen => 'Talqeen (listen and repeat)';

  @override
  String get reciteTalqeenDesc =>
      'The reciter reads the ayah, then the child repeats it. A mistake or delay replays the ayah';

  @override
  String get reciteMemoryDesc =>
      'The child recites from memory, and each word appears once said correctly';

  @override
  String reciteStartFromAyah(int n) {
    return 'Start from ayah $n';
  }

  @override
  String get reciteHelp => 'Prompt me if I get stuck';

  @override
  String get reciteHelpDesc =>
      'If the reciter stops, the next word is spoken so they can continue alone';

  @override
  String get reciteReciter => 'Reciter';

  @override
  String get reciteTalqeenDelayPrompt =>
      'Replay the ayah if the child hasn\'t started within:';

  @override
  String get reciteHelpDelayPrompt => 'After how many seconds of silence?';

  @override
  String reciteSeconds(int n) {
    return '$n sec';
  }

  @override
  String get reciteLenient => 'Accept unclear pronunciation (children)';

  @override
  String get reciteLenientDesc => 'For children or unclear pronunciation';

  @override
  String get reciteStart => 'Start reciting';

  @override
  String get reciteSearchHint => 'Search by surah name or number';

  @override
  String get reciteNoSura => 'No surah by that name';

  @override
  String reciteAyahCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ayahs',
      one: '1 ayah',
    );
    return '$_temp0';
  }

  @override
  String get reciteListenError =>
      'Couldn\'t listen. Tap the microphone and try again';

  @override
  String get reciteSpeechUnavailable =>
      'Speech recognition isn\'t available on this device';

  @override
  String get reciteFinished => 'Recitation complete';

  @override
  String reciteAccuracy(int pct) {
    return 'Accuracy: $pct%';
  }

  @override
  String reciteHelpedWords(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'I helped you with $n words',
      one: 'I helped you with 1 word',
    );
    return '$_temp0';
  }

  @override
  String get reciteOk => 'Done';

  @override
  String get reciteShowText => 'Show text';

  @override
  String get reciteHideText => 'Hide text';

  @override
  String reciteAyahOf(String n, int total) {
    return 'Ayah $n of $total';
  }

  @override
  String get reciteSkipAyah => 'Skip ayah';

  @override
  String talqeenTitle(String sura) {
    return 'Talqeen • $sura';
  }

  @override
  String get talqeenListening => 'Listening…';

  @override
  String get talqeenChecking => 'Checking your recitation…';

  @override
  String get talqeenCloudUnreachable =>
      'Couldn\'t reach the speech recognition service';

  @override
  String get talqeenCloudFallback =>
      'Cloud service failed, using on-device recognition';

  @override
  String get talqeenFinished => 'Well done! Talqeen complete';

  @override
  String get talqeenFirstTry => 'You read every ayah on the first try';

  @override
  String talqeenRepeats(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ayahs were replayed $n times until you mastered them',
      one: 'Ayahs were replayed once until you mastered them',
    );
    return '$_temp0';
  }

  @override
  String talqeenHeard(String text) {
    return 'Heard: $text';
  }

  @override
  String talqeenMic(String note) {
    return 'Microphone: $note';
  }

  @override
  String get talqeenIdle => 'Tap start for the reciter to read the ayah';

  @override
  String get talqeenQari => 'Listen to the reciter…';

  @override
  String get talqeenYourTurn => 'Your turn! Read the ayah';

  @override
  String get talqeenWellDone => 'Well done!';

  @override
  String get talqeenRetry => 'Let\'s hear it again';

  @override
  String get talqeenReplay => 'Replay';

  @override
  String get talqeenNext => 'Next';

  @override
  String get hifzTitle => 'Memorize & review';

  @override
  String hifzAdded(int n, String sura) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Added $n ayahs from $sura for review',
      one: 'Added 1 ayah from $sura for review',
    );
    return '$_temp0';
  }

  @override
  String get hifzAdd => 'Add to memorize';

  @override
  String get hifzMine => 'My memorization';

  @override
  String hifzDueToday(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ayahs to review today',
      one: '1 ayah to review today',
    );
    return '$_temp0';
  }

  @override
  String get hifzNoneDue => 'Nothing due for review today';

  @override
  String get hifzSrsTip =>
      'Spaced repetition locks in memorization with less effort';

  @override
  String get hifzAddTip => 'Add a surah or passage to start memorizing';

  @override
  String get hifzStartReview => 'Start review';

  @override
  String get hifzEmpty => 'You haven\'t added anything to memorize yet';

  @override
  String hifzProgress(int count, int total) {
    return '$count of $total ayahs';
  }

  @override
  String get hifzRemove => 'Remove from memorization';

  @override
  String get hifzSearchSura => 'Search for a surah';

  @override
  String hifzRange(int from, int to) {
    return 'From ayah $from to ayah $to';
  }

  @override
  String hifzAddCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Add $n ayahs',
      one: 'Add 1 ayah',
    );
    return '$_temp0';
  }

  @override
  String get hifzReviewDone => 'Well done! Review complete';

  @override
  String hifzReviewSummary(int n, int again) {
    String _temp0 = intl.Intl.pluralLogic(
      again,
      locale: localeName,
      other: 'Ayahs reviewed: $n · repeated: $again',
      zero: 'Ayahs reviewed: $n',
    );
    return '$_temp0';
  }

  @override
  String hifzCounter(int n, int total) {
    return '$n of $total';
  }

  @override
  String hifzVerseRef(String sura, String n) {
    return '$sura • Ayah $n';
  }

  @override
  String get hifzRecallPrompt => 'Recite the ayah from memory';

  @override
  String get hifzNextAyahPrompt => 'What\'s the next ayah?';

  @override
  String get hifzHint => 'Hint';

  @override
  String get hifzReveal => 'Show ayah';

  @override
  String get hifzListen => 'Listen to check';

  @override
  String get hifzGradeAgain => 'Forgot';

  @override
  String get hifzGradeHard => 'Hard';

  @override
  String get hifzGradeGood => 'Good';

  @override
  String get hifzGradeEasy => 'Easy';

  @override
  String get quizTitle => 'Test your memorization';

  @override
  String get quizNotEnough =>
      'Not enough ayahs for a quiz. Choose a wider range';

  @override
  String get quizIntro =>
      '10 questions: complete the ayah, the next ayah, and which surah';

  @override
  String quizBest(int n) {
    return 'Best score: $n of 10';
  }

  @override
  String get quizFromMine => 'From my memorization';

  @override
  String get quizFromMineDesc => 'Questions from the ayahs you\'ve memorized';

  @override
  String get quizOneSura => 'A specific surah';

  @override
  String get quizOneSuraDesc => 'Pick a surah and test yourself';

  @override
  String get quizJuzAmma => 'Juz\' Amma';

  @override
  String get quizJuzAmmaDesc => 'Surahs from An-Naba\' to An-Nas';

  @override
  String get quizWhole => 'The whole Quran';

  @override
  String get quizWholeDesc => 'A challenge from the entire mushaf';

  @override
  String get quizCompleteAyah => 'Complete the ayah';

  @override
  String get quizWhichSura => 'Which surah is this ayah from?';

  @override
  String get quizPerfect => 'Excellent! 🌟';

  @override
  String get quizOver => 'Quiz over';

  @override
  String quizScore(int score, int total) {
    return 'Your score: $score of $total';
  }

  @override
  String quizRoundTitle(String title, int n, int total) {
    return '$title • $n of $total';
  }

  @override
  String get quizNextQuestion => 'Next question';

  @override
  String get quizResult => 'Result';

  @override
  String quizSuraFallback(int n) {
    return 'Surah $n';
  }

  @override
  String get statsTitle => 'My stats';

  @override
  String get statsTodayVerses => 'Ayahs today';

  @override
  String get statsLongest => 'Longest streak';

  @override
  String statsDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get statsVersesRead => 'Ayahs read';

  @override
  String get statsOfMushaf => 'Of the mushaf';

  @override
  String get statsLast7Days => 'Last 7 days';

  @override
  String get statsAchievements => 'Achievements';

  @override
  String get statsStreakStart => 'Start your streak today by reading an ayah';

  @override
  String get statsStreakActive => 'Streak going strong, well done!';

  @override
  String get statsStreakKeep => 'Read today to keep your streak';

  @override
  String get statsAchFirst => 'First step';

  @override
  String get statsAchFirstHint => 'Read your first ayah';

  @override
  String get statsAchWeek => 'Week streak';

  @override
  String get statsAchWeekHint => '7 days in a row';

  @override
  String get statsAchMonth => 'Month streak';

  @override
  String get statsAchMonthHint => '30 days in a row';

  @override
  String get statsAchThousand => '1,000 ayahs';

  @override
  String get statsAchThousandHint => 'Read 1,000 ayahs';

  @override
  String get statsAchAllSuras => 'Every surah';

  @override
  String get statsAchAllSurasHint => 'Read from all 114 surahs';

  @override
  String get statsAchKhatma => 'First khatm';

  @override
  String get statsAchKhatmaHint => 'Complete a full khatm';

  @override
  String get homeHijriCalendar => 'Hijri calendar';

  @override
  String get homeAppearance => 'Settings';

  @override
  String get homeSearchHint => 'Search surahs and ayahs...';

  @override
  String get homeSuraIndex => 'Surah index';

  @override
  String homeGregorianDate(String date) {
    return '$date';
  }

  @override
  String homeSuraNumber(int n) {
    return 'Surah no. $n';
  }

  @override
  String get homeContinueReading => 'Continue reading';

  @override
  String homeLastReadAyah(int n) {
    return 'Ayah $n';
  }

  @override
  String get homeContinue => 'Continue';

  @override
  String get homeDailyAyahTime => 'Ayah of the day notification time';

  @override
  String homeDailyAyahScheduled(String time) {
    return 'You\'ll get an ayah every day at $time';
  }

  @override
  String get homeDailyAyah => 'Ayah of the day';

  @override
  String get homeDailyAyahOff => 'Turn off daily notification';

  @override
  String get homeDailyAyahOn => 'Daily notification';

  @override
  String get homeQuickPrayer => 'Prayer';

  @override
  String get homeQuickQibla => 'Qibla';

  @override
  String get homeQuickKhatma => 'Khatma';

  @override
  String get homeQuickHifz => 'Memorize';

  @override
  String get homeQuickQuiz => 'Quiz';

  @override
  String get homeQuickRecite => 'Recite';

  @override
  String get homeQuickStats => 'My stats';

  @override
  String get homeQuickDownloads => 'Downloads';

  @override
  String get homeQuickLibrary => 'Library';

  @override
  String get homeQuickAccess => 'Quick access';

  @override
  String get homeStartReading => 'Start reading';

  @override
  String get homeStart => 'Start';

  @override
  String get homeQuickHifzRecite => 'Memorize & recite';

  @override
  String get homeKhatmaYours => 'Your Khatma';

  @override
  String get homeKhatmaContinue => 'Continue Khatma';

  @override
  String get homeKhatmaStart => 'Start a new Khatma';

  @override
  String get homeKhatmaDoneToday => 'Today\'s portion done ✓';

  @override
  String get homeKhatmaToday => 'Today\'s portion';

  @override
  String get homeKhatmaPitch =>
      'Split the Quran over days with a daily reminder';

  @override
  String homeKhatmaProgress(int start, int end, String percent) {
    return 'Page $start - $end • $percent% of the Khatma';
  }

  @override
  String get homeMeccan => 'Meccan';

  @override
  String get homeMedinan => 'Medinan';

  @override
  String readerAyahCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ayahs',
      one: '1 ayah',
    );
    return '$_temp0';
  }

  @override
  String readerSuraAyah(String sura, String aya) {
    return '$sura • Ayah $aya';
  }

  @override
  String readerSuraNumber(int n) {
    return 'Surah $n';
  }

  @override
  String get readerNotice => 'Notice';

  @override
  String get readerStopOrBackground =>
      'Stop the recitation or keep it playing in the background?';

  @override
  String get readerStop => 'Stop';

  @override
  String get readerKeepPlaying => 'Continue';

  @override
  String get readerShowCards => 'Show ayahs as cards';

  @override
  String get readerShowFlow => 'Continuous mushaf view';

  @override
  String get readerSuraAyat => 'Surah ayahs';

  @override
  String get readerQuranSura => 'Quran surah';

  @override
  String get readerContinuePrompt => 'Continue reading from where you stopped?';

  @override
  String get readerYesContinue => 'Yes, continue';

  @override
  String get readerStartOver => 'Start over';

  @override
  String get readerStopPlayback => 'Stop playback';

  @override
  String get readerPlayAll => 'Play all';

  @override
  String readerMiniTitle(String sura, int aya) {
    return '$sura - Ayah $aya';
  }

  @override
  String get readerPrevAyah => 'Previous ayah';

  @override
  String get readerNextAyah => 'Next ayah';

  @override
  String get readerZoomOut => 'Smaller text';

  @override
  String get readerZoomIn => 'Larger text';

  @override
  String get readerSourceMuyassar => 'Tafsir Al-Muyassar';

  @override
  String get readerSourceMukhtasar => 'Al-Mukhtasar fi Tafsir al-Quran';

  @override
  String get readerSourceSaadi => 'Tafsir As-Sa\'di';

  @override
  String get readerMeaning => 'Meaning';

  @override
  String readerSource(String source) {
    return 'Source: $source';
  }

  @override
  String get readerTranslation => 'Translation';

  @override
  String get readerReplayWord => 'Replay';

  @override
  String get readerAyahTafsir => 'Ayah tafsir';

  @override
  String get bookmarkTitle => 'Bookmarks';

  @override
  String get bookmarkAll => 'All';

  @override
  String get bookmarkEmpty => 'No bookmarks yet';

  @override
  String get bookmarkEmptyHint => 'Tap the bookmark icon next to any ayah';

  @override
  String get bookmarkSaved => 'Saved bookmark';

  @override
  String get bookmarkAdd => 'Add bookmark';

  @override
  String get bookmarkEdit => 'Edit bookmark';

  @override
  String get bookmarkNoteHint => 'Note (optional)';

  @override
  String get bookmarkDelete => 'Delete';

  @override
  String get bookmarkSave => 'Save';

  @override
  String get shareStyleEmerald => 'Emerald';

  @override
  String get shareStyleNight => 'Night';

  @override
  String get shareStylePaper => 'Paper';

  @override
  String get shareStylePattern => 'Ornament';

  @override
  String get shareText => 'Text';

  @override
  String get shareAsImage => 'Share as image';

  @override
  String get searchHint => 'Search an Arabic word or part of an ayah…';

  @override
  String get searchScopeText => 'Ayah text';

  @override
  String get searchScopeTafsir => 'By topic (Tafsir)';

  @override
  String get searchAllSuras => 'All surahs';

  @override
  String get searchAllJuz => 'All Juz';

  @override
  String searchJuz(int n) {
    return 'Juz $n';
  }

  @override
  String get searchTips =>
      'Type Arabic without diacritics, in any word order, or choose “By topic” to search the meanings of the ayahs';

  @override
  String get searchNoResults => 'No results';

  @override
  String get searchSuras => 'Surahs';

  @override
  String get searchCapped =>
      'Showing the first 300 results; narrow your search';

  @override
  String searchHitRef(String sura, int aya, int juz) {
    return '$sura • Ayah $aya • Juz $juz';
  }

  @override
  String get updateRequiredTitle => 'Update required';

  @override
  String get updateRequiredBody =>
      'This version is no longer supported. Please update to continue.';

  @override
  String get updateAvailableTitle => 'A new update is available';

  @override
  String get updateAvailableBody =>
      'Update to get the latest features and fixes.';

  @override
  String get updateNow => 'Update now';

  @override
  String get updateLater => 'Later';

  @override
  String get audioPlayFailed =>
      'Couldn\'t play the recitation. Check your internet connection or download the sura.';

  @override
  String get audioClipFailed =>
      'Couldn\'t play the word audio. Check your internet connection.';

  @override
  String homeLastReadAyahPage(int n, int page) {
    return 'Ayah $n • Page $page';
  }

  @override
  String get prayerSettingsTitle => 'Prayer settings';

  @override
  String get prayerAlertsSection => 'Alerts';

  @override
  String get prayerAlertOnTime => 'Alert when prayer time begins';

  @override
  String get prayerAlertOnTimeHint => 'The five prayers; no alert at sunrise';

  @override
  String get prayerTryAdhan => 'Try the adhan';

  @override
  String get prayerTryAdhanHint => 'A test alert arrives in a few seconds';

  @override
  String get prayerTryAdhanSent => 'A test adhan will play in a few seconds';

  @override
  String get prayerExactOn => 'Exact alarms are on';

  @override
  String get prayerExactOnHint => 'The adhan arrives right on time';

  @override
  String get prayerExactOff => 'Exact alarms are off';

  @override
  String get prayerExactOffHint => 'The adhan may be late. Tap to turn on';

  @override
  String get prayerPerPrayerSection => 'Alert for each prayer';

  @override
  String get prayerCalcSection => 'Calculation';

  @override
  String get prayerAsrTime => 'Asr time';

  @override
  String get prayerAsrHanafiHint => 'Hanafi (shadow twice the length)';

  @override
  String get prayerAsrStandardHint => 'Standard (shadow equal to the length)';

  @override
  String get prayerAsrStandard => 'Standard';

  @override
  String get prayerAsrHanafi => 'Hanafi';

  @override
  String get prayerAsrStandardShort => 'Standard Asr';

  @override
  String get prayerAsrHanafiShort => 'Hanafi Asr';

  @override
  String get prayerHijriSection => 'Hijri date';

  @override
  String get prayerHijriAdjustHint =>
      'Adjust by a day or two to match the moon sighting in your country';

  @override
  String get prayerHijriMinusDay => 'One day less';

  @override
  String get prayerHijriPlusDay => 'One day more';

  @override
  String get prayerHomeScreenSection => 'Home screen';

  @override
  String get prayerAddWidget => 'Add the prayer times widget';

  @override
  String get prayerAddWidgetHint =>
      'Next prayer and a countdown on your home screen';

  @override
  String get prayerLocationSection => 'Location';

  @override
  String get prayerCurrentLocation => 'Your current location';

  @override
  String get prayerUpdateFromCurrent => 'Update from my current location';

  @override
  String get prayerPickCity => 'Choose a city manually';

  @override
  String get prayerMovedTitle => 'Looks like you\'re somewhere else';

  @override
  String get prayerMovedBody =>
      'Update your location so the prayer times and Qibla direction are correct here.';

  @override
  String get prayerMovedAction => 'Update';

  @override
  String get prayerLateTitle => 'The adhan may be a few minutes late';

  @override
  String get prayerLateBody =>
      'Allow “Alarms & reminders” so the adhan plays exactly on time.';

  @override
  String get prayerLateAction => 'Turn on';

  @override
  String get prayerHide => 'Hide';

  @override
  String prayerHeroSemantics(
      String prayer, String time, int hours, int minutes) {
    return 'Next prayer $prayer at $time, in $hours h $minutes min';
  }

  @override
  String get prayerTomorrow => 'Tomorrow';

  @override
  String prayerSince(String prayer, String time) {
    return 'Since $prayer $time';
  }

  @override
  String prayerElapsed(int pct) {
    return '$pct% of the time has passed';
  }

  @override
  String get prayerAdhanOn => 'Adhan alert on';

  @override
  String get prayerAdhanOff => 'Adhan alert off';

  @override
  String get prayerRemaining => 'left';

  @override
  String get prayerSunriseNote => 'For reference, not a prayer time';

  @override
  String get prayerUpcoming => 'Next';

  @override
  String prayerAlertTooltip(String prayer, String mode) {
    return '$prayer alert: $mode';
  }

  @override
  String prayerAlertTitle(String prayer) {
    return '$prayer alert';
  }

  @override
  String get prayerAlertAllOff =>
      'Prayer alerts are off. Turn them on in settings for this choice to work.';

  @override
  String get prayerAlertType => 'Alert type';

  @override
  String get prayerAlertAdhan => 'Adhan';

  @override
  String get prayerAlertNotify => 'Notification';

  @override
  String get prayerAlertOff => 'Off';

  @override
  String get prayerReminderBefore => 'Reminder before the prayer';

  @override
  String get prayerReminderNone => 'None';

  @override
  String prayerMinutesShort(int n) {
    return '$n min';
  }

  @override
  String get prayerReminderOnly =>
      'You\'ll get the reminder only, with no alert when the time begins.';

  @override
  String prayerAlertSummaryReminder(String mode, int n) {
    return '$mode · reminder $n min before';
  }

  @override
  String prayerReminderTitle(int n, String prayer) {
    return '$prayer in $n minutes';
  }

  @override
  String get prayerIntroTitle => 'Accurate times for where you are';

  @override
  String get prayerIntroBody =>
      'We use your approximate location to calculate prayer times and the Qibla direction. Your location stays on your device and is never sent anywhere.';

  @override
  String get prayerUseMyLocation => 'Use my location';

  @override
  String get prayerSearchCity => 'Search for a city';

  @override
  String get prayerNoCity => 'No city by that name';

  @override
  String get adhanName => 'Adhan';

  @override
  String get adhanFajr => 'Fajr adhan';

  @override
  String get adhanTestTitle => 'Test adhan';

  @override
  String get adhanTestBody =>
      'This is how the prayer time alert will reach you';

  @override
  String get notifAdhanChannelDesc => 'Alert when each prayer time begins';

  @override
  String get notifStopAdhan => 'Stop adhan';

  @override
  String get notifPrayerNotifyChannel => 'Prayer time (notification)';

  @override
  String get notifPrayerNotifyChannelDesc =>
      'A regular-tone notification for prayers set to “Notification”';

  @override
  String get notifReminderChannelDesc =>
      'A reminder a few minutes before prayer time';

  @override
  String get adhanSoundTitle => 'Adhan sound';

  @override
  String get adhanSoundAllPrayers => 'All prayers';

  @override
  String get adhanSoundFajrHint =>
      'The Fajr adhan includes “Prayer is better than sleep”, so you can choose a sound just for it.';

  @override
  String get adhanSoundAllHint =>
      'The sound of the adhan when each prayer time begins.';

  @override
  String get adhanSoundOnPhone => 'On your phone';

  @override
  String get adhanSoundSame => 'Same as the adhan';

  @override
  String get adhanSoundBuiltin => 'Makkah adhan · Abdulmalik al-Mulla';

  @override
  String get adhanSoundBuiltinHint => 'Built into the app, works offline';

  @override
  String get adhanSoundDefaultTone => 'Default notification tone';

  @override
  String get adhanSoundDefaultToneHint => 'Your phone\'s usual tone';

  @override
  String get adhanSoundFile => 'A file from your phone';

  @override
  String get adhanSoundFileHint => 'Pick any audio file you have';

  @override
  String get adhanSoundDownloadable => 'Sounds you download once';

  @override
  String get adhanSoundCatalogTip =>
      'Tap any sound to download it once and make it the adhan; after that it works offline. The play button lets you hear a sample first.';

  @override
  String get adhanSoundLoadingList => 'Loading the sound list…';

  @override
  String get adhanSoundListFailed => 'Couldn\'t load the sound list';

  @override
  String get adhanSoundListFailedHint =>
      'Check your internet connection and try again';

  @override
  String get retryAction => 'Retry';

  @override
  String get adhanSoundComingSoon => 'Muezzin voices coming soon';

  @override
  String get adhanSoundComingSoonHint =>
      'They\'ll appear here without an app update';

  @override
  String get adhanSoundStopSample => 'Stop sample';

  @override
  String get adhanSoundPlaySample => 'Play sample';

  @override
  String adhanSoundPlaySampleOf(String name) {
    return 'Play a sample of $name';
  }

  @override
  String get adhanSoundFajrVersion => 'Fajr version';

  @override
  String get adhanSoundSample => 'Sample';

  @override
  String get adhanSoundLoading => 'Loading…';

  @override
  String get adhanSoundDownloaded => 'Downloaded sound';

  @override
  String get adhanSoundFailed => 'Something went wrong, try again';

  @override
  String get adhanSoundDenied =>
      'We need storage permission so the phone can play the sound';

  @override
  String get adhanSoundDownloadStopped =>
      'The download stopped. Check your connection and try again';

  @override
  String get adhanSoundTooBig =>
      'The file is larger than 20 MB, choose a smaller one';

  @override
  String get adhanSoundPreviewFailed =>
      'Couldn\'t play the sample. Check your connection and try again';

  @override
  String adhanSoundSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'It\'s now the Fajr adhan sound',
        'other': 'It\'s now the adhan sound',
      },
    );
    return '$_temp0';
  }

  @override
  String adhanSoundDownloadedSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'Downloaded, and it\'s now the Fajr adhan sound',
        'other': 'Downloaded, and it\'s now the adhan sound',
      },
    );
    return '$_temp0';
  }

  @override
  String adhanSoundCopiedSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr':
            'The file was copied into the app and is now the Fajr adhan sound',
        'other': 'The file was copied into the app and is now the adhan sound',
      },
    );
    return '$_temp0';
  }

  @override
  String qiblaAccuracy(String level) {
    return 'Compass accuracy: $level';
  }

  @override
  String get qiblaAccHigh => 'high';

  @override
  String get qiblaAccMedium => 'medium';

  @override
  String get qiblaAccLow => 'low';

  @override
  String get qiblaAccUnknown => 'unknown';

  @override
  String get qiblaCalibrate => 'Calibrate';

  @override
  String get qiblaLowAccuracy =>
      'Compass accuracy is low, so the direction may be wrong.';

  @override
  String get qiblaCalibrateTitle => 'Calibrate the compass';

  @override
  String get qiblaCalibrateTip1 =>
      'Move the phone through the air in a figure 8, 3 to 4 times.';

  @override
  String get qiblaCalibrateTip2 =>
      'Keep away from metal objects, magnets and magnetic cases.';

  @override
  String get qiblaCalibrateTip3 =>
      'Hold the phone flat, parallel to the ground, while reading the direction.';

  @override
  String get qiblaNoSensor =>
      'This device has no compass sensor, so here are other ways to find the direction.';

  @override
  String qiblaToward(String dir) {
    return 'Toward the $dir, from true north';
  }

  @override
  String get qiblaBySun => 'Using the sun';

  @override
  String get qiblaRight => 'right';

  @override
  String get qiblaLeft => 'left';

  @override
  String qiblaSunTurn(String dir, int deg) {
    return 'Face the sun, then turn $dir about $deg° to face the Qibla.';
  }

  @override
  String get qiblaSunDown =>
      'The sun isn\'t visible now. Use the bearing in degrees or the mihrab of the nearest mosque.';

  @override
  String get qiblaAroundYou => 'Around you';

  @override
  String get qiblaMihrab =>
      'The mihrab of any nearby mosque points to the Qibla.';

  @override
  String get qiblaReading => 'Reading the compass…';

  @override
  String qiblaTurn(String dir, int deg) {
    return 'Turn $dir $deg°';
  }

  @override
  String get qiblaYourHeading => 'Your heading';

  @override
  String get qiblaDeclination => 'Magnetic declination';

  @override
  String get qiblaFooter =>
      'The Qibla is measured from true north. Hold the phone flat and away from metal and magnets.';

  @override
  String get qiblaDirN => 'north';

  @override
  String get qiblaDirNE => 'northeast';

  @override
  String get qiblaDirE => 'east';

  @override
  String get qiblaDirSE => 'southeast';

  @override
  String get qiblaDirS => 'south';

  @override
  String get qiblaDirSW => 'southwest';

  @override
  String get qiblaDirW => 'west';

  @override
  String get qiblaDirNW => 'northwest';

  @override
  String readerJuzLabel(String n) {
    return 'Juz $n';
  }

  @override
  String readerHizbLabel(String n) {
    return 'Hizb $n';
  }

  @override
  String readerHizbQuarter(String n) {
    return '¼ Hizb $n';
  }

  @override
  String readerHizbHalf(String n) {
    return '½ Hizb $n';
  }

  @override
  String readerHizbThreeQuarters(String n) {
    return '¾ Hizb $n';
  }

  @override
  String get readerPrevSura => 'Previous surah';

  @override
  String get readerNextSura => 'Next surah';

  @override
  String get readerMore => 'More';

  @override
  String get readerFontSize => 'Font size';

  @override
  String readerCancelDownloadPct(String pct) {
    return 'Cancel download ($pct%)';
  }

  @override
  String get readerSuraDownloaded => 'Surah downloaded';

  @override
  String get readerDownloadSura => 'Download surah';

  @override
  String get readerRecitationSettings => 'Recitation settings';

  @override
  String get readerPlayAyah => 'Play ayah';

  @override
  String get readerPlayFromAyah => 'Play from this ayah';

  @override
  String get readerTafsir => 'Tafsir';

  @override
  String get readerWordMeanings => 'Word meanings';

  @override
  String get readerShareAyah => 'Share ayah';

  @override
  String get readerAyahOptions => 'Ayah options';

  @override
  String get readerSajdaMark => 'Sajdah';

  @override
  String get audioAyahLoadFailed =>
      'Couldn\'t load the ayah. Check your internet connection or download the surah.';

  @override
  String get prayerAutoLocation => 'Automatic location';

  @override
  String get prayerAutoLocationOn => 'follows you';

  @override
  String get prayerAutoLocationOff => 'Pick one of your cities, or add one';

  @override
  String get prayerAddCity => 'Add a city';

  @override
  String get prayerRemoveCity => 'Remove city';

  @override
  String get readerModeTipTitle => 'Three ways to read';

  @override
  String get readerModeTipBody =>
      'This button switches between ayah cards, continuous text, and the printed mushaf pages.';

  @override
  String get readerModeTipOk => 'Got it';

  @override
  String get ramadanMode => 'Ramadan mode';

  @override
  String get ramadanModeAuto => 'Auto';

  @override
  String get ramadanModeOn => 'On';

  @override
  String get ramadanModeOff => 'Off';

  @override
  String get ramadanModeHint =>
      'Auto: shows during Ramadan by the Hijri date. On: preview it any time.';

  @override
  String get ramadanKareem => 'Ramadan Kareem';

  @override
  String ramadanTodayDay(String day) {
    return 'Day $day of Ramadan';
  }

  @override
  String ramadanStartsOn(String date) {
    return 'Ramadan begins $date';
  }

  @override
  String get ramadanUntilIftar => 'Until iftar';

  @override
  String get ramadanUntilImsak => 'Until imsak';

  @override
  String get ramadanImsak => 'Imsak';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanIftarDuaTitle => 'Iftar dua';

  @override
  String get ramadanIftarDuaMeaning =>
      '“The thirst is gone, the veins are moistened, and the reward is confirmed, if Allah wills.” (Abu Dawud)';

  @override
  String get ramadanKhatmaTitle => 'Complete the Quran in Ramadan';

  @override
  String ramadanKhatmaPitch(String days, String pages) {
    return '$days days • $pages pages a day';
  }

  @override
  String get ramadanKhatmaStart => 'Start';

  @override
  String get ramadanImsakiya => 'Ramadan timetable';

  @override
  String ramadanImsakiyaTitle(String year) {
    return 'Ramadan $year AH timetable';
  }

  @override
  String get ramadanNoLocation =>
      'Set your location on the prayer times screen to see imsak and iftar times.';

  @override
  String get ramadanOpenPrayer => 'Open prayer times';

  @override
  String get ramadanDayCol => 'Day';

  @override
  String get ramadanImsakBefore => 'Imsak before fajr';

  @override
  String get ramadanSuhoorAlert => 'Suhoor reminder';

  @override
  String ramadanSuhoorAlertHint(String m) {
    return '$m minutes before imsak, Ramadan days only';
  }

  @override
  String get ramadanIftarAlert => 'Iftar alert';

  @override
  String get ramadanIftarAlertHint => 'At maghrib, Ramadan days only';

  @override
  String get ramadanSuhoorNotifTitle => 'Suhoor';

  @override
  String ramadanSuhoorNotifBody(String m) {
    return '$m minutes left until imsak. Take suhoor, for in suhoor there is blessing.';
  }

  @override
  String get ramadanIftarNotifTitle => 'Time to break your fast';

  @override
  String get ramadanIftarNotifBody =>
      'The thirst is gone, the veins are moistened, and the reward is confirmed, if Allah wills.';

  @override
  String get backupTitle => 'Backup';

  @override
  String get backupHint =>
      'Save your bookmarks, khatm, memorization, reading position and settings in one file, to bring them to a new phone or after reinstalling.';

  @override
  String get backupExport => 'Export backup';

  @override
  String get backupExportHint =>
      'Save the file to Files, iCloud Drive or Google Drive, or send it to yourself';

  @override
  String get backupRestore => 'Restore from file';

  @override
  String get backupRestoreHint =>
      'The file\'s data replaces your current data on this phone';

  @override
  String get backupExportFailed => 'Could not export the backup.';

  @override
  String get backupInvalid => 'This file isn\'t a backup from this app.';

  @override
  String get backupTooNew =>
      'This backup was made by a newer version of the app. Update the app and try again.';

  @override
  String get backupConfirmTitle => 'Restore this backup?';

  @override
  String backupConfirmBody(
      DateTime date, int bookmarks, int cards, int days, int settings) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Backup from $dateString\n\nBookmarks: $bookmarks\nMemorized ayahs: $cards\nReading days: $days\nSettings: $settings\n\nIt replaces your current data on this phone. This cannot be undone.';
  }

  @override
  String get backupConfirmAction => 'Restore';

  @override
  String get backupRestored => 'Your data was restored.';

  @override
  String get backupRestoreFailed =>
      'Restore failed; your data wasn\'t changed.';

  @override
  String get homeQuickAzkar => 'Adhkar';

  @override
  String get azkarTitle => 'Adhkar';

  @override
  String get azkarMorning => 'Morning adhkar';

  @override
  String get azkarEvening => 'Evening adhkar';

  @override
  String get azkarAfterPrayer => 'After prayer';

  @override
  String get azkarSleep => 'Before sleep';

  @override
  String azkarProgress(String done, String total) {
    return '$done of $total';
  }

  @override
  String azkarRepeat(String count) {
    return 'Repeat: $count';
  }

  @override
  String get azkarTapHint => 'Tap a dhikr to count it';

  @override
  String get azkarAllDone => 'All done. May Allah accept it from you';

  @override
  String get azkarRemindersTitle => 'Adhkar reminders';

  @override
  String get azkarMorningReminder => 'Morning adhkar reminder';

  @override
  String get azkarEveningReminder => 'Evening adhkar reminder';

  @override
  String get azkarReminderTime => 'Reminder time';

  @override
  String get azkarReminderBody =>
      'Time for your adhkar: a few minutes with the remembrance of Allah';

  @override
  String get salawatReminder => 'Salawat reminder';

  @override
  String get salawatHint =>
      'A gentle nudge through the day to send blessings on the Prophet ﷺ';

  @override
  String get salawatEvery => 'Every';

  @override
  String salawatMinutes(String n) {
    return '$n min';
  }

  @override
  String get salawatHour => '1 hour';

  @override
  String get salawatTwoHours => '2 hours';

  @override
  String get salawatFrom => 'From';

  @override
  String get salawatTo => 'Until';

  @override
  String get salawatSilent => 'Play even when the phone is silent';

  @override
  String get salawatSilentHint =>
      'Uses the alarm volume, so you hear it even in silent mode';

  @override
  String get salawatSilentChannel => 'Salawat (even when silent)';

  @override
  String get notifAzkarChannel => 'Adhkar reminders';

  @override
  String get notifSalawatChannel => 'Salawat on the Prophet ﷺ';

  @override
  String get notifNewsChannel => 'Occasions & news';

  @override
  String get readerModeChoose => 'Reading mode';

  @override
  String get readerModeCards => 'Ayah cards';

  @override
  String get readerModeFlow => 'Continuous text';

  @override
  String get readerModeMushaf => 'Mushaf pages';

  @override
  String get mushafOffline =>
      'Couldn\'t load this page. Mushaf pages download the first time and then stay saved. Check your connection and try again.';

  @override
  String mushafDownloadAll(String size) {
    return 'Download the whole mushaf ($size)';
  }

  @override
  String mushafDelete(String size) {
    return 'Delete the saved mushaf ($size)';
  }

  @override
  String get mushafDeleteTitle => 'Delete saved mushaf pages?';

  @override
  String mushafDeleteBody(String size) {
    return '$size will be deleted. Pages download again as you read them.';
  }

  @override
  String a11yAyah(String sura, String n) {
    return '$sura, ayah $n';
  }

  @override
  String a11yAyahOptionsFor(String sura, String n) {
    return 'Options for $sura, ayah $n';
  }

  @override
  String get a11yPlay => 'Play';

  @override
  String get a11yPause => 'Pause';

  @override
  String a11yRemaining(String n) {
    return '$n remaining';
  }

  @override
  String get a11yCount => 'count';

  @override
  String get a11yCorrect => 'Correct answer';

  @override
  String get a11yWrong => 'Wrong answer';

  @override
  String reciteSetupTitle(String sura) {
    return 'Recite $sura';
  }

  @override
  String get reciteHowTitle => 'How do you want to recite?';

  @override
  String get reciteModeMemoryTitle => 'From memory';

  @override
  String get reciteModeMemorySub => 'You recite, we follow word by word';

  @override
  String get reciteModeTalqeenTitle => 'After the sheikh';

  @override
  String get reciteModeTalqeenSub => 'The sheikh recites, you repeat';

  @override
  String get reciteAyatTitle => 'Ayat';

  @override
  String get reciteFromAyah => 'From ayah';

  @override
  String get reciteToAyah => 'To ayah';

  @override
  String get reciteWholeSura => 'Whole surah';

  @override
  String reciteAyatRange(String from, String to) {
    return 'Ayat $from–$to';
  }

  @override
  String get reciteRoundsTitle => 'How many times?';

  @override
  String reciteRounds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n times',
      two: 'Twice',
      one: 'Once',
    );
    return '$_temp0';
  }

  @override
  String get reciteMoreSettings => 'More settings';

  @override
  String get reciteGo => 'Start';

  @override
  String reciteLess(String label) {
    return 'Decrease $label';
  }

  @override
  String reciteMore(String label) {
    return 'Increase $label';
  }

  @override
  String get reciteTypeNumber => 'Tap to type the number';

  @override
  String reciteAyahN(String n) {
    return 'Ayah $n';
  }

  @override
  String reciteRoundOf(String n, String total) {
    return 'Round $n of $total';
  }

  @override
  String get hifzHeroTitle => 'Recite aloud';

  @override
  String get hifzHeroSub => 'Pick the surah and ayat, then start';

  @override
  String get firstRunLocationTitle => 'Prayer times where you are';

  @override
  String get firstRunLocationBody =>
      'We need your location to calculate prayer times and the qibla direction for your city. Your location is never shared.';

  @override
  String get firstRunExactTitle => 'Adhan right on time';

  @override
  String get firstRunExactBody =>
      'To play the adhan on the exact minute, allow “Alarms & reminders” for the app on the next page.';

  @override
  String get firstRunAllow => 'Allow';

  @override
  String get firstRunSkip => 'Skip';

  @override
  String get notifPromptTitle => 'Notifications are off';

  @override
  String get notifPromptBody =>
      'The adhan, salawat and azkar reminders can\'t reach you while notifications are off. Turn them on in Settings to get them on time.';

  @override
  String get notifPromptOpen => 'Open Settings';

  @override
  String get notifPromptLater => 'Remind me later';

  @override
  String get notifPromptNever => 'Don\'t remind me again';

  @override
  String get readerGoTo => 'Go to juz or page';

  @override
  String get goToJuzTab => 'Juz';

  @override
  String get goToHizbTab => 'Hizb';

  @override
  String get goToPageTab => 'Page';

  @override
  String get goToPageHint => 'Page number, 1 to 604';

  @override
  String get goToOpen => 'Open';

  @override
  String get tafsirDownload => 'Download the whole tafsir for offline reading';

  @override
  String get tafsirDownloaded => 'Available offline';

  @override
  String tafsirDownloading(String pct) {
    return 'Downloading $pct% — tap to cancel';
  }

  @override
  String get hifzRecite => 'Recite it';

  @override
  String get hifzListeningTap => 'Listening… tap when done';

  @override
  String hifzHeardScore(String ok, String total) {
    return '$ok of $total words right — suggested grade is marked';
  }

  @override
  String get azkarWaking => 'On waking up';

  @override
  String get azkarHome => 'Leaving and entering home';

  @override
  String get azkarFood => 'Eating';

  @override
  String get azkarTravel => 'Travel';

  @override
  String get azkarIstikhara => 'Istikhara';

  @override
  String get azkarRuqyah => 'Ruqyah';

  @override
  String get azkarAfterPrayerReminder => 'After-prayer azkar reminder';

  @override
  String get azkarAfterPrayerReminderHint => 'Ten minutes after each adhan';

  @override
  String get azkarAfterPrayerBody => 'Don\'t forget your after-prayer azkar';

  @override
  String get seerahArabicOnly =>
      'The library is in Arabic for now; translations are on the way.';

  @override
  String widgetWird(String from, String to) {
    return 'Today\'s portion: pages $from - $to';
  }

  @override
  String get statsWeekGoal => 'Weekly goal';

  @override
  String get statsWeekGoalSet => 'Tap to set how many ayahs to read each week';

  @override
  String statsWeekGoalProgress(String done, String goal) {
    return '$done of $goal ayahs in the last 7 days';
  }

  @override
  String get statsGoalOff => 'No goal';

  @override
  String get statsHifzSettled => 'Ayahs settled in memory';

  @override
  String get statsListening => 'Listening time';

  @override
  String statsHoursMinutes(String h, String m) {
    return '${h}h ${m}m';
  }
}
