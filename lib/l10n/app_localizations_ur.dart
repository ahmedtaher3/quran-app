// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String tafsirGrouped(String keys) {
    return 'اس آیت کی تفسیر آیات ⁨$keys⁩ کے ساتھ ایک ساتھ بیان کی گئی ہے۔';
  }

  @override
  String get tafsirNone => 'ابھی کوئی تفسیر دستیاب نہیں';

  @override
  String tafsirAyah(int n) {
    return 'آیت ⁨$n⁩';
  }

  @override
  String tafsirOf(String name) {
    return 'تفسیر ⁨$name⁩';
  }

  @override
  String get tafsirSmaller => 'چھوٹا متن';

  @override
  String get tafsirBigger => 'بڑا متن';

  @override
  String get tafsirLoadFailed =>
      'تفسیر لوڈ نہیں ہو سکی۔ اپنا انٹرنیٹ کنکشن چیک کریں۔';

  @override
  String get tafsirRetry => 'دوبارہ کوشش کریں';

  @override
  String get tafsirCopy => 'کاپی کریں';

  @override
  String get tafsirCopied => 'کاپی ہو گیا';

  @override
  String get translationTitle => 'ترجمہ';

  @override
  String get translationOffline =>
      'پہلی بار ترجمے کے لیے انٹرنیٹ کنکشن درکار ہے۔';

  @override
  String get wordsTitle => 'آیت کے الفاظ';

  @override
  String get wordsHint =>
      'کسی لفظ کو سننے اور اس کا معنی دیکھنے کے لیے اس پر ٹیپ کریں';

  @override
  String get wordsSpecial => 'قابلِ توجہ لفظ';

  @override
  String get wordsGotIt => 'سمجھ گیا';

  @override
  String get wordsClose => 'بند کریں';

  @override
  String get wordsMeaning => 'معنی';

  @override
  String get widgetNext => 'اگلی نماز';

  @override
  String get widgetIn => 'باقی';

  @override
  String get widgetOpenApp => 'نماز کے اوقات اپ ڈیٹ کرنے کے لیے ایپ کھولیں';

  @override
  String get widgetPrayerNames => 'فجر,ظہر,عصر,مغرب,عشاء';

  @override
  String get appTitle => 'طریقِ قرآن';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get settingsLanguageDevice => 'ڈیوائس کی زبان';

  @override
  String get audioChannelName => 'قرآن کی تلاوت';

  @override
  String get khatmaTitle => 'ختمِ قرآن اور روزانہ کی تلاوت';

  @override
  String get khatmaReminderTitle => 'آپ کی روزانہ کی تلاوت';

  @override
  String khatmaReminderBody(int n) {
    return 'تلاوتِ قرآن کا وقت ہو گیا: ⁨$n⁩ صفحات آپ کے منتظر ہیں';
  }

  @override
  String get khatmaFinishedTitle => 'مبارک ہو! آپ نے قرآن مجید ختم کر لیا';

  @override
  String get khatmaFinishedDua =>
      'اے اللہ! قرآن کے ذریعے مجھ پر رحم فرما، اور اسے میرے لیے امام، نور، ہدایت اور رحمت بنا دے';

  @override
  String get khatmaAmeen => 'آمین';

  @override
  String get khatmaCancel => 'ختم منسوخ کریں';

  @override
  String get khatmaCancelConfirm =>
      'اس ختم میں آپ کی پیش رفت حذف ہو جائے گی۔ کیا آپ کو یقین ہے؟';

  @override
  String get khatmaGoBack => 'واپس جائیں';

  @override
  String get khatmaReminderTime => 'یاد دہانی کا وقت';

  @override
  String get khatmaChangeReminderTime => 'یاد دہانی کا وقت تبدیل کریں';

  @override
  String get khatmaReminderOff => 'یاد دہانی بند کریں';

  @override
  String khatmaBehind(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'شیڈول سے $n صفحات پیچھے',
      one: 'شیڈول سے 1 صفحہ پیچھے',
    );
    return '$_temp0';
  }

  @override
  String khatmaAhead(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'شیڈول سے $n صفحات آگے',
      one: 'شیڈول سے 1 صفحہ آگے',
    );
    return '$_temp0';
  }

  @override
  String get khatmaOnTrack => 'بالکل شیڈول کے مطابق';

  @override
  String khatmaInDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دنوں میں ختم',
      one: '1 دن میں ختم',
    );
    return '$_temp0';
  }

  @override
  String khatmaDayOf(int day, int total) {
    return 'دن ⁨$day⁩ از ⁨$total⁩';
  }

  @override
  String khatmaPagesOf(int done, int total) {
    return '⁨$total⁩ میں سے ⁨$done⁩ صفحات';
  }

  @override
  String khatmaDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دن باقی',
      one: '1 دن باقی',
    );
    return '$_temp0';
  }

  @override
  String get khatmaNextWird => 'اگلا ورد';

  @override
  String get khatmaTodayWird => 'آج کا ورد';

  @override
  String khatmaPageRange(int from, int to) {
    return 'صفحات ⁨$from⁩ - ⁨$to⁩';
  }

  @override
  String get khatmaDoneToday =>
      'آپ نے آج کا ورد مکمل کر لیا، اللہ آپ کو برکت دے';

  @override
  String get khatmaFrom => 'سے';

  @override
  String get khatmaTo => 'تک';

  @override
  String khatmaEdgeAyah(String sura, int n) {
    return '⁨$sura⁩ • آیت ⁨$n⁩';
  }

  @override
  String get khatmaStartReading => 'تلاوت شروع کریں';

  @override
  String get khatmaCompleteWird => 'میں نے آج کا ورد مکمل کر لیا';

  @override
  String get khatmaNoReminder => 'کوئی روزانہ یاد دہانی نہیں';

  @override
  String khatmaReminderAt(String time) {
    return 'روزانہ یاد دہانی ⁨$time⁩ بجے';
  }

  @override
  String khatmaCompletedCount(int n) {
    return 'مکمل ختم: ⁨$n⁩';
  }

  @override
  String get khatmaStartNew => 'نیا ختم شروع کریں';

  @override
  String get khatmaSetupHint =>
      'مدت منتخب کریں، ہم قرآن کو روزانہ کے اوراد میں تقسیم کر دیں گے';

  @override
  String khatmaCompletedBefore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'آپ اس سے پہلے $n بار قرآن ختم کر چکے ہیں',
      one: 'آپ اس سے پہلے ایک بار قرآن ختم کر چکے ہیں',
    );
    return '$_temp0';
  }

  @override
  String khatmaDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دن',
      one: '1 دن',
    );
    return '$_temp0';
  }

  @override
  String khatmaPagesPerDay(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تقریباً روزانہ $n صفحات',
      one: 'تقریباً روزانہ 1 صفحہ',
    );
    return '$_temp0';
  }

  @override
  String get khatmaDailyReminder => 'روزانہ یاد دہانی';

  @override
  String get khatmaChangeTime => 'وقت تبدیل کریں';

  @override
  String get khatmaStart => 'ختم شروع کریں';

  @override
  String get khatmaOpen => 'کھلا';

  @override
  String get khatmaOpenTitle => 'کھلا ختم';

  @override
  String get khatmaOpenHint =>
      'کسی آخری تاریخ کے بغیر اپنی رفتار سے پڑھیں، آپ کی جگہ محفوظ رہتی ہے';

  @override
  String get khatmaReminderBodyOpen => 'آپ کی تلاوتِ قرآن منتظر ہے';

  @override
  String khatmaFromPage(int n) {
    return 'صفحہ ⁨$n⁩ سے';
  }

  @override
  String get hijriTitle => 'ہجری کیلنڈر';

  @override
  String get hijriToday => 'آج';

  @override
  String hijriDate(int day, String month, int year) {
    return '⁨$day⁩ ⁨$month⁩ ⁨$year⁩ ہجری';
  }

  @override
  String hijriGregorianDate(String date) {
    return '⁨$date⁩';
  }

  @override
  String get hijriMonth1 => 'محرم';

  @override
  String get hijriMonth2 => 'صفر';

  @override
  String get hijriMonth3 => 'ربیع الاول';

  @override
  String get hijriMonth4 => 'ربیع الثانی';

  @override
  String get hijriMonth5 => 'جمادی الاولیٰ';

  @override
  String get hijriMonth6 => 'جمادی الآخرہ';

  @override
  String get hijriMonth7 => 'رجب';

  @override
  String get hijriMonth8 => 'شعبان';

  @override
  String get hijriMonth9 => 'رمضان';

  @override
  String get hijriMonth10 => 'شوال';

  @override
  String get hijriMonth11 => 'ذوالقعدہ';

  @override
  String get hijriMonth12 => 'ذوالحجہ';

  @override
  String get hijriGregorianMonth1 => 'جنوری';

  @override
  String get hijriGregorianMonth2 => 'فروری';

  @override
  String get hijriGregorianMonth3 => 'مارچ';

  @override
  String get hijriGregorianMonth4 => 'اپریل';

  @override
  String get hijriGregorianMonth5 => 'مئی';

  @override
  String get hijriGregorianMonth6 => 'جون';

  @override
  String get hijriGregorianMonth7 => 'جولائی';

  @override
  String get hijriGregorianMonth8 => 'اگست';

  @override
  String get hijriGregorianMonth9 => 'ستمبر';

  @override
  String get hijriGregorianMonth10 => 'اکتوبر';

  @override
  String get hijriGregorianMonth11 => 'نومبر';

  @override
  String get hijriGregorianMonth12 => 'دسمبر';

  @override
  String get hijriWeekday1 => 'پیر';

  @override
  String get hijriWeekday2 => 'منگل';

  @override
  String get hijriWeekday3 => 'بدھ';

  @override
  String get hijriWeekday4 => 'جمعرات';

  @override
  String get hijriWeekday5 => 'جمعہ';

  @override
  String get hijriWeekday6 => 'ہفتہ';

  @override
  String get hijriWeekday7 => 'اتوار';

  @override
  String get hijriShortSat => 'ہفتہ';

  @override
  String get hijriShortSun => 'اتوار';

  @override
  String get hijriShortMon => 'پیر';

  @override
  String get hijriShortTue => 'منگل';

  @override
  String get hijriShortWed => 'بدھ';

  @override
  String get hijriShortThu => 'جمعرات';

  @override
  String get hijriShortFri => 'جمعہ';

  @override
  String get hijriOccasionNewYear => 'اسلامی نیا سال';

  @override
  String get hijriOccasionAshura => 'یومِ عاشوراء';

  @override
  String get hijriOccasionMawlid => 'میلاد النبی ﷺ';

  @override
  String get hijriOccasionIsraMiraj => 'اسراء و معراج';

  @override
  String get hijriOccasionMidShaban => 'شبِ برات (نصف شعبان)';

  @override
  String get hijriOccasionRamadanStart => 'یکم رمضان';

  @override
  String get hijriOccasionQadr => 'لیلۃ القدر (زیادہ امکان)';

  @override
  String get hijriOccasionFitr => 'عید الفطر';

  @override
  String get hijriOccasionArafah => 'یومِ عرفہ';

  @override
  String get hijriOccasionAdha => 'عید الاضحیٰ';

  @override
  String get prayerFajr => 'فجر';

  @override
  String get prayerSunrise => 'طلوعِ آفتاب';

  @override
  String get prayerDhuhr => 'ظہر';

  @override
  String get prayerAsr => 'عصر';

  @override
  String get prayerMaghrib => 'مغرب';

  @override
  String get prayerIsha => 'عشاء';

  @override
  String get prayerMethodEgyptian => 'مصری جنرل اتھارٹی آف سروے';

  @override
  String get prayerMethodUmmAlQura => 'ام القریٰ (مکہ مکرمہ)';

  @override
  String get prayerMethodMwl => 'رابطہ عالمِ اسلامی';

  @override
  String get prayerMethodSingapore => 'سنگاپور، ملائیشیا، انڈونیشیا';

  @override
  String get prayerMethodKarachi => 'جامعۃ العلوم الاسلامیہ، کراچی';

  @override
  String get prayerMethodDubai => 'دبئی';

  @override
  String get prayerMethodKuwait => 'کویت';

  @override
  String get prayerMethodQatar => 'قطر';

  @override
  String get prayerMethodTurkey => 'ترکی';

  @override
  String get prayerMethodNorthAmerica => 'شمالی امریکہ';

  @override
  String get prayerLocationOff =>
      'لوکیشن سروسز بند ہیں۔ انہیں ڈیوائس کی سیٹنگز میں آن کریں';

  @override
  String get prayerLocationPermission =>
      'نماز کے اوقات اور قبلہ کی سمت معلوم کرنے کے لیے ہمیں لوکیشن کی اجازت درکار ہے';

  @override
  String get prayerLocationFailed =>
      'ابھی آپ کی لوکیشن معلوم نہیں ہو سکی۔ دوبارہ کوشش کریں';

  @override
  String prayerSoonTitle(String prayer) {
    return '⁨$prayer⁩ میں ⁨5⁩ منٹ باقی ہیں';
  }

  @override
  String get prayerSoonBody => 'تیاری کریں اور وضو کر لیں';

  @override
  String prayerNowTitle(String prayer) {
    return '⁨$prayer⁩ کا وقت ہو گیا';
  }

  @override
  String get prayerNowBody => 'حَيَّ عَلَى الصَّلَاةِ، حَيَّ عَلَى الْفَلَاحِ';

  @override
  String get prayerTitle => 'نماز کے اوقات';

  @override
  String get prayerUpdateLocation => 'لوکیشن اپ ڈیٹ کریں';

  @override
  String get prayerTabTimes => 'اوقات';

  @override
  String get prayerTabQibla => 'قبلہ';

  @override
  String get prayerLocating => 'آپ کی لوکیشن معلوم کی جا رہی ہے…';

  @override
  String get prayerTryAgain => 'دوبارہ کوشش کریں';

  @override
  String get prayerNotifySwitch =>
      'ہر نماز سے ⁨5⁩ منٹ پہلے اور اس کا وقت شروع ہونے پر اطلاع دیں';

  @override
  String get prayerTryNotification => 'اطلاع کا نمونہ دیکھیں';

  @override
  String get prayerCalcMethod => 'حساب کا طریقہ';

  @override
  String get prayerHanafiAsr => 'عصر حنفی مسلک کے مطابق';

  @override
  String get prayerQiblaAligned => 'آپ کا رخ قبلہ کی طرف ہے ✓';

  @override
  String get prayerQiblaTurn =>
      'فون کو گھمائیں یہاں تک کہ تیر کعبہ کی طرف اشارہ کرے';

  @override
  String prayerNoCompass(String deg) {
    return 'اس ڈیوائس میں کمپاس نہیں ہے۔ قبلہ شمال سے ⁦$deg°⁩ پر ہے';
  }

  @override
  String prayerQiblaBearing(String deg) {
    return 'قبلہ کی سمت: حقیقی شمال سے ⁦$deg°⁩';
  }

  @override
  String prayerHeading(String deg) {
    return 'فون کا رخ: ⁦$deg°⁩';
  }

  @override
  String get prayerCalibrate =>
      'درستگی کے لیے فون کو دھات اور مقناطیس سے دور رکھیں، اور کمپاس کیلیبریٹ کرنے کے لیے اسے ⁨8⁩ کی شکل میں گھمائیں';

  @override
  String get prayerDialNorth => 'ش';

  @override
  String get prayerDialEast => 'مش';

  @override
  String get prayerDialSouth => 'ج';

  @override
  String get prayerDialWest => 'مغ';

  @override
  String prayerNext(String prayer) {
    return 'اگلی نماز: ⁨$prayer⁩';
  }

  @override
  String get prayerRowNoLocation =>
      'نماز کے اوقات اور قبلہ کی سمت کے لیے اپنا مقام منتخب کریں';

  @override
  String get prayerRowNoLocationHint =>
      'اپنا مقام استعمال کرنے یا شہر چننے کے لیے یہاں ٹیپ کریں';

  @override
  String get prayerRowRefresh => 'لوکیشن اور اوقات اپ ڈیٹ کریں';

  @override
  String get notifChannelDaily => 'روزانہ یاد دہانیاں';

  @override
  String get notifChannelPrayer => 'نماز کے اوقات';

  @override
  String get notifChannelDailyAyah => 'آج کی آیت';

  @override
  String dailyAyahTitle(String sura, int n) {
    return 'آج کی آیت • ⁨$sura⁩ ⁨$n⁩';
  }

  @override
  String audioVerseTitle(String sura, String ayah) {
    return '⁨$sura⁩ - آیت ⁨$ayah⁩';
  }

  @override
  String audioSuraNumber(String n) {
    return 'سورۃ ⁨$n⁩';
  }

  @override
  String get audioReciterAlafasy => 'مشاری العفاسی';

  @override
  String get audioReciterAbdulBasitMurattal => 'عبدالباسط عبدالصمد (مرتل)';

  @override
  String get audioReciterHusary => 'محمود خلیل الحصری';

  @override
  String get audioReciterHusaryMujawwad => 'الحصری (مجوّد)';

  @override
  String get audioReciterMinshawi => 'محمد صدیق المنشاوی';

  @override
  String get audioReciterMinshawiMujawwad => 'المنشاوی (مجوّد)';

  @override
  String get audioReciterSudais => 'عبدالرحمٰن السدیس';

  @override
  String get audioReciterShuraim => 'سعود الشریم';

  @override
  String get audioReciterMuaiqly => 'ماہر المعیقلی';

  @override
  String get audioReciterShatri => 'ابوبکر الشاطری';

  @override
  String get audioReciterAjamy => 'احمد العجمی';

  @override
  String get audioReciterHudhaify => 'علی الحذیفی';

  @override
  String get audioReciterAyyoub => 'محمد ایوب';

  @override
  String get audioReciterJibreel => 'محمد جبریل';

  @override
  String get audioReciterBasfar => 'عبداللہ بصفر';

  @override
  String get audioReciterRifai => 'ہانی الرفاعی';

  @override
  String get audioReciterHusaryTeacher => 'الحصری (معلم)';

  @override
  String get audioReciterMinshawiKids => 'المنشاوی (بچوں کے ساتھ معلم)';

  @override
  String get audioReciterSowaid => 'ایمن سوید (تعلیمی)';

  @override
  String get playerDefaultTitle => 'آیت کی تلاوت';

  @override
  String get playerSpeed => 'تلاوت کی رفتار';

  @override
  String get playerRepeatEach => 'ہر آیت دہرائیں';

  @override
  String playerTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n بار',
      one: 'ایک بار',
    );
    return '$_temp0';
  }

  @override
  String get playerLoopRange => 'پورا حصہ دہرائیں';

  @override
  String get playerLoopRangeHint => 'ختم ہونے پر شروع سے دوبارہ چلائیں';

  @override
  String get playerReciter => 'قاری';

  @override
  String get playerDownloadsHint => 'آف لائن سنیں';

  @override
  String get playerPlaySequential => 'اس آیت سے آگے مسلسل چلائیں';

  @override
  String get playerPrevious => 'پچھلی آیت';

  @override
  String get playerNext => 'اگلی آیت';

  @override
  String get downloadsTitle => 'ڈاؤن لوڈز';

  @override
  String downloadsFailedSura(String sura) {
    return '⁨$sura⁩ ڈاؤن لوڈ نہیں ہو سکی۔ اپنا انٹرنیٹ کنکشن چیک کریں۔';
  }

  @override
  String get downloadsFailed =>
      'ڈاؤن لوڈ ناکام ہو گیا۔ اپنا انٹرنیٹ کنکشن چیک کریں۔';

  @override
  String get downloadsDeleteAllTitle => 'تمام ڈاؤن لوڈز حذف کریں';

  @override
  String downloadsDeleteAllBody(String size) {
    return '⁨$size⁩ کی آڈیو فائلیں حذف ہو جائیں گی۔';
  }

  @override
  String get downloadsKeep => 'منسوخ کریں';

  @override
  String get downloadsDelete => 'حذف کریں';

  @override
  String get downloadsDeleteAll => 'سب حذف کریں';

  @override
  String downloadsReciter(String name) {
    return 'قاری: ⁨$name⁩';
  }

  @override
  String downloadsUsedSpace(String size) {
    return 'استعمال شدہ جگہ: ⁨$size⁩';
  }

  @override
  String get downloadsCancel => 'منسوخ کریں';

  @override
  String get downloadsDownload => 'ڈاؤن لوڈ کریں';

  @override
  String get downloadsComplete => 'مکمل ڈاؤن لوڈ ہو چکی';

  @override
  String downloadsPartial(String done, String total) {
    return '⁨$total⁩ میں سے ⁨$done⁩ آیات';
  }

  @override
  String downloadsAyahs(String n) {
    return '⁨$n⁩ آیات';
  }

  @override
  String get downloadsCancelSura => 'ڈاؤن لوڈ منسوخ کریں';

  @override
  String get downloadsSuraOffline => 'آف لائن سننے کے لیے سورۃ ڈاؤن لوڈ کریں';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get settingsMode => 'تھیم';

  @override
  String get settingsThemeSystem => 'خودکار';

  @override
  String get settingsThemeLight => 'روشن';

  @override
  String get settingsThemeDark => 'تاریک';

  @override
  String get settingsThemeSepia => 'سیپیا';

  @override
  String get settingsQuranFont => 'مصحف کا فونٹ';

  @override
  String get settingsWordSpacing => 'الفاظ کے درمیان فاصلہ';

  @override
  String settingsFontSize(String size) {
    return 'فونٹ کا سائز: ⁨$size⁩';
  }

  @override
  String get settingsFontHafs => 'حفص';

  @override
  String get settingsFontMajeed => 'المجید';

  @override
  String get settingsFontNabi => 'نبی';

  @override
  String loadingPreparing(String percent) {
    return 'قرآن تیار کیا جا رہا ہے... ⁦$percent%⁩';
  }

  @override
  String get loadingNow => 'لوڈ ہو رہا ہے...';

  @override
  String get reciteTitle => 'زبانی سنائیں';

  @override
  String get reciteModeMemory => 'زبانی سنائیں';

  @override
  String get reciteModeTalqeen => 'تلقین (سنیں اور دہرائیں)';

  @override
  String get reciteTalqeenDesc =>
      'قاری آیت پڑھتا ہے، پھر بچہ اسے دہراتا ہے۔ غلطی یا تاخیر پر آیت دوبارہ چلتی ہے';

  @override
  String get reciteMemoryDesc =>
      'بچہ زبانی پڑھتا ہے، اور ہر لفظ درست ادا ہونے پر ظاہر ہوتا ہے';

  @override
  String reciteStartFromAyah(int n) {
    return 'آیت ⁨$n⁩ سے شروع کریں';
  }

  @override
  String get reciteHelp => 'مدد';

  @override
  String get reciteHelpDesc =>
      'اگر پڑھنے والا رک جائے تو اگلا لفظ سنایا جاتا ہے تاکہ وہ خود آگے پڑھ سکے';

  @override
  String get reciteReciter => 'قاری';

  @override
  String get reciteTalqeenDelayPrompt =>
      'اگر بچہ اتنی دیر میں شروع نہ کرے تو آیت دوبارہ چلائیں:';

  @override
  String get reciteHelpDelayPrompt => 'کتنے سیکنڈ کی خاموشی کے بعد؟';

  @override
  String reciteSeconds(int n) {
    return '⁨$n⁩ سیکنڈ';
  }

  @override
  String get reciteLenient => 'نرم تلفظ';

  @override
  String get reciteLenientDesc => 'بچوں یا غیر واضح تلفظ کے لیے';

  @override
  String get reciteStart => 'پڑھنا شروع کریں';

  @override
  String get reciteSearchHint => 'سورۃ کے نام یا نمبر سے تلاش کریں';

  @override
  String get reciteNoSura => 'اس نام کی کوئی سورۃ نہیں';

  @override
  String reciteAyahCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n آیات',
      one: '1 آیت',
    );
    return '$_temp0';
  }

  @override
  String get reciteListenError =>
      'سنا نہیں جا سکا۔ مائیکروفون پر ٹیپ کر کے دوبارہ کوشش کریں';

  @override
  String get reciteSpeechUnavailable =>
      'اس ڈیوائس پر آواز کی شناخت دستیاب نہیں ہے';

  @override
  String get reciteFinished => 'تلاوت مکمل ہو گئی';

  @override
  String reciteAccuracy(int pct) {
    return 'درستگی: ⁦$pct%⁩';
  }

  @override
  String reciteHelpedWords(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'میں نے $n الفاظ میں آپ کی مدد کی',
      one: 'میں نے 1 لفظ میں آپ کی مدد کی',
    );
    return '$_temp0';
  }

  @override
  String get reciteOk => 'ٹھیک ہے';

  @override
  String get reciteShowText => 'متن دکھائیں';

  @override
  String get reciteHideText => 'متن چھپائیں';

  @override
  String reciteAyahOf(String n, int total) {
    return 'آیت ⁨$n⁩ از ⁨$total⁩';
  }

  @override
  String get reciteSkipAyah => 'آیت چھوڑ دیں';

  @override
  String talqeenTitle(String sura) {
    return 'تلقین • ⁨$sura⁩';
  }

  @override
  String get talqeenListening => 'سن رہا ہے…';

  @override
  String get talqeenChecking => 'آپ کی تلاوت جانچی جا رہی ہے…';

  @override
  String get talqeenCloudUnreachable =>
      'آواز کی شناخت کی سروس سے رابطہ نہیں ہو سکا';

  @override
  String get talqeenCloudFallback =>
      'کلاؤڈ سروس ناکام ہو گئی، ڈیوائس پر شناخت استعمال کی جا رہی ہے';

  @override
  String get talqeenFinished => 'شاباش! تلقین مکمل ہو گئی';

  @override
  String get talqeenFirstTry => 'آپ نے ہر آیت پہلی ہی کوشش میں پڑھ لی';

  @override
  String talqeenRepeats(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'آیات $n بار دہرائی گئیں یہاں تک کہ آپ نے انہیں پختہ کر لیا',
      one: 'آیات ایک بار دہرائی گئیں یہاں تک کہ آپ نے انہیں پختہ کر لیا',
    );
    return '$_temp0';
  }

  @override
  String talqeenHeard(String text) {
    return 'سنا گیا: ⁨$text⁩';
  }

  @override
  String talqeenMic(String note) {
    return 'مائیکروفون: ⁨$note⁩';
  }

  @override
  String get talqeenIdle => 'قاری سے آیت سننے کے لیے شروع پر ٹیپ کریں';

  @override
  String get talqeenQari => 'قاری کو سنیں…';

  @override
  String get talqeenYourTurn => 'اب آپ کی باری! آیت پڑھیں';

  @override
  String get talqeenWellDone => 'شاباش!';

  @override
  String get talqeenRetry => 'آئیے دوبارہ سنتے ہیں';

  @override
  String get talqeenReplay => 'دوبارہ چلائیں';

  @override
  String get talqeenNext => 'اگلا';

  @override
  String get hifzTitle => 'حفظ اور دہرائی';

  @override
  String hifzAdded(int n, String sura) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$sura سے $n آیات دہرائی کے لیے شامل کر دی گئیں',
      one: '$sura سے 1 آیت دہرائی کے لیے شامل کر دی گئی',
    );
    return '$_temp0';
  }

  @override
  String get hifzAdd => 'حفظ میں شامل کریں';

  @override
  String get hifzMine => 'میرا حفظ';

  @override
  String hifzDueToday(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'آج دہرائی کے لیے $n آیات',
      one: 'آج دہرائی کے لیے 1 آیت',
    );
    return '$_temp0';
  }

  @override
  String get hifzNoneDue => 'آج دہرائی کے لیے کچھ نہیں';

  @override
  String get hifzSrsTip =>
      'وقفے وقفے سے دہرائی کم محنت میں حفظ کو پختہ کرتی ہے';

  @override
  String get hifzAddTip => 'حفظ شروع کرنے کے لیے کوئی سورۃ یا حصہ شامل کریں';

  @override
  String get hifzStartReview => 'دہرائی شروع کریں';

  @override
  String get hifzEmpty => 'آپ نے ابھی تک حفظ کے لیے کچھ شامل نہیں کیا';

  @override
  String hifzProgress(int count, int total) {
    return '⁨$total⁩ میں سے ⁨$count⁩ آیات';
  }

  @override
  String get hifzRemove => 'حفظ سے نکال دیں';

  @override
  String get hifzSearchSura => 'سورۃ تلاش کریں';

  @override
  String hifzRange(int from, int to) {
    return 'آیت ⁨$from⁩ سے آیت ⁨$to⁩ تک';
  }

  @override
  String hifzAddCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n آیات شامل کریں',
      one: '1 آیت شامل کریں',
    );
    return '$_temp0';
  }

  @override
  String get hifzReviewDone => 'شاباش! دہرائی مکمل ہو گئی';

  @override
  String hifzReviewSummary(int n, int again) {
    String _temp0 = intl.Intl.pluralLogic(
      again,
      locale: localeName,
      other: 'دہرائی گئی آیات: $n • دوبارہ: $again',
      zero: 'دہرائی گئی آیات: $n',
    );
    return '$_temp0';
  }

  @override
  String hifzCounter(int n, int total) {
    return '⁨$total⁩ میں سے ⁨$n⁩';
  }

  @override
  String hifzVerseRef(String sura, String n) {
    return '⁨$sura⁩ • آیت ⁨$n⁩';
  }

  @override
  String get hifzRecallPrompt => 'آیت زبانی پڑھیں';

  @override
  String get hifzNextAyahPrompt => 'اگلی آیت کیا ہے؟';

  @override
  String get hifzHint => 'اشارہ';

  @override
  String get hifzReveal => 'آیت دکھائیں';

  @override
  String get hifzListen => 'جانچنے کے لیے سنیں';

  @override
  String get hifzGradeAgain => 'بھول گیا';

  @override
  String get hifzGradeHard => 'مشکل';

  @override
  String get hifzGradeGood => 'اچھا';

  @override
  String get hifzGradeEasy => 'آسان';

  @override
  String get quizTitle => 'اپنا حفظ جانچیں';

  @override
  String get quizNotEnough =>
      'کوئز کے لیے کافی آیات نہیں ہیں۔ زیادہ وسیع حصہ منتخب کریں';

  @override
  String get quizIntro =>
      '⁨10⁩ سوالات: آیت مکمل کریں، اگلی آیت، اور کون سی سورۃ';

  @override
  String quizBest(int n) {
    return 'بہترین اسکور: ⁨10⁩ میں سے ⁨$n⁩';
  }

  @override
  String get quizFromMine => 'میرے حفظ سے';

  @override
  String get quizFromMineDesc => 'آپ کی حفظ کی ہوئی آیات سے سوالات';

  @override
  String get quizOneSura => 'کوئی خاص سورۃ';

  @override
  String get quizOneSuraDesc => 'ایک سورۃ منتخب کریں اور خود کو جانچیں';

  @override
  String get quizJuzAmma => 'پارہ عمّ';

  @override
  String get quizJuzAmmaDesc => 'سورۃ النبأ سے سورۃ الناس تک';

  @override
  String get quizWhole => 'پورا قرآن';

  @override
  String get quizWholeDesc => 'پورے مصحف سے ایک چیلنج';

  @override
  String get quizCompleteAyah => 'آیت مکمل کریں';

  @override
  String get quizWhichSura => 'یہ آیت کس سورۃ کی ہے؟';

  @override
  String get quizPerfect => 'بہت خوب! 🌟';

  @override
  String get quizOver => 'کوئز ختم';

  @override
  String quizScore(int score, int total) {
    return 'آپ کا اسکور: ⁨$total⁩ میں سے ⁨$score⁩';
  }

  @override
  String quizRoundTitle(String title, int n, int total) {
    return '⁨$title⁩ • ⁨$total⁩ میں سے ⁨$n⁩';
  }

  @override
  String get quizNextQuestion => 'اگلا سوال';

  @override
  String get quizResult => 'نتیجہ';

  @override
  String quizSuraFallback(int n) {
    return 'سورۃ ⁨$n⁩';
  }

  @override
  String get statsTitle => 'میرے اعداد و شمار';

  @override
  String get statsTodayVerses => 'آج کی آیات';

  @override
  String get statsLongest => 'سب سے طویل تسلسل';

  @override
  String statsDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دن',
      one: '1 دن',
    );
    return '$_temp0';
  }

  @override
  String get statsVersesRead => 'پڑھی گئی آیات';

  @override
  String get statsOfMushaf => 'مصحف کا حصہ';

  @override
  String get statsLast7Days => 'پچھلے ⁨7⁩ دن';

  @override
  String get statsAchievements => 'کامیابیاں';

  @override
  String get statsStreakStart => 'آج ایک آیت پڑھ کر اپنا تسلسل شروع کریں';

  @override
  String get statsStreakActive => 'تسلسل جاری ہے، شاباش!';

  @override
  String get statsStreakKeep => 'اپنا تسلسل برقرار رکھنے کے لیے آج پڑھیں';

  @override
  String get statsAchFirst => 'پہلا قدم';

  @override
  String get statsAchFirstHint => 'اپنی پہلی آیت پڑھیں';

  @override
  String get statsAchWeek => 'ہفتے کا تسلسل';

  @override
  String get statsAchWeekHint => 'مسلسل ⁨7⁩ دن';

  @override
  String get statsAchMonth => 'مہینے کا تسلسل';

  @override
  String get statsAchMonthHint => 'مسلسل ⁨30⁩ دن';

  @override
  String get statsAchThousand => '1,000 آیات';

  @override
  String get statsAchThousandHint => '1,000 آیات پڑھیں';

  @override
  String get statsAchAllSuras => 'ہر سورۃ';

  @override
  String get statsAchAllSurasHint => 'تمام ⁨114⁩ سورتوں میں سے پڑھیں';

  @override
  String get statsAchKhatma => 'پہلا ختم';

  @override
  String get statsAchKhatmaHint => 'قرآن کا ایک مکمل ختم کریں';

  @override
  String get homeHijriCalendar => 'ہجری کیلنڈر';

  @override
  String get homeAppearance => 'ترتیبات';

  @override
  String get homeSearchHint => 'سورتیں اور آیات تلاش کریں...';

  @override
  String get homeSuraIndex => 'فہرستِ سور';

  @override
  String homeGregorianDate(String date) {
    return '⁨$date⁩';
  }

  @override
  String homeSuraNumber(int n) {
    return 'سورۃ نمبر ⁨$n⁩';
  }

  @override
  String get homeContinueReading => 'تلاوت جاری رکھیں';

  @override
  String homeLastReadAyah(int n) {
    return 'آیت ⁨$n⁩';
  }

  @override
  String get homeContinue => 'جاری رکھیں';

  @override
  String get homeDailyAyahTime => 'آج کی آیت کی اطلاع کا وقت';

  @override
  String homeDailyAyahScheduled(String time) {
    return 'آپ کو روزانہ ⁨$time⁩ بجے ایک آیت ملے گی';
  }

  @override
  String get homeDailyAyah => 'آج کی آیت';

  @override
  String get homeDailyAyahOff => 'روزانہ اطلاع بند کریں';

  @override
  String get homeDailyAyahOn => 'روزانہ اطلاع';

  @override
  String get homeQuickPrayer => 'نماز';

  @override
  String get homeQuickQibla => 'قبلہ';

  @override
  String get homeQuickKhatma => 'ختم';

  @override
  String get homeQuickHifz => 'حفظ';

  @override
  String get homeQuickQuiz => 'کوئز';

  @override
  String get homeQuickRecite => 'تلاوت';

  @override
  String get homeQuickStats => 'میرے اعداد و شمار';

  @override
  String get homeQuickDownloads => 'ڈاؤن لوڈز';

  @override
  String get homeQuickLibrary => 'لائبریری';

  @override
  String get homeQuickAccess => 'فوری رسائی';

  @override
  String get homeStartReading => 'پڑھنا شروع کریں';

  @override
  String get homeStart => 'شروع کریں';

  @override
  String get homeQuickHifzRecite => 'حفظ اور سنانا';

  @override
  String get homeKhatmaYours => 'آپ کا ختم';

  @override
  String get homeKhatmaContinue => 'ختم جاری رکھیں';

  @override
  String get homeKhatmaStart => 'نیا ختم شروع کریں';

  @override
  String get homeKhatmaDoneToday => 'آج کا حصہ مکمل ✓';

  @override
  String get homeKhatmaToday => 'آج کا حصہ';

  @override
  String get homeKhatmaPitch =>
      'روزانہ یاد دہانی کے ساتھ قرآن کو دنوں میں تقسیم کریں';

  @override
  String homeKhatmaProgress(int start, int end, String percent) {
    return 'صفحہ ⁨$start⁩ - ⁨$end⁩ • ختم کا ⁦$percent%⁩';
  }

  @override
  String get homeMeccan => 'مکی';

  @override
  String get homeMedinan => 'مدنی';

  @override
  String readerAyahCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آیات',
      one: '1 آیت',
    );
    return '$_temp0';
  }

  @override
  String readerSuraAyah(String sura, String aya) {
    return '⁨$sura⁩ • آیت ⁨$aya⁩';
  }

  @override
  String readerSuraNumber(int n) {
    return 'سورۃ ⁨$n⁩';
  }

  @override
  String get readerNotice => 'توجہ فرمائیں';

  @override
  String get readerStopOrBackground =>
      'تلاوت روک دیں یا پس منظر میں چلتی رہنے دیں؟';

  @override
  String get readerStop => 'روکیں';

  @override
  String get readerKeepPlaying => 'جاری رکھیں';

  @override
  String get readerShowCards => 'آیات کو کارڈز کی شکل میں دکھائیں';

  @override
  String get readerShowFlow => 'مسلسل مصحف کا منظر';

  @override
  String get readerSuraAyat => 'سورۃ کی آیات';

  @override
  String get readerQuranSura => 'قرآن کی سورۃ';

  @override
  String get readerContinuePrompt => 'جہاں رکے تھے وہیں سے تلاوت جاری رکھیں؟';

  @override
  String get readerYesContinue => 'ہاں، جاری رکھیں';

  @override
  String get readerStartOver => 'شروع سے پڑھیں';

  @override
  String get readerStopPlayback => 'تلاوت روکیں';

  @override
  String get readerPlayAll => 'سب چلائیں';

  @override
  String readerMiniTitle(String sura, int aya) {
    return '⁨$sura⁩ - آیت ⁨$aya⁩';
  }

  @override
  String get readerPrevAyah => 'پچھلی آیت';

  @override
  String get readerNextAyah => 'اگلی آیت';

  @override
  String get readerZoomOut => 'چھوٹا متن';

  @override
  String get readerZoomIn => 'بڑا متن';

  @override
  String get readerSourceMuyassar => 'التفسیر المیسر';

  @override
  String get readerSourceMukhtasar => 'المختصر فی تفسیر القرآن';

  @override
  String get readerSourceSaadi => 'تفسیر السعدی';

  @override
  String get readerMeaning => 'معنی';

  @override
  String readerSource(String source) {
    return 'ماخذ: ⁨$source⁩';
  }

  @override
  String get readerTranslation => 'ترجمہ';

  @override
  String get readerReplayWord => 'دوبارہ چلائیں';

  @override
  String get readerAyahTafsir => 'آیت کی تفسیر';

  @override
  String get bookmarkTitle => 'بک مارکس';

  @override
  String get bookmarkAll => 'سب';

  @override
  String get bookmarkEmpty => 'ابھی کوئی بک مارک نہیں';

  @override
  String get bookmarkEmptyHint =>
      'کسی بھی آیت کے ساتھ بک مارک کے نشان پر ٹیپ کریں';

  @override
  String get bookmarkSaved => 'بک مارک محفوظ ہو گیا';

  @override
  String get bookmarkAdd => 'بک مارک شامل کریں';

  @override
  String get bookmarkEdit => 'بک مارک میں ترمیم کریں';

  @override
  String get bookmarkNoteHint => 'نوٹ (اختیاری)';

  @override
  String get bookmarkDelete => 'حذف کریں';

  @override
  String get bookmarkSave => 'محفوظ کریں';

  @override
  String get shareStyleEmerald => 'زمردی';

  @override
  String get shareStyleNight => 'رات';

  @override
  String get shareStylePaper => 'کاغذ';

  @override
  String get shareStylePattern => 'نقش و نگار';

  @override
  String get shareText => 'متن';

  @override
  String get shareAsImage => 'تصویر کے طور پر شیئر کریں';

  @override
  String get searchHint => 'کوئی عربی لفظ یا آیت کا حصہ تلاش کریں…';

  @override
  String get searchScopeText => 'آیت کا متن';

  @override
  String get searchScopeTafsir => 'موضوع کے لحاظ سے (تفسیر)';

  @override
  String get searchAllSuras => 'تمام سورتیں';

  @override
  String get searchAllJuz => 'تمام پارے';

  @override
  String searchJuz(int n) {
    return 'پارہ ⁨$n⁩';
  }

  @override
  String get searchTips =>
      'عربی بغیر اعراب کے، کسی بھی ترتیب میں لکھیں، یا آیات کے معانی میں تلاش کے لیے “موضوع کے لحاظ سے” منتخب کریں';

  @override
  String get searchNoResults => 'کوئی نتیجہ نہیں ملا';

  @override
  String get searchSuras => 'سورتیں';

  @override
  String get searchCapped =>
      'پہلے ⁨300⁩ نتائج دکھائے جا رہے ہیں؛ اپنی تلاش محدود کریں';

  @override
  String searchHitRef(String sura, int aya, int juz) {
    return '⁨$sura⁩ • آیت ⁨$aya⁩ • پارہ ⁨$juz⁩';
  }

  @override
  String get updateRequiredTitle => 'اپ ڈیٹ ضروری ہے';

  @override
  String get updateRequiredBody =>
      'یہ ورژن اب سپورٹ نہیں کیا جاتا۔ جاری رکھنے کے لیے براہِ کرم اپ ڈیٹ کریں۔';

  @override
  String get updateAvailableTitle => 'نئی اپ ڈیٹ دستیاب ہے';

  @override
  String get updateAvailableBody =>
      'تازہ ترین فیچرز اور اصلاحات حاصل کرنے کے لیے اپ ڈیٹ کریں۔';

  @override
  String get updateNow => 'ابھی اپ ڈیٹ کریں';

  @override
  String get updateLater => 'بعد میں';

  @override
  String get audioPlayFailed =>
      'تلاوت نہیں چلائی جا سکی۔ اپنا انٹرنیٹ کنکشن چیک کریں یا سورۃ ڈاؤن لوڈ کریں۔';

  @override
  String get audioClipFailed =>
      'لفظ کی آواز نہیں چلائی جا سکی۔ اپنا انٹرنیٹ کنکشن چیک کریں۔';

  @override
  String homeLastReadAyahPage(int n, int page) {
    return 'آیت ⁨$n⁩ • صفحہ ⁨$page⁩';
  }

  @override
  String get prayerSettingsTitle => 'نماز کی سیٹنگز';

  @override
  String get prayerAlertsSection => 'اطلاعات';

  @override
  String get prayerAlertOnTime => 'نماز کا وقت شروع ہونے پر اطلاع';

  @override
  String get prayerAlertOnTimeHint =>
      'پانچوں نمازیں؛ طلوعِ آفتاب پر کوئی اطلاع نہیں';

  @override
  String get prayerTryAdhan => 'اذان آزمائیں';

  @override
  String get prayerTryAdhanHint => 'چند سیکنڈ میں ایک آزمائشی اطلاع آئے گی';

  @override
  String get prayerTryAdhanSent => 'چند سیکنڈ میں آزمائشی اذان چلے گی';

  @override
  String get prayerExactOn => 'درست وقت کے الارم آن ہیں';

  @override
  String get prayerExactOnHint => 'اذان بالکل وقت پر آئے گی';

  @override
  String get prayerExactOff => 'درست وقت کے الارم بند ہیں';

  @override
  String get prayerExactOffHint =>
      'اذان میں تاخیر ہو سکتی ہے۔ آن کرنے کے لیے ٹیپ کریں';

  @override
  String get prayerPerPrayerSection => 'ہر نماز کی اطلاع';

  @override
  String get prayerCalcSection => 'حساب';

  @override
  String get prayerAsrTime => 'عصر کا وقت';

  @override
  String get prayerAsrHanafiHint => 'حنفی (سایہ دو مثل)';

  @override
  String get prayerAsrStandardHint => 'جمہور (سایہ ایک مثل)';

  @override
  String get prayerAsrStandard => 'جمہور';

  @override
  String get prayerAsrHanafi => 'حنفی';

  @override
  String get prayerAsrStandardShort => 'عصر جمہور';

  @override
  String get prayerAsrHanafiShort => 'عصر حنفی';

  @override
  String get prayerHijriSection => 'ہجری تاریخ';

  @override
  String get prayerHijriAdjustHint =>
      'اپنے ملک میں رویتِ ہلال کے مطابق ایک یا دو دن کم یا زیادہ کریں';

  @override
  String get prayerHijriMinusDay => 'ایک دن کم';

  @override
  String get prayerHijriPlusDay => 'ایک دن زیادہ';

  @override
  String get prayerHomeScreenSection => 'ہوم اسکرین';

  @override
  String get prayerAddWidget => 'نماز کے اوقات کا ویجیٹ شامل کریں';

  @override
  String get prayerAddWidgetHint =>
      'آپ کی ہوم اسکرین پر اگلی نماز اور الٹی گنتی';

  @override
  String get prayerLocationSection => 'لوکیشن';

  @override
  String get prayerCurrentLocation => 'آپ کی موجودہ لوکیشن';

  @override
  String get prayerUpdateFromCurrent => 'میری موجودہ لوکیشن سے اپ ڈیٹ کریں';

  @override
  String get prayerPickCity => 'شہر خود منتخب کریں';

  @override
  String get prayerMovedTitle => 'لگتا ہے آپ کسی اور جگہ ہیں';

  @override
  String get prayerMovedBody =>
      'اپنی لوکیشن اپ ڈیٹ کریں تاکہ یہاں نماز کے اوقات اور قبلہ کی سمت درست ہوں۔';

  @override
  String get prayerMovedAction => 'اپ ڈیٹ کریں';

  @override
  String get prayerLateTitle => 'اذان چند منٹ تاخیر سے آ سکتی ہے';

  @override
  String get prayerLateBody =>
      '“الارمز اور یاد دہانیاں” کی اجازت دیں تاکہ اذان بالکل وقت پر چلے۔';

  @override
  String get prayerLateAction => 'آن کریں';

  @override
  String get prayerHide => 'چھپائیں';

  @override
  String prayerHeroSemantics(
      String prayer, String time, int hours, int minutes) {
    return 'اگلی نماز ⁨$prayer⁩ ⁨$time⁩ بجے، ⁨$hours⁩ گھنٹے ⁨$minutes⁩ منٹ بعد';
  }

  @override
  String get prayerTomorrow => 'کل';

  @override
  String prayerSince(String prayer, String time) {
    return '⁨$prayer⁩ ⁨$time⁩ سے';
  }

  @override
  String prayerElapsed(int pct) {
    return 'وقت کا ⁦$pct%⁩ گزر چکا ہے';
  }

  @override
  String get prayerAdhanOn => 'اذان کی اطلاع آن ہے';

  @override
  String get prayerAdhanOff => 'اذان کی اطلاع بند ہے';

  @override
  String get prayerRemaining => 'باقی';

  @override
  String get prayerSunriseNote => 'صرف معلومات کے لیے، یہ نماز کا وقت نہیں';

  @override
  String get prayerUpcoming => 'اگلی';

  @override
  String prayerAlertTooltip(String prayer, String mode) {
    return '⁨$prayer⁩ کی اطلاع: ⁨$mode⁩';
  }

  @override
  String prayerAlertTitle(String prayer) {
    return '⁨$prayer⁩ کی اطلاع';
  }

  @override
  String get prayerAlertAllOff =>
      'نماز کی اطلاعات بند ہیں۔ اس انتخاب کے کام کرنے کے لیے انہیں سیٹنگز میں آن کریں۔';

  @override
  String get prayerAlertType => 'اطلاع کی قسم';

  @override
  String get prayerAlertAdhan => 'اذان';

  @override
  String get prayerAlertNotify => 'نوٹیفکیشن';

  @override
  String get prayerAlertOff => 'بند';

  @override
  String get prayerReminderBefore => 'نماز سے پہلے یاد دہانی';

  @override
  String get prayerReminderNone => 'کوئی نہیں';

  @override
  String prayerMinutesShort(int n) {
    return '⁨$n⁩ منٹ';
  }

  @override
  String get prayerReminderOnly =>
      'آپ کو صرف یاد دہانی ملے گی، وقت شروع ہونے پر کوئی اطلاع نہیں ہوگی۔';

  @override
  String prayerAlertSummaryReminder(String mode, int n) {
    return '⁨$mode⁩ • ⁨$n⁩ منٹ پہلے یاد دہانی';
  }

  @override
  String prayerReminderTitle(int n, String prayer) {
    return '⁨$prayer⁩ میں ⁨$n⁩ منٹ باقی ہیں';
  }

  @override
  String get prayerIntroTitle => 'آپ کی جگہ کے مطابق درست اوقات';

  @override
  String get prayerIntroBody =>
      'ہم نماز کے اوقات اور قبلہ کی سمت معلوم کرنے کے لیے آپ کی تقریبی لوکیشن استعمال کرتے ہیں۔ آپ کی لوکیشن آپ کی ڈیوائس پر ہی رہتی ہے اور کہیں نہیں بھیجی جاتی۔';

  @override
  String get prayerUseMyLocation => 'میری لوکیشن استعمال کریں';

  @override
  String get prayerSearchCity => 'شہر تلاش کریں';

  @override
  String get prayerNoCity => 'اس نام کا کوئی شہر نہیں';

  @override
  String get adhanName => 'اذان';

  @override
  String get adhanFajr => 'فجر کی اذان';

  @override
  String get adhanTestTitle => 'آزمائشی اذان';

  @override
  String get adhanTestBody => 'نماز کے وقت کی اطلاع آپ تک اسی طرح پہنچے گی';

  @override
  String get notifAdhanChannelDesc => 'ہر نماز کا وقت شروع ہونے پر اطلاع';

  @override
  String get notifStopAdhan => 'اذان روکیں';

  @override
  String get notifPrayerNotifyChannel => 'نماز کا وقت (نوٹیفکیشن)';

  @override
  String get notifPrayerNotifyChannelDesc =>
      '“نوٹیفکیشن” پر سیٹ کی گئی نمازوں کے لیے عام ٹون والا نوٹیفکیشن';

  @override
  String get notifReminderChannelDesc =>
      'نماز کے وقت سے چند منٹ پہلے یاد دہانی';

  @override
  String get adhanSoundTitle => 'اذان کی آواز';

  @override
  String get adhanSoundAllPrayers => 'تمام نمازیں';

  @override
  String get adhanSoundFajrHint =>
      'فجر کی اذان میں «الصلاة خير من النوم» ہوتا ہے، اس لیے آپ اس کے لیے الگ آواز منتخب کر سکتے ہیں۔';

  @override
  String get adhanSoundAllHint => 'ہر نماز کا وقت شروع ہونے پر اذان کی آواز۔';

  @override
  String get adhanSoundOnPhone => 'آپ کے فون پر';

  @override
  String get adhanSoundSame => 'اذان والی ہی آواز';

  @override
  String get adhanSoundBuiltin => 'مسجد الحرام کی اذان • عبدالملک الملا';

  @override
  String get adhanSoundBuiltinHint => 'ایپ میں شامل، انٹرنیٹ کے بغیر چلتی ہے';

  @override
  String get adhanSoundDefaultTone => 'ڈیفالٹ نوٹیفکیشن ٹون';

  @override
  String get adhanSoundDefaultToneHint => 'آپ کے فون کی معمول کی ٹون';

  @override
  String get adhanSoundFile => 'آپ کے فون سے کوئی فائل';

  @override
  String get adhanSoundFileHint => 'اپنی کوئی بھی آڈیو فائل منتخب کریں';

  @override
  String get adhanSoundDownloadable => 'ایک بار ڈاؤن لوڈ کی جانے والی آوازیں';

  @override
  String get adhanSoundCatalogTip =>
      'کسی بھی آواز پر ٹیپ کریں تاکہ وہ ایک بار ڈاؤن لوڈ ہو کر اذان بن جائے؛ اس کے بعد وہ آف لائن کام کرے گی۔ پلے بٹن سے آپ پہلے نمونہ سن سکتے ہیں۔';

  @override
  String get adhanSoundLoadingList => 'آوازوں کی فہرست لوڈ ہو رہی ہے…';

  @override
  String get adhanSoundListFailed => 'آوازوں کی فہرست لوڈ نہیں ہو سکی';

  @override
  String get adhanSoundListFailedHint =>
      'اپنا انٹرنیٹ کنکشن چیک کریں اور دوبارہ کوشش کریں';

  @override
  String get retryAction => 'دوبارہ کوشش کریں';

  @override
  String get adhanSoundComingSoon => 'مؤذنین کی آوازیں جلد آ رہی ہیں';

  @override
  String get adhanSoundComingSoonHint =>
      'یہ ایپ اپ ڈیٹ کے بغیر یہاں ظاہر ہو جائیں گی';

  @override
  String get adhanSoundStopSample => 'نمونہ روکیں';

  @override
  String get adhanSoundPlaySample => 'نمونہ چلائیں';

  @override
  String adhanSoundPlaySampleOf(String name) {
    return '⁨$name⁩ کا نمونہ چلائیں';
  }

  @override
  String get adhanSoundFajrVersion => 'فجر والا نسخہ';

  @override
  String get adhanSoundSample => 'نمونہ';

  @override
  String get adhanSoundLoading => 'لوڈ ہو رہا ہے…';

  @override
  String get adhanSoundDownloaded => 'ڈاؤن لوڈ شدہ آواز';

  @override
  String get adhanSoundFailed => 'کچھ غلط ہو گیا، دوبارہ کوشش کریں';

  @override
  String get adhanSoundDenied =>
      'فون پر آواز چلانے کے لیے ہمیں اسٹوریج کی اجازت درکار ہے';

  @override
  String get adhanSoundDownloadStopped =>
      'ڈاؤن لوڈ رک گیا۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں';

  @override
  String get adhanSoundTooBig =>
      'فائل ⁨20⁩ MB سے بڑی ہے، کوئی چھوٹی فائل منتخب کریں';

  @override
  String get adhanSoundPreviewFailed =>
      'نمونہ نہیں چلایا جا سکا۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں';

  @override
  String adhanSoundSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'اب یہ فجر کی اذان کی آواز ہے',
        'other': 'اب یہ اذان کی آواز ہے',
      },
    );
    return '$_temp0';
  }

  @override
  String adhanSoundDownloadedSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'ڈاؤن لوڈ ہو گئی، اور اب یہ فجر کی اذان کی آواز ہے',
        'other': 'ڈاؤن لوڈ ہو گئی، اور اب یہ اذان کی آواز ہے',
      },
    );
    return '$_temp0';
  }

  @override
  String adhanSoundCopiedSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'فائل ایپ میں کاپی ہو گئی اور اب یہ فجر کی اذان کی آواز ہے',
        'other': 'فائل ایپ میں کاپی ہو گئی اور اب یہ اذان کی آواز ہے',
      },
    );
    return '$_temp0';
  }

  @override
  String qiblaAccuracy(String level) {
    return 'کمپاس کی درستگی: ⁨$level⁩';
  }

  @override
  String get qiblaAccHigh => 'زیادہ';

  @override
  String get qiblaAccMedium => 'درمیانی';

  @override
  String get qiblaAccLow => 'کم';

  @override
  String get qiblaAccUnknown => 'نامعلوم';

  @override
  String get qiblaCalibrate => 'کیلیبریٹ کریں';

  @override
  String get qiblaLowAccuracy =>
      'کمپاس کی درستگی کم ہے، اس لیے سمت غلط ہو سکتی ہے۔';

  @override
  String get qiblaCalibrateTitle => 'کمپاس کیلیبریٹ کریں';

  @override
  String get qiblaCalibrateTip1 =>
      'فون کو ہوا میں ⁨8⁩ کی شکل میں ⁨3⁩ سے ⁨4⁩ بار گھمائیں۔';

  @override
  String get qiblaCalibrateTip2 =>
      'دھاتی اشیاء، مقناطیس اور مقناطیسی کورز سے دور رہیں۔';

  @override
  String get qiblaCalibrateTip3 =>
      'سمت دیکھتے وقت فون کو زمین کے متوازی سیدھا رکھیں۔';

  @override
  String get qiblaNoSensor =>
      'اس ڈیوائس میں کمپاس سینسر نہیں ہے، اس لیے سمت معلوم کرنے کے دوسرے طریقے یہ ہیں۔';

  @override
  String qiblaToward(String dir) {
    return '⁨$dir⁩ کی طرف، حقیقی شمال سے';
  }

  @override
  String get qiblaBySun => 'سورج کی مدد سے';

  @override
  String get qiblaRight => 'دائیں';

  @override
  String get qiblaLeft => 'بائیں';

  @override
  String qiblaSunTurn(String dir, int deg) {
    return 'سورج کی طرف رخ کریں، پھر قبلہ رخ ہونے کے لیے تقریباً ⁦$deg°⁩ ⁨$dir⁩ مڑیں۔';
  }

  @override
  String get qiblaSunDown =>
      'اس وقت سورج نظر نہیں آ رہا۔ ڈگریوں میں سمت یا قریبی مسجد کا محراب استعمال کریں۔';

  @override
  String get qiblaAroundYou => 'آپ کے اردگرد';

  @override
  String get qiblaMihrab => 'کسی بھی قریبی مسجد کا محراب قبلہ کی طرف ہوتا ہے۔';

  @override
  String get qiblaReading => 'کمپاس پڑھا جا رہا ہے…';

  @override
  String qiblaTurn(String dir, int deg) {
    return '$deg° ⁨$dir⁩ مڑیں';
  }

  @override
  String get qiblaYourHeading => 'آپ کا رخ';

  @override
  String get qiblaDeclination => 'مقناطیسی انحراف';

  @override
  String get qiblaFooter =>
      'قبلہ کی سمت حقیقی شمال سے ناپی جاتی ہے۔ فون کو سیدھا اور دھات و مقناطیس سے دور رکھیں۔';

  @override
  String get qiblaDirN => 'شمال';

  @override
  String get qiblaDirNE => 'شمال مشرق';

  @override
  String get qiblaDirE => 'مشرق';

  @override
  String get qiblaDirSE => 'جنوب مشرق';

  @override
  String get qiblaDirS => 'جنوب';

  @override
  String get qiblaDirSW => 'جنوب مغرب';

  @override
  String get qiblaDirW => 'مغرب';

  @override
  String get qiblaDirNW => 'شمال مغرب';

  @override
  String readerJuzLabel(String n) {
    return 'پارہ ⁨$n⁩';
  }

  @override
  String readerHizbLabel(String n) {
    return 'حزب ⁨$n⁩';
  }

  @override
  String readerHizbQuarter(String n) {
    return '¼ حزب ⁨$n⁩';
  }

  @override
  String readerHizbHalf(String n) {
    return '½ حزب ⁨$n⁩';
  }

  @override
  String readerHizbThreeQuarters(String n) {
    return '¾ حزب ⁨$n⁩';
  }

  @override
  String get readerPrevSura => 'پچھلی سورۃ';

  @override
  String get readerNextSura => 'اگلی سورۃ';

  @override
  String get readerMore => 'مزید';

  @override
  String get readerFontSize => 'فونٹ کا سائز';

  @override
  String readerCancelDownloadPct(String pct) {
    return 'ڈاؤن لوڈ منسوخ کریں (⁦$pct%⁩)';
  }

  @override
  String get readerSuraDownloaded => 'سورۃ ڈاؤن لوڈ ہو چکی';

  @override
  String get readerDownloadSura => 'سورۃ ڈاؤن لوڈ کریں';

  @override
  String get readerRecitationSettings => 'تلاوت کی سیٹنگز';

  @override
  String get readerPlayAyah => 'آیت چلائیں';

  @override
  String get readerPlayFromAyah => 'اس آیت سے چلائیں';

  @override
  String get readerTafsir => 'تفسیر';

  @override
  String get readerWordMeanings => 'الفاظ کے معانی';

  @override
  String get readerShareAyah => 'آیت شیئر کریں';

  @override
  String get readerAyahOptions => 'آیت کے اختیارات';

  @override
  String get readerSajdaMark => 'مقامِ سجدہ';

  @override
  String get audioAyahLoadFailed =>
      'آیت لوڈ نہیں ہو سکی۔ اپنا انٹرنیٹ کنکشن چیک کریں یا سورۃ ڈاؤن لوڈ کریں۔';

  @override
  String get prayerAutoLocation => 'خودکار لوکیشن';

  @override
  String get prayerAutoLocationOn => 'آپ کے ساتھ بدلتی ہے';

  @override
  String get prayerAutoLocationOff =>
      'اپنے شہروں میں سے ایک منتخب کریں، یا نیا شامل کریں';

  @override
  String get prayerAddCity => 'شہر شامل کریں';

  @override
  String get prayerRemoveCity => 'شہر ہٹائیں';

  @override
  String get readerModeTipTitle => 'پڑھنے کے تین طریقے';

  @override
  String get readerModeTipBody =>
      'یہ بٹن آیات کے کارڈز، مسلسل متن اور چھپے ہوئے مصحف کے صفحات کے درمیان تبدیل کرتا ہے۔';

  @override
  String get readerModeTipOk => 'سمجھ گیا';

  @override
  String get ramadanMode => 'رمضان موڈ';

  @override
  String get ramadanModeAuto => 'خودکار';

  @override
  String get ramadanModeOn => 'آن';

  @override
  String get ramadanModeOff => 'بند';

  @override
  String get ramadanModeHint =>
      'خودکار: ہجری تاریخ کے مطابق رمضان میں ظاہر ہوتا ہے۔ آن: کسی بھی وقت دیکھیں۔';

  @override
  String get ramadanKareem => 'رمضان کریم';

  @override
  String ramadanTodayDay(String day) {
    return 'رمضان کا $dayواں دن';
  }

  @override
  String ramadanStartsOn(String date) {
    return 'رمضان ⁨$date⁩ کو شروع ہوگا';
  }

  @override
  String get ramadanUntilIftar => 'افطار میں باقی';

  @override
  String get ramadanUntilImsak => 'سحری ختم ہونے میں باقی';

  @override
  String get ramadanImsak => 'امساک';

  @override
  String get ramadanIftar => 'افطار';

  @override
  String get ramadanIftarDuaTitle => 'افطار کی دعا';

  @override
  String get ramadanIftarDuaMeaning =>
      '“پیاس بجھ گئی، رگیں تر ہو گئیں، اور اگر اللہ نے چاہا تو اجر ثابت ہو گیا۔” (ابو داود)';

  @override
  String get ramadanKhatmaTitle => 'رمضان میں قرآن ختم کریں';

  @override
  String ramadanKhatmaPitch(String days, String pages) {
    return '⁨$days⁩ دن • روزانہ ⁨$pages⁩ صفحات';
  }

  @override
  String get ramadanKhatmaStart => 'شروع کریں';

  @override
  String get ramadanImsakiya => 'رمضان کا نظام الاوقات';

  @override
  String ramadanImsakiyaTitle(String year) {
    return 'رمضان ⁨$year⁩ ہجری کا نظام الاوقات';
  }

  @override
  String get ramadanNoLocation =>
      'امساک اور افطار کے اوقات دیکھنے کے لیے نماز کے اوقات والی اسکرین پر اپنی لوکیشن سیٹ کریں۔';

  @override
  String get ramadanOpenPrayer => 'نماز کے اوقات کھولیں';

  @override
  String get ramadanDayCol => 'دن';

  @override
  String get ramadanImsakBefore => 'فجر سے پہلے امساک';

  @override
  String get ramadanSuhoorAlert => 'سحری کی یاد دہانی';

  @override
  String ramadanSuhoorAlertHint(String m) {
    return 'امساک سے ⁨$m⁩ منٹ پہلے، صرف رمضان کے دنوں میں';
  }

  @override
  String get ramadanIftarAlert => 'افطار کی اطلاع';

  @override
  String get ramadanIftarAlertHint => 'مغرب کے وقت، صرف رمضان کے دنوں میں';

  @override
  String get ramadanSuhoorNotifTitle => 'سحری';

  @override
  String ramadanSuhoorNotifBody(String m) {
    return 'امساک میں ⁨$m⁩ منٹ باقی ہیں۔ سحری کھائیں، کیونکہ سحری میں برکت ہے۔';
  }

  @override
  String get ramadanIftarNotifTitle => 'افطار کا وقت ہو گیا';

  @override
  String get ramadanIftarNotifBody =>
      'پیاس بجھ گئی، رگیں تر ہو گئیں، اور اگر اللہ نے چاہا تو اجر ثابت ہو گیا۔';

  @override
  String get backupTitle => 'بیک اپ';

  @override
  String get backupHint =>
      'اپنے بک مارکس، ختم، حفظ، پڑھنے کا مقام اور سیٹنگز ایک فائل میں محفوظ کریں، تاکہ نئے فون پر یا ایپ دوبارہ انسٹال کرنے کے بعد واپس لا سکیں۔';

  @override
  String get backupExport => 'بیک اپ ایکسپورٹ کریں';

  @override
  String get backupExportHint =>
      'فائل کو Files، iCloud Drive یا Google Drive میں محفوظ کریں، یا خود کو بھیج دیں';

  @override
  String get backupRestore => 'فائل سے بحال کریں';

  @override
  String get backupRestoreHint =>
      'فائل کا ڈیٹا اس فون پر آپ کے موجودہ ڈیٹا کی جگہ لے لے گا';

  @override
  String get backupExportFailed => 'بیک اپ ایکسپورٹ نہیں ہو سکا۔';

  @override
  String get backupInvalid => 'یہ فائل اس ایپ کا بیک اپ نہیں ہے۔';

  @override
  String get backupTooNew =>
      'یہ بیک اپ ایپ کے نئے ورژن سے بنایا گیا ہے۔ ایپ اپ ڈیٹ کریں اور دوبارہ کوشش کریں۔';

  @override
  String get backupConfirmTitle => 'یہ بیک اپ بحال کریں؟';

  @override
  String backupConfirmBody(
      DateTime date, int bookmarks, int cards, int days, int settings) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '⁨$dateString⁩ کا بیک اپ\n\nبک مارکس: $bookmarks\nحفظ شدہ آیات: $cards\nتلاوت کے دن: $days\nسیٹنگز: $settings\n\nیہ اس فون پر آپ کے موجودہ ڈیٹا کی جگہ لے لے گا۔ اسے واپس نہیں کیا جا سکتا۔';
  }

  @override
  String get backupConfirmAction => 'بحال کریں';

  @override
  String get backupRestored => 'آپ کا ڈیٹا بحال ہو گیا۔';

  @override
  String get backupRestoreFailed =>
      'بحالی ناکام ہو گئی؛ آپ کا ڈیٹا تبدیل نہیں ہوا۔';

  @override
  String get homeQuickAzkar => 'اذکار';

  @override
  String get azkarTitle => 'اذکار';

  @override
  String get azkarMorning => 'صبح کے اذکار';

  @override
  String get azkarEvening => 'شام کے اذکار';

  @override
  String get azkarAfterPrayer => 'نماز کے بعد';

  @override
  String get azkarSleep => 'سونے سے پہلے';

  @override
  String azkarProgress(String done, String total) {
    return '⁨$total⁩ میں سے ⁨$done⁩';
  }

  @override
  String azkarRepeat(String count) {
    return 'تکرار: ⁨$count⁩';
  }

  @override
  String get azkarTapHint => 'ذکر گننے کے لیے اس پر ٹیپ کریں';

  @override
  String get azkarAllDone =>
      'اس حصے کے اذکار مکمل ہو گئے، اللہ آپ سے قبول فرمائے';

  @override
  String get azkarRemindersTitle => 'اذکار کی یاد دہانیاں';

  @override
  String get azkarMorningReminder => 'صبح کے اذکار کی یاد دہانی';

  @override
  String get azkarEveningReminder => 'شام کے اذکار کی یاد دہانی';

  @override
  String get azkarReminderTime => 'یاد دہانی کا وقت';

  @override
  String get azkarReminderBody =>
      'اذکار کا وقت ہو گیا: چند منٹ اللہ کے ذکر کے ساتھ';

  @override
  String get salawatReminder => 'درود شریف کی یاد دہانی';

  @override
  String get salawatHint =>
      'دن بھر نبی کریم ﷺ پر درود بھیجنے کی ایک نرم یاد دہانی';

  @override
  String get salawatEvery => 'ہر';

  @override
  String salawatMinutes(String n) {
    return '⁨$n⁩ منٹ';
  }

  @override
  String get salawatHour => '⁨1⁩ گھنٹہ';

  @override
  String get salawatTwoHours => '⁨2⁩ گھنٹے';

  @override
  String get salawatFrom => 'سے';

  @override
  String get salawatTo => 'تک';

  @override
  String get salawatSilent => 'فون خاموش ہو تب بھی آواز آئے';

  @override
  String get salawatSilentHint =>
      'الارم کی آواز استعمال ہوتی ہے، اس لیے خاموش موڈ میں بھی سنائی دے گی';

  @override
  String get salawatSilentChannel => 'درود شریف (خاموش موڈ میں بھی)';

  @override
  String get notifAzkarChannel => 'اذکار کی یاد دہانیاں';

  @override
  String get notifSalawatChannel => 'نبی کریم ﷺ پر درود';

  @override
  String get notifNewsChannel => 'مواقع اور خبریں';

  @override
  String get readerModeChoose => 'پڑھنے کا انداز';

  @override
  String get readerModeCards => 'آیات کے کارڈز';

  @override
  String get readerModeFlow => 'مسلسل متن';

  @override
  String get readerModeMushaf => 'مصحف کے صفحات';

  @override
  String get mushafOffline =>
      'یہ صفحہ لوڈ نہیں ہو سکا۔ مصحف کے صفحات پہلی بار ڈاؤن لوڈ ہوتے ہیں اور پھر محفوظ رہتے ہیں۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String mushafDownloadAll(String size) {
    return 'پورا مصحف ڈاؤن لوڈ کریں (⁨$size⁩)';
  }

  @override
  String mushafDelete(String size) {
    return 'محفوظ مصحف حذف کریں (⁨$size⁩)';
  }

  @override
  String get mushafDeleteTitle => 'مصحف کے محفوظ صفحات حذف کریں؟';

  @override
  String mushafDeleteBody(String size) {
    return '⁨$size⁩ حذف ہو جائے گا۔ پڑھتے وقت صفحات دوبارہ ڈاؤن لوڈ ہو جائیں گے۔';
  }

  @override
  String a11yAyah(String sura, String n) {
    return '⁨$sura⁩، آیت ⁨$n⁩';
  }

  @override
  String a11yAyahOptionsFor(String sura, String n) {
    return '⁨$sura⁩، آیت ⁨$n⁩ کے اختیارات';
  }

  @override
  String get a11yPlay => 'چلائیں';

  @override
  String get a11yPause => 'روکیں';

  @override
  String a11yRemaining(String n) {
    return 'باقی ⁨$n⁩';
  }

  @override
  String get a11yCount => 'گنیں';

  @override
  String get a11yCorrect => 'درست جواب';

  @override
  String get a11yWrong => 'غلط جواب';

  @override
  String reciteSetupTitle(String sura) {
    return '⁨$sura⁩ سنائیں';
  }

  @override
  String get reciteHowTitle => 'کیسے سنائیں گے؟';

  @override
  String get reciteModeMemoryTitle => 'یاد سے';

  @override
  String get reciteModeMemorySub => 'آپ پڑھیں، ہم لفظ بہ لفظ ساتھ چلیں گے';

  @override
  String get reciteModeTalqeenTitle => 'قاری کے پیچھے';

  @override
  String get reciteModeTalqeenSub => 'قاری پڑھے گا، آپ دہرائیں';

  @override
  String get reciteAyatTitle => 'آیات';

  @override
  String get reciteFromAyah => 'آیت سے';

  @override
  String get reciteToAyah => 'آیت تک';

  @override
  String get reciteWholeSura => 'پوری سورت';

  @override
  String reciteAyatRange(String from, String to) {
    return 'آیات $from–$to';
  }

  @override
  String get reciteRoundsTitle => 'کتنی بار؟';

  @override
  String reciteRounds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n بار',
      one: 'ایک بار',
    );
    return '$_temp0';
  }

  @override
  String get reciteMoreSettings => 'مزید ترتیبات';

  @override
  String get reciteGo => 'شروع کریں';

  @override
  String reciteLess(String label) {
    return '⁨$label⁩ کم کریں';
  }

  @override
  String reciteMore(String label) {
    return '⁨$label⁩ بڑھائیں';
  }

  @override
  String get reciteTypeNumber => 'نمبر لکھنے کے لیے ٹیپ کریں';

  @override
  String reciteAyahN(String n) {
    return 'آیت ⁨$n⁩';
  }

  @override
  String reciteRoundOf(String n, String total) {
    return '⁨$total⁩ میں سے ⁨$n⁩ واں دور';
  }

  @override
  String get hifzHeroTitle => 'آواز سے سنائیں';

  @override
  String get hifzHeroSub => 'سورت اور آیات چنیں، پھر شروع کریں';

  @override
  String get firstRunLocationTitle => 'آپ کے شہر کے اوقاتِ نماز';

  @override
  String get firstRunLocationBody =>
      'آپ کے شہر کے اوقاتِ نماز اور قبلہ کی سمت معلوم کرنے کے لیے ہمیں آپ کا مقام درکار ہے۔ آپ کا مقام کسی سے شیئر نہیں کیا جاتا۔';

  @override
  String get firstRunExactTitle => 'اذان بالکل وقت پر';

  @override
  String get firstRunExactBody =>
      'اذان ٹھیک اپنے منٹ پر ہو، اس کے لیے اگلے صفحے پر ایپ کو «الارم اور یاد دہانیاں» کی اجازت دیں۔';

  @override
  String get firstRunAllow => 'اجازت دیں';

  @override
  String get firstRunSkip => 'چھوڑ دیں';

  @override
  String get notifPromptTitle => 'اطلاعات بند ہیں';

  @override
  String get notifPromptBody =>
      'اطلاعات بند ہوں تو اذان، درود اور اذکار کی یاد دہانیاں آپ تک نہیں پہنچ سکتیں۔ وقت پر پانے کے لیے ترتیبات میں انہیں آن کریں۔';

  @override
  String get notifPromptOpen => 'ترتیبات کھولیں';

  @override
  String get notifPromptLater => 'بعد میں یاد دلائیں';

  @override
  String get notifPromptNever => 'دوبارہ یاد نہ دلائیں';

  @override
  String get readerGoTo => 'پارہ یا صفحے پر جائیں';

  @override
  String get goToJuzTab => 'پارے';

  @override
  String get goToHizbTab => 'احزاب';

  @override
  String get goToPageTab => 'صفحہ';

  @override
  String get goToPageHint => 'صفحہ نمبر، ⁨1⁩ سے ⁨604⁩';

  @override
  String get goToOpen => 'کھولیں';

  @override
  String get tafsirDownload => 'پوری تفسیر آف لائن پڑھنے کے لیے ڈاؤن لوڈ کریں';

  @override
  String get tafsirDownloaded => 'آف لائن دستیاب';

  @override
  String tafsirDownloading(String pct) {
    return 'ڈاؤن لوڈ ہو رہی ہے ⁦$pct%⁩ — منسوخ کرنے کے لیے ٹیپ کریں';
  }

  @override
  String get hifzRecite => 'سنائیں';

  @override
  String get hifzListeningTap => 'سن رہا ہوں… ختم ہونے پر ٹیپ کریں';

  @override
  String hifzHeardScore(String ok, String total) {
    return '⁨$total⁩ میں سے ⁨$ok⁩ الفاظ درست — تجویز کردہ درجہ نشان زد ہے';
  }

  @override
  String get azkarWaking => 'جاگنے کے اذکار';

  @override
  String get azkarHome => 'گھر سے نکلنا اور داخل ہونا';

  @override
  String get azkarFood => 'کھانے کے اذکار';

  @override
  String get azkarTravel => 'سفر کے اذکار';

  @override
  String get azkarIstikhara => 'دعائے استخارہ';

  @override
  String get azkarRuqyah => 'شرعی رقیہ';

  @override
  String get azkarAfterPrayerReminder => 'نماز کے بعد کے اذکار کی یاد دہانی';

  @override
  String get azkarAfterPrayerReminderHint => 'ہر اذان کے دس منٹ بعد';

  @override
  String get azkarAfterPrayerBody => 'نماز کے بعد کے اذکار نہ بھولیں';

  @override
  String get seerahArabicOnly =>
      'یہ لائبریری فی الحال عربی میں ہے؛ ترجمے تیار ہو رہے ہیں۔';

  @override
  String widgetWird(String from, String to) {
    return 'آج کا ورد: صفحہ ⁨$from⁩ - ⁨$to⁩';
  }

  @override
  String get statsWeekGoal => 'ہفتہ وار ہدف';

  @override
  String get statsWeekGoalSet =>
      'ہر ہفتے کتنی آیات پڑھنی ہیں، مقرر کرنے کے لیے ٹیپ کریں';

  @override
  String statsWeekGoalProgress(String done, String goal) {
    return 'پچھلے ⁨7⁩ دنوں میں ⁨$goal⁩ میں سے ⁨$done⁩ آیات';
  }

  @override
  String get statsGoalOff => 'کوئی ہدف نہیں';

  @override
  String get statsHifzSettled => 'حفظ میں پختہ آیات';

  @override
  String get statsListening => 'سننے کا وقت';

  @override
  String statsHoursMinutes(String h, String m) {
    return '⁨$h⁩ گھنٹے ⁨$m⁩ منٹ';
  }
}
