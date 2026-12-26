// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String tafsirGrouped(String keys) {
    return 'Tafsir ayat ini dibahas bersama ayat $keys.';
  }

  @override
  String get tafsirNone => 'Belum ada tafsir';

  @override
  String tafsirAyah(int n) {
    return 'Ayat $n';
  }

  @override
  String tafsirOf(String name) {
    return 'Tafsir $name';
  }

  @override
  String get tafsirSmaller => 'Perkecil teks';

  @override
  String get tafsirBigger => 'Perbesar teks';

  @override
  String get tafsirLoadFailed =>
      'Tafsir gagal dimuat. Periksa koneksi internet.';

  @override
  String get tafsirRetry => 'Coba lagi';

  @override
  String get tafsirCopy => 'Salin';

  @override
  String get tafsirCopied => 'Disalin';

  @override
  String get translationTitle => 'Terjemahan';

  @override
  String get translationOffline =>
      'Terjemahan memerlukan internet saat pertama kali dibuka.';

  @override
  String get wordsTitle => 'Kosakata ayat';

  @override
  String get wordsHint => 'Ketuk kata untuk mendengar dan melihat artinya';

  @override
  String get wordsSpecial => 'Kata penting';

  @override
  String get wordsGotIt => 'Mengerti';

  @override
  String get wordsClose => 'Tutup';

  @override
  String get wordsMeaning => 'Arti';

  @override
  String get widgetNext => 'Salat berikutnya';

  @override
  String get widgetIn => 'dalam';

  @override
  String get widgetOpenApp => 'Buka aplikasi untuk memperbarui jadwal salat';

  @override
  String get widgetPrayerNames => 'Subuh,Zuhur,Asar,Magrib,Isya';

  @override
  String get appTitle => 'Jalan Al-Qur\'an';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsLanguageDevice => 'Bahasa perangkat';

  @override
  String get audioChannelName => 'Tilawah Al-Qur\'an';

  @override
  String get khatmaTitle => 'Khatam & bacaan harian';

  @override
  String get khatmaReminderTitle => 'Bacaan harian Anda';

  @override
  String khatmaReminderBody(int n) {
    return 'Saatnya membaca Al-Qur\'an, $n halaman menanti Anda';
  }

  @override
  String get khatmaFinishedTitle => 'Selamat! Anda telah khatam Al-Qur\'an';

  @override
  String get khatmaFinishedDua =>
      'Ya Allah, rahmatilah aku dengan Al-Qur\'an, jadikanlah ia bagiku imam, cahaya, petunjuk dan rahmat';

  @override
  String get khatmaAmeen => 'Amin';

  @override
  String get khatmaCancel => 'Batalkan khatam';

  @override
  String get khatmaCancelConfirm =>
      'Progres khatam ini akan dihapus. Anda yakin?';

  @override
  String get khatmaGoBack => 'Kembali';

  @override
  String get khatmaReminderTime => 'Waktu pengingat';

  @override
  String get khatmaChangeReminderTime => 'Ubah waktu pengingat';

  @override
  String get khatmaReminderOff => 'Matikan pengingat';

  @override
  String khatmaBehind(int n) {
    return 'Tertinggal $n halaman dari rencana';
  }

  @override
  String khatmaAhead(int n) {
    return 'Lebih cepat $n halaman dari rencana';
  }

  @override
  String get khatmaOnTrack => 'Tepat sesuai rencana';

  @override
  String khatmaInDays(int n) {
    return 'Khatam dalam $n hari';
  }

  @override
  String khatmaDayOf(int day, int total) {
    return 'Hari ke-$day dari $total';
  }

  @override
  String khatmaPagesOf(int done, int total) {
    return '$done dari $total halaman';
  }

  @override
  String khatmaDaysLeft(int n) {
    return 'Sisa $n hari';
  }

  @override
  String get khatmaNextWird => 'Bacaan berikutnya';

  @override
  String get khatmaTodayWird => 'Bacaan hari ini';

  @override
  String khatmaPageRange(int from, int to) {
    return 'Halaman $from - $to';
  }

  @override
  String get khatmaDoneToday =>
      'Bacaan hari ini selesai, semoga Allah memberkahi Anda';

  @override
  String get khatmaFrom => 'Dari';

  @override
  String get khatmaTo => 'Sampai';

  @override
  String khatmaEdgeAyah(String sura, int n) {
    return '$sura • Ayat $n';
  }

  @override
  String get khatmaStartReading => 'Mulai membaca';

  @override
  String get khatmaCompleteWird => 'Saya selesai bacaan hari ini';

  @override
  String get khatmaNoReminder => 'Tanpa pengingat harian';

  @override
  String khatmaReminderAt(String time) {
    return 'Pengingat harian pukul $time';
  }

  @override
  String khatmaCompletedCount(int n) {
    return 'Khatam selesai: $n';
  }

  @override
  String get khatmaStartNew => 'Mulai khatam baru';

  @override
  String get khatmaSetupHint =>
      'Pilih durasi, dan kami akan membagi Al-Qur\'an menjadi bacaan harian';

  @override
  String khatmaCompletedBefore(int n) {
    return 'Anda sudah khatam $n kali sebelumnya';
  }

  @override
  String khatmaDays(int n) {
    return '$n hari';
  }

  @override
  String khatmaPagesPerDay(int n) {
    return 'Sekitar $n halaman per hari';
  }

  @override
  String get khatmaDailyReminder => 'Pengingat harian';

  @override
  String get khatmaChangeTime => 'Ubah waktu';

  @override
  String get khatmaStart => 'Mulai khatam';

  @override
  String get khatmaOpen => 'Bebas';

  @override
  String get khatmaOpenTitle => 'Khatam bebas';

  @override
  String get khatmaOpenHint =>
      'Baca sesuai kemampuan tanpa batas waktu; posisi Anda disimpan';

  @override
  String get khatmaReminderBodyOpen => 'Bacaan Al-Qur\'an Anda menanti';

  @override
  String khatmaFromPage(int n) {
    return 'Dari halaman $n';
  }

  @override
  String get hijriTitle => 'Kalender Hijriah';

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
  String get hijriMonth1 => 'Muharram';

  @override
  String get hijriMonth2 => 'Safar';

  @override
  String get hijriMonth3 => 'Rabiulawal';

  @override
  String get hijriMonth4 => 'Rabiulakhir';

  @override
  String get hijriMonth5 => 'Jumadilawal';

  @override
  String get hijriMonth6 => 'Jumadilakhir';

  @override
  String get hijriMonth7 => 'Rajab';

  @override
  String get hijriMonth8 => 'Syakban';

  @override
  String get hijriMonth9 => 'Ramadan';

  @override
  String get hijriMonth10 => 'Syawal';

  @override
  String get hijriMonth11 => 'Zulkaidah';

  @override
  String get hijriMonth12 => 'Zulhijah';

  @override
  String get hijriGregorianMonth1 => 'Januari';

  @override
  String get hijriGregorianMonth2 => 'Februari';

  @override
  String get hijriGregorianMonth3 => 'Maret';

  @override
  String get hijriGregorianMonth4 => 'April';

  @override
  String get hijriGregorianMonth5 => 'Mei';

  @override
  String get hijriGregorianMonth6 => 'Juni';

  @override
  String get hijriGregorianMonth7 => 'Juli';

  @override
  String get hijriGregorianMonth8 => 'Agustus';

  @override
  String get hijriGregorianMonth9 => 'September';

  @override
  String get hijriGregorianMonth10 => 'Oktober';

  @override
  String get hijriGregorianMonth11 => 'November';

  @override
  String get hijriGregorianMonth12 => 'Desember';

  @override
  String get hijriWeekday1 => 'Senin';

  @override
  String get hijriWeekday2 => 'Selasa';

  @override
  String get hijriWeekday3 => 'Rabu';

  @override
  String get hijriWeekday4 => 'Kamis';

  @override
  String get hijriWeekday5 => 'Jumat';

  @override
  String get hijriWeekday6 => 'Sabtu';

  @override
  String get hijriWeekday7 => 'Minggu';

  @override
  String get hijriShortSat => 'Sab';

  @override
  String get hijriShortSun => 'Min';

  @override
  String get hijriShortMon => 'Sen';

  @override
  String get hijriShortTue => 'Sel';

  @override
  String get hijriShortWed => 'Rab';

  @override
  String get hijriShortThu => 'Kam';

  @override
  String get hijriShortFri => 'Jum';

  @override
  String get hijriOccasionNewYear => 'Tahun Baru Hijriah';

  @override
  String get hijriOccasionAshura => 'Hari Asyura';

  @override
  String get hijriOccasionMawlid => 'Maulid Nabi';

  @override
  String get hijriOccasionIsraMiraj => 'Isra Mikraj';

  @override
  String get hijriOccasionMidShaban => 'Malam Nisfu Syakban';

  @override
  String get hijriOccasionRamadanStart => 'Awal Ramadan';

  @override
  String get hijriOccasionQadr => 'Lailatulqadar (perkiraan terkuat)';

  @override
  String get hijriOccasionFitr => 'Idulfitri';

  @override
  String get hijriOccasionArafah => 'Hari Arafah';

  @override
  String get hijriOccasionAdha => 'Iduladha';

  @override
  String get prayerFajr => 'Subuh';

  @override
  String get prayerSunrise => 'Terbit';

  @override
  String get prayerDhuhr => 'Zuhur';

  @override
  String get prayerAsr => 'Asar';

  @override
  String get prayerMaghrib => 'Magrib';

  @override
  String get prayerIsha => 'Isya';

  @override
  String get prayerMethodEgyptian => 'Otoritas Survei Umum Mesir';

  @override
  String get prayerMethodUmmAlQura => 'Umm al-Qura (Makkah)';

  @override
  String get prayerMethodMwl => 'Liga Muslim Dunia';

  @override
  String get prayerMethodSingapore => 'Singapura, Malaysia, Indonesia';

  @override
  String get prayerMethodKarachi => 'Universitas Ilmu Islam Karachi';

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
      'Layanan lokasi mati, aktifkan di pengaturan perangkat';

  @override
  String get prayerLocationPermission =>
      'Kami memerlukan izin lokasi untuk menghitung waktu salat dan arah kiblat';

  @override
  String get prayerLocationFailed =>
      'Lokasi Anda tidak dapat ditentukan saat ini, coba lagi';

  @override
  String prayerSoonTitle(String prayer) {
    return '5 menit lagi waktu salat $prayer';
  }

  @override
  String get prayerSoonBody => 'Bersiaplah dan berwudu';

  @override
  String prayerNowTitle(String prayer) {
    return 'Telah masuk waktu salat $prayer';
  }

  @override
  String get prayerNowBody => 'Mari salat, mari meraih kemenangan';

  @override
  String get prayerTitle => 'Waktu salat';

  @override
  String get prayerUpdateLocation => 'Perbarui lokasi';

  @override
  String get prayerTabTimes => 'Jadwal';

  @override
  String get prayerTabQibla => 'Kiblat';

  @override
  String get prayerLocating => 'Menentukan lokasi Anda…';

  @override
  String get prayerTryAgain => 'Coba lagi';

  @override
  String get prayerNotifySwitch =>
      'Pengingat 5 menit sebelum salat dan saat masuk waktunya';

  @override
  String get prayerTryNotification => 'Coba tampilan notifikasi';

  @override
  String get prayerCalcMethod => 'Metode perhitungan';

  @override
  String get prayerHanafiAsr => 'Asar menurut mazhab Hanafi';

  @override
  String get prayerQiblaAligned => 'Anda menghadap kiblat ✓';

  @override
  String get prayerQiblaTurn => 'Putar ponsel hingga panah menunjuk ke Ka\'bah';

  @override
  String prayerNoCompass(String deg) {
    return 'Kompas tidak tersedia di perangkat ini, arah kiblat $deg° dari utara';
  }

  @override
  String prayerQiblaBearing(String deg) {
    return 'Arah kiblat: $deg° dari utara sejati';
  }

  @override
  String prayerHeading(String deg) {
    return 'Arah ponsel: $deg°';
  }

  @override
  String get prayerCalibrate =>
      'Agar akurat, jauhkan ponsel dari logam dan magnet, lalu gerakkan membentuk angka 8 untuk kalibrasi kompas';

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
    return 'Salat berikutnya: $prayer';
  }

  @override
  String get prayerRowNoLocation =>
      'Atur lokasi untuk waktu salat dan arah kiblat';

  @override
  String get prayerRowNoLocationHint =>
      'Ketuk di sini untuk memakai lokasi Anda atau memilih kota';

  @override
  String get prayerRowRefresh => 'Perbarui lokasi dan jadwal';

  @override
  String get notifChannelDaily => 'Pengingat harian';

  @override
  String get notifChannelPrayer => 'Waktu salat';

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
  String get audioReciterMinshawiKids => 'Al-Minshawi (Guru bersama anak-anak)';

  @override
  String get audioReciterSowaid => 'Ayman Suwaid (Pengajaran)';

  @override
  String get playerDefaultTitle => 'Tilawah ayat';

  @override
  String get playerSpeed => 'Kecepatan tilawah';

  @override
  String get playerRepeatEach => 'Ulangi setiap ayat';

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
  String get playerLoopRange => 'Ulangi seluruh bagian';

  @override
  String get playerLoopRangeHint => 'Putar ulang dari awal setelah selesai';

  @override
  String get playerReciter => 'Qari';

  @override
  String get playerDownloadsHint => 'Dengarkan tanpa internet';

  @override
  String get playerPlaySequential => 'Putar berurutan dari ayat ini';

  @override
  String get playerPrevious => 'Ayat sebelumnya';

  @override
  String get playerNext => 'Ayat berikutnya';

  @override
  String get downloadsTitle => 'Unduhan';

  @override
  String downloadsFailedSura(String sura) {
    return 'Gagal mengunduh $sura, periksa koneksi internet';
  }

  @override
  String get downloadsFailed => 'Gagal mengunduh, periksa koneksi internet';

  @override
  String get downloadsDeleteAllTitle => 'Hapus semua unduhan';

  @override
  String downloadsDeleteAllBody(String size) {
    return '$size file audio akan dihapus.';
  }

  @override
  String get downloadsKeep => 'Batal';

  @override
  String get downloadsDelete => 'Hapus';

  @override
  String get downloadsDeleteAll => 'Hapus semua';

  @override
  String downloadsReciter(String name) {
    return 'Qari: $name';
  }

  @override
  String downloadsUsedSpace(String size) {
    return 'Ruang terpakai: $size';
  }

  @override
  String get downloadsCancel => 'Batal';

  @override
  String get downloadsDownload => 'Unduh';

  @override
  String get downloadsComplete => 'Sudah diunduh semua';

  @override
  String downloadsPartial(String done, String total) {
    return '$done dari $total ayat';
  }

  @override
  String downloadsAyahs(String n) {
    return '$n ayat';
  }

  @override
  String get downloadsCancelSura => 'Batalkan unduhan';

  @override
  String get downloadsSuraOffline =>
      'Unduh surah untuk didengarkan tanpa internet';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsMode => 'Tema';

  @override
  String get settingsThemeSystem => 'Otomatis';

  @override
  String get settingsThemeLight => 'Terang';

  @override
  String get settingsThemeDark => 'Gelap';

  @override
  String get settingsThemeSepia => 'Sepia';

  @override
  String get settingsQuranFont => 'Huruf mushaf';

  @override
  String get settingsWordSpacing => 'Jarak antarkata';

  @override
  String settingsFontSize(String size) {
    return 'Ukuran huruf: $size';
  }

  @override
  String get settingsFontHafs => 'Hafs';

  @override
  String get settingsFontMajeed => 'Al-Majeed';

  @override
  String get settingsFontNabi => 'Nabi';

  @override
  String loadingPreparing(String percent) {
    return 'Menyiapkan Al-Qur\'an... $percent%';
  }

  @override
  String get loadingNow => 'Memuat...';

  @override
  String get reciteTitle => 'Setoran hafalan';

  @override
  String get reciteModeMemory => 'Setoran hafalan';

  @override
  String get reciteModeTalqeen => 'Talqin (dengar dan ulangi)';

  @override
  String get reciteTalqeenDesc =>
      'Qari membaca ayat, lalu anak mengulanginya. Jika salah atau terlambat, ayat diulang';

  @override
  String get reciteMemoryDesc =>
      'Anak membaca dari hafalan, dan setiap kata muncul saat dibaca dengan benar';

  @override
  String reciteStartFromAyah(int n) {
    return 'Mulai dari ayat $n';
  }

  @override
  String get reciteHelp => 'Bantuan';

  @override
  String get reciteHelpDesc =>
      'Jika pembaca berhenti, kata berikutnya diperdengarkan agar ia bisa melanjutkan sendiri';

  @override
  String get reciteReciter => 'Qari';

  @override
  String get reciteTalqeenDelayPrompt =>
      'Ayat diulang jika anak belum mulai dalam:';

  @override
  String get reciteHelpDelayPrompt => 'Setelah berapa detik berhenti?';

  @override
  String reciteSeconds(int n) {
    return '$n detik';
  }

  @override
  String get reciteLenient => 'Toleransi pelafalan';

  @override
  String get reciteLenientDesc =>
      'Untuk anak-anak atau pelafalan yang kurang jelas';

  @override
  String get reciteStart => 'Mulai setoran';

  @override
  String get reciteSearchHint => 'Cari nama atau nomor surah';

  @override
  String get reciteNoSura => 'Tidak ada surah dengan nama itu';

  @override
  String reciteAyahCount(int n) {
    return '$n ayat';
  }

  @override
  String get reciteListenError =>
      'Gagal mendengarkan. Ketuk mikrofon dan coba lagi';

  @override
  String get reciteSpeechUnavailable =>
      'Pengenalan suara tidak tersedia di perangkat ini';

  @override
  String get reciteFinished => 'Setoran selesai';

  @override
  String reciteAccuracy(int pct) {
    return 'Ketepatan: $pct%';
  }

  @override
  String reciteHelpedWords(int n) {
    return 'Dibantu pada $n kata';
  }

  @override
  String get reciteOk => 'Selesai';

  @override
  String get reciteShowText => 'Tampilkan teks';

  @override
  String get reciteHideText => 'Sembunyikan teks';

  @override
  String reciteAyahOf(String n, int total) {
    return 'Ayat $n dari $total';
  }

  @override
  String get reciteSkipAyah => 'Lewati ayat';

  @override
  String talqeenTitle(String sura) {
    return 'Talqin • $sura';
  }

  @override
  String get talqeenListening => 'Mendengarkan…';

  @override
  String get talqeenChecking => 'Memeriksa bacaanmu…';

  @override
  String get talqeenCloudUnreachable =>
      'Tidak dapat terhubung ke layanan pengenalan suara';

  @override
  String get talqeenCloudFallback =>
      'Layanan cloud gagal, memakai pengenalan perangkat';

  @override
  String get talqeenFinished => 'Bagus! Talqin selesai';

  @override
  String get talqeenFirstTry =>
      'Kamu membaca semua ayat pada percobaan pertama';

  @override
  String talqeenRepeats(int n) {
    return 'Ayat diulang $n kali hingga kamu menguasainya';
  }

  @override
  String talqeenHeard(String text) {
    return 'Terdengar: $text';
  }

  @override
  String talqeenMic(String note) {
    return 'Mikrofon: $note';
  }

  @override
  String get talqeenIdle => 'Ketuk mulai agar qari membacakan ayat';

  @override
  String get talqeenQari => 'Dengarkan qari…';

  @override
  String get talqeenYourTurn => 'Giliranmu! Bacalah ayat';

  @override
  String get talqeenWellDone => 'Bagus!';

  @override
  String get talqeenRetry => 'Mari dengarkan lagi';

  @override
  String get talqeenReplay => 'Ulangi';

  @override
  String get talqeenNext => 'Berikutnya';

  @override
  String get hifzTitle => 'Hafalan & murajaah';

  @override
  String hifzAdded(int n, String sura) {
    return '$n ayat dari $sura ditambahkan untuk murajaah';
  }

  @override
  String get hifzAdd => 'Tambah hafalan';

  @override
  String get hifzMine => 'Hafalanku';

  @override
  String hifzDueToday(int n) {
    return '$n ayat untuk murajaah hari ini';
  }

  @override
  String get hifzNoneDue => 'Tidak ada murajaah hari ini';

  @override
  String get hifzSrsTip =>
      'Pengulangan berjarak menguatkan hafalan dengan usaha minimal';

  @override
  String get hifzAddTip =>
      'Tambahkan surah atau potongan ayat untuk mulai menghafal';

  @override
  String get hifzStartReview => 'Mulai murajaah';

  @override
  String get hifzEmpty => 'Belum ada hafalan yang ditambahkan';

  @override
  String hifzProgress(int count, int total) {
    return '$count dari $total ayat';
  }

  @override
  String get hifzRemove => 'Hapus dari hafalan';

  @override
  String get hifzSearchSura => 'Cari surah';

  @override
  String hifzRange(int from, int to) {
    return 'Dari ayat $from sampai ayat $to';
  }

  @override
  String hifzAddCount(int n) {
    return 'Tambah $n ayat';
  }

  @override
  String get hifzReviewDone => 'Bagus! Murajaah selesai';

  @override
  String hifzReviewSummary(int n, int again) {
    String _temp0 = intl.Intl.pluralLogic(
      again,
      locale: localeName,
      other: 'Kamu memurajaah $n ayat dan mengulang $again',
      zero: 'Kamu memurajaah $n ayat',
    );
    return '$_temp0';
  }

  @override
  String hifzCounter(int n, int total) {
    return '$n dari $total';
  }

  @override
  String hifzVerseRef(String sura, String n) {
    return '$sura • Ayat $n';
  }

  @override
  String get hifzRecallPrompt => 'Bacalah ayat dari hafalanmu';

  @override
  String get hifzNextAyahPrompt => 'Apa ayat berikutnya?';

  @override
  String get hifzHint => 'Petunjuk';

  @override
  String get hifzReveal => 'Tampilkan ayat';

  @override
  String get hifzListen => 'Dengarkan untuk mengoreksi';

  @override
  String get hifzGradeAgain => 'Lupa';

  @override
  String get hifzGradeHard => 'Sulit';

  @override
  String get hifzGradeGood => 'Baik';

  @override
  String get hifzGradeEasy => 'Mudah';

  @override
  String get quizTitle => 'Uji hafalanmu';

  @override
  String get quizNotEnough =>
      'Ayat tidak cukup untuk kuis, pilih cakupan yang lebih luas';

  @override
  String get quizIntro =>
      '10 soal: lengkapi ayat, ayat berikutnya, dan surah apa';

  @override
  String quizBest(int n) {
    return 'Skor terbaik: $n dari 10';
  }

  @override
  String get quizFromMine => 'Dari hafalanku';

  @override
  String get quizFromMineDesc => 'Soal dari ayat yang kamu hafal';

  @override
  String get quizOneSura => 'Surah tertentu';

  @override
  String get quizOneSuraDesc => 'Pilih surah dan uji dirimu';

  @override
  String get quizJuzAmma => 'Juz Amma';

  @override
  String get quizJuzAmmaDesc => 'Surah An-Naba\' sampai An-Nas';

  @override
  String get quizWhole => 'Seluruh Al-Qur\'an';

  @override
  String get quizWholeDesc => 'Tantangan dari seluruh mushaf';

  @override
  String get quizCompleteAyah => 'Lengkapi ayat';

  @override
  String get quizWhichSura => 'Ayat ini dari surah apa?';

  @override
  String get quizPerfect => 'Luar biasa! 🌟';

  @override
  String get quizOver => 'Kuis selesai';

  @override
  String quizScore(int score, int total) {
    return 'Skormu: $score dari $total';
  }

  @override
  String quizRoundTitle(String title, int n, int total) {
    return '$title • $n dari $total';
  }

  @override
  String get quizNextQuestion => 'Soal berikutnya';

  @override
  String get quizResult => 'Hasil';

  @override
  String quizSuraFallback(int n) {
    return 'Surah $n';
  }

  @override
  String get statsTitle => 'Statistikku';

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
  String get statsOfMushaf => 'Dari mushaf';

  @override
  String get statsLast7Days => '7 hari terakhir';

  @override
  String get statsAchievements => 'Pencapaian';

  @override
  String get statsStreakStart =>
      'Mulai rentetanmu hari ini dengan membaca satu ayat';

  @override
  String get statsStreakActive => 'Rentetan terus berlanjut, bagus!';

  @override
  String get statsStreakKeep => 'Bacalah hari ini untuk menjaga rentetanmu';

  @override
  String get statsAchFirst => 'Permulaan';

  @override
  String get statsAchFirstHint => 'Baca ayat pertama';

  @override
  String get statsAchWeek => 'Seminggu penuh';

  @override
  String get statsAchWeekHint => '7 hari berturut-turut';

  @override
  String get statsAchMonth => 'Sebulan penuh';

  @override
  String get statsAchMonthHint => '30 hari berturut-turut';

  @override
  String get statsAchThousand => 'Seribu ayat';

  @override
  String get statsAchThousandHint => 'Baca 1.000 ayat';

  @override
  String get statsAchAllSuras => 'Semua surah';

  @override
  String get statsAchAllSurasHint => 'Baca dari ke-114 surah';

  @override
  String get statsAchKhatma => 'Khatam pertama';

  @override
  String get statsAchKhatmaHint => 'Selesaikan satu kali khatam';

  @override
  String get homeHijriCalendar => 'Kalender Hijriah';

  @override
  String get homeAppearance => 'Pengaturan';

  @override
  String get homeSearchHint => 'Cari surah dan ayat...';

  @override
  String get homeSuraIndex => 'Daftar surah';

  @override
  String homeGregorianDate(String date) {
    return '$date';
  }

  @override
  String homeSuraNumber(int n) {
    return 'Surah ke-$n';
  }

  @override
  String get homeContinueReading => 'Lanjutkan membaca';

  @override
  String homeLastReadAyah(int n) {
    return 'Ayat $n';
  }

  @override
  String get homeContinue => 'Lanjut';

  @override
  String get homeDailyAyahTime => 'Waktu notifikasi ayat hari ini';

  @override
  String homeDailyAyahScheduled(String time) {
    return 'Anda akan menerima satu ayat setiap hari pukul $time';
  }

  @override
  String get homeDailyAyah => 'Ayat hari ini';

  @override
  String get homeDailyAyahOff => 'Matikan notifikasi harian';

  @override
  String get homeDailyAyahOn => 'Notifikasi harian';

  @override
  String get homeQuickPrayer => 'Salat';

  @override
  String get homeQuickQibla => 'Kiblat';

  @override
  String get homeQuickKhatma => 'Khatam';

  @override
  String get homeQuickHifz => 'Hafalan';

  @override
  String get homeQuickQuiz => 'Kuis';

  @override
  String get homeQuickRecite => 'Setoran';

  @override
  String get homeQuickStats => 'Statistik';

  @override
  String get homeQuickDownloads => 'Unduhan';

  @override
  String get homeQuickLibrary => 'Pustaka';

  @override
  String get homeQuickAccess => 'Akses cepat';

  @override
  String get homeStartReading => 'Mulai membaca';

  @override
  String get homeStart => 'Mulai';

  @override
  String get homeQuickHifzRecite => 'Hafalan & setoran';

  @override
  String get homeKhatmaYours => 'Khataman Anda';

  @override
  String get homeKhatmaContinue => 'Lanjutkan khataman';

  @override
  String get homeKhatmaStart => 'Mulai khatam baru';

  @override
  String get homeKhatmaDoneToday => 'Bacaan hari ini selesai ✓';

  @override
  String get homeKhatmaToday => 'Bacaan hari ini';

  @override
  String get homeKhatmaPitch =>
      'Bagi Al-Qur\'an per hari dengan pengingat harian';

  @override
  String homeKhatmaProgress(int start, int end, String percent) {
    return 'Halaman $start - $end • $percent% dari khatam';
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
      'Hentikan tilawah atau lanjutkan di latar belakang?';

  @override
  String get readerStop => 'Hentikan';

  @override
  String get readerKeepPlaying => 'Lanjutkan';

  @override
  String get readerShowCards => 'Tampilkan ayat sebagai kartu';

  @override
  String get readerShowFlow => 'Tampilan bersambung seperti mushaf';

  @override
  String get readerSuraAyat => 'Ayat surah';

  @override
  String get readerQuranSura => 'Surah Al-Qur\'an';

  @override
  String get readerContinuePrompt => 'Lanjutkan membaca dari tempat terakhir?';

  @override
  String get readerYesContinue => 'Ya, lanjutkan';

  @override
  String get readerStartOver => 'Mulai dari awal';

  @override
  String get readerStopPlayback => 'Hentikan pemutaran';

  @override
  String get readerPlayAll => 'Putar semua';

  @override
  String readerMiniTitle(String sura, int aya) {
    return '$sura - Ayat $aya';
  }

  @override
  String get readerPrevAyah => 'Ayat sebelumnya';

  @override
  String get readerNextAyah => 'Ayat berikutnya';

  @override
  String get readerZoomOut => 'Perkecil huruf';

  @override
  String get readerZoomIn => 'Perbesar huruf';

  @override
  String get readerSourceMuyassar => 'Tafsir Al-Muyassar';

  @override
  String get readerSourceMukhtasar => 'Al-Mukhtashar fi Tafsir Al-Qur\'an';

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
  String get readerReplayWord => 'Putar ulang';

  @override
  String get readerAyahTafsir => 'Tafsir ayat';

  @override
  String get bookmarkTitle => 'Penanda';

  @override
  String get bookmarkAll => 'Semua';

  @override
  String get bookmarkEmpty => 'Belum ada penanda';

  @override
  String get bookmarkEmptyHint => 'Ketuk ikon penanda di samping ayat mana pun';

  @override
  String get bookmarkSaved => 'Penanda tersimpan';

  @override
  String get bookmarkAdd => 'Tambah penanda';

  @override
  String get bookmarkEdit => 'Ubah penanda';

  @override
  String get bookmarkNoteHint => 'Catatan (opsional)';

  @override
  String get bookmarkDelete => 'Hapus';

  @override
  String get bookmarkSave => 'Simpan';

  @override
  String get shareStyleEmerald => 'Zamrud';

  @override
  String get shareStyleNight => 'Malam';

  @override
  String get shareStylePaper => 'Kertas';

  @override
  String get shareStylePattern => 'Ornamen';

  @override
  String get shareText => 'Teks';

  @override
  String get shareAsImage => 'Bagikan sebagai gambar';

  @override
  String get searchHint => 'Cari kata Arab atau potongan ayat…';

  @override
  String get searchScopeText => 'Teks ayat';

  @override
  String get searchScopeTafsir => 'Berdasarkan topik (tafsir)';

  @override
  String get searchAllSuras => 'Semua surah';

  @override
  String get searchAllJuz => 'Semua juz';

  @override
  String searchJuz(int n) {
    return 'Juz $n';
  }

  @override
  String get searchTips =>
      'Ketik bahasa Arab tanpa harakat, dengan urutan kata apa pun, atau pilih “Berdasarkan topik” untuk mencari makna ayat';

  @override
  String get searchNoResults => 'Tidak ada hasil';

  @override
  String get searchSuras => 'Surah';

  @override
  String get searchCapped =>
      'Menampilkan 300 hasil pertama, persempit pencarian';

  @override
  String searchHitRef(String sura, int aya, int juz) {
    return '$sura • Ayat $aya • Juz $juz';
  }

  @override
  String get updateRequiredTitle => 'Pembaruan diperlukan';

  @override
  String get updateRequiredBody =>
      'Versi ini tidak lagi didukung. Perbarui aplikasi untuk melanjutkan.';

  @override
  String get updateAvailableTitle => 'Pembaruan baru tersedia';

  @override
  String get updateAvailableBody =>
      'Perbarui untuk mendapatkan fitur dan perbaikan terbaru.';

  @override
  String get updateNow => 'Perbarui sekarang';

  @override
  String get updateLater => 'Nanti';

  @override
  String get audioPlayFailed =>
      'Tidak dapat memutar tilawah. Periksa koneksi internet atau unduh suratnya.';

  @override
  String get audioClipFailed =>
      'Tidak dapat memutar audio kata. Periksa koneksi internet.';

  @override
  String homeLastReadAyahPage(int n, int page) {
    return 'Ayat $n • Halaman $page';
  }

  @override
  String get prayerSettingsTitle => 'Pengaturan salat';

  @override
  String get prayerAlertsSection => 'Pemberitahuan';

  @override
  String get prayerAlertOnTime => 'Beri tahu saat masuk waktu salat';

  @override
  String get prayerAlertOnTimeHint =>
      'Lima waktu salat; tanpa pemberitahuan saat matahari terbit';

  @override
  String get prayerTryAdhan => 'Coba azan';

  @override
  String get prayerTryAdhanHint =>
      'Pemberitahuan uji akan muncul dalam beberapa detik';

  @override
  String get prayerTryAdhanSent =>
      'Azan uji akan berbunyi dalam beberapa detik';

  @override
  String get prayerExactOn => 'Alarm tepat waktu aktif';

  @override
  String get prayerExactOnHint => 'Azan berbunyi tepat pada waktunya';

  @override
  String get prayerExactOff => 'Alarm tepat waktu tidak aktif';

  @override
  String get prayerExactOffHint =>
      'Azan bisa terlambat. Ketuk untuk mengaktifkan';

  @override
  String get prayerPerPrayerSection => 'Pemberitahuan tiap salat';

  @override
  String get prayerCalcSection => 'Perhitungan';

  @override
  String get prayerAsrTime => 'Waktu Asar';

  @override
  String get prayerAsrHanafiHint => 'Hanafi (bayangan dua kali panjang benda)';

  @override
  String get prayerAsrStandardHint =>
      'Jumhur (bayangan sama dengan panjang benda)';

  @override
  String get prayerAsrStandard => 'Jumhur';

  @override
  String get prayerAsrHanafi => 'Hanafi';

  @override
  String get prayerAsrStandardShort => 'Asar Jumhur';

  @override
  String get prayerAsrHanafiShort => 'Asar Hanafi';

  @override
  String get prayerHijriSection => 'Tanggal Hijriah';

  @override
  String get prayerHijriAdjustHint =>
      'Sesuaikan satu atau dua hari mengikuti rukyatul hilal di negara Anda';

  @override
  String get prayerHijriMinusDay => 'Kurangi satu hari';

  @override
  String get prayerHijriPlusDay => 'Tambah satu hari';

  @override
  String get prayerHomeScreenSection => 'Layar utama';

  @override
  String get prayerAddWidget => 'Tambahkan widget waktu salat';

  @override
  String get prayerAddWidgetHint =>
      'Salat berikutnya dan hitung mundur di layar utama';

  @override
  String get prayerLocationSection => 'Lokasi';

  @override
  String get prayerCurrentLocation => 'Lokasi Anda saat ini';

  @override
  String get prayerUpdateFromCurrent => 'Perbarui dari lokasi saya saat ini';

  @override
  String get prayerPickCity => 'Pilih kota secara manual';

  @override
  String get prayerMovedTitle => 'Sepertinya Anda berada di tempat lain';

  @override
  String get prayerMovedBody =>
      'Perbarui lokasi agar waktu salat dan arah kiblat tepat di sini.';

  @override
  String get prayerMovedAction => 'Perbarui';

  @override
  String get prayerLateTitle => 'Azan bisa terlambat beberapa menit';

  @override
  String get prayerLateBody =>
      'Izinkan “Alarm & pengingat” agar azan berbunyi tepat waktu.';

  @override
  String get prayerLateAction => 'Aktifkan';

  @override
  String get prayerHide => 'Sembunyikan';

  @override
  String prayerHeroSemantics(
      String prayer, String time, int hours, int minutes) {
    return 'Salat berikutnya $prayer pukul $time, $hours jam $minutes menit lagi';
  }

  @override
  String get prayerTomorrow => 'Besok';

  @override
  String prayerSince(String prayer, String time) {
    return 'Sejak $prayer $time';
  }

  @override
  String prayerElapsed(int pct) {
    return '$pct% waktu telah berlalu';
  }

  @override
  String get prayerAdhanOn => 'Pemberitahuan azan aktif';

  @override
  String get prayerAdhanOff => 'Pemberitahuan azan mati';

  @override
  String get prayerRemaining => 'lagi';

  @override
  String get prayerSunriseNote => 'Sebagai info, bukan waktu salat';

  @override
  String get prayerUpcoming => 'Berikutnya';

  @override
  String prayerAlertTooltip(String prayer, String mode) {
    return 'Pemberitahuan $prayer: $mode';
  }

  @override
  String prayerAlertTitle(String prayer) {
    return 'Pemberitahuan salat $prayer';
  }

  @override
  String get prayerAlertAllOff =>
      'Pemberitahuan salat dimatikan. Aktifkan di pengaturan agar pilihan ini berfungsi.';

  @override
  String get prayerAlertType => 'Jenis pemberitahuan';

  @override
  String get prayerAlertAdhan => 'Azan';

  @override
  String get prayerAlertNotify => 'Notifikasi';

  @override
  String get prayerAlertOff => 'Mati';

  @override
  String get prayerReminderBefore => 'Pengingat sebelum salat';

  @override
  String get prayerReminderNone => 'Tidak ada';

  @override
  String prayerMinutesShort(int n) {
    return '$n mnt';
  }

  @override
  String get prayerReminderOnly =>
      'Anda hanya akan menerima pengingat, tanpa pemberitahuan saat waktu tiba.';

  @override
  String prayerAlertSummaryReminder(String mode, int n) {
    return '$mode · pengingat $n mnt sebelumnya';
  }

  @override
  String prayerReminderTitle(int n, String prayer) {
    return '$n menit lagi: salat $prayer';
  }

  @override
  String get prayerIntroTitle => 'Waktu akurat untuk lokasi Anda';

  @override
  String get prayerIntroBody =>
      'Kami menggunakan perkiraan lokasi Anda untuk menghitung waktu salat dan arah kiblat. Lokasi tetap di perangkat Anda dan tidak dikirim ke mana pun.';

  @override
  String get prayerUseMyLocation => 'Gunakan lokasi saya';

  @override
  String get prayerSearchCity => 'Cari kota';

  @override
  String get prayerNoCity => 'Tidak ada kota dengan nama itu';

  @override
  String get adhanName => 'Azan';

  @override
  String get adhanFajr => 'Azan Subuh';

  @override
  String get adhanTestTitle => 'Azan uji';

  @override
  String get adhanTestBody =>
      'Seperti inilah pemberitahuan masuk waktu salat akan muncul';

  @override
  String get notifAdhanChannelDesc =>
      'Pemberitahuan saat masuk waktu setiap salat';

  @override
  String get notifStopAdhan => 'Hentikan azan';

  @override
  String get notifPrayerNotifyChannel => 'Waktu salat (notifikasi)';

  @override
  String get notifPrayerNotifyChannelDesc =>
      'Notifikasi dengan nada biasa untuk salat yang diatur ke “Notifikasi”';

  @override
  String get notifReminderChannelDesc =>
      'Pengingat beberapa menit sebelum waktu salat';

  @override
  String get adhanSoundTitle => 'Suara azan';

  @override
  String get adhanSoundAllPrayers => 'Semua salat';

  @override
  String get adhanSoundFajrHint =>
      'Azan Subuh memuat “Ash-shalatu khairun minan naum”, jadi Anda bisa memilih suara khusus untuknya.';

  @override
  String get adhanSoundAllHint =>
      'Suara azan yang berkumandang saat masuk waktu setiap salat.';

  @override
  String get adhanSoundOnPhone => 'Di ponsel Anda';

  @override
  String get adhanSoundSame => 'Sama dengan suara azan';

  @override
  String get adhanSoundBuiltin => 'Azan Masjidil Haram · Abdulmalik al-Mulla';

  @override
  String get adhanSoundBuiltinHint =>
      'Bawaan aplikasi, berfungsi tanpa internet';

  @override
  String get adhanSoundDefaultTone => 'Nada notifikasi bawaan';

  @override
  String get adhanSoundDefaultToneHint => 'Nada ponsel seperti biasa';

  @override
  String get adhanSoundFile => 'File dari ponsel Anda';

  @override
  String get adhanSoundFileHint => 'Pilih file audio apa pun yang Anda punya';

  @override
  String get adhanSoundDownloadable => 'Suara yang diunduh sekali';

  @override
  String get adhanSoundCatalogTip =>
      'Ketuk suara mana pun untuk mengunduhnya sekali dan menjadikannya suara azan, lalu berfungsi tanpa internet. Tombol putar memperdengarkan contoh terlebih dulu.';

  @override
  String get adhanSoundLoadingList => 'Memuat daftar suara…';

  @override
  String get adhanSoundListFailed => 'Gagal memuat daftar suara';

  @override
  String get adhanSoundListFailedHint =>
      'Periksa koneksi internet lalu coba lagi';

  @override
  String get retryAction => 'Coba lagi';

  @override
  String get adhanSoundComingSoon => 'Suara muazin segera hadir';

  @override
  String get adhanSoundComingSoonHint =>
      'Akan ditambahkan di sini tanpa memperbarui aplikasi';

  @override
  String get adhanSoundStopSample => 'Hentikan contoh';

  @override
  String get adhanSoundPlaySample => 'Putar contoh';

  @override
  String adhanSoundPlaySampleOf(String name) {
    return 'Putar contoh $name';
  }

  @override
  String get adhanSoundFajrVersion => 'Versi Subuh';

  @override
  String get adhanSoundSample => 'Contoh';

  @override
  String get adhanSoundLoading => 'Memuat…';

  @override
  String get adhanSoundDownloaded => 'Suara terunduh';

  @override
  String get adhanSoundFailed => 'Terjadi masalah, coba lagi';

  @override
  String get adhanSoundDenied =>
      'Kami perlu izin penyimpanan agar ponsel dapat memutar suara';

  @override
  String get adhanSoundDownloadStopped =>
      'Unduhan terhenti. Periksa koneksi lalu coba lagi';

  @override
  String get adhanSoundTooBig =>
      'File lebih dari 20 MB, pilih file yang lebih kecil';

  @override
  String get adhanSoundPreviewFailed =>
      'Gagal memutar contoh. Periksa koneksi lalu coba lagi';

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
        'fajr': 'Selesai diunduh dan kini menjadi suara azan Subuh',
        'other': 'Selesai diunduh dan kini menjadi suara azan',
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
            'File disalin ke dalam aplikasi dan kini menjadi suara azan Subuh',
        'other': 'File disalin ke dalam aplikasi dan kini menjadi suara azan',
      },
    );
    return '$_temp0';
  }

  @override
  String qiblaAccuracy(String level) {
    return 'Akurasi kompas: $level';
  }

  @override
  String get qiblaAccHigh => 'tinggi';

  @override
  String get qiblaAccMedium => 'sedang';

  @override
  String get qiblaAccLow => 'rendah';

  @override
  String get qiblaAccUnknown => 'tidak diketahui';

  @override
  String get qiblaCalibrate => 'Kalibrasi';

  @override
  String get qiblaLowAccuracy =>
      'Akurasi kompas rendah, arah mungkin tidak tepat.';

  @override
  String get qiblaCalibrateTitle => 'Kalibrasi kompas';

  @override
  String get qiblaCalibrateTip1 =>
      'Gerakkan ponsel di udara membentuk angka 8, sebanyak 3 sampai 4 kali.';

  @override
  String get qiblaCalibrateTip2 =>
      'Jauhkan dari benda logam, magnet, dan casing bermagnet.';

  @override
  String get qiblaCalibrateTip3 =>
      'Pegang ponsel mendatar sejajar dengan tanah saat membaca arah.';

  @override
  String get qiblaNoSensor =>
      'Perangkat ini tidak memiliki sensor kompas, jadi berikut cara lain untuk mengetahui arah.';

  @override
  String qiblaToward(String dir) {
    return 'Ke arah $dir, dari utara sejati';
  }

  @override
  String get qiblaBySun => 'Dengan matahari';

  @override
  String get qiblaRight => 'ke kanan';

  @override
  String get qiblaLeft => 'ke kiri';

  @override
  String qiblaSunTurn(String dir, int deg) {
    return 'Menghadaplah ke matahari, lalu putar $dir sekitar $deg° untuk menghadap kiblat.';
  }

  @override
  String get qiblaSunDown =>
      'Matahari tidak terlihat sekarang. Gunakan arah dalam derajat atau mihrab masjid terdekat.';

  @override
  String get qiblaAroundYou => 'Di sekitar Anda';

  @override
  String get qiblaMihrab =>
      'Mihrab masjid terdekat mana pun menunjuk ke kiblat.';

  @override
  String get qiblaReading => 'Membaca kompas…';

  @override
  String qiblaTurn(String dir, int deg) {
    return 'Putar $dir $deg°';
  }

  @override
  String get qiblaYourHeading => 'Arah Anda';

  @override
  String get qiblaDeclination => 'Deklinasi magnetik';

  @override
  String get qiblaFooter =>
      'Kiblat dihitung dari utara sejati. Pegang ponsel mendatar dan jauhkan dari logam dan magnet.';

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
  String get readerPrevSura => 'Surah sebelumnya';

  @override
  String get readerNextSura => 'Surah berikutnya';

  @override
  String get readerMore => 'Lainnya';

  @override
  String get readerFontSize => 'Ukuran huruf';

  @override
  String readerCancelDownloadPct(String pct) {
    return 'Batalkan unduhan ($pct%)';
  }

  @override
  String get readerSuraDownloaded => 'Surah sudah diunduh';

  @override
  String get readerDownloadSura => 'Unduh surah';

  @override
  String get readerRecitationSettings => 'Pengaturan tilawah';

  @override
  String get readerPlayAyah => 'Putar ayat';

  @override
  String get readerPlayFromAyah => 'Putar mulai ayat ini';

  @override
  String get readerTafsir => 'Tafsir';

  @override
  String get readerWordMeanings => 'Arti kata';

  @override
  String get readerShareAyah => 'Bagikan ayat';

  @override
  String get readerAyahOptions => 'Opsi ayat';

  @override
  String get readerSajdaMark => 'Ayat sajdah';

  @override
  String get audioAyahLoadFailed =>
      'Tidak dapat memuat ayat. Periksa koneksi internet atau unduh suratnya.';

  @override
  String get prayerAutoLocation => 'Lokasi otomatis';

  @override
  String get prayerAutoLocationOn => 'mengikuti Anda';

  @override
  String get prayerAutoLocationOff =>
      'Pilih salah satu kota Anda, atau tambahkan';

  @override
  String get prayerAddCity => 'Tambah kota';

  @override
  String get prayerRemoveCity => 'Hapus kota';

  @override
  String get readerModeTipTitle => 'Tiga cara membaca';

  @override
  String get readerModeTipBody =>
      'Tombol ini beralih antara kartu ayat, teks bersambung, dan halaman mushaf cetak.';

  @override
  String get readerModeTipOk => 'Mengerti';

  @override
  String get ramadanMode => 'Mode Ramadan';

  @override
  String get ramadanModeAuto => 'Otomatis';

  @override
  String get ramadanModeOn => 'Aktif';

  @override
  String get ramadanModeOff => 'Nonaktif';

  @override
  String get ramadanModeHint =>
      'Otomatis: muncul saat Ramadan menurut tanggal Hijriah. Aktif: pratinjau kapan saja.';

  @override
  String get ramadanKareem => 'Ramadan Kareem';

  @override
  String ramadanTodayDay(String day) {
    return 'Hari ke-$day Ramadan';
  }

  @override
  String ramadanStartsOn(String date) {
    return 'Ramadan dimulai $date';
  }

  @override
  String get ramadanUntilIftar => 'Menuju berbuka';

  @override
  String get ramadanUntilImsak => 'Menuju imsak';

  @override
  String get ramadanImsak => 'Imsak';

  @override
  String get ramadanIftar => 'Berbuka';

  @override
  String get ramadanIftarDuaTitle => 'Doa berbuka puasa';

  @override
  String get ramadanIftarDuaMeaning =>
      '“Telah hilang dahaga, urat-urat telah basah, dan pahala telah tetap, insya Allah.” (HR. Abu Dawud)';

  @override
  String get ramadanKhatmaTitle => 'Khatamkan Al-Qur\'an di bulan Ramadan';

  @override
  String ramadanKhatmaPitch(String days, String pages) {
    return '$days hari • $pages halaman sehari';
  }

  @override
  String get ramadanKhatmaStart => 'Mulai';

  @override
  String get ramadanImsakiya => 'Jadwal imsakiyah';

  @override
  String ramadanImsakiyaTitle(String year) {
    return 'Jadwal imsakiyah Ramadan $year H';
  }

  @override
  String get ramadanNoLocation =>
      'Atur lokasi Anda di layar waktu salat untuk melihat waktu imsak dan berbuka.';

  @override
  String get ramadanOpenPrayer => 'Buka waktu salat';

  @override
  String get ramadanDayCol => 'Hari';

  @override
  String get ramadanImsakBefore => 'Imsak sebelum subuh';

  @override
  String get ramadanSuhoorAlert => 'Pengingat sahur';

  @override
  String ramadanSuhoorAlertHint(String m) {
    return '$m menit sebelum imsak, hanya di hari Ramadan';
  }

  @override
  String get ramadanIftarAlert => 'Notifikasi berbuka';

  @override
  String get ramadanIftarAlertHint => 'Saat magrib, hanya di hari Ramadan';

  @override
  String get ramadanSuhoorNotifTitle => 'Sahur';

  @override
  String ramadanSuhoorNotifBody(String m) {
    return '$m menit lagi menuju imsak. Bersahurlah, karena dalam sahur ada berkah.';
  }

  @override
  String get ramadanIftarNotifTitle => 'Waktunya berbuka puasa';

  @override
  String get ramadanIftarNotifBody =>
      'Telah hilang dahaga, urat-urat telah basah, dan pahala telah tetap, insya Allah.';

  @override
  String get backupTitle => 'Cadangan';

  @override
  String get backupHint =>
      'Simpan penanda, khatam, hafalan, posisi bacaan, dan pengaturan Anda dalam satu berkas, untuk dipindahkan ke ponsel baru atau setelah memasang ulang.';

  @override
  String get backupExport => 'Ekspor cadangan';

  @override
  String get backupExportHint =>
      'Simpan berkas ke Files, iCloud Drive atau Google Drive, atau kirim ke diri sendiri';

  @override
  String get backupRestore => 'Pulihkan dari berkas';

  @override
  String get backupRestoreHint =>
      'Data dalam berkas menggantikan data Anda saat ini di ponsel ini';

  @override
  String get backupExportFailed => 'Gagal mengekspor cadangan.';

  @override
  String get backupInvalid => 'Berkas ini bukan cadangan dari aplikasi ini.';

  @override
  String get backupTooNew =>
      'Cadangan ini dibuat oleh versi aplikasi yang lebih baru. Perbarui aplikasi lalu coba lagi.';

  @override
  String get backupConfirmTitle => 'Pulihkan cadangan ini?';

  @override
  String backupConfirmBody(
      DateTime date, int bookmarks, int cards, int days, int settings) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Cadangan dari $dateString\n\nPenanda: $bookmarks\nAyat hafalan: $cards\nHari membaca: $days\nPengaturan: $settings\n\nIni menggantikan data Anda saat ini di ponsel ini dan tidak dapat dibatalkan.';
  }

  @override
  String get backupConfirmAction => 'Pulihkan';

  @override
  String get backupRestored => 'Data Anda telah dipulihkan.';

  @override
  String get backupRestoreFailed =>
      'Gagal memulihkan; data Anda tidak berubah.';

  @override
  String get homeQuickAzkar => 'Dzikir';

  @override
  String get azkarTitle => 'Dzikir';

  @override
  String get azkarMorning => 'Dzikir pagi';

  @override
  String get azkarEvening => 'Dzikir petang';

  @override
  String get azkarAfterPrayer => 'Dzikir setelah salat';

  @override
  String get azkarSleep => 'Dzikir sebelum tidur';

  @override
  String azkarProgress(String done, String total) {
    return '$done dari $total';
  }

  @override
  String azkarRepeat(String count) {
    return 'Ulangi: $count';
  }

  @override
  String get azkarTapHint => 'Ketuk dzikir untuk menghitungnya';

  @override
  String get azkarAllDone => 'Semua selesai. Semoga Allah menerimanya darimu';

  @override
  String get azkarRemindersTitle => 'Pengingat dzikir';

  @override
  String get azkarMorningReminder => 'Pengingat dzikir pagi';

  @override
  String get azkarEveningReminder => 'Pengingat dzikir petang';

  @override
  String get azkarReminderTime => 'Waktu pengingat';

  @override
  String get azkarReminderBody =>
      'Waktunya berdzikir: beberapa menit mengingat Allah';

  @override
  String get salawatReminder => 'Pengingat salawat';

  @override
  String get salawatHint =>
      'Pengingat ringan sepanjang hari untuk bersalawat kepada Nabi ﷺ';

  @override
  String get salawatEvery => 'Setiap';

  @override
  String salawatMinutes(String n) {
    return '$n menit';
  }

  @override
  String get salawatHour => '1 jam';

  @override
  String get salawatTwoHours => '2 jam';

  @override
  String get salawatFrom => 'Dari';

  @override
  String get salawatTo => 'Sampai';

  @override
  String get salawatSilent => 'Bunyikan meski ponsel senyap';

  @override
  String get salawatSilentHint =>
      'Memakai volume alarm, jadi tetap terdengar walau mode senyap';

  @override
  String get salawatSilentChannel => 'Shalawat (meski senyap)';

  @override
  String get notifAzkarChannel => 'Pengingat dzikir';

  @override
  String get notifSalawatChannel => 'Salawat Nabi ﷺ';

  @override
  String get notifNewsChannel => 'Momen & kabar';

  @override
  String get readerModeChoose => 'Mode baca';

  @override
  String get readerModeCards => 'Kartu ayat';

  @override
  String get readerModeFlow => 'Teks bersambung';

  @override
  String get readerModeMushaf => 'Halaman mushaf';

  @override
  String get mushafOffline =>
      'Halaman ini gagal dimuat. Halaman mushaf diunduh saat pertama dibuka lalu tetap tersimpan. Periksa koneksi Anda dan coba lagi.';

  @override
  String mushafDownloadAll(String size) {
    return 'Unduh seluruh mushaf ($size)';
  }

  @override
  String mushafDelete(String size) {
    return 'Hapus mushaf tersimpan ($size)';
  }

  @override
  String get mushafDeleteTitle => 'Hapus halaman mushaf tersimpan?';

  @override
  String mushafDeleteBody(String size) {
    return '$size akan dihapus. Halaman diunduh lagi saat Anda membacanya.';
  }

  @override
  String a11yAyah(String sura, String n) {
    return '$sura, ayat $n';
  }

  @override
  String a11yAyahOptionsFor(String sura, String n) {
    return 'Opsi $sura, ayat $n';
  }

  @override
  String get a11yPlay => 'Putar';

  @override
  String get a11yPause => 'Jeda';

  @override
  String a11yRemaining(String n) {
    return 'Tersisa $n';
  }

  @override
  String get a11yCount => 'hitung';

  @override
  String get a11yCorrect => 'Jawaban benar';

  @override
  String get a11yWrong => 'Jawaban salah';

  @override
  String reciteSetupTitle(String sura) {
    return 'Setoran $sura';
  }

  @override
  String get reciteHowTitle => 'Bagaimana cara setoran?';

  @override
  String get reciteModeMemoryTitle => 'Dari hafalan';

  @override
  String get reciteModeMemorySub => 'Anda membaca, kami ikuti kata demi kata';

  @override
  String get reciteModeTalqeenTitle => 'Mengikuti syekh';

  @override
  String get reciteModeTalqeenSub => 'Syekh membaca, Anda mengulang';

  @override
  String get reciteAyatTitle => 'Ayat';

  @override
  String get reciteFromAyah => 'Dari ayat';

  @override
  String get reciteToAyah => 'Sampai ayat';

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
  String get reciteMoreSettings => 'Pengaturan lain';

  @override
  String get reciteGo => 'Mulai';

  @override
  String reciteLess(String label) {
    return 'Kurangi $label';
  }

  @override
  String reciteMore(String label) {
    return 'Tambah $label';
  }

  @override
  String get reciteTypeNumber => 'Ketuk untuk mengetik angka';

  @override
  String reciteAyahN(String n) {
    return 'Ayat $n';
  }

  @override
  String reciteRoundOf(String n, String total) {
    return 'Putaran $n dari $total';
  }

  @override
  String get hifzHeroTitle => 'Setoran dengan suara';

  @override
  String get hifzHeroSub => 'Pilih surah dan ayat, lalu mulai';

  @override
  String get firstRunLocationTitle => 'Jadwal salat di tempat Anda';

  @override
  String get firstRunLocationBody =>
      'Kami memerlukan lokasi Anda untuk menghitung jadwal salat dan arah kiblat di kota Anda. Lokasi Anda tidak pernah dibagikan.';

  @override
  String get firstRunExactTitle => 'Azan tepat waktu';

  @override
  String get firstRunExactBody =>
      'Agar azan berbunyi tepat pada menitnya, izinkan “Alarm & pengingat” untuk aplikasi di halaman berikutnya.';

  @override
  String get firstRunAllow => 'Izinkan';

  @override
  String get firstRunSkip => 'Lewati';

  @override
  String get notifPromptTitle => 'Notifikasi nonaktif';

  @override
  String get notifPromptBody =>
      'Azan serta pengingat selawat dan zikir tidak dapat sampai saat notifikasi nonaktif. Aktifkan di Pengaturan agar tepat waktu.';

  @override
  String get notifPromptOpen => 'Buka Pengaturan';

  @override
  String get notifPromptLater => 'Ingatkan nanti';

  @override
  String get notifPromptNever => 'Jangan ingatkan lagi';

  @override
  String get readerGoTo => 'Ke juz atau halaman';

  @override
  String get goToJuzTab => 'Juz';

  @override
  String get goToHizbTab => 'Hizb';

  @override
  String get goToPageTab => 'Halaman';

  @override
  String get goToPageHint => 'Nomor halaman, 1 sampai 604';

  @override
  String get goToOpen => 'Buka';

  @override
  String get tafsirDownload => 'Unduh seluruh tafsir untuk dibaca offline';

  @override
  String get tafsirDownloaded => 'Tersedia offline';

  @override
  String tafsirDownloading(String pct) {
    return 'Mengunduh $pct% — ketuk untuk batal';
  }

  @override
  String get hifzRecite => 'Setorkan';

  @override
  String get hifzListeningTap => 'Mendengarkan… ketuk jika selesai';

  @override
  String hifzHeardScore(String ok, String total) {
    return '$ok dari $total kata benar — nilai yang disarankan ditandai';
  }

  @override
  String get azkarWaking => 'Bangun tidur';

  @override
  String get azkarHome => 'Keluar dan masuk rumah';

  @override
  String get azkarFood => 'Makan';

  @override
  String get azkarTravel => 'Safar';

  @override
  String get azkarIstikhara => 'Doa istikharah';

  @override
  String get azkarRuqyah => 'Ruqyah';

  @override
  String get azkarAfterPrayerReminder => 'Pengingat zikir setelah salat';

  @override
  String get azkarAfterPrayerReminderHint =>
      'Sepuluh menit setelah setiap azan';

  @override
  String get azkarAfterPrayerBody => 'Jangan lupa zikir setelah salat';

  @override
  String get seerahArabicOnly =>
      'Perpustakaan ini masih berbahasa Arab; terjemahan sedang disiapkan.';

  @override
  String widgetWird(String from, String to) {
    return 'Bacaan hari ini: halaman $from - $to';
  }

  @override
  String get statsWeekGoal => 'Target mingguan';

  @override
  String get statsWeekGoalSet =>
      'Ketuk untuk menentukan jumlah ayat yang dibaca tiap minggu';

  @override
  String statsWeekGoalProgress(String done, String goal) {
    return '$done dari $goal ayat dalam 7 hari terakhir';
  }

  @override
  String get statsGoalOff => 'Tanpa target';

  @override
  String get statsHifzSettled => 'Ayat yang sudah kuat hafalannya';

  @override
  String get statsListening => 'Waktu mendengar';

  @override
  String statsHoursMinutes(String h, String m) {
    return '$h j $m m';
  }
}
