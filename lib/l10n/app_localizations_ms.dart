// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String tafsirGrouped(String keys) {
    return 'Tafsir ayat ini dihuraikan bersama ayat $keys.';
  }

  @override
  String get tafsirNone => 'Tiada tafsir buat masa ini';

  @override
  String tafsirAyah(int n) {
    return 'Ayat $n';
  }

  @override
  String tafsirOf(String name) {
    return 'Tafsir $name';
  }

  @override
  String get tafsirSmaller => 'Kecilkan teks';

  @override
  String get tafsirBigger => 'Besarkan teks';

  @override
  String get tafsirLoadFailed =>
      'Tafsir gagal dimuatkan. Semak sambungan internet anda.';

  @override
  String get tafsirRetry => 'Cuba lagi';

  @override
  String get tafsirCopy => 'Salin';

  @override
  String get tafsirCopied => 'Disalin';

  @override
  String get translationTitle => 'Terjemahan';

  @override
  String get translationOffline =>
      'Terjemahan memerlukan internet pada kali pertama.';

  @override
  String get wordsTitle => 'Perkataan ayat';

  @override
  String get wordsHint =>
      'Sentuh perkataan untuk mendengar dan melihat maknanya';

  @override
  String get wordsSpecial => 'Perkataan penting';

  @override
  String get wordsGotIt => 'Faham';

  @override
  String get wordsClose => 'Tutup';

  @override
  String get wordsMeaning => 'Makna';

  @override
  String get widgetNext => 'Solat seterusnya';

  @override
  String get widgetIn => 'dalam';

  @override
  String get widgetOpenApp => 'Buka aplikasi untuk mengemas kini waktu solat';

  @override
  String get widgetPrayerNames => 'Subuh,Zohor,Asar,Maghrib,Isyak';

  @override
  String get appTitle => 'Jalan Al-Quran';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsLanguageDevice => 'Bahasa peranti';

  @override
  String get audioChannelName => 'Bacaan Al-Quran';

  @override
  String get khatmaTitle => 'Khatam & bacaan harian';

  @override
  String get khatmaReminderTitle => 'Bacaan harian anda';

  @override
  String khatmaReminderBody(int n) {
    return 'Masa untuk membaca Al-Quran, $n halaman menanti anda';
  }

  @override
  String get khatmaFinishedTitle => 'Tahniah! Anda telah khatam Al-Quran';

  @override
  String get khatmaFinishedDua =>
      'Ya Allah, rahmatilah aku dengan Al-Quran, jadikanlah ia bagiku imam, cahaya, petunjuk dan rahmat';

  @override
  String get khatmaAmeen => 'Amin';

  @override
  String get khatmaCancel => 'Batalkan khatam';

  @override
  String get khatmaCancelConfirm =>
      'Kemajuan khatam ini akan dipadam. Anda pasti?';

  @override
  String get khatmaGoBack => 'Kembali';

  @override
  String get khatmaReminderTime => 'Masa peringatan';

  @override
  String get khatmaChangeReminderTime => 'Tukar masa peringatan';

  @override
  String get khatmaReminderOff => 'Matikan peringatan';

  @override
  String khatmaBehind(int n) {
    return 'Ketinggalan $n halaman daripada jadual';
  }

  @override
  String khatmaAhead(int n) {
    return 'Mendahului $n halaman daripada jadual';
  }

  @override
  String get khatmaOnTrack => 'Tepat mengikut jadual';

  @override
  String khatmaInDays(int n) {
    return 'Khatam dalam $n hari';
  }

  @override
  String khatmaDayOf(int day, int total) {
    return 'Hari ke-$day daripada $total';
  }

  @override
  String khatmaPagesOf(int done, int total) {
    return '$done daripada $total halaman';
  }

  @override
  String khatmaDaysLeft(int n) {
    return 'Tinggal $n hari';
  }

  @override
  String get khatmaNextWird => 'Bacaan seterusnya';

  @override
  String get khatmaTodayWird => 'Bacaan hari ini';

  @override
  String khatmaPageRange(int from, int to) {
    return 'Halaman $from - $to';
  }

  @override
  String get khatmaDoneToday =>
      'Bacaan hari ini selesai, semoga Allah memberkati anda';

  @override
  String get khatmaFrom => 'Dari';

  @override
  String get khatmaTo => 'Hingga';

  @override
  String khatmaEdgeAyah(String sura, int n) {
    return '$sura • Ayat $n';
  }

  @override
  String get khatmaStartReading => 'Mula membaca';

  @override
  String get khatmaCompleteWird => 'Saya selesai bacaan hari ini';

  @override
  String get khatmaNoReminder => 'Tiada peringatan harian';

  @override
  String khatmaReminderAt(String time) {
    return 'Peringatan harian pada $time';
  }

  @override
  String khatmaCompletedCount(int n) {
    return 'Khatam selesai: $n';
  }

  @override
  String get khatmaStartNew => 'Mula khatam baharu';

  @override
  String get khatmaSetupHint =>
      'Pilih tempoh, dan kami akan bahagikan Al-Quran kepada bacaan harian';

  @override
  String khatmaCompletedBefore(int n) {
    return 'Anda sudah khatam $n kali sebelum ini';
  }

  @override
  String khatmaDays(int n) {
    return '$n hari';
  }

  @override
  String khatmaPagesPerDay(int n) {
    return 'Kira-kira $n halaman sehari';
  }

  @override
  String get khatmaDailyReminder => 'Peringatan harian';

  @override
  String get khatmaChangeTime => 'Tukar masa';

  @override
  String get khatmaStart => 'Mula khatam';

  @override
  String get khatmaOpen => 'Bebas';

  @override
  String get khatmaOpenTitle => 'Khatam bebas';

  @override
  String get khatmaOpenHint =>
      'Baca ikut kemampuan tanpa tarikh akhir; kedudukan anda disimpan';

  @override
  String get khatmaReminderBodyOpen => 'Bacaan Al-Quran anda menanti';

  @override
  String khatmaFromPage(int n) {
    return 'Dari halaman $n';
  }

  @override
  String get hijriTitle => 'Kalendar Hijrah';

  @override
  String get hijriToday => 'Hari ini';

  @override
  String hijriDate(int day, String month, int year) {
    return '$day $month $year H';
  }

  @override
  String hijriGregorianDate(String date) {
    return '$date M';
  }

  @override
  String get hijriMonth1 => 'Muharam';

  @override
  String get hijriMonth2 => 'Safar';

  @override
  String get hijriMonth3 => 'Rabiulawal';

  @override
  String get hijriMonth4 => 'Rabiulakhir';

  @override
  String get hijriMonth5 => 'Jamadilawal';

  @override
  String get hijriMonth6 => 'Jamadilakhir';

  @override
  String get hijriMonth7 => 'Rejab';

  @override
  String get hijriMonth8 => 'Syaaban';

  @override
  String get hijriMonth9 => 'Ramadan';

  @override
  String get hijriMonth10 => 'Syawal';

  @override
  String get hijriMonth11 => 'Zulkaedah';

  @override
  String get hijriMonth12 => 'Zulhijah';

  @override
  String get hijriGregorianMonth1 => 'Januari';

  @override
  String get hijriGregorianMonth2 => 'Februari';

  @override
  String get hijriGregorianMonth3 => 'Mac';

  @override
  String get hijriGregorianMonth4 => 'April';

  @override
  String get hijriGregorianMonth5 => 'Mei';

  @override
  String get hijriGregorianMonth6 => 'Jun';

  @override
  String get hijriGregorianMonth7 => 'Julai';

  @override
  String get hijriGregorianMonth8 => 'Ogos';

  @override
  String get hijriGregorianMonth9 => 'September';

  @override
  String get hijriGregorianMonth10 => 'Oktober';

  @override
  String get hijriGregorianMonth11 => 'November';

  @override
  String get hijriGregorianMonth12 => 'Disember';

  @override
  String get hijriWeekday1 => 'Isnin';

  @override
  String get hijriWeekday2 => 'Selasa';

  @override
  String get hijriWeekday3 => 'Rabu';

  @override
  String get hijriWeekday4 => 'Khamis';

  @override
  String get hijriWeekday5 => 'Jumaat';

  @override
  String get hijriWeekday6 => 'Sabtu';

  @override
  String get hijriWeekday7 => 'Ahad';

  @override
  String get hijriShortSat => 'Sab';

  @override
  String get hijriShortSun => 'Ahd';

  @override
  String get hijriShortMon => 'Isn';

  @override
  String get hijriShortTue => 'Sel';

  @override
  String get hijriShortWed => 'Rab';

  @override
  String get hijriShortThu => 'Kha';

  @override
  String get hijriShortFri => 'Jum';

  @override
  String get hijriOccasionNewYear => 'Awal Muharam';

  @override
  String get hijriOccasionAshura => 'Hari Asyura';

  @override
  String get hijriOccasionMawlid => 'Maulidur Rasul';

  @override
  String get hijriOccasionIsraMiraj => 'Israk dan Mikraj';

  @override
  String get hijriOccasionMidShaban => 'Malam Nisfu Syaaban';

  @override
  String get hijriOccasionRamadanStart => 'Awal Ramadan';

  @override
  String get hijriOccasionQadr => 'Lailatulqadar (paling mungkin)';

  @override
  String get hijriOccasionFitr => 'Hari Raya Aidilfitri';

  @override
  String get hijriOccasionArafah => 'Hari Arafah';

  @override
  String get hijriOccasionAdha => 'Hari Raya Aidiladha';

  @override
  String get prayerFajr => 'Subuh';

  @override
  String get prayerSunrise => 'Syuruk';

  @override
  String get prayerDhuhr => 'Zohor';

  @override
  String get prayerAsr => 'Asar';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isyak';

  @override
  String get prayerMethodEgyptian => 'Pihak Berkuasa Ukur Am Mesir';

  @override
  String get prayerMethodUmmAlQura => 'Umm al-Qura (Makkah)';

  @override
  String get prayerMethodMwl => 'Liga Muslim Sedunia';

  @override
  String get prayerMethodSingapore => 'Singapura, Malaysia, Indonesia';

  @override
  String get prayerMethodKarachi => 'Universiti Sains Islam Karachi';

  @override
  String get prayerMethodDubai => 'Dubai';

  @override
  String get prayerMethodKuwait => 'Kuwait';

  @override
  String get prayerMethodQatar => 'Qatar';

  @override
  String get prayerMethodTurkey => 'Turki';

  @override
  String get prayerMethodNorthAmerica => 'Amerika Utara';

  @override
  String get prayerLocationOff =>
      'Perkhidmatan lokasi dimatikan, hidupkan dalam tetapan peranti';

  @override
  String get prayerLocationPermission =>
      'Kami memerlukan kebenaran lokasi untuk mengira waktu solat dan arah kiblat';

  @override
  String get prayerLocationFailed =>
      'Lokasi anda tidak dapat dikesan sekarang, cuba lagi';

  @override
  String prayerSoonTitle(String prayer) {
    return '5 minit lagi waktu solat $prayer';
  }

  @override
  String get prayerSoonBody => 'Bersedia dan ambil wuduk';

  @override
  String prayerNowTitle(String prayer) {
    return 'Telah masuk waktu solat $prayer';
  }

  @override
  String get prayerNowBody => 'Marilah solat, marilah menuju kejayaan';

  @override
  String get prayerTitle => 'Waktu solat';

  @override
  String get prayerUpdateLocation => 'Kemas kini lokasi';

  @override
  String get prayerTabTimes => 'Waktu';

  @override
  String get prayerTabQibla => 'Kiblat';

  @override
  String get prayerLocating => 'Mengesan lokasi anda…';

  @override
  String get prayerTryAgain => 'Cuba lagi';

  @override
  String get prayerNotifySwitch =>
      'Peringatan 5 minit sebelum solat dan apabila masuk waktu';

  @override
  String get prayerTryNotification => 'Cuba paparan pemberitahuan';

  @override
  String get prayerCalcMethod => 'Kaedah pengiraan';

  @override
  String get prayerHanafiAsr => 'Asar mengikut mazhab Hanafi';

  @override
  String get prayerQiblaAligned => 'Anda menghadap kiblat ✓';

  @override
  String get prayerQiblaTurn =>
      'Pusingkan telefon sehingga anak panah menghala ke Kaabah';

  @override
  String prayerNoCompass(String deg) {
    return 'Kompas tiada pada peranti ini, arah kiblat $deg° dari utara';
  }

  @override
  String prayerQiblaBearing(String deg) {
    return 'Arah kiblat: $deg° dari utara benar';
  }

  @override
  String prayerHeading(String deg) {
    return 'Arah telefon: $deg°';
  }

  @override
  String get prayerCalibrate =>
      'Untuk ketepatan, jauhkan telefon daripada logam dan magnet, dan gerakkan dalam bentuk angka 8 untuk menentukur kompas';

  @override
  String get prayerDialNorth => 'U';

  @override
  String get prayerDialEast => 'T';

  @override
  String get prayerDialSouth => 'S';

  @override
  String get prayerDialWest => 'B';

  @override
  String prayerNext(String prayer) {
    return 'Solat seterusnya: $prayer';
  }

  @override
  String get prayerRowNoLocation =>
      'Tetapkan lokasi untuk waktu solat dan arah kiblat';

  @override
  String get prayerRowNoLocationHint =>
      'Ketik di sini untuk guna lokasi anda atau pilih bandar';

  @override
  String get prayerRowRefresh => 'Kemas kini lokasi dan waktu';

  @override
  String get notifChannelDaily => 'Peringatan harian';

  @override
  String get notifChannelPrayer => 'Waktu solat';

  @override
  String get notifChannelDailyAyah => 'Ayat hari ini';

  @override
  String dailyAyahTitle(String sura, int n) {
    return 'Ayat hari ini • $sura $n';
  }

  @override
  String audioVerseTitle(String sura, String ayah) {
    return '$sura - Ayat $ayah';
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
  String get audioReciterHusaryTeacher => 'Al-Husary (Guru)';

  @override
  String get audioReciterMinshawiKids =>
      'Al-Minshawi (Guru bersama kanak-kanak)';

  @override
  String get audioReciterSowaid => 'Ayman Suwaid (Pengajaran)';

  @override
  String get playerDefaultTitle => 'Bacaan ayat';

  @override
  String get playerSpeed => 'Kelajuan bacaan';

  @override
  String get playerRepeatEach => 'Ulang setiap ayat';

  @override
  String playerTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kali',
      one: 'Sekali',
    );
    return '$_temp0';
  }

  @override
  String get playerLoopRange => 'Ulang keseluruhan petikan';

  @override
  String get playerLoopRangeHint => 'Main semula dari awal apabila selesai';

  @override
  String get playerReciter => 'Qari';

  @override
  String get playerDownloadsHint => 'Dengar tanpa internet';

  @override
  String get playerPlaySequential => 'Main berturutan dari ayat ini';

  @override
  String get playerPrevious => 'Ayat sebelumnya';

  @override
  String get playerNext => 'Ayat seterusnya';

  @override
  String get downloadsTitle => 'Muat turun';

  @override
  String downloadsFailedSura(String sura) {
    return 'Gagal memuat turun $sura, semak sambungan internet';
  }

  @override
  String get downloadsFailed => 'Gagal memuat turun, semak sambungan internet';

  @override
  String get downloadsDeleteAllTitle => 'Padam semua muat turun';

  @override
  String downloadsDeleteAllBody(String size) {
    return '$size fail audio akan dipadam.';
  }

  @override
  String get downloadsKeep => 'Batal';

  @override
  String get downloadsDelete => 'Padam';

  @override
  String get downloadsDeleteAll => 'Padam semua';

  @override
  String downloadsReciter(String name) {
    return 'Qari: $name';
  }

  @override
  String downloadsUsedSpace(String size) {
    return 'Ruang digunakan: $size';
  }

  @override
  String get downloadsCancel => 'Batal';

  @override
  String get downloadsDownload => 'Muat turun';

  @override
  String get downloadsComplete => 'Dimuat turun sepenuhnya';

  @override
  String downloadsPartial(String done, String total) {
    return '$done daripada $total ayat';
  }

  @override
  String downloadsAyahs(String n) {
    return '$n ayat';
  }

  @override
  String get downloadsCancelSura => 'Batal muat turun';

  @override
  String get downloadsSuraOffline =>
      'Muat turun surah untuk didengar tanpa internet';

  @override
  String get settingsTitle => 'Tetapan';

  @override
  String get settingsMode => 'Tema';

  @override
  String get settingsThemeSystem => 'Automatik';

  @override
  String get settingsThemeLight => 'Cerah';

  @override
  String get settingsThemeDark => 'Gelap';

  @override
  String get settingsThemeSepia => 'Sepia';

  @override
  String get settingsQuranFont => 'Fon mushaf';

  @override
  String get settingsWordSpacing => 'Jarak antara perkataan';

  @override
  String settingsFontSize(String size) {
    return 'Saiz fon: $size';
  }

  @override
  String get settingsFontHafs => 'Hafs';

  @override
  String get settingsFontMajeed => 'Al-Majeed';

  @override
  String get settingsFontNabi => 'Nabi';

  @override
  String loadingPreparing(String percent) {
    return 'Menyediakan Al-Quran... $percent%';
  }

  @override
  String get loadingNow => 'Memuatkan...';

  @override
  String get reciteTitle => 'Semakan hafazan';

  @override
  String get reciteModeMemory => 'Semakan hafazan';

  @override
  String get reciteModeTalqeen => 'Talqin (dengar dan ulang)';

  @override
  String get reciteTalqeenDesc =>
      'Qari membaca ayat, kemudian kanak-kanak mengulanginya. Jika salah atau lambat, ayat diulang';

  @override
  String get reciteMemoryDesc =>
      'Kanak-kanak membaca dari hafazan, dan setiap perkataan muncul apabila dibaca dengan betul';

  @override
  String reciteStartFromAyah(int n) {
    return 'Mula dari ayat $n';
  }

  @override
  String get reciteHelp => 'Bantuan';

  @override
  String get reciteHelpDesc =>
      'Jika pembaca berhenti, perkataan seterusnya diperdengarkan supaya dia dapat meneruskan sendiri';

  @override
  String get reciteReciter => 'Qari';

  @override
  String get reciteTalqeenDelayPrompt =>
      'Ayat diulang jika kanak-kanak belum mula dalam:';

  @override
  String get reciteHelpDelayPrompt => 'Selepas berapa saat berhenti?';

  @override
  String reciteSeconds(int n) {
    return '$n saat';
  }

  @override
  String get reciteLenient => 'Toleransi sebutan';

  @override
  String get reciteLenientDesc =>
      'Untuk kanak-kanak atau sebutan yang kurang jelas';

  @override
  String get reciteStart => 'Mula semakan';

  @override
  String get reciteSearchHint => 'Cari nama atau nombor surah';

  @override
  String get reciteNoSura => 'Tiada surah dengan nama itu';

  @override
  String reciteAyahCount(int n) {
    return '$n ayat';
  }

  @override
  String get reciteListenError =>
      'Gagal mendengar. Ketik mikrofon dan cuba lagi';

  @override
  String get reciteSpeechUnavailable =>
      'Pengecaman suara tidak tersedia pada peranti ini';

  @override
  String get reciteFinished => 'Semakan selesai';

  @override
  String reciteAccuracy(int pct) {
    return 'Ketepatan: $pct%';
  }

  @override
  String reciteHelpedWords(int n) {
    return 'Dibantu pada $n perkataan';
  }

  @override
  String get reciteOk => 'Selesai';

  @override
  String get reciteShowText => 'Tunjuk teks';

  @override
  String get reciteHideText => 'Sembunyi teks';

  @override
  String reciteAyahOf(String n, int total) {
    return 'Ayat $n daripada $total';
  }

  @override
  String get reciteSkipAyah => 'Langkau ayat';

  @override
  String talqeenTitle(String sura) {
    return 'Talqin • $sura';
  }

  @override
  String get talqeenListening => 'Mendengar…';

  @override
  String get talqeenChecking => 'Menyemak bacaan anda…';

  @override
  String get talqeenCloudUnreachable =>
      'Tidak dapat menghubungi perkhidmatan pengecaman suara';

  @override
  String get talqeenCloudFallback =>
      'Perkhidmatan awan gagal, menggunakan pengecaman peranti';

  @override
  String get talqeenFinished => 'Syabas! Talqin selesai';

  @override
  String get talqeenFirstTry => 'Anda membaca semua ayat pada cubaan pertama';

  @override
  String talqeenRepeats(int n) {
    return 'Ayat diulang $n kali sehingga anda menguasainya';
  }

  @override
  String talqeenHeard(String text) {
    return 'Didengar: $text';
  }

  @override
  String talqeenMic(String note) {
    return 'Mikrofon: $note';
  }

  @override
  String get talqeenIdle => 'Ketik mula supaya qari membacakan ayat';

  @override
  String get talqeenQari => 'Dengar qari…';

  @override
  String get talqeenYourTurn => 'Giliran anda! Bacalah ayat';

  @override
  String get talqeenWellDone => 'Syabas!';

  @override
  String get talqeenRetry => 'Mari dengar sekali lagi';

  @override
  String get talqeenReplay => 'Ulang';

  @override
  String get talqeenNext => 'Seterusnya';

  @override
  String get hifzTitle => 'Hafazan & ulang kaji';

  @override
  String hifzAdded(int n, String sura) {
    return '$n ayat daripada $sura ditambah untuk ulang kaji';
  }

  @override
  String get hifzAdd => 'Tambah hafazan';

  @override
  String get hifzMine => 'Hafazan saya';

  @override
  String hifzDueToday(int n) {
    return '$n ayat untuk ulang kaji hari ini';
  }

  @override
  String get hifzNoneDue => 'Tiada ulang kaji hari ini';

  @override
  String get hifzSrsTip =>
      'Ulangan berjarak mengukuhkan hafazan dengan usaha minimum';

  @override
  String get hifzAddTip => 'Tambah surah atau petikan untuk mula menghafaz';

  @override
  String get hifzStartReview => 'Mula ulang kaji';

  @override
  String get hifzEmpty => 'Belum ada hafazan yang ditambah';

  @override
  String hifzProgress(int count, int total) {
    return '$count daripada $total ayat';
  }

  @override
  String get hifzRemove => 'Buang daripada hafazan';

  @override
  String get hifzSearchSura => 'Cari surah';

  @override
  String hifzRange(int from, int to) {
    return 'Dari ayat $from hingga ayat $to';
  }

  @override
  String hifzAddCount(int n) {
    return 'Tambah $n ayat';
  }

  @override
  String get hifzReviewDone => 'Syabas! Ulang kaji selesai';

  @override
  String hifzReviewSummary(int n, int again) {
    String _temp0 = intl.Intl.pluralLogic(
      again,
      locale: localeName,
      other: 'Anda mengulang kaji $n ayat dan mengulang $again',
      zero: 'Anda mengulang kaji $n ayat',
    );
    return '$_temp0';
  }

  @override
  String hifzCounter(int n, int total) {
    return '$n daripada $total';
  }

  @override
  String hifzVerseRef(String sura, String n) {
    return '$sura • Ayat $n';
  }

  @override
  String get hifzRecallPrompt => 'Bacalah ayat dari hafazan anda';

  @override
  String get hifzNextAyahPrompt => 'Apakah ayat seterusnya?';

  @override
  String get hifzHint => 'Petunjuk';

  @override
  String get hifzReveal => 'Tunjuk ayat';

  @override
  String get hifzListen => 'Dengar untuk semak';

  @override
  String get hifzGradeAgain => 'Lupa';

  @override
  String get hifzGradeHard => 'Sukar';

  @override
  String get hifzGradeGood => 'Baik';

  @override
  String get hifzGradeEasy => 'Mudah';

  @override
  String get quizTitle => 'Uji hafazan anda';

  @override
  String get quizNotEnough =>
      'Ayat tidak mencukupi untuk kuiz, pilih skop yang lebih luas';

  @override
  String get quizIntro =>
      '10 soalan: lengkapkan ayat, ayat seterusnya, dan surah mana';

  @override
  String quizBest(int n) {
    return 'Skor terbaik: $n daripada 10';
  }

  @override
  String get quizFromMine => 'Dari hafazan saya';

  @override
  String get quizFromMineDesc => 'Soalan daripada ayat yang anda hafaz';

  @override
  String get quizOneSura => 'Surah tertentu';

  @override
  String get quizOneSuraDesc => 'Pilih surah dan uji diri anda';

  @override
  String get quizJuzAmma => 'Juzuk Amma';

  @override
  String get quizJuzAmmaDesc => 'Surah An-Naba\' hingga An-Nas';

  @override
  String get quizWhole => 'Seluruh Al-Quran';

  @override
  String get quizWholeDesc => 'Cabaran daripada seluruh mushaf';

  @override
  String get quizCompleteAyah => 'Lengkapkan ayat';

  @override
  String get quizWhichSura => 'Ayat ini daripada surah mana?';

  @override
  String get quizPerfect => 'Cemerlang! 🌟';

  @override
  String get quizOver => 'Kuiz tamat';

  @override
  String quizScore(int score, int total) {
    return 'Skor anda: $score daripada $total';
  }

  @override
  String quizRoundTitle(String title, int n, int total) {
    return '$title • $n daripada $total';
  }

  @override
  String get quizNextQuestion => 'Soalan seterusnya';

  @override
  String get quizResult => 'Keputusan';

  @override
  String quizSuraFallback(int n) {
    return 'Surah $n';
  }

  @override
  String get statsTitle => 'Statistik saya';

  @override
  String get statsTodayVerses => 'Ayat hari ini';

  @override
  String get statsLongest => 'Rentetan terpanjang';

  @override
  String statsDays(int n) {
    return '$n hari';
  }

  @override
  String get statsVersesRead => 'Ayat dibaca';

  @override
  String get statsOfMushaf => 'Daripada mushaf';

  @override
  String get statsLast7Days => '7 hari lepas';

  @override
  String get statsAchievements => 'Pencapaian';

  @override
  String get statsStreakStart =>
      'Mulakan rentetan anda hari ini dengan membaca satu ayat';

  @override
  String get statsStreakActive => 'Rentetan berterusan, syabas!';

  @override
  String get statsStreakKeep => 'Baca hari ini untuk mengekalkan rentetan anda';

  @override
  String get statsAchFirst => 'Permulaan';

  @override
  String get statsAchFirstHint => 'Baca ayat pertama';

  @override
  String get statsAchWeek => 'Seminggu berturut';

  @override
  String get statsAchWeekHint => '7 hari berturut-turut';

  @override
  String get statsAchMonth => 'Sebulan berturut';

  @override
  String get statsAchMonthHint => '30 hari berturut-turut';

  @override
  String get statsAchThousand => 'Seribu ayat';

  @override
  String get statsAchThousandHint => 'Baca 1,000 ayat';

  @override
  String get statsAchAllSuras => 'Semua surah';

  @override
  String get statsAchAllSurasHint => 'Baca daripada kesemua 114 surah';

  @override
  String get statsAchKhatma => 'Khatam pertama';

  @override
  String get statsAchKhatmaHint => 'Selesaikan satu khatam penuh';

  @override
  String get homeHijriCalendar => 'Kalendar Hijrah';

  @override
  String get homeAppearance => 'Tetapan';

  @override
  String get homeSearchHint => 'Cari surah dan ayat...';

  @override
  String get homeSuraIndex => 'Senarai surah';

  @override
  String homeGregorianDate(String date) {
    return '$date';
  }

  @override
  String homeSuraNumber(int n) {
    return 'Surah ke-$n';
  }

  @override
  String get homeContinueReading => 'Teruskan membaca';

  @override
  String homeLastReadAyah(int n) {
    return 'Ayat $n';
  }

  @override
  String get homeContinue => 'Teruskan';

  @override
  String get homeDailyAyahTime => 'Masa pemberitahuan ayat hari ini';

  @override
  String homeDailyAyahScheduled(String time) {
    return 'Anda akan menerima satu ayat setiap hari pada pukul $time';
  }

  @override
  String get homeDailyAyah => 'Ayat hari ini';

  @override
  String get homeDailyAyahOff => 'Matikan pemberitahuan harian';

  @override
  String get homeDailyAyahOn => 'Pemberitahuan harian';

  @override
  String get homeQuickPrayer => 'Solat';

  @override
  String get homeQuickQibla => 'Kiblat';

  @override
  String get homeQuickKhatma => 'Khatam';

  @override
  String get homeQuickHifz => 'Hafazan';

  @override
  String get homeQuickQuiz => 'Kuiz';

  @override
  String get homeQuickRecite => 'Semakan';

  @override
  String get homeQuickStats => 'Statistik';

  @override
  String get homeQuickDownloads => 'Muat turun';

  @override
  String get homeQuickLibrary => 'Pustaka';

  @override
  String get homeQuickAccess => 'Akses pantas';

  @override
  String get homeStartReading => 'Mula membaca';

  @override
  String get homeStart => 'Mula';

  @override
  String get homeQuickHifzRecite => 'Hafazan & tasmik';

  @override
  String get homeKhatmaYours => 'Khatam anda';

  @override
  String get homeKhatmaContinue => 'Teruskan khatam';

  @override
  String get homeKhatmaStart => 'Mulakan khatam baharu';

  @override
  String get homeKhatmaDoneToday => 'Bacaan hari ini selesai ✓';

  @override
  String get homeKhatmaToday => 'Bacaan hari ini';

  @override
  String get homeKhatmaPitch =>
      'Bahagikan Al-Quran mengikut hari dengan peringatan harian';

  @override
  String homeKhatmaProgress(int start, int end, String percent) {
    return 'Muka surat $start - $end • $percent% daripada khatam';
  }

  @override
  String get homeMeccan => 'Makkiyah';

  @override
  String get homeMedinan => 'Madaniyah';

  @override
  String readerAyahCount(int count) {
    return '$count ayat';
  }

  @override
  String readerSuraAyah(String sura, String aya) {
    return '$sura • Ayat $aya';
  }

  @override
  String readerSuraNumber(int n) {
    return 'Surah $n';
  }

  @override
  String get readerNotice => 'Perhatian';

  @override
  String get readerStopOrBackground =>
      'Hentikan bacaan atau teruskan di latar belakang?';

  @override
  String get readerStop => 'Hentikan';

  @override
  String get readerKeepPlaying => 'Teruskan';

  @override
  String get readerShowCards => 'Papar ayat sebagai kad';

  @override
  String get readerShowFlow => 'Paparan bersambung seperti mushaf';

  @override
  String get readerSuraAyat => 'Ayat surah';

  @override
  String get readerQuranSura => 'Surah Al-Quran';

  @override
  String get readerContinuePrompt =>
      'Teruskan membaca dari tempat anda berhenti?';

  @override
  String get readerYesContinue => 'Ya, teruskan';

  @override
  String get readerStartOver => 'Mula semula';

  @override
  String get readerStopPlayback => 'Hentikan main';

  @override
  String get readerPlayAll => 'Main semua';

  @override
  String readerMiniTitle(String sura, int aya) {
    return '$sura - Ayat $aya';
  }

  @override
  String get readerPrevAyah => 'Ayat sebelumnya';

  @override
  String get readerNextAyah => 'Ayat seterusnya';

  @override
  String get readerZoomOut => 'Kecilkan fon';

  @override
  String get readerZoomIn => 'Besarkan fon';

  @override
  String get readerSourceMuyassar => 'Tafsir Al-Muyassar';

  @override
  String get readerSourceMukhtasar => 'Al-Mukhtasar fi Tafsir Al-Quran';

  @override
  String get readerSourceSaadi => 'Tafsir As-Sa\'di';

  @override
  String get readerMeaning => 'Makna';

  @override
  String readerSource(String source) {
    return 'Sumber: $source';
  }

  @override
  String get readerTranslation => 'Terjemahan';

  @override
  String get readerReplayWord => 'Main semula';

  @override
  String get readerAyahTafsir => 'Tafsir ayat';

  @override
  String get bookmarkTitle => 'Penanda buku';

  @override
  String get bookmarkAll => 'Semua';

  @override
  String get bookmarkEmpty => 'Belum ada penanda buku';

  @override
  String get bookmarkEmptyHint =>
      'Ketik ikon penanda buku di sebelah mana-mana ayat';

  @override
  String get bookmarkSaved => 'Penanda buku disimpan';

  @override
  String get bookmarkAdd => 'Tambah penanda buku';

  @override
  String get bookmarkEdit => 'Sunting penanda buku';

  @override
  String get bookmarkNoteHint => 'Nota (pilihan)';

  @override
  String get bookmarkDelete => 'Padam';

  @override
  String get bookmarkSave => 'Simpan';

  @override
  String get shareStyleEmerald => 'Zamrud';

  @override
  String get shareStyleNight => 'Malam';

  @override
  String get shareStylePaper => 'Kertas';

  @override
  String get shareStylePattern => 'Hiasan';

  @override
  String get shareText => 'Teks';

  @override
  String get shareAsImage => 'Kongsi sebagai imej';

  @override
  String get searchHint => 'Cari perkataan Arab atau sebahagian ayat…';

  @override
  String get searchScopeText => 'Teks ayat';

  @override
  String get searchScopeTafsir => 'Mengikut topik (tafsir)';

  @override
  String get searchAllSuras => 'Semua surah';

  @override
  String get searchAllJuz => 'Semua juzuk';

  @override
  String searchJuz(int n) {
    return 'Juzuk $n';
  }

  @override
  String get searchTips =>
      'Taip bahasa Arab tanpa baris, dalam apa-apa susunan perkataan, atau pilih “Mengikut topik” untuk mencari makna ayat';

  @override
  String get searchNoResults => 'Tiada hasil';

  @override
  String get searchSuras => 'Surah';

  @override
  String get searchCapped => 'Memaparkan 300 hasil pertama, kecilkan carian';

  @override
  String searchHitRef(String sura, int aya, int juz) {
    return '$sura • Ayat $aya • Juzuk $juz';
  }

  @override
  String get updateRequiredTitle => 'Kemas kini diperlukan';

  @override
  String get updateRequiredBody =>
      'Versi ini tidak lagi disokong. Kemas kini aplikasi untuk meneruskan.';

  @override
  String get updateAvailableTitle => 'Kemas kini baharu tersedia';

  @override
  String get updateAvailableBody =>
      'Kemas kini untuk mendapatkan ciri dan pembaikan terkini.';

  @override
  String get updateNow => 'Kemas kini sekarang';

  @override
  String get updateLater => 'Nanti';

  @override
  String get audioPlayFailed =>
      'Tidak dapat memainkan bacaan. Semak sambungan internet atau muat turun surah.';

  @override
  String get audioClipFailed =>
      'Tidak dapat memainkan audio perkataan. Semak sambungan internet.';

  @override
  String homeLastReadAyahPage(int n, int page) {
    return 'Ayat $n • Halaman $page';
  }

  @override
  String get prayerSettingsTitle => 'Tetapan solat';

  @override
  String get prayerAlertsSection => 'Pemberitahuan';

  @override
  String get prayerAlertOnTime => 'Maklumkan apabila masuk waktu solat';

  @override
  String get prayerAlertOnTimeHint =>
      'Lima waktu solat; tiada pemberitahuan ketika syuruk';

  @override
  String get prayerTryAdhan => 'Cuba azan';

  @override
  String get prayerTryAdhanHint =>
      'Pemberitahuan ujian akan tiba dalam beberapa saat';

  @override
  String get prayerTryAdhanSent =>
      'Azan ujian akan berbunyi dalam beberapa saat';

  @override
  String get prayerExactOn => 'Penggera tepat dihidupkan';

  @override
  String get prayerExactOnHint => 'Azan berbunyi tepat pada waktunya';

  @override
  String get prayerExactOff => 'Penggera tepat dimatikan';

  @override
  String get prayerExactOffHint =>
      'Azan mungkin lewat. Ketik untuk menghidupkan';

  @override
  String get prayerPerPrayerSection => 'Pemberitahuan setiap solat';

  @override
  String get prayerCalcSection => 'Pengiraan';

  @override
  String get prayerAsrTime => 'Waktu Asar';

  @override
  String get prayerAsrHanafiHint =>
      'Hanafi (bayang-bayang dua kali panjang objek)';

  @override
  String get prayerAsrStandardHint =>
      'Jumhur (bayang-bayang sama panjang dengan objek)';

  @override
  String get prayerAsrStandard => 'Jumhur';

  @override
  String get prayerAsrHanafi => 'Hanafi';

  @override
  String get prayerAsrStandardShort => 'Asar Jumhur';

  @override
  String get prayerAsrHanafiShort => 'Asar Hanafi';

  @override
  String get prayerHijriSection => 'Tarikh Hijrah';

  @override
  String get prayerHijriAdjustHint =>
      'Laraskan sehari atau dua mengikut rukyah hilal di negara anda';

  @override
  String get prayerHijriMinusDay => 'Tolak satu hari';

  @override
  String get prayerHijriPlusDay => 'Tambah satu hari';

  @override
  String get prayerHomeScreenSection => 'Skrin utama';

  @override
  String get prayerAddWidget => 'Tambah widget waktu solat';

  @override
  String get prayerAddWidgetHint =>
      'Solat seterusnya dan kiraan detik di skrin utama';

  @override
  String get prayerLocationSection => 'Lokasi';

  @override
  String get prayerCurrentLocation => 'Lokasi semasa anda';

  @override
  String get prayerUpdateFromCurrent =>
      'Kemas kini daripada lokasi semasa saya';

  @override
  String get prayerPickCity => 'Pilih bandar secara manual';

  @override
  String get prayerMovedTitle => 'Nampaknya anda berada di tempat lain';

  @override
  String get prayerMovedBody =>
      'Kemas kini lokasi supaya waktu solat dan arah kiblat tepat di sini.';

  @override
  String get prayerMovedAction => 'Kemas kini';

  @override
  String get prayerLateTitle => 'Azan mungkin lewat beberapa minit';

  @override
  String get prayerLateBody =>
      'Benarkan “Penggera & peringatan” supaya azan berbunyi tepat pada waktunya.';

  @override
  String get prayerLateAction => 'Hidupkan';

  @override
  String get prayerHide => 'Sembunyikan';

  @override
  String prayerHeroSemantics(
      String prayer, String time, int hours, int minutes) {
    return 'Solat seterusnya $prayer pada pukul $time, lagi $hours jam $minutes minit';
  }

  @override
  String get prayerTomorrow => 'Esok';

  @override
  String prayerSince(String prayer, String time) {
    return 'Sejak $prayer $time';
  }

  @override
  String prayerElapsed(int pct) {
    return '$pct% masa telah berlalu';
  }

  @override
  String get prayerAdhanOn => 'Pemberitahuan azan hidup';

  @override
  String get prayerAdhanOff => 'Pemberitahuan azan mati';

  @override
  String get prayerRemaining => 'lagi';

  @override
  String get prayerSunriseNote => 'Untuk makluman, bukan waktu solat';

  @override
  String get prayerUpcoming => 'Seterusnya';

  @override
  String prayerAlertTooltip(String prayer, String mode) {
    return 'Pemberitahuan $prayer: $mode';
  }

  @override
  String prayerAlertTitle(String prayer) {
    return 'Pemberitahuan solat $prayer';
  }

  @override
  String get prayerAlertAllOff =>
      'Pemberitahuan solat dimatikan. Hidupkan dalam tetapan supaya pilihan ini berfungsi.';

  @override
  String get prayerAlertType => 'Jenis pemberitahuan';

  @override
  String get prayerAlertAdhan => 'Azan';

  @override
  String get prayerAlertNotify => 'Pemberitahuan';

  @override
  String get prayerAlertOff => 'Mati';

  @override
  String get prayerReminderBefore => 'Peringatan sebelum solat';

  @override
  String get prayerReminderNone => 'Tiada';

  @override
  String prayerMinutesShort(int n) {
    return '$n min';
  }

  @override
  String get prayerReminderOnly =>
      'Anda hanya akan menerima peringatan, tanpa pemberitahuan apabila masuk waktu.';

  @override
  String prayerAlertSummaryReminder(String mode, int n) {
    return '$mode · peringatan $n min sebelum';
  }

  @override
  String prayerReminderTitle(int n, String prayer) {
    return 'Lagi $n minit: solat $prayer';
  }

  @override
  String get prayerIntroTitle => 'Waktu tepat untuk lokasi anda';

  @override
  String get prayerIntroBody =>
      'Kami menggunakan anggaran lokasi anda untuk mengira waktu solat dan arah kiblat. Lokasi kekal dalam peranti anda dan tidak dihantar ke mana-mana.';

  @override
  String get prayerUseMyLocation => 'Gunakan lokasi saya';

  @override
  String get prayerSearchCity => 'Cari bandar';

  @override
  String get prayerNoCity => 'Tiada bandar dengan nama itu';

  @override
  String get adhanName => 'Azan';

  @override
  String get adhanFajr => 'Azan Subuh';

  @override
  String get adhanTestTitle => 'Azan ujian';

  @override
  String get adhanTestBody =>
      'Beginilah pemberitahuan masuk waktu solat akan sampai kepada anda';

  @override
  String get notifAdhanChannelDesc =>
      'Pemberitahuan apabila masuk waktu setiap solat';

  @override
  String get notifStopAdhan => 'Hentikan azan';

  @override
  String get notifPrayerNotifyChannel => 'Waktu solat (pemberitahuan)';

  @override
  String get notifPrayerNotifyChannelDesc =>
      'Pemberitahuan dengan nada biasa untuk solat yang ditetapkan kepada “Pemberitahuan”';

  @override
  String get notifReminderChannelDesc =>
      'Peringatan beberapa minit sebelum waktu solat';

  @override
  String get adhanSoundTitle => 'Suara azan';

  @override
  String get adhanSoundAllPrayers => 'Semua solat';

  @override
  String get adhanSoundFajrHint =>
      'Azan Subuh mengandungi “Ash-solatu khairun minan naum”, jadi anda boleh memilih suara khas untuknya.';

  @override
  String get adhanSoundAllHint =>
      'Suara azan yang berkumandang apabila masuk waktu setiap solat.';

  @override
  String get adhanSoundOnPhone => 'Di telefon anda';

  @override
  String get adhanSoundSame => 'Sama seperti suara azan';

  @override
  String get adhanSoundBuiltin => 'Azan Masjidil Haram · Abdulmalik al-Mulla';

  @override
  String get adhanSoundBuiltinHint =>
      'Terbina dalam aplikasi, berfungsi tanpa internet';

  @override
  String get adhanSoundDefaultTone => 'Nada pemberitahuan lalai';

  @override
  String get adhanSoundDefaultToneHint => 'Nada biasa telefon anda';

  @override
  String get adhanSoundFile => 'Fail daripada telefon anda';

  @override
  String get adhanSoundFileHint => 'Pilih mana-mana fail audio yang anda ada';

  @override
  String get adhanSoundDownloadable => 'Suara yang dimuat turun sekali';

  @override
  String get adhanSoundCatalogTip =>
      'Ketik mana-mana suara untuk memuat turunnya sekali dan menjadikannya suara azan, kemudian ia berfungsi tanpa internet. Butang main memperdengarkan sampel dahulu.';

  @override
  String get adhanSoundLoadingList => 'Memuatkan senarai suara…';

  @override
  String get adhanSoundListFailed => 'Gagal memuatkan senarai suara';

  @override
  String get adhanSoundListFailedHint =>
      'Semak sambungan internet dan cuba lagi';

  @override
  String get retryAction => 'Cuba lagi';

  @override
  String get adhanSoundComingSoon => 'Suara muazin akan datang';

  @override
  String get adhanSoundComingSoonHint =>
      'Akan ditambah di sini tanpa mengemas kini aplikasi';

  @override
  String get adhanSoundStopSample => 'Hentikan sampel';

  @override
  String get adhanSoundPlaySample => 'Main sampel';

  @override
  String adhanSoundPlaySampleOf(String name) {
    return 'Main sampel $name';
  }

  @override
  String get adhanSoundFajrVersion => 'Versi Subuh';

  @override
  String get adhanSoundSample => 'Sampel';

  @override
  String get adhanSoundLoading => 'Memuatkan…';

  @override
  String get adhanSoundDownloaded => 'Suara dimuat turun';

  @override
  String get adhanSoundFailed => 'Berlaku masalah, cuba lagi';

  @override
  String get adhanSoundDenied =>
      'Kami perlukan kebenaran storan supaya telefon dapat memainkan suara';

  @override
  String get adhanSoundDownloadStopped =>
      'Muat turun terhenti. Semak sambungan dan cuba lagi';

  @override
  String get adhanSoundTooBig =>
      'Fail melebihi 20 MB, pilih fail yang lebih kecil';

  @override
  String get adhanSoundPreviewFailed =>
      'Gagal memainkan sampel. Semak sambungan dan cuba lagi';

  @override
  String adhanSoundSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'Kini menjadi suara azan Subuh',
        'other': 'Kini menjadi suara azan',
      },
    );
    return '$_temp0';
  }

  @override
  String adhanSoundDownloadedSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'Selesai dimuat turun dan kini menjadi suara azan Subuh',
        'other': 'Selesai dimuat turun dan kini menjadi suara azan',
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
            'Fail disalin ke dalam aplikasi dan kini menjadi suara azan Subuh',
        'other': 'Fail disalin ke dalam aplikasi dan kini menjadi suara azan',
      },
    );
    return '$_temp0';
  }

  @override
  String qiblaAccuracy(String level) {
    return 'Ketepatan kompas: $level';
  }

  @override
  String get qiblaAccHigh => 'tinggi';

  @override
  String get qiblaAccMedium => 'sederhana';

  @override
  String get qiblaAccLow => 'rendah';

  @override
  String get qiblaAccUnknown => 'tidak diketahui';

  @override
  String get qiblaCalibrate => 'Kalibrasi';

  @override
  String get qiblaLowAccuracy =>
      'Ketepatan kompas rendah, arah mungkin tidak tepat.';

  @override
  String get qiblaCalibrateTitle => 'Kalibrasi kompas';

  @override
  String get qiblaCalibrateTip1 =>
      'Gerakkan telefon di udara membentuk angka 8, sebanyak 3 hingga 4 kali.';

  @override
  String get qiblaCalibrateTip2 =>
      'Jauhi objek logam, magnet dan sarung bermagnet.';

  @override
  String get qiblaCalibrateTip3 =>
      'Pegang telefon secara mendatar selari dengan tanah semasa membaca arah.';

  @override
  String get qiblaNoSensor =>
      'Peranti ini tiada penderia kompas, jadi berikut cara lain untuk mengetahui arah.';

  @override
  String qiblaToward(String dir) {
    return 'Ke arah $dir, dari utara benar';
  }

  @override
  String get qiblaBySun => 'Menggunakan matahari';

  @override
  String get qiblaRight => 'ke kanan';

  @override
  String get qiblaLeft => 'ke kiri';

  @override
  String qiblaSunTurn(String dir, int deg) {
    return 'Hadap ke arah matahari, kemudian pusing $dir kira-kira $deg° untuk menghadap kiblat.';
  }

  @override
  String get qiblaSunDown =>
      'Matahari tidak kelihatan sekarang. Gunakan arah dalam darjah atau mihrab masjid terdekat.';

  @override
  String get qiblaAroundYou => 'Di sekeliling anda';

  @override
  String get qiblaMihrab =>
      'Mihrab mana-mana masjid berdekatan menghala ke kiblat.';

  @override
  String get qiblaReading => 'Membaca kompas…';

  @override
  String qiblaTurn(String dir, int deg) {
    return 'Pusing $dir $deg°';
  }

  @override
  String get qiblaYourHeading => 'Arah anda';

  @override
  String get qiblaDeclination => 'Deklinasi magnet';

  @override
  String get qiblaFooter =>
      'Kiblat dikira dari utara benar. Pegang telefon secara mendatar dan jauhkan daripada logam dan magnet.';

  @override
  String get qiblaDirN => 'utara';

  @override
  String get qiblaDirNE => 'timur laut';

  @override
  String get qiblaDirE => 'timur';

  @override
  String get qiblaDirSE => 'tenggara';

  @override
  String get qiblaDirS => 'selatan';

  @override
  String get qiblaDirSW => 'barat daya';

  @override
  String get qiblaDirW => 'barat';

  @override
  String get qiblaDirNW => 'barat laut';

  @override
  String readerJuzLabel(String n) {
    return 'Juzuk $n';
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
  String get readerPrevSura => 'Surah sebelumnya';

  @override
  String get readerNextSura => 'Surah seterusnya';

  @override
  String get readerMore => 'Lagi';

  @override
  String get readerFontSize => 'Saiz fon';

  @override
  String readerCancelDownloadPct(String pct) {
    return 'Batal muat turun ($pct%)';
  }

  @override
  String get readerSuraDownloaded => 'Surah telah dimuat turun';

  @override
  String get readerDownloadSura => 'Muat turun surah';

  @override
  String get readerRecitationSettings => 'Tetapan bacaan';

  @override
  String get readerPlayAyah => 'Main ayat';

  @override
  String get readerPlayFromAyah => 'Main dari ayat ini';

  @override
  String get readerTafsir => 'Tafsir';

  @override
  String get readerWordMeanings => 'Makna perkataan';

  @override
  String get readerShareAyah => 'Kongsi ayat';

  @override
  String get readerAyahOptions => 'Pilihan ayat';

  @override
  String get readerSajdaMark => 'Ayat sajdah';

  @override
  String get audioAyahLoadFailed =>
      'Tidak dapat memuatkan ayat. Semak sambungan internet atau muat turun surah.';

  @override
  String get prayerAutoLocation => 'Lokasi automatik';

  @override
  String get prayerAutoLocationOn => 'mengikut anda';

  @override
  String get prayerAutoLocationOff =>
      'Pilih salah satu bandar anda, atau tambah';

  @override
  String get prayerAddCity => 'Tambah bandar';

  @override
  String get prayerRemoveCity => 'Buang bandar';

  @override
  String get readerModeTipTitle => 'Tiga cara membaca';

  @override
  String get readerModeTipBody =>
      'Butang ini bertukar antara kad ayat, teks bersambung dan halaman mushaf bercetak.';

  @override
  String get readerModeTipOk => 'Faham';

  @override
  String get ramadanMode => 'Mod Ramadan';

  @override
  String get ramadanModeAuto => 'Automatik';

  @override
  String get ramadanModeOn => 'Hidup';

  @override
  String get ramadanModeOff => 'Mati';

  @override
  String get ramadanModeHint =>
      'Automatik: dipaparkan semasa Ramadan mengikut tarikh Hijrah. Hidup: pratonton bila-bila masa.';

  @override
  String get ramadanKareem => 'Ramadan Kareem';

  @override
  String ramadanTodayDay(String day) {
    return 'Hari ke-$day Ramadan';
  }

  @override
  String ramadanStartsOn(String date) {
    return 'Ramadan bermula $date';
  }

  @override
  String get ramadanUntilIftar => 'Menjelang berbuka';

  @override
  String get ramadanUntilImsak => 'Menjelang imsak';

  @override
  String get ramadanImsak => 'Imsak';

  @override
  String get ramadanIftar => 'Berbuka';

  @override
  String get ramadanIftarDuaTitle => 'Doa berbuka puasa';

  @override
  String get ramadanIftarDuaMeaning =>
      '“Telah hilang dahaga, telah basah urat-urat, dan telah tetap pahala, insya-Allah.” (Riwayat Abu Daud)';

  @override
  String get ramadanKhatmaTitle => 'Khatam al-Quran dalam Ramadan';

  @override
  String ramadanKhatmaPitch(String days, String pages) {
    return '$days hari • $pages muka surat sehari';
  }

  @override
  String get ramadanKhatmaStart => 'Mula';

  @override
  String get ramadanImsakiya => 'Jadual imsakiah';

  @override
  String ramadanImsakiyaTitle(String year) {
    return 'Jadual imsakiah Ramadan $year H';
  }

  @override
  String get ramadanNoLocation =>
      'Tetapkan lokasi anda di skrin waktu solat untuk melihat waktu imsak dan berbuka.';

  @override
  String get ramadanOpenPrayer => 'Buka waktu solat';

  @override
  String get ramadanDayCol => 'Hari';

  @override
  String get ramadanImsakBefore => 'Imsak sebelum subuh';

  @override
  String get ramadanSuhoorAlert => 'Peringatan sahur';

  @override
  String ramadanSuhoorAlertHint(String m) {
    return '$m minit sebelum imsak, hari Ramadan sahaja';
  }

  @override
  String get ramadanIftarAlert => 'Makluman berbuka';

  @override
  String get ramadanIftarAlertHint => 'Ketika maghrib, hari Ramadan sahaja';

  @override
  String get ramadanSuhoorNotifTitle => 'Sahur';

  @override
  String ramadanSuhoorNotifBody(String m) {
    return '$m minit lagi sebelum imsak. Bersahurlah, kerana pada sahur itu ada keberkatan.';
  }

  @override
  String get ramadanIftarNotifTitle => 'Waktu berbuka puasa';

  @override
  String get ramadanIftarNotifBody =>
      'Telah hilang dahaga, telah basah urat-urat, dan telah tetap pahala, insya-Allah.';

  @override
  String get backupTitle => 'Sandaran';

  @override
  String get backupHint =>
      'Simpan penanda, khatam, hafazan, kedudukan bacaan dan tetapan anda dalam satu fail, untuk dibawa ke telefon baharu atau selepas memasang semula.';

  @override
  String get backupExport => 'Eksport sandaran';

  @override
  String get backupExportHint =>
      'Simpan fail ke Files, iCloud Drive atau Google Drive, atau hantar kepada diri sendiri';

  @override
  String get backupRestore => 'Pulihkan daripada fail';

  @override
  String get backupRestoreHint =>
      'Data dalam fail menggantikan data semasa anda pada telefon ini';

  @override
  String get backupExportFailed => 'Gagal mengeksport sandaran.';

  @override
  String get backupInvalid => 'Fail ini bukan sandaran daripada aplikasi ini.';

  @override
  String get backupTooNew =>
      'Sandaran ini dibuat oleh versi aplikasi yang lebih baharu. Kemas kini aplikasi dan cuba lagi.';

  @override
  String get backupConfirmTitle => 'Pulihkan sandaran ini?';

  @override
  String backupConfirmBody(
      DateTime date, int bookmarks, int cards, int days, int settings) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Sandaran daripada $dateString\n\nPenanda: $bookmarks\nAyat hafazan: $cards\nHari membaca: $days\nTetapan: $settings\n\nIa menggantikan data semasa anda pada telefon ini dan tidak boleh dibatalkan.';
  }

  @override
  String get backupConfirmAction => 'Pulihkan';

  @override
  String get backupRestored => 'Data anda telah dipulihkan.';

  @override
  String get backupRestoreFailed =>
      'Gagal memulihkan; data anda tidak berubah.';

  @override
  String get homeQuickAzkar => 'Zikir';

  @override
  String get azkarTitle => 'Zikir';

  @override
  String get azkarMorning => 'Zikir pagi';

  @override
  String get azkarEvening => 'Zikir petang';

  @override
  String get azkarAfterPrayer => 'Zikir selepas solat';

  @override
  String get azkarSleep => 'Zikir sebelum tidur';

  @override
  String azkarProgress(String done, String total) {
    return '$done daripada $total';
  }

  @override
  String azkarRepeat(String count) {
    return 'Ulang: $count';
  }

  @override
  String get azkarTapHint => 'Ketik zikir untuk mengiranya';

  @override
  String get azkarAllDone =>
      'Semua selesai. Semoga Allah menerimanya daripadamu';

  @override
  String get azkarRemindersTitle => 'Peringatan zikir';

  @override
  String get azkarMorningReminder => 'Peringatan zikir pagi';

  @override
  String get azkarEveningReminder => 'Peringatan zikir petang';

  @override
  String get azkarReminderTime => 'Masa peringatan';

  @override
  String get azkarReminderBody =>
      'Masa untuk berzikir: beberapa minit mengingati Allah';

  @override
  String get salawatReminder => 'Peringatan selawat';

  @override
  String get salawatHint =>
      'Peringatan ringkas sepanjang hari untuk berselawat ke atas Nabi ﷺ';

  @override
  String get salawatEvery => 'Setiap';

  @override
  String salawatMinutes(String n) {
    return '$n minit';
  }

  @override
  String get salawatHour => '1 jam';

  @override
  String get salawatTwoHours => '2 jam';

  @override
  String get salawatFrom => 'Dari';

  @override
  String get salawatTo => 'Hingga';

  @override
  String get salawatSilent => 'Bunyikan walaupun telefon senyap';

  @override
  String get salawatSilentHint =>
      'Menggunakan kelantangan penggera, jadi tetap kedengaran dalam mod senyap';

  @override
  String get salawatSilentChannel => 'Selawat (walaupun senyap)';

  @override
  String get notifAzkarChannel => 'Peringatan zikir';

  @override
  String get notifSalawatChannel => 'Selawat Nabi ﷺ';

  @override
  String get notifNewsChannel => 'Sambutan & berita';

  @override
  String get readerModeChoose => 'Mod bacaan';

  @override
  String get readerModeCards => 'Kad ayat';

  @override
  String get readerModeFlow => 'Teks bersambung';

  @override
  String get readerModeMushaf => 'Halaman mushaf';

  @override
  String get mushafOffline =>
      'Halaman ini gagal dimuatkan. Halaman mushaf dimuat turun kali pertama dan kemudian kekal disimpan. Semak sambungan anda dan cuba lagi.';

  @override
  String mushafDownloadAll(String size) {
    return 'Muat turun seluruh mushaf ($size)';
  }

  @override
  String mushafDelete(String size) {
    return 'Padam mushaf yang disimpan ($size)';
  }

  @override
  String get mushafDeleteTitle => 'Padam halaman mushaf yang disimpan?';

  @override
  String mushafDeleteBody(String size) {
    return '$size akan dipadam. Halaman dimuat turun semula apabila anda membacanya.';
  }

  @override
  String a11yAyah(String sura, String n) {
    return '$sura, ayat $n';
  }

  @override
  String a11yAyahOptionsFor(String sura, String n) {
    return 'Pilihan $sura, ayat $n';
  }

  @override
  String get a11yPlay => 'Main';

  @override
  String get a11yPause => 'Jeda';

  @override
  String a11yRemaining(String n) {
    return 'Baki $n';
  }

  @override
  String get a11yCount => 'kira';

  @override
  String get a11yCorrect => 'Jawapan betul';

  @override
  String get a11yWrong => 'Jawapan salah';

  @override
  String reciteSetupTitle(String sura) {
    return 'Tasmik $sura';
  }

  @override
  String get reciteHowTitle => 'Bagaimana mahu tasmik?';

  @override
  String get reciteModeMemoryTitle => 'Dari hafalan';

  @override
  String get reciteModeMemorySub =>
      'Anda membaca, kami ikut perkataan demi perkataan';

  @override
  String get reciteModeTalqeenTitle => 'Ikut syeikh';

  @override
  String get reciteModeTalqeenSub => 'Syeikh membaca, anda mengulang';

  @override
  String get reciteAyatTitle => 'Ayat';

  @override
  String get reciteFromAyah => 'Dari ayat';

  @override
  String get reciteToAyah => 'Hingga ayat';

  @override
  String get reciteWholeSura => 'Seluruh surah';

  @override
  String reciteAyatRange(String from, String to) {
    return 'Ayat $from–$to';
  }

  @override
  String get reciteRoundsTitle => 'Berapa kali?';

  @override
  String reciteRounds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kali',
    );
    return '$_temp0';
  }

  @override
  String get reciteMoreSettings => 'Tetapan lain';

  @override
  String get reciteGo => 'Mula';

  @override
  String reciteLess(String label) {
    return 'Kurangkan $label';
  }

  @override
  String reciteMore(String label) {
    return 'Tambah $label';
  }

  @override
  String get reciteTypeNumber => 'Ketik untuk menaip nombor';

  @override
  String reciteAyahN(String n) {
    return 'Ayat $n';
  }

  @override
  String reciteRoundOf(String n, String total) {
    return 'Pusingan $n daripada $total';
  }

  @override
  String get hifzHeroTitle => 'Tasmik dengan suara';

  @override
  String get hifzHeroSub => 'Pilih surah dan ayat, kemudian mula';

  @override
  String get firstRunLocationTitle => 'Waktu solat di tempat anda';

  @override
  String get firstRunLocationBody =>
      'Kami memerlukan lokasi anda untuk mengira waktu solat dan arah kiblat di bandar anda. Lokasi anda tidak pernah dikongsi.';

  @override
  String get firstRunExactTitle => 'Azan tepat pada waktunya';

  @override
  String get firstRunExactBody =>
      'Supaya azan berbunyi tepat pada minitnya, benarkan “Penggera & peringatan” untuk aplikasi di halaman seterusnya.';

  @override
  String get firstRunAllow => 'Benarkan';

  @override
  String get firstRunSkip => 'Langkau';

  @override
  String get notifPromptTitle => 'Pemberitahuan dimatikan';

  @override
  String get notifPromptBody =>
      'Azan serta peringatan selawat dan zikir tidak dapat sampai semasa pemberitahuan dimatikan. Hidupkan dalam Tetapan supaya tepat pada masanya.';

  @override
  String get notifPromptOpen => 'Buka Tetapan';

  @override
  String get notifPromptLater => 'Ingatkan kemudian';

  @override
  String get notifPromptNever => 'Jangan ingatkan lagi';

  @override
  String get readerGoTo => 'Pergi ke juzuk atau halaman';

  @override
  String get goToJuzTab => 'Juzuk';

  @override
  String get goToHizbTab => 'Hizb';

  @override
  String get goToPageTab => 'Halaman';

  @override
  String get goToPageHint => 'Nombor halaman, 1 hingga 604';

  @override
  String get goToOpen => 'Buka';

  @override
  String get tafsirDownload =>
      'Muat turun seluruh tafsir untuk bacaan luar talian';

  @override
  String get tafsirDownloaded => 'Tersedia luar talian';

  @override
  String tafsirDownloading(String pct) {
    return 'Memuat turun $pct% — ketik untuk batal';
  }

  @override
  String get hifzRecite => 'Bacakan';

  @override
  String get hifzListeningTap => 'Mendengar… ketik apabila selesai';

  @override
  String hifzHeardScore(String ok, String total) {
    return '$ok daripada $total perkataan betul — gred cadangan ditanda';
  }

  @override
  String get azkarWaking => 'Bangun tidur';

  @override
  String get azkarHome => 'Keluar dan masuk rumah';

  @override
  String get azkarFood => 'Makan';

  @override
  String get azkarTravel => 'Musafir';

  @override
  String get azkarIstikhara => 'Doa istikharah';

  @override
  String get azkarRuqyah => 'Ruqyah';

  @override
  String get azkarAfterPrayerReminder => 'Peringatan zikir selepas solat';

  @override
  String get azkarAfterPrayerReminderHint =>
      'Sepuluh minit selepas setiap azan';

  @override
  String get azkarAfterPrayerBody => 'Jangan lupa zikir selepas solat';

  @override
  String get seerahArabicOnly =>
      'Perpustakaan ini dalam bahasa Arab buat masa ini; terjemahan sedang disediakan.';

  @override
  String widgetWird(String from, String to) {
    return 'Bacaan hari ini: halaman $from - $to';
  }

  @override
  String get statsWeekGoal => 'Sasaran mingguan';

  @override
  String get statsWeekGoalSet =>
      'Ketik untuk menetapkan bilangan ayat dibaca setiap minggu';

  @override
  String statsWeekGoalProgress(String done, String goal) {
    return '$done daripada $goal ayat dalam 7 hari lepas';
  }

  @override
  String get statsGoalOff => 'Tiada sasaran';

  @override
  String get statsHifzSettled => 'Ayat yang sudah kukuh hafalannya';

  @override
  String get statsListening => 'Masa mendengar';

  @override
  String statsHoursMinutes(String h, String m) {
    return '$h j $m m';
  }
}
