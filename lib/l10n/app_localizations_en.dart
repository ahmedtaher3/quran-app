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
  String get prayerRowNoLocation => 'Update your location to see prayer times';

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
  String get settingsTitle => 'Appearance & font';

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
  String get reciteHelp => 'Help';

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
  String get reciteLenient => 'Lenient pronunciation';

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
  String get homeAppearance => 'Appearance & font';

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
  String get homeQuickAccess => 'Quick access';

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
}
