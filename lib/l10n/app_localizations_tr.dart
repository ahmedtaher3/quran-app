// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String tafsirGrouped(String keys) {
    return 'Bu ayet, $keys ayetleriyle birlikte tefsir edilmiştir.';
  }

  @override
  String get tafsirNone => 'Henüz tefsir mevcut değil';

  @override
  String tafsirAyah(int n) {
    return 'Ayet $n';
  }

  @override
  String tafsirOf(String name) {
    return '$name Tefsiri';
  }

  @override
  String get tafsirSmaller => 'Yazıyı küçült';

  @override
  String get tafsirBigger => 'Yazıyı büyüt';

  @override
  String get tafsirLoadFailed =>
      'Tefsir yüklenemedi. İnternet bağlantınızı kontrol edin.';

  @override
  String get tafsirRetry => 'Tekrar dene';

  @override
  String get tafsirCopy => 'Kopyala';

  @override
  String get tafsirCopied => 'Kopyalandı';

  @override
  String get translationTitle => 'Meal';

  @override
  String get translationOffline =>
      'Meal ilk seferde internet bağlantısı gerektirir.';

  @override
  String get wordsTitle => 'Ayetin kelimeleri';

  @override
  String get wordsHint =>
      'Dinlemek ve anlamını görmek için bir kelimeye dokunun';

  @override
  String get wordsSpecial => 'Dikkat çeken kelime';

  @override
  String get wordsGotIt => 'Anladım';

  @override
  String get wordsClose => 'Kapat';

  @override
  String get wordsMeaning => 'Anlamı';

  @override
  String get widgetNext => 'Sıradaki namaz';

  @override
  String get widgetIn => 'kalan';

  @override
  String get widgetOpenApp =>
      'Namaz vakitlerini güncellemek için uygulamayı açın';

  @override
  String get widgetPrayerNames => 'Sabah,Öğle,İkindi,Akşam,Yatsı';

  @override
  String get appTitle => 'Kur\'an Yolu';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsLanguageDevice => 'Cihaz dili';

  @override
  String get audioChannelName => 'Kur\'an tilaveti';

  @override
  String get khatmaTitle => 'Hatim ve günlük vird';

  @override
  String get khatmaReminderTitle => 'Günlük virdiniz';

  @override
  String khatmaReminderBody(int n) {
    return 'Kur\'an okuma vaktiniz geldi: $n sayfa sizi bekliyor';
  }

  @override
  String get khatmaFinishedTitle => 'Tebrikler! Kur\'an\'ı hatmettiniz';

  @override
  String get khatmaFinishedDua =>
      'Allah\'ım, Kur\'an hürmetine bana merhamet et; onu benim için imam, nur, hidayet ve rahmet kıl';

  @override
  String get khatmaAmeen => 'Âmin';

  @override
  String get khatmaCancel => 'Hatmi iptal et';

  @override
  String get khatmaCancelConfirm =>
      'Bu hatimdeki ilerlemeniz silinecek. Emin misiniz?';

  @override
  String get khatmaGoBack => 'Vazgeç';

  @override
  String get khatmaReminderTime => 'Hatırlatma saati';

  @override
  String get khatmaChangeReminderTime => 'Hatırlatma saatini değiştir';

  @override
  String get khatmaReminderOff => 'Hatırlatmayı kapat';

  @override
  String khatmaBehind(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Plandan $n sayfa geridesiniz',
      one: 'Plandan 1 sayfa geridesiniz',
    );
    return '$_temp0';
  }

  @override
  String khatmaAhead(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Plandan $n sayfa öndesiniz',
      one: 'Plandan 1 sayfa öndesiniz',
    );
    return '$_temp0';
  }

  @override
  String get khatmaOnTrack => 'Tam planlandığı gibi';

  @override
  String khatmaInDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n günde hatim',
      one: '1 günde hatim',
    );
    return '$_temp0';
  }

  @override
  String khatmaDayOf(int day, int total) {
    return 'Gün $day / $total';
  }

  @override
  String khatmaPagesOf(int done, int total) {
    return '$done / $total sayfa';
  }

  @override
  String khatmaDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün kaldı',
      one: '1 gün kaldı',
    );
    return '$_temp0';
  }

  @override
  String get khatmaNextWird => 'Sıradaki vird';

  @override
  String get khatmaTodayWird => 'Bugünün virdi';

  @override
  String khatmaPageRange(int from, int to) {
    return 'Sayfa $from - $to';
  }

  @override
  String get khatmaDoneToday =>
      'Bugünün virdini tamamladınız, Allah mübarek etsin';

  @override
  String get khatmaFrom => 'Başlangıç';

  @override
  String get khatmaTo => 'Bitiş';

  @override
  String khatmaEdgeAyah(String sura, int n) {
    return '$sura • Ayet $n';
  }

  @override
  String get khatmaStartReading => 'Okumaya başla';

  @override
  String get khatmaCompleteWird => 'Bugünün virdini tamamladım';

  @override
  String get khatmaNoReminder => 'Günlük hatırlatma yok';

  @override
  String khatmaReminderAt(String time) {
    return 'Her gün $time saatinde hatırlatma';
  }

  @override
  String khatmaCompletedCount(int n) {
    return 'Tamamlanan hatimler: $n';
  }

  @override
  String get khatmaStartNew => 'Yeni hatme başla';

  @override
  String get khatmaSetupHint =>
      'Bir süre seçin, Kur\'an\'ı günlük virdlere bölelim';

  @override
  String khatmaCompletedBefore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Daha önce Kur\'an\'ı $n kez hatmettiniz',
      one: 'Daha önce Kur\'an\'ı 1 kez hatmettiniz',
    );
    return '$_temp0';
  }

  @override
  String khatmaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün',
      one: '1 gün',
    );
    return '$_temp0';
  }

  @override
  String khatmaPagesPerDay(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Günde yaklaşık $n sayfa',
      one: 'Günde yaklaşık 1 sayfa',
    );
    return '$_temp0';
  }

  @override
  String get khatmaDailyReminder => 'Günlük hatırlatma';

  @override
  String get khatmaChangeTime => 'Saati değiştir';

  @override
  String get khatmaStart => 'Hatme başla';

  @override
  String get khatmaOpen => 'Serbest';

  @override
  String get khatmaOpenTitle => 'Serbest hatim';

  @override
  String get khatmaOpenHint =>
      'Bitiş tarihi olmadan kendi hızınızda okuyun; kaldığınız yer saklanır';

  @override
  String get khatmaReminderBodyOpen => 'Kur\'an okumanız sizi bekliyor';

  @override
  String khatmaFromPage(int n) {
    return '$n. sayfadan';
  }

  @override
  String get hijriTitle => 'Hicri takvim';

  @override
  String get hijriToday => 'Bugün';

  @override
  String hijriDate(int day, String month, int year) {
    return '$day $month $year H.';
  }

  @override
  String hijriGregorianDate(String date) {
    return '$date';
  }

  @override
  String get hijriMonth1 => 'Muharrem';

  @override
  String get hijriMonth2 => 'Safer';

  @override
  String get hijriMonth3 => 'Rebiülevvel';

  @override
  String get hijriMonth4 => 'Rebiülahir';

  @override
  String get hijriMonth5 => 'Cemaziyelevvel';

  @override
  String get hijriMonth6 => 'Cemaziyelahir';

  @override
  String get hijriMonth7 => 'Recep';

  @override
  String get hijriMonth8 => 'Şaban';

  @override
  String get hijriMonth9 => 'Ramazan';

  @override
  String get hijriMonth10 => 'Şevval';

  @override
  String get hijriMonth11 => 'Zilkade';

  @override
  String get hijriMonth12 => 'Zilhicce';

  @override
  String get hijriGregorianMonth1 => 'Ocak';

  @override
  String get hijriGregorianMonth2 => 'Şubat';

  @override
  String get hijriGregorianMonth3 => 'Mart';

  @override
  String get hijriGregorianMonth4 => 'Nisan';

  @override
  String get hijriGregorianMonth5 => 'Mayıs';

  @override
  String get hijriGregorianMonth6 => 'Haziran';

  @override
  String get hijriGregorianMonth7 => 'Temmuz';

  @override
  String get hijriGregorianMonth8 => 'Ağustos';

  @override
  String get hijriGregorianMonth9 => 'Eylül';

  @override
  String get hijriGregorianMonth10 => 'Ekim';

  @override
  String get hijriGregorianMonth11 => 'Kasım';

  @override
  String get hijriGregorianMonth12 => 'Aralık';

  @override
  String get hijriWeekday1 => 'Pazartesi';

  @override
  String get hijriWeekday2 => 'Salı';

  @override
  String get hijriWeekday3 => 'Çarşamba';

  @override
  String get hijriWeekday4 => 'Perşembe';

  @override
  String get hijriWeekday5 => 'Cuma';

  @override
  String get hijriWeekday6 => 'Cumartesi';

  @override
  String get hijriWeekday7 => 'Pazar';

  @override
  String get hijriShortSat => 'Cmt';

  @override
  String get hijriShortSun => 'Paz';

  @override
  String get hijriShortMon => 'Pzt';

  @override
  String get hijriShortTue => 'Sal';

  @override
  String get hijriShortWed => 'Çar';

  @override
  String get hijriShortThu => 'Per';

  @override
  String get hijriShortFri => 'Cum';

  @override
  String get hijriOccasionNewYear => 'Hicri Yılbaşı';

  @override
  String get hijriOccasionAshura => 'Aşure Günü';

  @override
  String get hijriOccasionMawlid => 'Mevlid Kandili';

  @override
  String get hijriOccasionIsraMiraj => 'Miraç Kandili';

  @override
  String get hijriOccasionMidShaban => 'Berat Kandili';

  @override
  String get hijriOccasionRamadanStart => 'Ramazan\'ın ilk günü';

  @override
  String get hijriOccasionQadr => 'Kadir Gecesi (kuvvetle muhtemel)';

  @override
  String get hijriOccasionFitr => 'Ramazan Bayramı';

  @override
  String get hijriOccasionArafah => 'Arefe Günü';

  @override
  String get hijriOccasionAdha => 'Kurban Bayramı';

  @override
  String get prayerFajr => 'Sabah';

  @override
  String get prayerSunrise => 'Güneş';

  @override
  String get prayerDhuhr => 'Öğle';

  @override
  String get prayerAsr => 'İkindi';

  @override
  String get prayerMaghrib => 'Akşam';

  @override
  String get prayerIsha => 'Yatsı';

  @override
  String get prayerMethodEgyptian => 'Mısır Genel Ölçme Kurumu';

  @override
  String get prayerMethodUmmAlQura => 'Ümmü\'l-Kura (Mekke)';

  @override
  String get prayerMethodMwl => 'Dünya Müslüman Birliği';

  @override
  String get prayerMethodSingapore => 'Singapur, Malezya, Endonezya';

  @override
  String get prayerMethodKarachi => 'İslami İlimler Üniversitesi, Karaçi';

  @override
  String get prayerMethodDubai => 'Dubai';

  @override
  String get prayerMethodKuwait => 'Kuveyt';

  @override
  String get prayerMethodQatar => 'Katar';

  @override
  String get prayerMethodTurkey => 'Türkiye (Diyanet)';

  @override
  String get prayerMethodNorthAmerica => 'Kuzey Amerika';

  @override
  String get prayerLocationOff =>
      'Konum servisleri kapalı. Cihaz ayarlarından açın';

  @override
  String get prayerLocationPermission =>
      'Namaz vakitlerini ve kıble yönünü hesaplamak için konum izni gerekiyor';

  @override
  String get prayerLocationFailed =>
      'Konumunuz şu anda bulunamadı. Tekrar deneyin';

  @override
  String prayerSoonTitle(String prayer) {
    return '$prayer vaktine 5 dakika kaldı';
  }

  @override
  String get prayerSoonBody => 'Hazırlanın ve abdest alın';

  @override
  String prayerNowTitle(String prayer) {
    return '$prayer vakti girdi';
  }

  @override
  String get prayerNowBody => 'Haydi namaza, haydi kurtuluşa';

  @override
  String get prayerTitle => 'Namaz vakitleri';

  @override
  String get prayerUpdateLocation => 'Konumu güncelle';

  @override
  String get prayerTabTimes => 'Vakitler';

  @override
  String get prayerTabQibla => 'Kıble';

  @override
  String get prayerLocating => 'Konumunuz bulunuyor…';

  @override
  String get prayerTryAgain => 'Tekrar dene';

  @override
  String get prayerNotifySwitch =>
      'Her namazdan 5 dakika önce ve vakit girdiğinde uyar';

  @override
  String get prayerTryNotification => 'Bildirimi önizle';

  @override
  String get prayerCalcMethod => 'Hesaplama yöntemi';

  @override
  String get prayerHanafiAsr => 'İkindi vakti Hanefi mezhebine göre';

  @override
  String get prayerQiblaAligned => 'Kıbleye yöneldiniz ✓';

  @override
  String get prayerQiblaTurn => 'Ok Kâbe\'yi gösterene kadar telefonu çevirin';

  @override
  String prayerNoCompass(String deg) {
    return 'Bu cihazda pusula yok. Kıble kuzeyden $deg° yönünde';
  }

  @override
  String prayerQiblaBearing(String deg) {
    return 'Kıble yönü: coğrafi kuzeyden $deg°';
  }

  @override
  String prayerHeading(String deg) {
    return 'Telefonun yönü: $deg°';
  }

  @override
  String get prayerCalibrate =>
      'Doğruluk için telefonu metal ve mıknatıslardan uzak tutun, pusulayı kalibre etmek için 8 çizerek hareket ettirin';

  @override
  String get prayerDialNorth => 'K';

  @override
  String get prayerDialEast => 'D';

  @override
  String get prayerDialSouth => 'G';

  @override
  String get prayerDialWest => 'B';

  @override
  String prayerNext(String prayer) {
    return 'Sıradaki namaz: $prayer';
  }

  @override
  String get prayerRowNoLocation =>
      'Namaz vakitleri ve kıble yönü için konumunuzu belirleyin';

  @override
  String get prayerRowNoLocationHint =>
      'Konumunuzu kullanmak veya şehrinizi seçmek için dokunun';

  @override
  String get prayerRowRefresh => 'Konumu ve vakitleri güncelle';

  @override
  String get notifChannelDaily => 'Günlük hatırlatmalar';

  @override
  String get notifChannelPrayer => 'Namaz vakitleri';

  @override
  String get notifChannelDailyAyah => 'Günün ayeti';

  @override
  String dailyAyahTitle(String sura, int n) {
    return 'Günün ayeti • $sura $n';
  }

  @override
  String audioVerseTitle(String sura, String ayah) {
    return '$sura - Ayet $ayah';
  }

  @override
  String audioSuraNumber(String n) {
    return 'Sure $n';
  }

  @override
  String get audioReciterAlafasy => 'Mişari el-Afasi';

  @override
  String get audioReciterAbdulBasitMurattal =>
      'Abdulbasıt Abdussamed (Murattal)';

  @override
  String get audioReciterHusary => 'Mahmud Halil el-Husari';

  @override
  String get audioReciterHusaryMujawwad => 'El-Husari (Mücevved)';

  @override
  String get audioReciterMinshawi => 'Muhammed Sıddık el-Minşavi';

  @override
  String get audioReciterMinshawiMujawwad => 'El-Minşavi (Mücevved)';

  @override
  String get audioReciterSudais => 'Abdurrahman es-Sudeys';

  @override
  String get audioReciterShuraim => 'Suud eş-Şureym';

  @override
  String get audioReciterMuaiqly => 'Mahir el-Muaykıli';

  @override
  String get audioReciterShatri => 'Ebubekir eş-Şatri';

  @override
  String get audioReciterAjamy => 'Ahmed el-Acemi';

  @override
  String get audioReciterHudhaify => 'Ali el-Huzeyfi';

  @override
  String get audioReciterAyyoub => 'Muhammed Eyyub';

  @override
  String get audioReciterJibreel => 'Muhammed Cibril';

  @override
  String get audioReciterBasfar => 'Abdullah Basfar';

  @override
  String get audioReciterRifai => 'Hani er-Rifai';

  @override
  String get audioReciterHusaryTeacher => 'El-Husari (Talim)';

  @override
  String get audioReciterMinshawiKids => 'El-Minşavi (Çocuklarla talim)';

  @override
  String get audioReciterSowaid => 'Eymen Süveyd (Talim)';

  @override
  String get playerDefaultTitle => 'Ayet tilaveti';

  @override
  String get playerSpeed => 'Tilavet hızı';

  @override
  String get playerRepeatEach => 'Her ayeti tekrarla';

  @override
  String playerTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kez',
      one: 'Bir kez',
    );
    return '$_temp0';
  }

  @override
  String get playerLoopRange => 'Bütün bölümü tekrarla';

  @override
  String get playerLoopRangeHint => 'Bitince baştan başla';

  @override
  String get playerReciter => 'Kâri';

  @override
  String get playerDownloadsHint => 'İnternetsiz dinle';

  @override
  String get playerPlaySequential => 'Bu ayetten itibaren dinle';

  @override
  String get playerPrevious => 'Önceki ayet';

  @override
  String get playerNext => 'Sonraki ayet';

  @override
  String get downloadsTitle => 'İndirilenler';

  @override
  String downloadsFailedSura(String sura) {
    return '$sura indirilemedi. İnternet bağlantınızı kontrol edin.';
  }

  @override
  String get downloadsFailed =>
      'İndirme başarısız. İnternet bağlantınızı kontrol edin.';

  @override
  String get downloadsDeleteAllTitle => 'Tüm indirilenleri sil';

  @override
  String downloadsDeleteAllBody(String size) {
    return '$size boyutunda ses dosyası silinecek.';
  }

  @override
  String get downloadsKeep => 'İptal';

  @override
  String get downloadsDelete => 'Sil';

  @override
  String get downloadsDeleteAll => 'Tümünü sil';

  @override
  String downloadsReciter(String name) {
    return 'Kâri: $name';
  }

  @override
  String downloadsUsedSpace(String size) {
    return 'Kullanılan alan: $size';
  }

  @override
  String get downloadsCancel => 'İptal';

  @override
  String get downloadsDownload => 'İndir';

  @override
  String get downloadsComplete => 'Tamamen indirildi';

  @override
  String downloadsPartial(String done, String total) {
    return '$done / $total ayet';
  }

  @override
  String downloadsAyahs(String n) {
    return '$n ayet';
  }

  @override
  String get downloadsCancelSura => 'İndirmeyi iptal et';

  @override
  String get downloadsSuraOffline => 'İnternetsiz dinlemek için sureyi indir';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsMode => 'Tema';

  @override
  String get settingsThemeSystem => 'Otomatik';

  @override
  String get settingsThemeLight => 'Açık';

  @override
  String get settingsThemeDark => 'Koyu';

  @override
  String get settingsThemeSepia => 'Sepya';

  @override
  String get settingsQuranFont => 'Mushaf yazı tipi';

  @override
  String get settingsWordSpacing => 'Kelime arası boşluk';

  @override
  String settingsFontSize(String size) {
    return 'Yazı boyutu: $size';
  }

  @override
  String get settingsFontHafs => 'Hafs';

  @override
  String get settingsFontMajeed => 'El-Mecid';

  @override
  String get settingsFontNabi => 'Nebi';

  @override
  String loadingPreparing(String percent) {
    return 'Kur\'an hazırlanıyor... %$percent';
  }

  @override
  String get loadingNow => 'Yükleniyor...';

  @override
  String get reciteTitle => 'Ezberden oku';

  @override
  String get reciteModeMemory => 'Ezberden oku';

  @override
  String get reciteModeTalqeen => 'Telkin (dinle ve tekrarla)';

  @override
  String get reciteTalqeenDesc =>
      'Kâri ayeti okur, ardından çocuk tekrar eder. Hata veya gecikme olursa ayet yeniden okunur';

  @override
  String get reciteMemoryDesc =>
      'Çocuk ezberden okur, her kelime doğru söylendiğinde görünür';

  @override
  String reciteStartFromAyah(int n) {
    return '$n. ayetten başla';
  }

  @override
  String get reciteHelp => 'Yardım';

  @override
  String get reciteHelpDesc =>
      'Okuyan durursa sonraki kelime söylenir, böylece kendi başına devam edebilir';

  @override
  String get reciteReciter => 'Kâri';

  @override
  String get reciteTalqeenDelayPrompt =>
      'Çocuk şu süre içinde başlamazsa ayeti yeniden oku:';

  @override
  String get reciteHelpDelayPrompt => 'Kaç saniye sessizlikten sonra?';

  @override
  String reciteSeconds(int n) {
    return '$n sn';
  }

  @override
  String get reciteLenient => 'Esnek telaffuz';

  @override
  String get reciteLenientDesc => 'Çocuklar veya net olmayan telaffuz için';

  @override
  String get reciteStart => 'Okumaya başla';

  @override
  String get reciteSearchHint => 'Sure adı veya numarasıyla ara';

  @override
  String get reciteNoSura => 'Bu isimde sure yok';

  @override
  String reciteAyahCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ayet',
      one: '1 ayet',
    );
    return '$_temp0';
  }

  @override
  String get reciteListenError =>
      'Dinlenemedi. Mikrofona dokunup tekrar deneyin';

  @override
  String get reciteSpeechUnavailable =>
      'Bu cihazda konuşma tanıma kullanılamıyor';

  @override
  String get reciteFinished => 'Okuma tamamlandı';

  @override
  String reciteAccuracy(int pct) {
    return 'Doğruluk: %$pct';
  }

  @override
  String reciteHelpedWords(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kelimede yardım ettim',
      one: '1 kelimede yardım ettim',
    );
    return '$_temp0';
  }

  @override
  String get reciteOk => 'Tamam';

  @override
  String get reciteShowText => 'Metni göster';

  @override
  String get reciteHideText => 'Metni gizle';

  @override
  String reciteAyahOf(String n, int total) {
    return 'Ayet $n / $total';
  }

  @override
  String get reciteSkipAyah => 'Ayeti atla';

  @override
  String talqeenTitle(String sura) {
    return 'Telkin • $sura';
  }

  @override
  String get talqeenListening => 'Dinleniyor…';

  @override
  String get talqeenChecking => 'Okumanız kontrol ediliyor…';

  @override
  String get talqeenCloudUnreachable => 'Konuşma tanıma hizmetine ulaşılamadı';

  @override
  String get talqeenCloudFallback =>
      'Bulut hizmeti başarısız oldu, cihaz üzerindeki tanıma kullanılıyor';

  @override
  String get talqeenFinished => 'Maşallah! Telkin tamamlandı';

  @override
  String get talqeenFirstTry => 'Bütün ayetleri ilk denemede okudunuz';

  @override
  String talqeenRepeats(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ayetler öğrenene kadar $n kez tekrar okundu',
      one: 'Ayetler öğrenene kadar 1 kez tekrar okundu',
    );
    return '$_temp0';
  }

  @override
  String talqeenHeard(String text) {
    return 'Duyulan: $text';
  }

  @override
  String talqeenMic(String note) {
    return 'Mikrofon: $note';
  }

  @override
  String get talqeenIdle => 'Kârinin ayeti okuması için başlat\'a dokunun';

  @override
  String get talqeenQari => 'Kâriyi dinleyin…';

  @override
  String get talqeenYourTurn => 'Sıra sizde! Ayeti okuyun';

  @override
  String get talqeenWellDone => 'Maşallah!';

  @override
  String get talqeenRetry => 'Bir daha dinleyelim';

  @override
  String get talqeenReplay => 'Tekrar oynat';

  @override
  String get talqeenNext => 'Sonraki';

  @override
  String get hifzTitle => 'Hafızlık ve tekrar';

  @override
  String hifzAdded(int n, String sura) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$sura: $n ayet tekrara eklendi',
      one: '$sura: 1 ayet tekrara eklendi',
    );
    return '$_temp0';
  }

  @override
  String get hifzAdd => 'Ezbere ekle';

  @override
  String get hifzMine => 'Ezberlerim';

  @override
  String hifzDueToday(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Bugün tekrar edilecek $n ayet',
      one: 'Bugün tekrar edilecek 1 ayet',
    );
    return '$_temp0';
  }

  @override
  String get hifzNoneDue => 'Bugün tekrar edilecek bir şey yok';

  @override
  String get hifzSrsTip => 'Aralıklı tekrar, ezberi daha az emekle pekiştirir';

  @override
  String get hifzAddTip =>
      'Ezberlemeye başlamak için bir sure veya bölüm ekleyin';

  @override
  String get hifzStartReview => 'Tekrara başla';

  @override
  String get hifzEmpty => 'Henüz ezberlemek için bir şey eklemediniz';

  @override
  String hifzProgress(int count, int total) {
    return '$count / $total ayet';
  }

  @override
  String get hifzRemove => 'Ezberden çıkar';

  @override
  String get hifzSearchSura => 'Sure ara';

  @override
  String hifzRange(int from, int to) {
    return '$from. ayetten $to. ayete';
  }

  @override
  String hifzAddCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ayet ekle',
      one: '1 ayet ekle',
    );
    return '$_temp0';
  }

  @override
  String get hifzReviewDone => 'Maşallah! Tekrar tamamlandı';

  @override
  String hifzReviewSummary(int n, int again) {
    String _temp0 = intl.Intl.pluralLogic(
      again,
      locale: localeName,
      other: 'Tekrar edilen ayet: $n · yeniden: $again',
      zero: 'Tekrar edilen ayet: $n',
    );
    return '$_temp0';
  }

  @override
  String hifzCounter(int n, int total) {
    return '$n / $total';
  }

  @override
  String hifzVerseRef(String sura, String n) {
    return '$sura • Ayet $n';
  }

  @override
  String get hifzRecallPrompt => 'Ayeti ezberden okuyun';

  @override
  String get hifzNextAyahPrompt => 'Sonraki ayet hangisi?';

  @override
  String get hifzHint => 'İpucu';

  @override
  String get hifzReveal => 'Ayeti göster';

  @override
  String get hifzListen => 'Kontrol için dinle';

  @override
  String get hifzGradeAgain => 'Unuttum';

  @override
  String get hifzGradeHard => 'Zor';

  @override
  String get hifzGradeGood => 'İyi';

  @override
  String get hifzGradeEasy => 'Kolay';

  @override
  String get quizTitle => 'Ezberini sına';

  @override
  String get quizNotEnough =>
      'Test için yeterli ayet yok. Daha geniş bir aralık seçin';

  @override
  String get quizIntro => '10 soru: ayeti tamamla, sonraki ayet ve hangi sure';

  @override
  String quizBest(int n) {
    return 'En iyi skor: $n / 10';
  }

  @override
  String get quizFromMine => 'Ezberlerimden';

  @override
  String get quizFromMineDesc => 'Ezberlediğiniz ayetlerden sorular';

  @override
  String get quizOneSura => 'Belirli bir sure';

  @override
  String get quizOneSuraDesc => 'Bir sure seçin ve kendinizi sınayın';

  @override
  String get quizJuzAmma => 'Amme Cüzü';

  @override
  String get quizJuzAmmaDesc => 'Nebe suresinden Nas suresine kadar';

  @override
  String get quizWhole => 'Kur\'an\'ın tamamı';

  @override
  String get quizWholeDesc => 'Bütün Mushaf\'tan bir meydan okuma';

  @override
  String get quizCompleteAyah => 'Ayeti tamamla';

  @override
  String get quizWhichSura => 'Bu ayet hangi sureden?';

  @override
  String get quizPerfect => 'Mükemmel! 🌟';

  @override
  String get quizOver => 'Test bitti';

  @override
  String quizScore(int score, int total) {
    return 'Skorunuz: $score / $total';
  }

  @override
  String quizRoundTitle(String title, int n, int total) {
    return '$title • $n / $total';
  }

  @override
  String get quizNextQuestion => 'Sonraki soru';

  @override
  String get quizResult => 'Sonuç';

  @override
  String quizSuraFallback(int n) {
    return 'Sure $n';
  }

  @override
  String get statsTitle => 'İstatistiklerim';

  @override
  String get statsTodayVerses => 'Bugünkü ayetler';

  @override
  String get statsLongest => 'En uzun seri';

  @override
  String statsDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün',
      one: '1 gün',
    );
    return '$_temp0';
  }

  @override
  String get statsVersesRead => 'Okunan ayetler';

  @override
  String get statsOfMushaf => 'Mushaf\'ın';

  @override
  String get statsLast7Days => 'Son 7 gün';

  @override
  String get statsAchievements => 'Başarılar';

  @override
  String get statsStreakStart => 'Bugün bir ayet okuyarak serinizi başlatın';

  @override
  String get statsStreakActive => 'Seriniz devam ediyor, maşallah!';

  @override
  String get statsStreakKeep => 'Serinizi korumak için bugün okuyun';

  @override
  String get statsAchFirst => 'İlk adım';

  @override
  String get statsAchFirstHint => 'İlk ayetinizi okuyun';

  @override
  String get statsAchWeek => 'Bir haftalık seri';

  @override
  String get statsAchWeekHint => 'Üst üste 7 gün';

  @override
  String get statsAchMonth => 'Bir aylık seri';

  @override
  String get statsAchMonthHint => 'Üst üste 30 gün';

  @override
  String get statsAchThousand => '1.000 ayet';

  @override
  String get statsAchThousandHint => '1.000 ayet okuyun';

  @override
  String get statsAchAllSuras => 'Bütün sureler';

  @override
  String get statsAchAllSurasHint => '114 surenin hepsinden okuyun';

  @override
  String get statsAchKhatma => 'İlk hatim';

  @override
  String get statsAchKhatmaHint => 'Tam bir hatim tamamlayın';

  @override
  String get homeHijriCalendar => 'Hicri takvim';

  @override
  String get homeAppearance => 'Ayarlar';

  @override
  String get homeSearchHint => 'Sure ve ayet ara...';

  @override
  String get homeSuraIndex => 'Sure fihristi';

  @override
  String homeGregorianDate(String date) {
    return '$date';
  }

  @override
  String homeSuraNumber(int n) {
    return 'Sure no. $n';
  }

  @override
  String get homeContinueReading => 'Okumaya devam et';

  @override
  String homeLastReadAyah(int n) {
    return 'Ayet $n';
  }

  @override
  String get homeContinue => 'Devam et';

  @override
  String get homeDailyAyahTime => 'Günün ayeti bildirim saati';

  @override
  String homeDailyAyahScheduled(String time) {
    return 'Her gün saat $time olduğunda bir ayet alacaksınız';
  }

  @override
  String get homeDailyAyah => 'Günün ayeti';

  @override
  String get homeDailyAyahOff => 'Günlük bildirimi kapat';

  @override
  String get homeDailyAyahOn => 'Günlük bildirim';

  @override
  String get homeQuickPrayer => 'Namaz';

  @override
  String get homeQuickQibla => 'Kıble';

  @override
  String get homeQuickKhatma => 'Hatim';

  @override
  String get homeQuickHifz => 'Hafızlık';

  @override
  String get homeQuickQuiz => 'Test';

  @override
  String get homeQuickRecite => 'Ezber okuma';

  @override
  String get homeQuickStats => 'İstatistiklerim';

  @override
  String get homeQuickDownloads => 'İndirilenler';

  @override
  String get homeQuickLibrary => 'Kütüphane';

  @override
  String get homeQuickAccess => 'Hızlı erişim';

  @override
  String get homeStartReading => 'Okumaya başla';

  @override
  String get homeStart => 'Başla';

  @override
  String get homeQuickHifzRecite => 'Ezber ve dinletme';

  @override
  String get homeKhatmaYours => 'Hatminiz';

  @override
  String get homeKhatmaContinue => 'Hatme devam et';

  @override
  String get homeKhatmaStart => 'Yeni hatme başla';

  @override
  String get homeKhatmaDoneToday => 'Bugünün virdi tamam ✓';

  @override
  String get homeKhatmaToday => 'Bugünün virdi';

  @override
  String get homeKhatmaPitch =>
      'Kur\'an\'ı günlere bölün, her gün hatırlatma alın';

  @override
  String homeKhatmaProgress(int start, int end, String percent) {
    return 'Sayfa $start - $end • Hatmin %$percent\'i';
  }

  @override
  String get homeMeccan => 'Mekki';

  @override
  String get homeMedinan => 'Medeni';

  @override
  String readerAyahCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ayet',
      one: '1 ayet',
    );
    return '$_temp0';
  }

  @override
  String readerSuraAyah(String sura, String aya) {
    return '$sura • Ayet $aya';
  }

  @override
  String readerSuraNumber(int n) {
    return 'Sure $n';
  }

  @override
  String get readerNotice => 'Uyarı';

  @override
  String get readerStopOrBackground =>
      'Tilaveti durdurmak mı, yoksa arka planda devam ettirmek mi istersiniz?';

  @override
  String get readerStop => 'Durdur';

  @override
  String get readerKeepPlaying => 'Devam et';

  @override
  String get readerShowCards => 'Ayetleri kart olarak göster';

  @override
  String get readerShowFlow => 'Kesintisiz mushaf görünümü';

  @override
  String get readerSuraAyat => 'Surenin ayetleri';

  @override
  String get readerQuranSura => 'Kur\'an suresi';

  @override
  String get readerContinuePrompt =>
      'Kaldığınız yerden okumaya devam edilsin mi?';

  @override
  String get readerYesContinue => 'Evet, devam et';

  @override
  String get readerStartOver => 'Baştan başla';

  @override
  String get readerStopPlayback => 'Oynatmayı durdur';

  @override
  String get readerPlayAll => 'Tümünü oynat';

  @override
  String readerMiniTitle(String sura, int aya) {
    return '$sura - Ayet $aya';
  }

  @override
  String get readerPrevAyah => 'Önceki ayet';

  @override
  String get readerNextAyah => 'Sonraki ayet';

  @override
  String get readerZoomOut => 'Yazıyı küçült';

  @override
  String get readerZoomIn => 'Yazıyı büyüt';

  @override
  String get readerSourceMuyassar => 'Tefsir-i Müyesser';

  @override
  String get readerSourceMukhtasar => 'El-Muhtasar fi Tefsiri\'l-Kur\'an';

  @override
  String get readerSourceSaadi => 'Sa\'di Tefsiri';

  @override
  String get readerMeaning => 'Anlamı';

  @override
  String readerSource(String source) {
    return 'Kaynak: $source';
  }

  @override
  String get readerTranslation => 'Meal';

  @override
  String get readerReplayWord => 'Tekrar oynat';

  @override
  String get readerAyahTafsir => 'Ayetin tefsiri';

  @override
  String get bookmarkTitle => 'Yer imleri';

  @override
  String get bookmarkAll => 'Tümü';

  @override
  String get bookmarkEmpty => 'Henüz yer imi yok';

  @override
  String get bookmarkEmptyHint =>
      'Herhangi bir ayetin yanındaki yer imi simgesine dokunun';

  @override
  String get bookmarkSaved => 'Kayıtlı yer imi';

  @override
  String get bookmarkAdd => 'Yer imi ekle';

  @override
  String get bookmarkEdit => 'Yer imini düzenle';

  @override
  String get bookmarkNoteHint => 'Not (isteğe bağlı)';

  @override
  String get bookmarkDelete => 'Sil';

  @override
  String get bookmarkSave => 'Kaydet';

  @override
  String get shareStyleEmerald => 'Zümrüt';

  @override
  String get shareStyleNight => 'Gece';

  @override
  String get shareStylePaper => 'Kâğıt';

  @override
  String get shareStylePattern => 'Tezhip';

  @override
  String get shareText => 'Metin';

  @override
  String get shareAsImage => 'Görsel olarak paylaş';

  @override
  String get searchHint => 'Arapça bir kelime veya ayetin bir kısmını arayın…';

  @override
  String get searchScopeText => 'Ayet metni';

  @override
  String get searchScopeTafsir => 'Konuya göre (tefsir)';

  @override
  String get searchAllSuras => 'Bütün sureler';

  @override
  String get searchAllJuz => 'Bütün cüzler';

  @override
  String searchJuz(int n) {
    return 'Cüz $n';
  }

  @override
  String get searchTips =>
      'Arapçayı harekesiz ve istediğiniz kelime sırasıyla yazın ya da ayetlerin anlamlarında aramak için “Konuya göre”yi seçin';

  @override
  String get searchNoResults => 'Sonuç yok';

  @override
  String get searchSuras => 'Sureler';

  @override
  String get searchCapped => 'İlk 300 sonuç gösteriliyor; aramanızı daraltın';

  @override
  String searchHitRef(String sura, int aya, int juz) {
    return '$sura • Ayet $aya • Cüz $juz';
  }

  @override
  String get updateRequiredTitle => 'Güncelleme gerekli';

  @override
  String get updateRequiredBody =>
      'Bu sürüm artık desteklenmiyor. Devam etmek için lütfen güncelleyin.';

  @override
  String get updateAvailableTitle => 'Yeni bir güncelleme var';

  @override
  String get updateAvailableBody =>
      'En yeni özellikler ve düzeltmeler için güncelleyin.';

  @override
  String get updateNow => 'Şimdi güncelle';

  @override
  String get updateLater => 'Daha sonra';

  @override
  String get audioPlayFailed =>
      'Tilavet oynatılamadı. İnternet bağlantınızı kontrol edin veya sureyi indirin.';

  @override
  String get audioClipFailed =>
      'Kelimenin sesi oynatılamadı. İnternet bağlantınızı kontrol edin.';

  @override
  String homeLastReadAyahPage(int n, int page) {
    return 'Ayet $n • Sayfa $page';
  }

  @override
  String get prayerSettingsTitle => 'Namaz ayarları';

  @override
  String get prayerAlertsSection => 'Uyarılar';

  @override
  String get prayerAlertOnTime => 'Namaz vakti girdiğinde uyar';

  @override
  String get prayerAlertOnTimeHint =>
      'Beş vakit namaz; güneş doğuşunda uyarı yok';

  @override
  String get prayerTryAdhan => 'Ezanı dene';

  @override
  String get prayerTryAdhanHint => 'Birkaç saniye içinde deneme uyarısı gelir';

  @override
  String get prayerTryAdhanSent => 'Birkaç saniye içinde deneme ezanı okunacak';

  @override
  String get prayerExactOn => 'Tam zamanlı alarmlar açık';

  @override
  String get prayerExactOnHint => 'Ezan tam vaktinde okunur';

  @override
  String get prayerExactOff => 'Tam zamanlı alarmlar kapalı';

  @override
  String get prayerExactOffHint => 'Ezan gecikebilir. Açmak için dokunun';

  @override
  String get prayerPerPrayerSection => 'Her namaz için uyarı';

  @override
  String get prayerCalcSection => 'Hesaplama';

  @override
  String get prayerAsrTime => 'İkindi vakti';

  @override
  String get prayerAsrHanafiHint => 'Hanefi (gölge, boyun iki katı)';

  @override
  String get prayerAsrStandardHint => 'Standart (gölge, boy kadar)';

  @override
  String get prayerAsrStandard => 'Standart';

  @override
  String get prayerAsrHanafi => 'Hanefi';

  @override
  String get prayerAsrStandardShort => 'Standart ikindi';

  @override
  String get prayerAsrHanafiShort => 'Hanefi ikindi';

  @override
  String get prayerHijriSection => 'Hicri tarih';

  @override
  String get prayerHijriAdjustHint =>
      'Ülkenizdeki hilal gözlemine uyması için bir veya iki gün kaydırın';

  @override
  String get prayerHijriMinusDay => 'Bir gün geri';

  @override
  String get prayerHijriPlusDay => 'Bir gün ileri';

  @override
  String get prayerHomeScreenSection => 'Ana ekran';

  @override
  String get prayerAddWidget => 'Namaz vakitleri widget\'ını ekle';

  @override
  String get prayerAddWidgetHint =>
      'Ana ekranınızda sıradaki namaz ve geri sayım';

  @override
  String get prayerLocationSection => 'Konum';

  @override
  String get prayerCurrentLocation => 'Mevcut konumunuz';

  @override
  String get prayerUpdateFromCurrent => 'Mevcut konumumdan güncelle';

  @override
  String get prayerPickCity => 'Şehri elle seç';

  @override
  String get prayerMovedTitle => 'Başka bir yerdesiniz gibi görünüyor';

  @override
  String get prayerMovedBody =>
      'Namaz vakitlerinin ve kıble yönünün burada doğru olması için konumunuzu güncelleyin.';

  @override
  String get prayerMovedAction => 'Güncelle';

  @override
  String get prayerLateTitle => 'Ezan birkaç dakika gecikebilir';

  @override
  String get prayerLateBody =>
      'Ezanın tam vaktinde okunması için “Alarmlar ve hatırlatıcılar” iznini verin.';

  @override
  String get prayerLateAction => 'Aç';

  @override
  String get prayerHide => 'Gizle';

  @override
  String prayerHeroSemantics(
      String prayer, String time, int hours, int minutes) {
    return 'Sıradaki namaz $prayer, saat $time, $hours sa $minutes dk sonra';
  }

  @override
  String get prayerTomorrow => 'Yarın';

  @override
  String prayerSince(String prayer, String time) {
    return '$prayer vakti başladı: $time';
  }

  @override
  String prayerElapsed(int pct) {
    return 'Vaktin %$pct\'i geçti';
  }

  @override
  String get prayerAdhanOn => 'Ezan uyarısı açık';

  @override
  String get prayerAdhanOff => 'Ezan uyarısı kapalı';

  @override
  String get prayerRemaining => 'kaldı';

  @override
  String get prayerSunriseNote => 'Bilgi amaçlıdır, namaz vakti değildir';

  @override
  String get prayerUpcoming => 'Sıradaki';

  @override
  String prayerAlertTooltip(String prayer, String mode) {
    return '$prayer vakti uyarısı: $mode';
  }

  @override
  String prayerAlertTitle(String prayer) {
    return '$prayer vakti uyarısı';
  }

  @override
  String get prayerAlertAllOff =>
      'Namaz uyarıları kapalı. Bu seçimin çalışması için ayarlardan açın.';

  @override
  String get prayerAlertType => 'Uyarı türü';

  @override
  String get prayerAlertAdhan => 'Ezan';

  @override
  String get prayerAlertNotify => 'Bildirim';

  @override
  String get prayerAlertOff => 'Kapalı';

  @override
  String get prayerReminderBefore => 'Namazdan önce hatırlatma';

  @override
  String get prayerReminderNone => 'Yok';

  @override
  String prayerMinutesShort(int n) {
    return '$n dk';
  }

  @override
  String get prayerReminderOnly =>
      'Yalnızca hatırlatma alırsınız, vakit girdiğinde uyarı gelmez.';

  @override
  String prayerAlertSummaryReminder(String mode, int n) {
    return '$mode · $n dk önce hatırlatma';
  }

  @override
  String prayerReminderTitle(int n, String prayer) {
    return '$prayer vaktine $n dakika kaldı';
  }

  @override
  String get prayerIntroTitle => 'Bulunduğunuz yere göre doğru vakitler';

  @override
  String get prayerIntroBody =>
      'Namaz vakitlerini ve kıble yönünü hesaplamak için yaklaşık konumunuzu kullanırız. Konumunuz cihazınızda kalır ve hiçbir yere gönderilmez.';

  @override
  String get prayerUseMyLocation => 'Konumumu kullan';

  @override
  String get prayerSearchCity => 'Şehir ara';

  @override
  String get prayerNoCity => 'Bu isimde şehir yok';

  @override
  String get adhanName => 'Ezan';

  @override
  String get adhanFajr => 'Sabah ezanı';

  @override
  String get adhanTestTitle => 'Deneme ezanı';

  @override
  String get adhanTestBody => 'Namaz vakti uyarısı size böyle ulaşacak';

  @override
  String get notifAdhanChannelDesc => 'Her namaz vakti girdiğinde uyarı';

  @override
  String get notifStopAdhan => 'Ezanı durdur';

  @override
  String get notifPrayerNotifyChannel => 'Namaz vakti (bildirim)';

  @override
  String get notifPrayerNotifyChannelDesc =>
      '“Bildirim” olarak ayarlanan namazlar için normal sesli bildirim';

  @override
  String get notifReminderChannelDesc =>
      'Namaz vaktinden birkaç dakika önce hatırlatma';

  @override
  String get adhanSoundTitle => 'Ezan sesi';

  @override
  String get adhanSoundAllPrayers => 'Bütün namazlar';

  @override
  String get adhanSoundFajrHint =>
      'Sabah ezanında “es-Salâtu hayrun minen-nevm” bulunduğu için ona özel bir ses seçebilirsiniz.';

  @override
  String get adhanSoundAllHint =>
      'Her namaz vakti girdiğinde okunan ezanın sesi.';

  @override
  String get adhanSoundOnPhone => 'Telefonunuzda';

  @override
  String get adhanSoundSame => 'Ezanla aynı';

  @override
  String get adhanSoundBuiltin => 'Mekke ezanı · Abdulmelik el-Molla';

  @override
  String get adhanSoundBuiltinHint => 'Uygulamaya dahil, internetsiz çalışır';

  @override
  String get adhanSoundDefaultTone => 'Varsayılan bildirim sesi';

  @override
  String get adhanSoundDefaultToneHint => 'Telefonunuzun her zamanki sesi';

  @override
  String get adhanSoundFile => 'Telefonunuzdan bir dosya';

  @override
  String get adhanSoundFileHint =>
      'Elinizdeki herhangi bir ses dosyasını seçin';

  @override
  String get adhanSoundDownloadable => 'Bir kez indirilen sesler';

  @override
  String get adhanSoundCatalogTip =>
      'Herhangi bir sese dokunarak onu bir kez indirip ezan sesi yapın; sonrasında internetsiz çalışır. Oynat düğmesiyle önce bir örnek dinleyebilirsiniz.';

  @override
  String get adhanSoundLoadingList => 'Ses listesi yükleniyor…';

  @override
  String get adhanSoundListFailed => 'Ses listesi yüklenemedi';

  @override
  String get adhanSoundListFailedHint =>
      'İnternet bağlantınızı kontrol edip tekrar deneyin';

  @override
  String get retryAction => 'Tekrar dene';

  @override
  String get adhanSoundComingSoon => 'Müezzin sesleri yakında';

  @override
  String get adhanSoundComingSoonHint =>
      'Uygulama güncellemesi gerekmeden burada görünecekler';

  @override
  String get adhanSoundStopSample => 'Örneği durdur';

  @override
  String get adhanSoundPlaySample => 'Örneği oynat';

  @override
  String adhanSoundPlaySampleOf(String name) {
    return '$name örneğini oynat';
  }

  @override
  String get adhanSoundFajrVersion => 'Sabah ezanı versiyonu';

  @override
  String get adhanSoundSample => 'Örnek';

  @override
  String get adhanSoundLoading => 'Yükleniyor…';

  @override
  String get adhanSoundDownloaded => 'İndirilmiş ses';

  @override
  String get adhanSoundFailed => 'Bir sorun oluştu, tekrar deneyin';

  @override
  String get adhanSoundDenied =>
      'Telefonun sesi çalabilmesi için depolama izni gerekiyor';

  @override
  String get adhanSoundDownloadStopped =>
      'İndirme durdu. Bağlantınızı kontrol edip tekrar deneyin';

  @override
  String get adhanSoundTooBig =>
      'Dosya 20 MB\'tan büyük, daha küçük bir dosya seçin';

  @override
  String get adhanSoundPreviewFailed =>
      'Örnek oynatılamadı. Bağlantınızı kontrol edip tekrar deneyin';

  @override
  String adhanSoundSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'Artık sabah ezanı sesi bu',
        'other': 'Artık ezan sesi bu',
      },
    );
    return '$_temp0';
  }

  @override
  String adhanSoundDownloadedSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'İndirildi ve artık sabah ezanı sesi bu',
        'other': 'İndirildi ve artık ezan sesi bu',
      },
    );
    return '$_temp0';
  }

  @override
  String adhanSoundCopiedSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'Dosya uygulamaya kopyalandı ve artık sabah ezanı sesi bu',
        'other': 'Dosya uygulamaya kopyalandı ve artık ezan sesi bu',
      },
    );
    return '$_temp0';
  }

  @override
  String qiblaAccuracy(String level) {
    return 'Pusula doğruluğu: $level';
  }

  @override
  String get qiblaAccHigh => 'yüksek';

  @override
  String get qiblaAccMedium => 'orta';

  @override
  String get qiblaAccLow => 'düşük';

  @override
  String get qiblaAccUnknown => 'bilinmiyor';

  @override
  String get qiblaCalibrate => 'Kalibre et';

  @override
  String get qiblaLowAccuracy =>
      'Pusula doğruluğu düşük, bu yüzden yön yanlış olabilir.';

  @override
  String get qiblaCalibrateTitle => 'Pusulayı kalibre edin';

  @override
  String get qiblaCalibrateTip1 =>
      'Telefonu havada 3-4 kez 8 çizerek hareket ettirin.';

  @override
  String get qiblaCalibrateTip2 =>
      'Metal eşyalardan, mıknatıslardan ve mıknatıslı kılıflardan uzak durun.';

  @override
  String get qiblaCalibrateTip3 =>
      'Yönü okurken telefonu yere paralel, düz tutun.';

  @override
  String get qiblaNoSensor =>
      'Bu cihazda pusula sensörü yok; yönü bulmanın başka yolları şunlar.';

  @override
  String qiblaToward(String dir) {
    return 'Yön: $dir (coğrafi kuzeyden)';
  }

  @override
  String get qiblaBySun => 'Güneşi kullanarak';

  @override
  String get qiblaRight => 'sağa';

  @override
  String get qiblaLeft => 'sola';

  @override
  String qiblaSunTurn(String dir, int deg) {
    return 'Güneşe dönün, ardından kıbleye yönelmek için yaklaşık $deg° $dir dönün.';
  }

  @override
  String get qiblaSunDown =>
      'Güneş şu anda görünmüyor. Derece cinsinden yönü veya en yakın caminin mihrabını kullanın.';

  @override
  String get qiblaAroundYou => 'Çevrenizde';

  @override
  String get qiblaMihrab =>
      'Yakındaki herhangi bir caminin mihrabı kıbleyi gösterir.';

  @override
  String get qiblaReading => 'Pusula okunuyor…';

  @override
  String qiblaTurn(String dir, int deg) {
    return '$deg° $dir dönün';
  }

  @override
  String get qiblaYourHeading => 'Yönünüz';

  @override
  String get qiblaDeclination => 'Manyetik sapma';

  @override
  String get qiblaFooter =>
      'Kıble coğrafi kuzeyden ölçülür. Telefonu düz tutun, metal ve mıknatıslardan uzak durun.';

  @override
  String get qiblaDirN => 'kuzey';

  @override
  String get qiblaDirNE => 'kuzeydoğu';

  @override
  String get qiblaDirE => 'doğu';

  @override
  String get qiblaDirSE => 'güneydoğu';

  @override
  String get qiblaDirS => 'güney';

  @override
  String get qiblaDirSW => 'güneybatı';

  @override
  String get qiblaDirW => 'batı';

  @override
  String get qiblaDirNW => 'kuzeybatı';

  @override
  String readerJuzLabel(String n) {
    return 'Cüz $n';
  }

  @override
  String readerHizbLabel(String n) {
    return 'Hizip $n';
  }

  @override
  String readerHizbQuarter(String n) {
    return '¼ Hizip $n';
  }

  @override
  String readerHizbHalf(String n) {
    return '½ Hizip $n';
  }

  @override
  String readerHizbThreeQuarters(String n) {
    return '¾ Hizip $n';
  }

  @override
  String get readerPrevSura => 'Önceki sure';

  @override
  String get readerNextSura => 'Sonraki sure';

  @override
  String get readerMore => 'Daha fazla';

  @override
  String get readerFontSize => 'Yazı boyutu';

  @override
  String readerCancelDownloadPct(String pct) {
    return 'İndirmeyi iptal et (%$pct)';
  }

  @override
  String get readerSuraDownloaded => 'Sure indirildi';

  @override
  String get readerDownloadSura => 'Sureyi indir';

  @override
  String get readerRecitationSettings => 'Tilavet ayarları';

  @override
  String get readerPlayAyah => 'Ayeti oynat';

  @override
  String get readerPlayFromAyah => 'Bu ayetten itibaren oynat';

  @override
  String get readerTafsir => 'Tefsir';

  @override
  String get readerWordMeanings => 'Kelime anlamları';

  @override
  String get readerShareAyah => 'Ayeti paylaş';

  @override
  String get readerAyahOptions => 'Ayet seçenekleri';

  @override
  String get readerSajdaMark => 'Secde';

  @override
  String get audioAyahLoadFailed =>
      'Ayet yüklenemedi. İnternet bağlantınızı kontrol edin veya sureyi indirin.';

  @override
  String get prayerAutoLocation => 'Otomatik konum';

  @override
  String get prayerAutoLocationOn => 'sizi takip eder';

  @override
  String get prayerAutoLocationOff =>
      'Şehirlerinizden birini seçin veya yeni bir şehir ekleyin';

  @override
  String get prayerAddCity => 'Şehir ekle';

  @override
  String get prayerRemoveCity => 'Şehri kaldır';

  @override
  String get readerModeTipTitle => 'Üç okuma şekli';

  @override
  String get readerModeTipBody =>
      'Bu düğme ayet kartları, kesintisiz metin ve basılı mushaf sayfaları arasında geçiş yapar.';

  @override
  String get readerModeTipOk => 'Anladım';

  @override
  String get ramadanMode => 'Ramazan modu';

  @override
  String get ramadanModeAuto => 'Otomatik';

  @override
  String get ramadanModeOn => 'Açık';

  @override
  String get ramadanModeOff => 'Kapalı';

  @override
  String get ramadanModeHint =>
      'Otomatik: Hicri tarihe göre Ramazan boyunca görünür. Açık: istediğiniz zaman önizleyin.';

  @override
  String get ramadanKareem => 'Hayırlı Ramazanlar';

  @override
  String ramadanTodayDay(String day) {
    return 'Ramazan\'ın $day. günü';
  }

  @override
  String ramadanStartsOn(String date) {
    return 'Ramazan başlangıcı: $date';
  }

  @override
  String get ramadanUntilIftar => 'İftara kalan';

  @override
  String get ramadanUntilImsak => 'İmsaka kalan';

  @override
  String get ramadanImsak => 'İmsak';

  @override
  String get ramadanIftar => 'İftar';

  @override
  String get ramadanIftarDuaTitle => 'İftar duası';

  @override
  String get ramadanIftarDuaMeaning =>
      '“Susuzluk gitti, damarlar ıslandı ve inşallah ecir sabit oldu.” (Ebû Dâvûd)';

  @override
  String get ramadanKhatmaTitle => 'Ramazan\'da Kur\'an\'ı hatmet';

  @override
  String ramadanKhatmaPitch(String days, String pages) {
    return '$days gün • günde $pages sayfa';
  }

  @override
  String get ramadanKhatmaStart => 'Başla';

  @override
  String get ramadanImsakiya => 'Ramazan imsakiyesi';

  @override
  String ramadanImsakiyaTitle(String year) {
    return 'Ramazan $year H. imsakiyesi';
  }

  @override
  String get ramadanNoLocation =>
      'İmsak ve iftar vakitlerini görmek için namaz vakitleri ekranından konumunuzu belirleyin.';

  @override
  String get ramadanOpenPrayer => 'Namaz vakitlerini aç';

  @override
  String get ramadanDayCol => 'Gün';

  @override
  String get ramadanImsakBefore => 'İmsak, sabah namazından önce';

  @override
  String get ramadanSuhoorAlert => 'Sahur hatırlatması';

  @override
  String ramadanSuhoorAlertHint(String m) {
    return 'İmsaktan $m dakika önce, yalnızca Ramazan günlerinde';
  }

  @override
  String get ramadanIftarAlert => 'İftar uyarısı';

  @override
  String get ramadanIftarAlertHint =>
      'Akşam vaktinde, yalnızca Ramazan günlerinde';

  @override
  String get ramadanSuhoorNotifTitle => 'Sahur';

  @override
  String ramadanSuhoorNotifBody(String m) {
    return 'İmsaka $m dakika kaldı. Sahura kalkın, çünkü sahurda bereket vardır.';
  }

  @override
  String get ramadanIftarNotifTitle => 'İftar vakti';

  @override
  String get ramadanIftarNotifBody =>
      'Susuzluk gitti, damarlar ıslandı ve inşallah ecir sabit oldu.';

  @override
  String get backupTitle => 'Yedekleme';

  @override
  String get backupHint =>
      'Yer imlerinizi, hatminizi, ezberlerinizi, okuma konumunuzu ve ayarlarınızı tek bir dosyaya kaydedin; yeni bir telefona veya yeniden yüklemeden sonra geri getirin.';

  @override
  String get backupExport => 'Yedeği dışa aktar';

  @override
  String get backupExportHint =>
      'Dosyayı Dosyalar\'a, iCloud Drive\'a veya Google Drive\'a kaydedin ya da kendinize gönderin';

  @override
  String get backupRestore => 'Dosyadan geri yükle';

  @override
  String get backupRestoreHint =>
      'Dosyadaki veriler bu telefondaki mevcut verilerinizin yerini alır';

  @override
  String get backupExportFailed => 'Yedek dışa aktarılamadı.';

  @override
  String get backupInvalid => 'Bu dosya bu uygulamaya ait bir yedek değil.';

  @override
  String get backupTooNew =>
      'Bu yedek, uygulamanın daha yeni bir sürümüyle oluşturulmuş. Uygulamayı güncelleyip tekrar deneyin.';

  @override
  String get backupConfirmTitle => 'Bu yedek geri yüklensin mi?';

  @override
  String backupConfirmBody(
      DateTime date, int bookmarks, int cards, int days, int settings) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Yedek tarihi: $dateString\n\nYer imleri: $bookmarks\nEzberlenen ayetler: $cards\nOkuma günleri: $days\nAyarlar: $settings\n\nBu telefondaki mevcut verilerinizin yerini alır. Bu işlem geri alınamaz.';
  }

  @override
  String get backupConfirmAction => 'Geri yükle';

  @override
  String get backupRestored => 'Verileriniz geri yüklendi.';

  @override
  String get backupRestoreFailed =>
      'Geri yükleme başarısız; verileriniz değişmedi.';

  @override
  String get homeQuickAzkar => 'Zikirler';

  @override
  String get azkarTitle => 'Zikirler';

  @override
  String get azkarMorning => 'Sabah zikirleri';

  @override
  String get azkarEvening => 'Akşam zikirleri';

  @override
  String get azkarAfterPrayer => 'Namazdan sonra';

  @override
  String get azkarSleep => 'Uyumadan önce';

  @override
  String azkarProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String azkarRepeat(String count) {
    return 'Tekrar: $count';
  }

  @override
  String get azkarTapHint => 'Saymak için bir zikre dokunun';

  @override
  String get azkarAllDone => 'Hepsi tamam. Allah kabul etsin';

  @override
  String get azkarRemindersTitle => 'Zikir hatırlatmaları';

  @override
  String get azkarMorningReminder => 'Sabah zikirleri hatırlatması';

  @override
  String get azkarEveningReminder => 'Akşam zikirleri hatırlatması';

  @override
  String get azkarReminderTime => 'Hatırlatma saati';

  @override
  String get azkarReminderBody => 'Zikir vakti: Allah\'ı anarak birkaç dakika';

  @override
  String get salawatReminder => 'Salavat hatırlatması';

  @override
  String get salawatHint =>
      'Gün boyunca Peygamber Efendimiz\'e ﷺ salavat getirmek için nazik bir hatırlatma';

  @override
  String get salawatEvery => 'Her';

  @override
  String salawatMinutes(String n) {
    return '$n dk';
  }

  @override
  String get salawatHour => '1 saat';

  @override
  String get salawatTwoHours => '2 saat';

  @override
  String get salawatFrom => 'Başlangıç';

  @override
  String get salawatTo => 'Bitiş';

  @override
  String get salawatSilent => 'Telefon sessizdeyken de çal';

  @override
  String get salawatSilentHint =>
      'Alarm sesini kullanır, sessiz modda bile duyarsınız';

  @override
  String get salawatSilentChannel => 'Salavat (sessizdeyken de)';

  @override
  String get notifAzkarChannel => 'Zikir hatırlatmaları';

  @override
  String get notifSalawatChannel => 'Peygamber Efendimiz\'e ﷺ salavat';

  @override
  String get notifNewsChannel => 'Özel günler ve haberler';

  @override
  String get readerModeChoose => 'Okuma modu';

  @override
  String get readerModeCards => 'Ayet kartları';

  @override
  String get readerModeFlow => 'Kesintisiz metin';

  @override
  String get readerModeMushaf => 'Mushaf sayfaları';

  @override
  String get mushafOffline =>
      'Bu sayfa yüklenemedi. Mushaf sayfaları ilk seferde indirilir ve sonra kayıtlı kalır. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String mushafDownloadAll(String size) {
    return 'Bütün mushafı indir ($size)';
  }

  @override
  String mushafDelete(String size) {
    return 'Kayıtlı mushafı sil ($size)';
  }

  @override
  String get mushafDeleteTitle => 'Kayıtlı mushaf sayfaları silinsin mi?';

  @override
  String mushafDeleteBody(String size) {
    return '$size silinecek. Sayfalar okudukça yeniden indirilir.';
  }

  @override
  String a11yAyah(String sura, String n) {
    return '$sura, $n. ayet';
  }

  @override
  String a11yAyahOptionsFor(String sura, String n) {
    return '$sura, $n. ayet seçenekleri';
  }

  @override
  String get a11yPlay => 'Oynat';

  @override
  String get a11yPause => 'Duraklat';

  @override
  String a11yRemaining(String n) {
    return 'Kalan: $n';
  }

  @override
  String get a11yCount => 'say';

  @override
  String get a11yCorrect => 'Doğru cevap';

  @override
  String get a11yWrong => 'Yanlış cevap';

  @override
  String reciteSetupTitle(String sura) {
    return '$sura ezber kontrolü';
  }

  @override
  String get reciteHowTitle => 'Nasıl okumak istersin?';

  @override
  String get reciteModeMemoryTitle => 'Ezberden';

  @override
  String get reciteModeMemorySub => 'Sen okursun, kelime kelime takip ederiz';

  @override
  String get reciteModeTalqeenTitle => 'Hocanın ardından';

  @override
  String get reciteModeTalqeenSub => 'Hoca okur, sen tekrar edersin';

  @override
  String get reciteAyatTitle => 'Ayetler';

  @override
  String get reciteFromAyah => 'Başlangıç ayeti';

  @override
  String get reciteToAyah => 'Bitiş ayeti';

  @override
  String get reciteWholeSura => 'Surenin tamamı';

  @override
  String reciteAyatRange(String from, String to) {
    return 'Ayetler $from–$to';
  }

  @override
  String get reciteRoundsTitle => 'Kaç kez?';

  @override
  String reciteRounds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kez',
      one: 'Bir kez',
    );
    return '$_temp0';
  }

  @override
  String get reciteMoreSettings => 'Diğer ayarlar';

  @override
  String get reciteGo => 'Başla';

  @override
  String reciteLess(String label) {
    return '$label azalt';
  }

  @override
  String reciteMore(String label) {
    return '$label artır';
  }

  @override
  String get reciteTypeNumber => 'Sayıyı yazmak için dokun';

  @override
  String reciteAyahN(String n) {
    return 'Ayet $n';
  }

  @override
  String reciteRoundOf(String n, String total) {
    return '$total turdan $n.';
  }

  @override
  String get hifzHeroTitle => 'Sesli oku';

  @override
  String get hifzHeroSub => 'Sureyi ve ayetleri seç, sonra başla';

  @override
  String get firstRunLocationTitle => 'Bulunduğunuz yerde namaz vakitleri';

  @override
  String get firstRunLocationBody =>
      'Şehrinizin namaz vakitlerini ve kıble yönünü hesaplamak için konumunuza ihtiyacımız var. Konumunuz kimseyle paylaşılmaz.';

  @override
  String get firstRunExactTitle => 'Ezan tam vaktinde';

  @override
  String get firstRunExactBody =>
      'Ezanın tam dakikasında okunması için sonraki sayfada uygulamaya “Alarmlar ve hatırlatıcılar” izni verin.';

  @override
  String get firstRunAllow => 'İzin ver';

  @override
  String get firstRunSkip => 'Atla';

  @override
  String get notifPromptTitle => 'Bildirimler kapalı';

  @override
  String get notifPromptBody =>
      'Bildirimler kapalıyken ezan, salavat ve zikir hatırlatmaları size ulaşamaz. Zamanında almak için Ayarlar\'dan açın.';

  @override
  String get notifPromptOpen => 'Ayarları aç';

  @override
  String get notifPromptLater => 'Daha sonra hatırlat';

  @override
  String get notifPromptNever => 'Bir daha hatırlatma';

  @override
  String get readerGoTo => 'Cüze veya sayfaya git';

  @override
  String get goToJuzTab => 'Cüzler';

  @override
  String get goToHizbTab => 'Hizipler';

  @override
  String get goToPageTab => 'Sayfa';

  @override
  String get goToPageHint => 'Sayfa numarası, 1-604';

  @override
  String get goToOpen => 'Aç';

  @override
  String get tafsirDownload => 'Tefsirin tamamını çevrimdışı okumak için indir';

  @override
  String get tafsirDownloaded => 'Çevrimdışı kullanılabilir';

  @override
  String tafsirDownloading(String pct) {
    return 'İndiriliyor %$pct — iptal için dokunun';
  }

  @override
  String get hifzRecite => 'Ezberden oku';

  @override
  String get hifzListeningTap => 'Dinliyorum… bitince dokunun';

  @override
  String hifzHeardScore(String ok, String total) {
    return '$total kelimeden $ok doğru — önerilen not işaretli';
  }

  @override
  String get azkarWaking => 'Uyanınca';

  @override
  String get azkarHome => 'Evden çıkış ve giriş';

  @override
  String get azkarFood => 'Yemek';

  @override
  String get azkarTravel => 'Yolculuk';

  @override
  String get azkarIstikhara => 'İstihare duası';

  @override
  String get azkarRuqyah => 'Rukye';

  @override
  String get azkarAfterPrayerReminder => 'Namaz sonrası zikir hatırlatması';

  @override
  String get azkarAfterPrayerReminderHint => 'Her ezandan on dakika sonra';

  @override
  String get azkarAfterPrayerBody => 'Namaz sonrası zikirleri unutmayın';

  @override
  String get seerahArabicOnly =>
      'Kütüphane şimdilik Arapça; çeviriler hazırlanıyor.';

  @override
  String widgetWird(String from, String to) {
    return 'Bugünkü vird: sayfa $from - $to';
  }

  @override
  String get statsWeekGoal => 'Haftalık hedef';

  @override
  String get statsWeekGoalSet =>
      'Her hafta kaç ayet okuyacağınızı seçmek için dokunun';

  @override
  String statsWeekGoalProgress(String done, String goal) {
    return 'Son 7 günde $goal ayetten $done';
  }

  @override
  String get statsGoalOff => 'Hedef yok';

  @override
  String get statsHifzSettled => 'Ezberde oturan ayetler';

  @override
  String get statsListening => 'Dinleme süresi';

  @override
  String statsHoursMinutes(String h, String m) {
    return '$h sa $m dk';
  }
}
