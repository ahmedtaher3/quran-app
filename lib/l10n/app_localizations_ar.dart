// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String tafsirGrouped(String keys) {
    return 'تفسير هذه الآية مذكور ضمن تفسير الآيات: ⁨$keys⁩';
  }

  @override
  String get tafsirNone => 'لا يوجد تفسير متاح حالياً';

  @override
  String tafsirAyah(int n) {
    return 'آية ⁨$n⁩';
  }

  @override
  String tafsirOf(String name) {
    return 'تفسير ⁨$name⁩';
  }

  @override
  String get tafsirSmaller => 'تصغير الخط';

  @override
  String get tafsirBigger => 'تكبير الخط';

  @override
  String get tafsirLoadFailed =>
      'تعذّر تحميل التفسير، تحقق من الاتصال بالإنترنت';

  @override
  String get tafsirRetry => 'إعادة المحاولة';

  @override
  String get tafsirCopy => 'نسخ';

  @override
  String get tafsirCopied => 'تم النسخ';

  @override
  String get translationTitle => 'الترجمة';

  @override
  String get translationOffline => 'الترجمة تحتاج اتصالًا بالإنترنت أول مرة';

  @override
  String get wordsTitle => 'مفردات الآية';

  @override
  String get wordsHint => 'اضغط على الكلمة لسماعها ومعرفة معناها';

  @override
  String get wordsSpecial => 'مفردة مميزة';

  @override
  String get wordsGotIt => 'تم استيعاب المعنى';

  @override
  String get wordsClose => 'إغلاق';

  @override
  String get wordsMeaning => 'المعنى';

  @override
  String get widgetNext => 'الصلاة القادمة';

  @override
  String get widgetIn => 'بعد';

  @override
  String get widgetOpenApp => 'افتح التطبيق لتحديث المواقيت';

  @override
  String get widgetPrayerNames => 'الفجر,الظهر,العصر,المغرب,العشاء';

  @override
  String get appTitle => 'طريق القرآن';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageDevice => 'لغة الجهاز';

  @override
  String get audioChannelName => 'تلاوة القرآن';

  @override
  String get khatmaTitle => 'الختمة والقراءة اليومية';

  @override
  String get khatmaReminderTitle => 'ختمتك اليوم';

  @override
  String khatmaReminderBody(int n) {
    return 'حان وقت قراءة اليوم من ختمتك، ⁨$n⁩ صفحات تنتظرك';
  }

  @override
  String get khatmaFinishedTitle => 'مبارك! أتممت الختمة';

  @override
  String get khatmaFinishedDua =>
      'اللهم ارحمني بالقرآن واجعله لي إمامًا ونورًا وهدى ورحمة';

  @override
  String get khatmaAmeen => 'آمين';

  @override
  String get khatmaCancel => 'إلغاء الختمة';

  @override
  String get khatmaCancelConfirm =>
      'سيتم حذف تقدمك في هذه الختمة. هل أنت متأكد؟';

  @override
  String get khatmaGoBack => 'تراجع';

  @override
  String get khatmaReminderTime => 'وقت التذكير';

  @override
  String get khatmaChangeReminderTime => 'تغيير وقت التذكير';

  @override
  String get khatmaReminderOff => 'إيقاف التذكير';

  @override
  String khatmaBehind(int n) {
    return 'متأخر ⁨$n⁩ صفحة عن الخطة';
  }

  @override
  String khatmaAhead(int n) {
    return 'متقدم ⁨$n⁩ صفحة عن الخطة';
  }

  @override
  String get khatmaOnTrack => 'على الخطة تمامًا';

  @override
  String khatmaInDays(int n) {
    return 'ختمة في ⁨$n⁩ يوم';
  }

  @override
  String khatmaDayOf(int day, int total) {
    return 'اليوم ⁨$day⁩ من ⁨$total⁩';
  }

  @override
  String khatmaPagesOf(int done, int total) {
    return '⁨$done⁩ من ⁨$total⁩ صفحة';
  }

  @override
  String khatmaDaysLeft(int n) {
    return 'متبقي ⁨$n⁩ يوم';
  }

  @override
  String get khatmaNextWird => 'القراءة القادمة';

  @override
  String get khatmaTodayWird => 'قراءة اليوم';

  @override
  String khatmaPageRange(int from, int to) {
    return 'صفحة ⁨$from⁩ - ⁨$to⁩';
  }

  @override
  String get khatmaDoneToday => 'أنجزت قراءة اليوم، بارك الله فيك';

  @override
  String get khatmaFrom => 'من';

  @override
  String get khatmaTo => 'إلى';

  @override
  String khatmaEdgeAyah(String sura, int n) {
    return '⁨$sura⁩ • آية ⁨$n⁩';
  }

  @override
  String get khatmaStartReading => 'ابدأ القراءة';

  @override
  String get khatmaCompleteWird => 'أتممت قراءة اليوم';

  @override
  String get khatmaNoReminder => 'بدون تذكير يومي';

  @override
  String khatmaReminderAt(String time) {
    return 'تذكير يومي الساعة ⁨$time⁩';
  }

  @override
  String khatmaCompletedCount(int n) {
    return 'ختمات مكتملة: ⁨$n⁩';
  }

  @override
  String get khatmaStartNew => 'ابدأ ختمة جديدة';

  @override
  String get khatmaSetupHint => 'اختر المدة، وسنقسم لك المصحف على قراءة يومية';

  @override
  String khatmaCompletedBefore(int n) {
    return 'أتممت ⁨$n⁩ ختمة من قبل';
  }

  @override
  String khatmaDays(int n) {
    return '⁨$n⁩ يوم';
  }

  @override
  String khatmaPagesPerDay(int n) {
    return '⁨$n⁩ صفحة يوميًا تقريبًا';
  }

  @override
  String get khatmaDailyReminder => 'تذكير يومي';

  @override
  String get khatmaChangeTime => 'تغيير الوقت';

  @override
  String get khatmaStart => 'ابدأ الختمة';

  @override
  String get khatmaOpen => 'مفتوحة';

  @override
  String get khatmaOpenTitle => 'ختمة مفتوحة';

  @override
  String get khatmaOpenHint =>
      'اقرأ على راحتك من غير موعد نهائي، ونحفظ لك مكانك';

  @override
  String get khatmaReminderBodyOpen => 'ختمتك تنتظرك';

  @override
  String khatmaFromPage(int n) {
    return 'من صفحة ⁨$n⁩';
  }

  @override
  String get hijriTitle => 'التقويم الهجري';

  @override
  String get hijriToday => 'اليوم';

  @override
  String hijriDate(int day, String month, int year) {
    return '⁨$day⁩ ⁨$month⁩ ⁨$year⁩ هـ';
  }

  @override
  String hijriGregorianDate(String date) {
    return '⁨$date⁩ م';
  }

  @override
  String get hijriMonth1 => 'محرم';

  @override
  String get hijriMonth2 => 'صفر';

  @override
  String get hijriMonth3 => 'ربيع الأول';

  @override
  String get hijriMonth4 => 'ربيع الآخر';

  @override
  String get hijriMonth5 => 'جمادى الأولى';

  @override
  String get hijriMonth6 => 'جمادى الآخرة';

  @override
  String get hijriMonth7 => 'رجب';

  @override
  String get hijriMonth8 => 'شعبان';

  @override
  String get hijriMonth9 => 'رمضان';

  @override
  String get hijriMonth10 => 'شوال';

  @override
  String get hijriMonth11 => 'ذو القعدة';

  @override
  String get hijriMonth12 => 'ذو الحجة';

  @override
  String get hijriGregorianMonth1 => 'يناير';

  @override
  String get hijriGregorianMonth2 => 'فبراير';

  @override
  String get hijriGregorianMonth3 => 'مارس';

  @override
  String get hijriGregorianMonth4 => 'أبريل';

  @override
  String get hijriGregorianMonth5 => 'مايو';

  @override
  String get hijriGregorianMonth6 => 'يونيو';

  @override
  String get hijriGregorianMonth7 => 'يوليو';

  @override
  String get hijriGregorianMonth8 => 'أغسطس';

  @override
  String get hijriGregorianMonth9 => 'سبتمبر';

  @override
  String get hijriGregorianMonth10 => 'أكتوبر';

  @override
  String get hijriGregorianMonth11 => 'نوفمبر';

  @override
  String get hijriGregorianMonth12 => 'ديسمبر';

  @override
  String get hijriWeekday1 => 'الإثنين';

  @override
  String get hijriWeekday2 => 'الثلاثاء';

  @override
  String get hijriWeekday3 => 'الأربعاء';

  @override
  String get hijriWeekday4 => 'الخميس';

  @override
  String get hijriWeekday5 => 'الجمعة';

  @override
  String get hijriWeekday6 => 'السبت';

  @override
  String get hijriWeekday7 => 'الأحد';

  @override
  String get hijriShortSat => 'سبت';

  @override
  String get hijriShortSun => 'أحد';

  @override
  String get hijriShortMon => 'إثنين';

  @override
  String get hijriShortTue => 'ثلاثاء';

  @override
  String get hijriShortWed => 'أربعاء';

  @override
  String get hijriShortThu => 'خميس';

  @override
  String get hijriShortFri => 'جمعة';

  @override
  String get hijriOccasionNewYear => 'رأس السنة الهجرية';

  @override
  String get hijriOccasionAshura => 'يوم عاشوراء';

  @override
  String get hijriOccasionMawlid => 'المولد النبوي';

  @override
  String get hijriOccasionIsraMiraj => 'الإسراء والمعراج';

  @override
  String get hijriOccasionMidShaban => 'ليلة النصف من شعبان';

  @override
  String get hijriOccasionRamadanStart => 'أول رمضان';

  @override
  String get hijriOccasionQadr => 'ليلة القدر (المرجّحة)';

  @override
  String get hijriOccasionFitr => 'عيد الفطر';

  @override
  String get hijriOccasionArafah => 'يوم عرفة';

  @override
  String get hijriOccasionAdha => 'عيد الأضحى';

  @override
  String get prayerFajr => 'الفجر';

  @override
  String get prayerSunrise => 'الشروق';

  @override
  String get prayerDhuhr => 'الظهر';

  @override
  String get prayerAsr => 'العصر';

  @override
  String get prayerMaghrib => 'المغرب';

  @override
  String get prayerIsha => 'العشاء';

  @override
  String get prayerMethodEgyptian => 'الهيئة المصرية العامة للمساحة';

  @override
  String get prayerMethodUmmAlQura => 'أم القرى (مكة)';

  @override
  String get prayerMethodMwl => 'رابطة العالم الإسلامي';

  @override
  String get prayerMethodSingapore => 'سنغافورة وماليزيا وإندونيسيا';

  @override
  String get prayerMethodKarachi => 'جامعة العلوم الإسلامية بكراتشي';

  @override
  String get prayerMethodDubai => 'دبي';

  @override
  String get prayerMethodKuwait => 'الكويت';

  @override
  String get prayerMethodQatar => 'قطر';

  @override
  String get prayerMethodTurkey => 'تركيا';

  @override
  String get prayerMethodNorthAmerica => 'أمريكا الشمالية';

  @override
  String get prayerLocationOff => 'خدمة الموقع مغلقة، فعّلها من إعدادات الجهاز';

  @override
  String get prayerLocationPermission =>
      'نحتاج إذن الموقع لحساب مواقيت الصلاة واتجاه القبلة';

  @override
  String get prayerLocationFailed => 'تعذّر تحديد موقعك الآن، حاول مرة أخرى';

  @override
  String prayerSoonTitle(String prayer) {
    return 'باقي ⁨5⁩ دقائق على صلاة ⁨$prayer⁩';
  }

  @override
  String get prayerSoonBody => 'استعد للصلاة وتوضأ';

  @override
  String prayerNowTitle(String prayer) {
    return 'حان الآن موعد صلاة ⁨$prayer⁩';
  }

  @override
  String get prayerNowBody => 'حيّ على الصلاة، حيّ على الفلاح';

  @override
  String get prayerTitle => 'مواقيت الصلاة';

  @override
  String get prayerUpdateLocation => 'تحديث الموقع';

  @override
  String get prayerTabTimes => 'المواقيت';

  @override
  String get prayerTabQibla => 'القبلة';

  @override
  String get prayerLocating => 'جاري تحديد موقعك…';

  @override
  String get prayerTryAgain => 'حاول مرة أخرى';

  @override
  String get prayerNotifySwitch => 'تنبيه قبل الصلاة بخمس دقائق وعند دخولها';

  @override
  String get prayerTryNotification => 'جرّب شكل الإشعار';

  @override
  String get prayerCalcMethod => 'طريقة الحساب';

  @override
  String get prayerHanafiAsr => 'العصر على المذهب الحنفي';

  @override
  String get prayerQiblaAligned => 'أنت في اتجاه القبلة ✓';

  @override
  String get prayerQiblaTurn => 'أدر الهاتف حتى يشير السهم إلى الكعبة';

  @override
  String prayerNoCompass(String deg) {
    return 'البوصلة غير متاحة على هذا الجهاز، اتجاه القبلة ⁦$deg°⁩ من الشمال';
  }

  @override
  String prayerQiblaBearing(String deg) {
    return 'اتجاه القبلة: ⁦$deg°⁩ من الشمال الجغرافي';
  }

  @override
  String prayerHeading(String deg) {
    return 'اتجاه الهاتف: ⁦$deg°⁩';
  }

  @override
  String get prayerCalibrate =>
      'للدقة: ابعد الهاتف عن المعادن والمغناطيس، وحرّكه على شكل رقم ⁨8⁩ لمعايرة البوصلة';

  @override
  String get prayerDialNorth => 'ش';

  @override
  String get prayerDialEast => 'ق';

  @override
  String get prayerDialSouth => 'ج';

  @override
  String get prayerDialWest => 'غ';

  @override
  String prayerNext(String prayer) {
    return 'الصلاة القادمة: ⁨$prayer⁩';
  }

  @override
  String get prayerRowNoLocation => 'حدّد موقعك لمواقيت الصلاة واتجاه القبلة';

  @override
  String get prayerRowNoLocationHint =>
      'اضغط هنا لاستخدام موقعك أو اختيار مدينتك';

  @override
  String get prayerRowRefresh => 'تحديث الموقع والمواقيت';

  @override
  String get notifChannelDaily => 'تذكيرات يومية';

  @override
  String get notifChannelPrayer => 'مواقيت الصلاة';

  @override
  String get notifChannelDailyAyah => 'آية اليوم';

  @override
  String dailyAyahTitle(String sura, int n) {
    return 'آية اليوم • ⁨$sura⁩ ⁨$n⁩';
  }

  @override
  String audioVerseTitle(String sura, String ayah) {
    return '⁨$sura⁩ - آية ⁨$ayah⁩';
  }

  @override
  String audioSuraNumber(String n) {
    return 'سورة ⁨$n⁩';
  }

  @override
  String get audioReciterAlafasy => 'مشاري العفاسي';

  @override
  String get audioReciterAbdulBasitMurattal => 'عبد الباسط (مرتل)';

  @override
  String get audioReciterHusary => 'محمود خليل الحصري';

  @override
  String get audioReciterHusaryMujawwad => 'الحصري (مجود)';

  @override
  String get audioReciterMinshawi => 'محمد صديق المنشاوي';

  @override
  String get audioReciterMinshawiMujawwad => 'المنشاوي (مجود)';

  @override
  String get audioReciterSudais => 'عبد الرحمن السديس';

  @override
  String get audioReciterShuraim => 'سعود الشريم';

  @override
  String get audioReciterMuaiqly => 'ماهر المعيقلي';

  @override
  String get audioReciterShatri => 'أبو بكر الشاطري';

  @override
  String get audioReciterAjamy => 'أحمد العجمي';

  @override
  String get audioReciterHudhaify => 'علي الحذيفي';

  @override
  String get audioReciterAyyoub => 'محمد أيوب';

  @override
  String get audioReciterJibreel => 'محمد جبريل';

  @override
  String get audioReciterBasfar => 'عبد الله بصفر';

  @override
  String get audioReciterRifai => 'هاني الرفاعي';

  @override
  String get audioReciterHusaryTeacher => 'الحصري (المعلّم)';

  @override
  String get audioReciterMinshawiKids => 'المنشاوي (المعلّم مع الأطفال)';

  @override
  String get audioReciterSowaid => 'أيمن سويد (تعليمي)';

  @override
  String get playerDefaultTitle => 'ترتيل الآية الكريمة';

  @override
  String get playerSpeed => 'سرعة التلاوة';

  @override
  String get playerRepeatEach => 'تكرار كل آية';

  @override
  String playerTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n مرات',
      many: '$n مرات',
      few: '$n مرات',
      two: '$n مرات',
      one: 'مرة',
      zero: '$n مرات',
    );
    return '$_temp0';
  }

  @override
  String get playerLoopRange => 'تكرار المقطع كاملًا';

  @override
  String get playerLoopRangeHint => 'إعادة التشغيل من البداية عند الانتهاء';

  @override
  String get playerReciter => 'القارئ';

  @override
  String get playerDownloadsHint => 'استمع بدون إنترنت';

  @override
  String get playerPlaySequential => 'تشغيل متتابع من هذه الآية';

  @override
  String get playerPrevious => 'الآية السابقة';

  @override
  String get playerNext => 'الآية التالية';

  @override
  String get downloadsTitle => 'التنزيلات';

  @override
  String downloadsFailedSura(String sura) {
    return 'تعذّر تحميل ⁨$sura⁩، تحقق من الإنترنت';
  }

  @override
  String get downloadsFailed => 'تعذّر التحميل، تحقق من الإنترنت';

  @override
  String get downloadsDeleteAllTitle => 'حذف كل التنزيلات';

  @override
  String downloadsDeleteAllBody(String size) {
    return 'سيتم حذف ⁨$size⁩ من الملفات الصوتية.';
  }

  @override
  String get downloadsKeep => 'تراجع';

  @override
  String get downloadsDelete => 'حذف';

  @override
  String get downloadsDeleteAll => 'حذف الكل';

  @override
  String downloadsReciter(String name) {
    return 'القارئ: ⁨$name⁩';
  }

  @override
  String downloadsUsedSpace(String size) {
    return 'المساحة المستخدمة: ⁨$size⁩';
  }

  @override
  String get downloadsCancel => 'إلغاء';

  @override
  String get downloadsDownload => 'تحميل';

  @override
  String get downloadsComplete => 'محمّلة بالكامل';

  @override
  String downloadsPartial(String done, String total) {
    return '⁨$done⁩ من ⁨$total⁩ آية';
  }

  @override
  String downloadsAyahs(String n) {
    return '⁨$n⁩ آية';
  }

  @override
  String get downloadsCancelSura => 'إلغاء التحميل';

  @override
  String get downloadsSuraOffline => 'تحميل السورة للاستماع بدون إنترنت';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsMode => 'الوضع';

  @override
  String get settingsThemeSystem => 'تلقائي';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'ليلي';

  @override
  String get settingsThemeSepia => 'ورقي';

  @override
  String get settingsQuranFont => 'خط المصحف';

  @override
  String get settingsWordSpacing => 'المسافة بين الكلمات';

  @override
  String settingsFontSize(String size) {
    return 'حجم الخط: ⁨$size⁩';
  }

  @override
  String get settingsFontHafs => 'حفص';

  @override
  String get settingsFontMajeed => 'المجيد';

  @override
  String get settingsFontNabi => 'نبي';

  @override
  String loadingPreparing(String percent) {
    return 'جاري تهيئة المصحف الشريف... ⁦$percent%⁩';
  }

  @override
  String get loadingNow => 'يتم التحميل الآن';

  @override
  String get reciteTitle => 'التسميع بالصوت';

  @override
  String get reciteModeMemory => 'تسميع من الحفظ';

  @override
  String get reciteModeTalqeen => 'تلقين';

  @override
  String get reciteTalqeenDesc =>
      'يقرأ القارئ الآية، ثم يكررها الطفل. إن أخطأ أو تأخر تُعاد الآية';

  @override
  String get reciteMemoryDesc =>
      'يقرأ الطفل من حفظه، وتظهر الكلمات كلما قرأها صحيحة';

  @override
  String reciteStartFromAyah(int n) {
    return 'ابدأ من الآية ⁨$n⁩';
  }

  @override
  String get reciteHelp => 'ذكّرني بالكلمة إذا توقفت';

  @override
  String get reciteHelpDesc =>
      'لو توقّف القارئ، يُنطق له الكلمة التالية ليكمل وحده';

  @override
  String get reciteReciter => 'القارئ';

  @override
  String get reciteTalqeenDelayPrompt => 'تُعاد الآية إن لم يبدأ الطفل خلال:';

  @override
  String get reciteHelpDelayPrompt => 'بعد كم ثانية من التوقف؟';

  @override
  String reciteSeconds(int n) {
    return '⁨$n⁩ ثوان';
  }

  @override
  String get reciteLenient => 'اقبل النطق غير الواضح (للأطفال)';

  @override
  String get reciteLenientDesc => 'للأطفال أو النطق غير الواضح';

  @override
  String get reciteStart => 'ابدأ التسميع';

  @override
  String get reciteSearchHint => 'ابحث باسم السورة أو رقمها';

  @override
  String get reciteNoSura => 'لا توجد سورة بهذا الاسم';

  @override
  String reciteAyahCount(int n) {
    return '⁨$n⁩ آية';
  }

  @override
  String get reciteListenError =>
      'تعذّر الاستماع، اضغط الميكروفون وحاول مرة أخرى';

  @override
  String get reciteSpeechUnavailable =>
      'التعرّف على الصوت غير متاح على هذا الجهاز';

  @override
  String get reciteFinished => 'أتممت التسميع';

  @override
  String reciteAccuracy(int pct) {
    return 'دقة التلاوة: ⁦$pct%⁩';
  }

  @override
  String reciteHelpedWords(int n) {
    return 'ساعدتك في ⁨$n⁩ كلمة';
  }

  @override
  String get reciteOk => 'تم';

  @override
  String get reciteShowText => 'إظهار النص';

  @override
  String get reciteHideText => 'إخفاء النص';

  @override
  String reciteAyahOf(String n, int total) {
    return 'الآية ⁨$n⁩ من ⁨$total⁩';
  }

  @override
  String get reciteSkipAyah => 'تخطي الآية';

  @override
  String talqeenTitle(String sura) {
    return 'تلقين • ⁨$sura⁩';
  }

  @override
  String get talqeenListening => 'أستمع…';

  @override
  String get talqeenChecking => 'أراجع قراءتك…';

  @override
  String get talqeenCloudUnreachable => 'تعذّر الاتصال بخدمة التعرّف على الصوت';

  @override
  String get talqeenCloudFallback =>
      'تعذّرت الخدمة السحابية، أستخدم تعرّف الجهاز';

  @override
  String get talqeenFinished => 'أحسنت! أتممت التلقين';

  @override
  String get talqeenFirstTry => 'قرأت كل الآيات من أول مرة';

  @override
  String talqeenRepeats(int n) {
    return 'أُعيدت الآيات ⁨$n⁩ مرة حتى أتقنتها';
  }

  @override
  String talqeenHeard(String text) {
    return 'سمعت: ⁨$text⁩';
  }

  @override
  String talqeenMic(String note) {
    return 'الميكروفون: ⁨$note⁩';
  }

  @override
  String get talqeenIdle => 'اضغط ابدأ ليقرأ القارئ الآية';

  @override
  String get talqeenQari => 'استمع للقارئ…';

  @override
  String get talqeenYourTurn => 'دورك! اقرأ الآية';

  @override
  String get talqeenWellDone => 'أحسنت!';

  @override
  String get talqeenRetry => 'لنسمعها مرة أخرى';

  @override
  String get talqeenReplay => 'أعِد';

  @override
  String get talqeenNext => 'التالية';

  @override
  String get hifzTitle => 'الحفظ والمراجعة';

  @override
  String hifzAdded(int n, String sura) {
    return 'أُضيفت ⁨$n⁩ آية من ⁨$sura⁩ للمراجعة';
  }

  @override
  String get hifzAdd => 'إضافة للحفظ';

  @override
  String get hifzMine => 'محفوظاتي';

  @override
  String hifzDueToday(int n) {
    return '⁨$n⁩ آية للمراجعة اليوم';
  }

  @override
  String get hifzNoneDue => 'لا توجد مراجعة مستحقة اليوم';

  @override
  String get hifzSrsTip => 'التكرار المتباعد يثبّت الحفظ بأقل جهد';

  @override
  String get hifzAddTip => 'أضف سورة أو مقطعًا لتبدأ الحفظ';

  @override
  String get hifzStartReview => 'ابدأ المراجعة';

  @override
  String get hifzEmpty => 'لم تضف أي محفوظات بعد';

  @override
  String hifzProgress(int count, int total) {
    return '⁨$count⁩ من ⁨$total⁩ آية';
  }

  @override
  String get hifzRemove => 'إزالة من المحفوظات';

  @override
  String get hifzSearchSura => 'ابحث عن سورة';

  @override
  String hifzRange(int from, int to) {
    return 'من الآية ⁨$from⁩ إلى الآية ⁨$to⁩';
  }

  @override
  String hifzAddCount(int n) {
    return 'إضافة ⁨$n⁩ آية';
  }

  @override
  String get hifzReviewDone => 'أحسنت! انتهت المراجعة';

  @override
  String hifzReviewSummary(int n, int again) {
    String _temp0 = intl.Intl.pluralLogic(
      again,
      locale: localeName,
      other: 'راجعت $n آية، وأعدت $again منها',
      zero: 'راجعت $n آية',
    );
    return '$_temp0';
  }

  @override
  String hifzCounter(int n, int total) {
    return '⁨$n⁩ من ⁨$total⁩';
  }

  @override
  String hifzVerseRef(String sura, String n) {
    return '⁨$sura⁩ • آية ⁨$n⁩';
  }

  @override
  String get hifzRecallPrompt => 'اقرأ الآية من حفظك';

  @override
  String get hifzNextAyahPrompt => 'ما الآية التالية؟';

  @override
  String get hifzHint => 'تلميح';

  @override
  String get hifzReveal => 'إظهار الآية';

  @override
  String get hifzListen => 'استمع للتصحيح';

  @override
  String get hifzGradeAgain => 'نسيت';

  @override
  String get hifzGradeHard => 'صعب';

  @override
  String get hifzGradeGood => 'جيد';

  @override
  String get hifzGradeEasy => 'سهل';

  @override
  String get quizTitle => 'اختبر حفظك';

  @override
  String get quizNotEnough => 'لا توجد آيات كافية لاختبار، اختر نطاقًا أكبر';

  @override
  String get quizIntro => '⁨10⁩ أسئلة: أكمل الآية، الآية التالية، ومن أي سورة';

  @override
  String quizBest(int n) {
    return 'أفضل نتيجة: ⁨$n⁩ من ⁨10⁩';
  }

  @override
  String get quizFromMine => 'من محفوظاتي';

  @override
  String get quizFromMineDesc => 'أسئلة من الآيات التي تحفظها';

  @override
  String get quizOneSura => 'سورة محددة';

  @override
  String get quizOneSuraDesc => 'اختر سورة واختبر نفسك';

  @override
  String get quizJuzAmma => 'جزء عمّ';

  @override
  String get quizJuzAmmaDesc => 'السور من النبأ إلى الناس';

  @override
  String get quizWhole => 'القرآن كاملًا';

  @override
  String get quizWholeDesc => 'تحدٍّ من كل المصحف';

  @override
  String get quizCompleteAyah => 'أكمل الآية';

  @override
  String get quizWhichSura => 'من أي سورة هذه الآية؟';

  @override
  String get quizPerfect => 'ممتاز! 🌟';

  @override
  String get quizOver => 'انتهى الاختبار';

  @override
  String quizScore(int score, int total) {
    return 'نتيجتك: ⁨$score⁩ من ⁨$total⁩';
  }

  @override
  String quizRoundTitle(String title, int n, int total) {
    return '⁨$title⁩ • ⁨$n⁩ من ⁨$total⁩';
  }

  @override
  String get quizNextQuestion => 'السؤال التالي';

  @override
  String get quizResult => 'النتيجة';

  @override
  String quizSuraFallback(int n) {
    return 'سورة ⁨$n⁩';
  }

  @override
  String get statsTitle => 'إحصائياتي';

  @override
  String get statsTodayVerses => 'آيات اليوم';

  @override
  String get statsLongest => 'أطول سلسلة';

  @override
  String statsDays(int n) {
    return '⁨$n⁩ يوم';
  }

  @override
  String get statsVersesRead => 'آيات مقروءة';

  @override
  String get statsOfMushaf => 'من المصحف';

  @override
  String get statsLast7Days => 'آخر ⁨7⁩ أيام';

  @override
  String get statsAchievements => 'الإنجازات';

  @override
  String get statsStreakStart => 'ابدأ سلسلتك اليوم بقراءة آية';

  @override
  String get statsStreakActive => 'سلسلة متواصلة، أحسنت!';

  @override
  String get statsStreakKeep => 'اقرأ اليوم لتحافظ على سلسلتك';

  @override
  String get statsAchFirst => 'البداية';

  @override
  String get statsAchFirstHint => 'اقرأ أول آية';

  @override
  String get statsAchWeek => 'أسبوع متواصل';

  @override
  String get statsAchWeekHint => '⁨7⁩ أيام متتالية';

  @override
  String get statsAchMonth => 'شهر متواصل';

  @override
  String get statsAchMonthHint => '⁨30⁩ يومًا متتالية';

  @override
  String get statsAchThousand => 'ألف آية';

  @override
  String get statsAchThousandHint => 'اقرأ ⁨1000⁩ آية';

  @override
  String get statsAchAllSuras => 'جميع السور';

  @override
  String get statsAchAllSurasHint => 'اقرأ من كل السور الـ114';

  @override
  String get statsAchKhatma => 'الختمة الأولى';

  @override
  String get statsAchKhatmaHint => 'أتمّ ختمة كاملة';

  @override
  String get homeHijriCalendar => 'التقويم الهجري';

  @override
  String get homeAppearance => 'الإعدادات';

  @override
  String get homeSearchHint => 'ابحث في السور والآيات...';

  @override
  String get homeSuraIndex => 'فهرس السور';

  @override
  String homeGregorianDate(String date) {
    return '⁨$date⁩ م';
  }

  @override
  String homeSuraNumber(int n) {
    return 'سورة رقم ⁨$n⁩';
  }

  @override
  String get homeContinueReading => 'متابعة القراءة';

  @override
  String homeLastReadAyah(int n) {
    return 'الآية ⁨$n⁩';
  }

  @override
  String get homeContinue => 'استمر';

  @override
  String get homeDailyAyahTime => 'وقت إشعار آية اليوم';

  @override
  String homeDailyAyahScheduled(String time) {
    return 'ستصلك آية كل يوم الساعة ⁨$time⁩';
  }

  @override
  String get homeDailyAyah => 'آية اليوم';

  @override
  String get homeDailyAyahOff => 'إيقاف الإشعار اليومي';

  @override
  String get homeDailyAyahOn => 'إشعار يومي';

  @override
  String get homeQuickPrayer => 'الصلاة';

  @override
  String get homeQuickQibla => 'القبلة';

  @override
  String get homeQuickKhatma => 'الختمة';

  @override
  String get homeQuickHifz => 'الحفظ';

  @override
  String get homeQuickQuiz => 'اختبار';

  @override
  String get homeQuickRecite => 'تسميع';

  @override
  String get homeQuickStats => 'إحصائياتي';

  @override
  String get homeQuickDownloads => 'التنزيلات';

  @override
  String get homeQuickLibrary => 'المكتبة';

  @override
  String get homeQuickAccess => 'الوصول السريع';

  @override
  String get homeStartReading => 'ابدأ القراءة';

  @override
  String get homeStart => 'ابدأ';

  @override
  String get homeQuickHifzRecite => 'الحفظ والتسميع';

  @override
  String get homeKhatmaYours => 'ختمتك';

  @override
  String get homeKhatmaContinue => 'متابعة الختمة';

  @override
  String get homeKhatmaStart => 'ابدأ ختمة جديدة';

  @override
  String get homeKhatmaDoneToday => 'أنجزت قراءة اليوم ✓';

  @override
  String get homeKhatmaToday => 'قراءة اليوم';

  @override
  String get homeKhatmaPitch => 'قسّم المصحف على أيام مع تذكير يومي';

  @override
  String homeKhatmaProgress(int start, int end, String percent) {
    return 'صفحة ⁨$start⁩ - ⁨$end⁩ • ⁦$percent%⁩ من الختمة';
  }

  @override
  String get homeMeccan => 'مكية';

  @override
  String get homeMedinan => 'مدنية';

  @override
  String readerAyahCount(int count) {
    return '⁨$count⁩ آية';
  }

  @override
  String readerSuraAyah(String sura, String aya) {
    return '⁨$sura⁩ • آية ⁨$aya⁩';
  }

  @override
  String readerSuraNumber(int n) {
    return 'سورة ⁨$n⁩';
  }

  @override
  String get readerNotice => 'تنبيه';

  @override
  String get readerStopOrBackground =>
      'هل تريد إيقاف التلاوة أم الاستمرار في الخلفية؟';

  @override
  String get readerStop => 'إيقاف';

  @override
  String get readerKeepPlaying => 'استمرار';

  @override
  String get readerShowCards => 'عرض الآيات كبطاقات';

  @override
  String get readerShowFlow => 'عرض متصل كالمصحف';

  @override
  String get readerSuraAyat => 'آيات السورة';

  @override
  String get readerQuranSura => 'سورة القران';

  @override
  String get readerContinuePrompt => 'تريد تكملة القراءة من حيث توقفت؟';

  @override
  String get readerYesContinue => 'نعم، متابعة';

  @override
  String get readerStartOver => 'البدء من جديد';

  @override
  String get readerStopPlayback => 'إيقاف التشغيل';

  @override
  String get readerPlayAll => 'تشغيل الكل';

  @override
  String readerMiniTitle(String sura, int aya) {
    return '⁨$sura⁩ - آية ⁨$aya⁩';
  }

  @override
  String get readerPrevAyah => 'الآية السابقة';

  @override
  String get readerNextAyah => 'الآية التالية';

  @override
  String get readerZoomOut => 'تصغير الخط';

  @override
  String get readerZoomIn => 'تكبير الخط';

  @override
  String get readerSourceMuyassar => 'التفسير الميسر';

  @override
  String get readerSourceMukhtasar => 'المختصر في تفسير القرآن';

  @override
  String get readerSourceSaadi => 'تفسير السعدي';

  @override
  String get readerMeaning => 'المعنى';

  @override
  String readerSource(String source) {
    return 'المصدر: ⁨$source⁩';
  }

  @override
  String get readerTranslation => 'الترجمة';

  @override
  String get readerReplayWord => 'إعادة النطق';

  @override
  String get readerAyahTafsir => 'تفسير الآية';

  @override
  String get bookmarkTitle => 'العلامات';

  @override
  String get bookmarkAll => 'الكل';

  @override
  String get bookmarkEmpty => 'لا توجد علامات بعد';

  @override
  String get bookmarkEmptyHint => 'اضغط على أيقونة العلامة بجوار أي آية';

  @override
  String get bookmarkSaved => 'علامة محفوظة';

  @override
  String get bookmarkAdd => 'إضافة علامة';

  @override
  String get bookmarkEdit => 'تعديل العلامة';

  @override
  String get bookmarkNoteHint => 'ملاحظة (اختياري)';

  @override
  String get bookmarkDelete => 'حذف';

  @override
  String get bookmarkSave => 'حفظ';

  @override
  String get shareStyleEmerald => 'زمردي';

  @override
  String get shareStyleNight => 'ليلي';

  @override
  String get shareStylePaper => 'ورقي';

  @override
  String get shareStylePattern => 'زخرفة';

  @override
  String get shareText => 'نص';

  @override
  String get shareAsImage => 'مشاركة كصورة';

  @override
  String get searchHint => 'ابحث بكلمة أو جزء من آية…';

  @override
  String get searchScopeText => 'نص الآيات';

  @override
  String get searchScopeTafsir => 'بالموضوع (التفسير)';

  @override
  String get searchAllSuras => 'كل السور';

  @override
  String get searchAllJuz => 'كل الأجزاء';

  @override
  String searchJuz(int n) {
    return 'الجزء ⁨$n⁩';
  }

  @override
  String get searchTips =>
      'ابحث بدون تشكيل، بأي ترتيب للكلمات، أو اختر «بالموضوع» للبحث في معاني الآيات';

  @override
  String get searchNoResults => 'لا توجد نتائج';

  @override
  String get searchSuras => 'السور';

  @override
  String get searchCapped => 'تظهر أول ⁨300⁩ نتيجة، حدّد البحث أكثر';

  @override
  String searchHitRef(String sura, int aya, int juz) {
    return '⁨$sura⁩ • آية ⁨$aya⁩ • الجزء ⁨$juz⁩';
  }

  @override
  String get updateRequiredTitle => 'تحديث مطلوب';

  @override
  String get updateRequiredBody =>
      'هذا الإصدار لم يعد مدعومًا. حدّث التطبيق للمتابعة.';

  @override
  String get updateAvailableTitle => 'تحديث جديد متاح';

  @override
  String get updateAvailableBody =>
      'حدّث التطبيق للحصول على أحدث المزايا والإصلاحات.';

  @override
  String get updateNow => 'حدّث الآن';

  @override
  String get updateLater => 'لاحقًا';

  @override
  String get audioPlayFailed =>
      'تعذّر تشغيل التلاوة. تأكد من الاتصال بالإنترنت أو حمّل السورة.';

  @override
  String get audioClipFailed =>
      'تعذّر تشغيل صوت الكلمة. تأكد من الاتصال بالإنترنت.';

  @override
  String homeLastReadAyahPage(int n, int page) {
    return 'الآية ⁨$n⁩ • صفحة ⁨$page⁩';
  }

  @override
  String get prayerSettingsTitle => 'إعدادات الصلاة';

  @override
  String get prayerAlertsSection => 'التنبيهات';

  @override
  String get prayerAlertOnTime => 'تنبيه عند دخول وقت الصلاة';

  @override
  String get prayerAlertOnTimeHint => 'الصلوات الخمس، والشروق بدون تنبيه';

  @override
  String get prayerTryAdhan => 'جرّب الأذان';

  @override
  String get prayerTryAdhanHint => 'يصلك تنبيه تجريبي خلال ثوانٍ';

  @override
  String get prayerTryAdhanSent => 'سيصلك أذان تجريبي خلال ثوانٍ';

  @override
  String get prayerExactOn => 'المنبهات الدقيقة مفعّلة';

  @override
  String get prayerExactOnHint => 'الأذان يصل في وقته بالضبط';

  @override
  String get prayerExactOff => 'المنبهات الدقيقة غير مفعّلة';

  @override
  String get prayerExactOffHint => 'قد يتأخر الأذان. اضغط للتفعيل';

  @override
  String get prayerPerPrayerSection => 'تنبيه كل صلاة';

  @override
  String get prayerCalcSection => 'الحساب';

  @override
  String get prayerAsrTime => 'وقت العصر';

  @override
  String get prayerAsrHanafiHint => 'الحنفي (ظل المثلين)';

  @override
  String get prayerAsrStandardHint => 'الجمهور (ظل المثل)';

  @override
  String get prayerAsrStandard => 'الجمهور';

  @override
  String get prayerAsrHanafi => 'الحنفي';

  @override
  String get prayerAsrStandardShort => 'العصر الجمهور';

  @override
  String get prayerAsrHanafiShort => 'العصر الحنفي';

  @override
  String get prayerHijriSection => 'التاريخ الهجري';

  @override
  String get prayerHijriAdjustHint =>
      'عدّل يومًا أو يومين حسب رؤية الهلال في بلدك';

  @override
  String get prayerHijriMinusDay => 'يوم أقل';

  @override
  String get prayerHijriPlusDay => 'يوم زيادة';

  @override
  String get prayerHomeScreenSection => 'الشاشة الرئيسية';

  @override
  String get prayerAddWidget => 'أضف ويدجت المواقيت';

  @override
  String get prayerAddWidgetHint =>
      'الصلاة القادمة وعدّ تنازلي على الشاشة الرئيسية';

  @override
  String get prayerLocationSection => 'الموقع';

  @override
  String get prayerCurrentLocation => 'موقعك الحالي';

  @override
  String get prayerUpdateFromCurrent => 'تحديث من موقعي الحالي';

  @override
  String get prayerPickCity => 'اختيار المدينة يدويًا';

  @override
  String get prayerMovedTitle => 'يبدو أنك في مكان آخر';

  @override
  String get prayerMovedBody =>
      'حدّث الموقع لتصبح المواقيت واتجاه القبلة صحيحة هنا.';

  @override
  String get prayerMovedAction => 'تحديث';

  @override
  String get prayerLateTitle => 'قد يتأخر الأذان بضع دقائق';

  @override
  String get prayerLateBody =>
      'اسمح بـ«المنبهات والتذكيرات» ليُرفع الأذان في وقته بالضبط.';

  @override
  String get prayerLateAction => 'تفعيل';

  @override
  String get prayerHide => 'إخفاء';

  @override
  String prayerHeroSemantics(
      String prayer, String time, int hours, int minutes) {
    return 'الصلاة القادمة ⁨$prayer⁩ الساعة ⁨$time⁩، بعد ⁨$hours⁩ ساعة و$minutes دقيقة';
  }

  @override
  String get prayerTomorrow => 'غدًا';

  @override
  String prayerSince(String prayer, String time) {
    return 'بعد ⁨$prayer⁩ ⁨$time⁩';
  }

  @override
  String prayerElapsed(int pct) {
    return 'مضى ⁦$pct%⁩ من الوقت';
  }

  @override
  String get prayerAdhanOn => 'تنبيه الأذان مفعّل';

  @override
  String get prayerAdhanOff => 'تنبيه الأذان متوقف';

  @override
  String get prayerRemaining => 'متبقٍ';

  @override
  String get prayerSunriseNote => 'للعلم، ليس وقت صلاة';

  @override
  String get prayerUpcoming => 'القادمة';

  @override
  String prayerAlertTooltip(String prayer, String mode) {
    return 'تنبيه ⁨$prayer⁩: ⁨$mode⁩';
  }

  @override
  String prayerAlertTitle(String prayer) {
    return 'تنبيه صلاة ⁨$prayer⁩';
  }

  @override
  String get prayerAlertAllOff =>
      'التنبيه العام متوقف. فعّله من الإعدادات ليعمل هذا الاختيار.';

  @override
  String get prayerAlertType => 'نوع التنبيه';

  @override
  String get prayerAlertAdhan => 'أذان';

  @override
  String get prayerAlertNotify => 'إشعار';

  @override
  String get prayerAlertOff => 'إيقاف';

  @override
  String get prayerReminderBefore => 'تذكير قبل الصلاة';

  @override
  String get prayerReminderNone => 'بدون';

  @override
  String prayerMinutesShort(int n) {
    return '⁨$n⁩ د';
  }

  @override
  String get prayerReminderOnly =>
      'سيصلك التذكير فقط، دون تنبيه عند دخول الوقت.';

  @override
  String prayerAlertSummaryReminder(String mode, int n) {
    return '⁨$mode⁩ • تذكير قبلها بـ ⁨$n⁩ د';
  }

  @override
  String prayerReminderTitle(int n, String prayer) {
    return 'بعد ⁨$n⁩ دقيقة: صلاة ⁨$prayer⁩';
  }

  @override
  String get prayerIntroTitle => 'مواقيت دقيقة لمكانك';

  @override
  String get prayerIntroBody =>
      'نستخدم موقعك التقريبي لحساب مواقيت الصلاة واتجاه القبلة. يبقى الموقع على جهازك ولا يُرسل لأي مكان.';

  @override
  String get prayerUseMyLocation => 'استخدام موقعي';

  @override
  String get prayerSearchCity => 'ابحث عن مدينة';

  @override
  String get prayerNoCity => 'لا توجد مدينة بهذا الاسم';

  @override
  String get adhanName => 'الأذان';

  @override
  String get adhanFajr => 'أذان الفجر';

  @override
  String get adhanTestTitle => 'أذان تجريبي';

  @override
  String get adhanTestBody => 'هكذا يصلك تنبيه دخول وقت الصلاة';

  @override
  String get notifAdhanChannelDesc => 'تنبيه عند دخول وقت كل صلاة';

  @override
  String get notifStopAdhan => 'إيقاف الأذان';

  @override
  String get notifPrayerNotifyChannel => 'وقت الصلاة (إشعار)';

  @override
  String get notifPrayerNotifyChannelDesc =>
      'إشعار بنغمة عادية للصلوات المضبوطة على «إشعار»';

  @override
  String get notifReminderChannelDesc => 'تذكير قبل دخول وقت الصلاة بدقائق';

  @override
  String get adhanSoundTitle => 'صوت الأذان';

  @override
  String get adhanSoundAllPrayers => 'كل الصلوات';

  @override
  String get adhanSoundFajrHint =>
      'أذان الفجر فيه «الصلاة خير من النوم»، فيمكنك اختيار صوت خاص به.';

  @override
  String get adhanSoundAllHint =>
      'الصوت الذي يُرفع به الأذان عند دخول وقت كل صلاة.';

  @override
  String get adhanSoundOnPhone => 'على هاتفك';

  @override
  String get adhanSoundSame => 'نفس صوت الأذان';

  @override
  String get adhanSoundBuiltin => 'أذان الحرم المكي • عبدالملك الملا';

  @override
  String get adhanSoundBuiltinHint => 'مدمج في التطبيق، يعمل بدون إنترنت';

  @override
  String get adhanSoundDefaultTone => 'نغمة الإشعار الافتراضية';

  @override
  String get adhanSoundDefaultToneHint => 'نغمة الهاتف المعتادة';

  @override
  String get adhanSoundFile => 'ملف من هاتفك';

  @override
  String get adhanSoundFileHint => 'اختر أي ملف صوتي لديك';

  @override
  String get adhanSoundDownloadable => 'أصوات تُحمَّل مرة واحدة';

  @override
  String get adhanSoundCatalogTip =>
      'اضغط على أي صوت ليُحمَّل مرة واحدة ويصبح صوت الأذان، ثم يعمل دون إنترنت. زر التشغيل يُسمعك عيّنة أولًا.';

  @override
  String get adhanSoundLoadingList => 'جارٍ تحميل قائمة الأصوات…';

  @override
  String get adhanSoundListFailed => 'تعذّر تحميل قائمة الأصوات';

  @override
  String get adhanSoundListFailedHint =>
      'تأكد من الاتصال بالإنترنت وحاول مجددًا';

  @override
  String get retryAction => 'إعادة المحاولة';

  @override
  String get adhanSoundComingSoon => 'أصوات المؤذنين قريبًا';

  @override
  String get adhanSoundComingSoonHint => 'تُضاف هنا دون تحديث التطبيق';

  @override
  String get adhanSoundStopSample => 'إيقاف العيّنة';

  @override
  String get adhanSoundPlaySample => 'تشغيل عيّنة';

  @override
  String adhanSoundPlaySampleOf(String name) {
    return 'تشغيل عيّنة من ⁨$name⁩';
  }

  @override
  String get adhanSoundFajrVersion => 'نسخة الفجر';

  @override
  String get adhanSoundSample => 'عيّنة';

  @override
  String get adhanSoundLoading => 'جارٍ التحميل…';

  @override
  String get adhanSoundDownloaded => 'صوت محمّل';

  @override
  String get adhanSoundFailed => 'حدثت مشكلة، حاول مجددًا';

  @override
  String get adhanSoundDenied =>
      'نحتاج إذن التخزين ليتمكن الهاتف من تشغيل الصوت';

  @override
  String get adhanSoundDownloadStopped =>
      'توقف التحميل. تأكد من الاتصال وحاول مجددًا';

  @override
  String get adhanSoundTooBig => 'الملف أكبر من ⁨20⁩ م.ب، اختر ملفًا أصغر';

  @override
  String get adhanSoundPreviewFailed =>
      'تعذّر تشغيل العيّنة. تأكد من الاتصال وحاول مجددًا';

  @override
  String adhanSoundSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'أصبح صوت أذان الفجر',
        'other': 'أصبح صوت الأذان',
      },
    );
    return '$_temp0';
  }

  @override
  String adhanSoundDownloadedSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'تم التحميل، وأصبح صوت أذان الفجر',
        'other': 'تم التحميل، وأصبح صوت الأذان',
      },
    );
    return '$_temp0';
  }

  @override
  String adhanSoundCopiedSet(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'fajr': 'نُسخ الملف داخل التطبيق، وأصبح صوت أذان الفجر',
        'other': 'نُسخ الملف داخل التطبيق، وأصبح صوت الأذان',
      },
    );
    return '$_temp0';
  }

  @override
  String qiblaAccuracy(String level) {
    return 'دقة البوصلة: ⁨$level⁩';
  }

  @override
  String get qiblaAccHigh => 'عالية';

  @override
  String get qiblaAccMedium => 'متوسطة';

  @override
  String get qiblaAccLow => 'منخفضة';

  @override
  String get qiblaAccUnknown => 'غير معروفة';

  @override
  String get qiblaCalibrate => 'معايرة';

  @override
  String get qiblaLowAccuracy =>
      'دقة البوصلة منخفضة، والاتجاه قد يكون غير صحيح.';

  @override
  String get qiblaCalibrateTitle => 'معايرة البوصلة';

  @override
  String get qiblaCalibrateTip1 =>
      'حرّك الهاتف في الهواء على شكل الرقم ⁨8⁩، من ⁨3⁩ إلى ⁨4⁩ مرات.';

  @override
  String get qiblaCalibrateTip2 =>
      'ابتعد عن الأجهزة المعدنية والمغناطيس وجرابات المغناطيس.';

  @override
  String get qiblaCalibrateTip3 =>
      'أمسك الهاتف أفقيًا موازيًا للأرض وأنت تقرأ الاتجاه.';

  @override
  String get qiblaNoSensor =>
      'هذا الجهاز لا يحتوي على حساس بوصلة، فهنا طرق بديلة لمعرفة الاتجاه.';

  @override
  String qiblaToward(String dir) {
    return 'نحو ⁨$dir⁩، من الشمال الجغرافي';
  }

  @override
  String get qiblaBySun => 'بالشمس';

  @override
  String get qiblaRight => 'يمينًا';

  @override
  String get qiblaLeft => 'يسارًا';

  @override
  String qiblaSunTurn(String dir, int deg) {
    return 'قف مواجهًا الشمس، ثم استدر ⁨$dir⁩ بمقدار ⁦$deg°⁩ تقريبًا لتواجه القبلة.';
  }

  @override
  String get qiblaSunDown =>
      'الشمس غير ظاهرة الآن. استخدم الاتجاه بالدرجات أو محراب أقرب مسجد.';

  @override
  String get qiblaAroundYou => 'من حولك';

  @override
  String get qiblaMihrab => 'محراب أي مسجد قريب يشير إلى القبلة.';

  @override
  String get qiblaReading => 'جارٍ قراءة البوصلة…';

  @override
  String qiblaTurn(String dir, int deg) {
    return 'استدر ⁨$dir⁩ ⁦$deg°⁩';
  }

  @override
  String get qiblaYourHeading => 'اتجاهك';

  @override
  String get qiblaDeclination => 'الانحراف المغناطيسي';

  @override
  String get qiblaFooter =>
      'القبلة محسوبة من الشمال الجغرافي. أمسك الهاتف أفقيًا وابتعد عن المعادن والمغناطيس.';

  @override
  String get qiblaDirN => 'الشمال';

  @override
  String get qiblaDirNE => 'الشمال الشرقي';

  @override
  String get qiblaDirE => 'الشرق';

  @override
  String get qiblaDirSE => 'الجنوب الشرقي';

  @override
  String get qiblaDirS => 'الجنوب';

  @override
  String get qiblaDirSW => 'الجنوب الغربي';

  @override
  String get qiblaDirW => 'الغرب';

  @override
  String get qiblaDirNW => 'الشمال الغربي';

  @override
  String readerJuzLabel(String n) {
    return 'الجزء ⁨$n⁩';
  }

  @override
  String readerHizbLabel(String n) {
    return 'الحزب ⁨$n⁩';
  }

  @override
  String readerHizbQuarter(String n) {
    return 'ربع الحزب ⁨$n⁩';
  }

  @override
  String readerHizbHalf(String n) {
    return 'نصف الحزب ⁨$n⁩';
  }

  @override
  String readerHizbThreeQuarters(String n) {
    return 'ثلاثة أرباع الحزب ⁨$n⁩';
  }

  @override
  String get readerPrevSura => 'السورة السابقة';

  @override
  String get readerNextSura => 'السورة التالية';

  @override
  String get readerMore => 'المزيد';

  @override
  String get readerFontSize => 'حجم الخط';

  @override
  String readerCancelDownloadPct(String pct) {
    return 'إلغاء التحميل (⁦$pct٪⁩)';
  }

  @override
  String get readerSuraDownloaded => 'السورة محمّلة';

  @override
  String get readerDownloadSura => 'تحميل السورة';

  @override
  String get readerRecitationSettings => 'إعدادات التلاوة';

  @override
  String get readerPlayAyah => 'تشغيل الآية';

  @override
  String get readerPlayFromAyah => 'تشغيل من هذه الآية';

  @override
  String get readerTafsir => 'التفسير';

  @override
  String get readerWordMeanings => 'معاني الكلمات';

  @override
  String get readerShareAyah => 'مشاركة الآية';

  @override
  String get readerAyahOptions => 'خيارات الآية';

  @override
  String get readerSajdaMark => 'موضع سجدة';

  @override
  String get audioAyahLoadFailed =>
      'تعذّر تحميل الآية. تأكد من الاتصال بالإنترنت أو حمّل السورة.';

  @override
  String get prayerAutoLocation => 'تحديد الموقع تلقائيًا';

  @override
  String get prayerAutoLocationOn => 'يتبع مكانك';

  @override
  String get prayerAutoLocationOff => 'اختر من مدنك المحفوظة أو أضف مدينة';

  @override
  String get prayerAddCity => 'إضافة مدينة';

  @override
  String get prayerRemoveCity => 'حذف المدينة';

  @override
  String get readerModeTipTitle => 'ثلاث طرق للقراءة';

  @override
  String get readerModeTipBody =>
      'من هذا الزر تختار بين بطاقات الآيات، والنص المتصل، وصفحات المصحف كما في المصحف المطبوع.';

  @override
  String get readerModeTipOk => 'فهمت';

  @override
  String get ramadanMode => 'وضع رمضان';

  @override
  String get ramadanModeAuto => 'تلقائي';

  @override
  String get ramadanModeOn => 'تشغيل';

  @override
  String get ramadanModeOff => 'إيقاف';

  @override
  String get ramadanModeHint =>
      'تلقائي: يظهر في شهر رمضان حسب التاريخ الهجري. تشغيل: لمعاينته في أي وقت.';

  @override
  String get ramadanKareem => 'رمضان كريم';

  @override
  String ramadanTodayDay(String day) {
    return 'اليوم ⁨$day⁩ من رمضان';
  }

  @override
  String ramadanStartsOn(String date) {
    return 'أول رمضان ⁨$date⁩';
  }

  @override
  String get ramadanUntilIftar => 'باقي على الإفطار';

  @override
  String get ramadanUntilImsak => 'باقي على الإمساك';

  @override
  String get ramadanImsak => 'الإمساك';

  @override
  String get ramadanIftar => 'الإفطار';

  @override
  String get ramadanIftarDuaTitle => 'دعاء الإفطار';

  @override
  String get ramadanIftarDuaMeaning => 'رواه أبو داود';

  @override
  String get ramadanKhatmaTitle => 'اختم القرآن في رمضان';

  @override
  String ramadanKhatmaPitch(String days, String pages) {
    return 'ختمة في ⁨$days⁩ يوم • ⁨$pages⁩ صفحة يوميًا';
  }

  @override
  String get ramadanKhatmaStart => 'ابدأ';

  @override
  String get ramadanImsakiya => 'إمساكية رمضان';

  @override
  String ramadanImsakiyaTitle(String year) {
    return 'إمساكية رمضان ⁨$year⁩ هـ';
  }

  @override
  String get ramadanNoLocation =>
      'حدّد موقعك في شاشة مواقيت الصلاة لتظهر مواعيد الإمساك والإفطار.';

  @override
  String get ramadanOpenPrayer => 'فتح مواقيت الصلاة';

  @override
  String get ramadanDayCol => 'اليوم';

  @override
  String get ramadanImsakBefore => 'الإمساك قبل الفجر';

  @override
  String get ramadanSuhoorAlert => 'تذكير السحور';

  @override
  String ramadanSuhoorAlertHint(String m) {
    return 'قبل الإمساك بـ ⁨$m⁩ دقيقة، في أيام رمضان فقط';
  }

  @override
  String get ramadanIftarAlert => 'تنبيه الإفطار';

  @override
  String get ramadanIftarAlertHint => 'عند المغرب، في أيام رمضان فقط';

  @override
  String get ramadanSuhoorNotifTitle => 'السحور';

  @override
  String ramadanSuhoorNotifBody(String m) {
    return 'باقي ⁨$m⁩ دقيقة على الإمساك. تسحّروا فإن في السحور بركة';
  }

  @override
  String get ramadanIftarNotifTitle => 'حان وقت الإفطار';

  @override
  String get ramadanIftarNotifBody =>
      'ذهب الظمأ وابتلّت العروق وثبت الأجر إن شاء الله';

  @override
  String get backupTitle => 'النسخ الاحتياطي';

  @override
  String get backupHint =>
      'احفظ علاماتك وختمتك وحفظك وموضع قراءتك وإعداداتك في ملف واحد، لتنقلها إلى هاتف جديد أو بعد إعادة التثبيت.';

  @override
  String get backupExport => 'تصدير نسخة';

  @override
  String get backupExportHint =>
      'احفظ الملف في «الملفات» أو iCloud Drive أو Google Drive، أو أرسله لنفسك';

  @override
  String get backupRestore => 'استعادة من ملف';

  @override
  String get backupRestoreHint =>
      'تحل بيانات الملف محل بياناتك الحالية على هذا الهاتف';

  @override
  String get backupExportFailed => 'تعذّر تصدير النسخة.';

  @override
  String get backupInvalid => 'هذا الملف ليس نسخة احتياطية من التطبيق.';

  @override
  String get backupTooNew =>
      'هذه النسخة من إصدار أحدث من التطبيق. حدّث التطبيق ثم أعد المحاولة.';

  @override
  String get backupConfirmTitle => 'استعادة هذه النسخة؟';

  @override
  String backupConfirmBody(
      DateTime date, int bookmarks, int cards, int days, int settings) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'نسخة بتاريخ $dateString\n\nالعلامات: $bookmarks\nآيات الحفظ: $cards\nأيام القراءة: $days\nالإعدادات: $settings\n\nستحل محل بياناتك الحالية على هذا الهاتف، ولا يمكن التراجع.';
  }

  @override
  String get backupConfirmAction => 'استعادة';

  @override
  String get backupRestored => 'تمت استعادة بياناتك.';

  @override
  String get backupRestoreFailed => 'تعذّرت الاستعادة، ولم تتغير بياناتك.';

  @override
  String get homeQuickAzkar => 'الأذكار';

  @override
  String get azkarTitle => 'الأذكار';

  @override
  String get azkarMorning => 'أذكار الصباح';

  @override
  String get azkarEvening => 'أذكار المساء';

  @override
  String get azkarAfterPrayer => 'أذكار بعد الصلاة';

  @override
  String get azkarSleep => 'أذكار النوم';

  @override
  String azkarProgress(String done, String total) {
    return '⁨$done⁩ من ⁨$total⁩';
  }

  @override
  String azkarRepeat(String count) {
    return 'التكرار: ⁨$count⁩';
  }

  @override
  String get azkarTapHint => 'اضغط على الذكر لتعدّه';

  @override
  String get azkarAllDone => 'أتممتَ أذكار هذا القسم، تقبّل الله منك';

  @override
  String get azkarRemindersTitle => 'تذكيرات الأذكار';

  @override
  String get azkarMorningReminder => 'تذكير أذكار الصباح';

  @override
  String get azkarEveningReminder => 'تذكير أذكار المساء';

  @override
  String get azkarReminderTime => 'وقت التذكير';

  @override
  String get azkarReminderBody => 'حان وقت أذكارك، دقائق مع ذكر الله';

  @override
  String get salawatReminder => 'التذكير بالصلاة على النبي ﷺ';

  @override
  String get salawatHint => 'تنبيه لطيف خلال اليوم لتصلّي على النبي ﷺ';

  @override
  String get salawatEvery => 'كل';

  @override
  String salawatMinutes(String n) {
    return '⁨$n⁩ دقيقة';
  }

  @override
  String get salawatHour => 'ساعة';

  @override
  String get salawatTwoHours => 'ساعتان';

  @override
  String get salawatFrom => 'من الساعة';

  @override
  String get salawatTo => 'إلى الساعة';

  @override
  String get salawatSilent => 'شغّل الصوت حتى والموبايل صامت';

  @override
  String get salawatSilentHint =>
      'يُسمع التذكير على صوت المنبّه حتى لو الموبايل على الوضع الصامت';

  @override
  String get salawatSilentChannel => 'الصلاة على النبي ﷺ (حتى في الوضع الصامت)';

  @override
  String get notifAzkarChannel => 'تذكير الأذكار';

  @override
  String get notifSalawatChannel => 'الصلاة على النبي ﷺ';

  @override
  String get notifNewsChannel => 'المناسبات والأخبار';

  @override
  String get readerModeChoose => 'طريقة العرض';

  @override
  String get readerModeCards => 'بطاقات الآيات';

  @override
  String get readerModeFlow => 'نص متصل';

  @override
  String get readerModeMushaf => 'صفحات المصحف';

  @override
  String get mushafOffline =>
      'تعذّر تحميل هذه الصفحة. تُحمَّل صفحات المصحف من الإنترنت أول مرة ثم تبقى محفوظة، تحقق من الاتصال وأعد المحاولة.';

  @override
  String mushafDownloadAll(String size) {
    return 'تحميل المصحف كاملًا (⁨$size⁩)';
  }

  @override
  String mushafDelete(String size) {
    return 'حذف المصحف المحفوظ (⁨$size⁩)';
  }

  @override
  String get mushafDeleteTitle => 'حذف صفحات المصحف المحفوظة؟';

  @override
  String mushafDeleteBody(String size) {
    return 'ستُحذف ⁨$size⁩، وتُحمَّل الصفحات من جديد عند قراءتها.';
  }

  @override
  String a11yAyah(String sura, String n) {
    return '⁨$sura⁩، الآية ⁨$n⁩';
  }

  @override
  String a11yAyahOptionsFor(String sura, String n) {
    return 'خيارات ⁨$sura⁩، الآية ⁨$n⁩';
  }

  @override
  String get a11yPlay => 'تشغيل';

  @override
  String get a11yPause => 'إيقاف مؤقت';

  @override
  String a11yRemaining(String n) {
    return 'المتبقي ⁨$n⁩';
  }

  @override
  String get a11yCount => 'عُدّ';

  @override
  String get a11yCorrect => 'إجابة صحيحة';

  @override
  String get a11yWrong => 'إجابة خاطئة';

  @override
  String reciteSetupTitle(String sura) {
    return 'تسميع ⁨$sura⁩';
  }

  @override
  String get reciteHowTitle => 'كيف تسمّع؟';

  @override
  String get reciteModeMemoryTitle => 'من حفظي';

  @override
  String get reciteModeMemorySub => 'اقرأ، ونتابعك كلمة كلمة';

  @override
  String get reciteModeTalqeenTitle => 'خلف الشيخ';

  @override
  String get reciteModeTalqeenSub => 'الشيخ يقرأ وأنت تردّد';

  @override
  String get reciteAyatTitle => 'الآيات';

  @override
  String get reciteFromAyah => 'من آية';

  @override
  String get reciteToAyah => 'إلى آية';

  @override
  String get reciteWholeSura => 'السورة كلها';

  @override
  String reciteAyatRange(String from, String to) {
    return 'الآيات $from–$to';
  }

  @override
  String get reciteRoundsTitle => 'كم مرة؟';

  @override
  String reciteRounds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n مرة',
      few: '$n مرات',
      two: 'مرتين',
      one: 'مرة',
    );
    return '$_temp0';
  }

  @override
  String get reciteMoreSettings => 'إعدادات أخرى';

  @override
  String get reciteGo => 'ابدأ';

  @override
  String reciteLess(String label) {
    return 'إنقاص ⁨$label⁩';
  }

  @override
  String reciteMore(String label) {
    return 'زيادة ⁨$label⁩';
  }

  @override
  String get reciteTypeNumber => 'اضغط لكتابة الرقم';

  @override
  String reciteAyahN(String n) {
    return 'الآية ⁨$n⁩';
  }

  @override
  String reciteRoundOf(String n, String total) {
    return 'المرة ⁨$n⁩ من ⁨$total⁩';
  }

  @override
  String get hifzHeroTitle => 'سمّع بصوتك';

  @override
  String get hifzHeroSub => 'اختر السورة والآيات وابدأ';

  @override
  String get firstRunLocationTitle => 'مواقيت الصلاة في مكانك';

  @override
  String get firstRunLocationBody =>
      'نحتاج إلى موقعك لنحسب مواقيت الصلاة واتجاه القبلة في مدينتك بدقة. لا نشارك موقعك مع أحد.';

  @override
  String get firstRunExactTitle => 'الأذان في وقته بالضبط';

  @override
  String get firstRunExactBody =>
      'ليُرفع الأذان في دقيقته تمامًا، فعّل «المنبهات والتذكيرات» للتطبيق في الصفحة التالية.';

  @override
  String get firstRunAllow => 'موافق';

  @override
  String get firstRunSkip => 'تخطي';

  @override
  String get notifPromptTitle => 'الإشعارات متوقفة';

  @override
  String get notifPromptBody =>
      'الأذان وتذكير الصلاة على النبي والأذكار لن تصلك والإشعارات متوقفة. فعّلها من الإعدادات لتصلك في وقتها.';

  @override
  String get notifPromptOpen => 'فتح الإعدادات';

  @override
  String get notifPromptLater => 'ذكّرني لاحقًا';

  @override
  String get notifPromptNever => 'لا تذكّرني مرة أخرى';

  @override
  String get readerGoTo => 'انتقل إلى جزء أو صفحة';

  @override
  String get goToJuzTab => 'الأجزاء';

  @override
  String get goToHizbTab => 'الأحزاب';

  @override
  String get goToPageTab => 'صفحة';

  @override
  String get goToPageHint => 'رقم الصفحة من ⁨1⁩ إلى ⁨604⁩';

  @override
  String get goToOpen => 'افتح';

  @override
  String get tafsirDownload => 'تنزيل التفسير كاملًا للقراءة بدون إنترنت';

  @override
  String get tafsirDownloaded => 'متاح بدون إنترنت';

  @override
  String tafsirDownloading(String pct) {
    return 'جارٍ التنزيل ⁦$pct٪⁩ — اضغط للإلغاء';
  }

  @override
  String get hifzRecite => 'سمّع الآية';

  @override
  String get hifzListeningTap => 'أسمعك… اضغط عند الانتهاء';

  @override
  String hifzHeardScore(String ok, String total) {
    return 'سمعتُ ⁨$ok⁩ من ⁨$total⁩ كلمة صحيحة — التقييم المقترح مُعلَّم';
  }

  @override
  String get azkarWaking => 'أذكار الاستيقاظ';

  @override
  String get azkarHome => 'الخروج من المنزل ودخوله';

  @override
  String get azkarFood => 'أذكار الطعام';

  @override
  String get azkarTravel => 'أذكار السفر';

  @override
  String get azkarIstikhara => 'دعاء الاستخارة';

  @override
  String get azkarRuqyah => 'الرقية الشرعية';

  @override
  String get azkarAfterPrayerReminder => 'تذكير أذكار بعد الصلاة';

  @override
  String get azkarAfterPrayerReminderHint => 'بعد كل أذان بعشر دقائق';

  @override
  String get azkarAfterPrayerBody => 'لا تنسَ أذكار ما بعد الصلاة';

  @override
  String get seerahArabicOnly => 'المكتبة متاحة بالعربية حاليًا.';

  @override
  String widgetWird(String from, String to) {
    return 'قراءة اليوم: صفحة ⁨$from⁩ - ⁨$to⁩';
  }

  @override
  String get statsWeekGoal => 'هدف الأسبوع';

  @override
  String get statsWeekGoalSet =>
      'اضغط لتحديد عدد الآيات التي تريد قراءتها كل أسبوع';

  @override
  String statsWeekGoalProgress(String done, String goal) {
    return '⁨$done⁩ من ⁨$goal⁩ آية في آخر ⁨7⁩ أيام';
  }

  @override
  String get statsGoalOff => 'بدون هدف';

  @override
  String get statsHifzSettled => 'آيات ثبتت في الحفظ';

  @override
  String get statsListening => 'وقت الاستماع';

  @override
  String statsHoursMinutes(String h, String m) {
    return '⁨$h⁩ س ⁨$m⁩ د';
  }
}
