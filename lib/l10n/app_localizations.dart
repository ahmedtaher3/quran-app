import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ms.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('id'),
    Locale('ms')
  ];

  /// No description provided for @tafsirGrouped.
  ///
  /// In ar, this message translates to:
  /// **'تفسير هذه الآية مذكور ضمن تفسير الآيات: {keys}'**
  String tafsirGrouped(String keys);

  /// No description provided for @tafsirNone.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد تفسير متاح حالياً'**
  String get tafsirNone;

  /// No description provided for @tafsirAyah.
  ///
  /// In ar, this message translates to:
  /// **'آية {n}'**
  String tafsirAyah(int n);

  /// No description provided for @tafsirOf.
  ///
  /// In ar, this message translates to:
  /// **'تفسير {name}'**
  String tafsirOf(String name);

  /// No description provided for @tafsirSmaller.
  ///
  /// In ar, this message translates to:
  /// **'تصغير الخط'**
  String get tafsirSmaller;

  /// No description provided for @tafsirBigger.
  ///
  /// In ar, this message translates to:
  /// **'تكبير الخط'**
  String get tafsirBigger;

  /// No description provided for @tafsirLoadFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل التفسير، تحقق من الاتصال بالإنترنت'**
  String get tafsirLoadFailed;

  /// No description provided for @tafsirRetry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get tafsirRetry;

  /// No description provided for @tafsirCopy.
  ///
  /// In ar, this message translates to:
  /// **'نسخ'**
  String get tafsirCopy;

  /// No description provided for @tafsirCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم النسخ'**
  String get tafsirCopied;

  /// No description provided for @translationTitle.
  ///
  /// In ar, this message translates to:
  /// **'الترجمة'**
  String get translationTitle;

  /// No description provided for @translationOffline.
  ///
  /// In ar, this message translates to:
  /// **'الترجمة تحتاج اتصالًا بالإنترنت أول مرة'**
  String get translationOffline;

  /// No description provided for @wordsTitle.
  ///
  /// In ar, this message translates to:
  /// **'مفردات الآية'**
  String get wordsTitle;

  /// No description provided for @wordsHint.
  ///
  /// In ar, this message translates to:
  /// **'اضغط على الكلمة لسماعها ومعرفة معناها'**
  String get wordsHint;

  /// No description provided for @wordsSpecial.
  ///
  /// In ar, this message translates to:
  /// **'مفردة مميزة'**
  String get wordsSpecial;

  /// No description provided for @wordsGotIt.
  ///
  /// In ar, this message translates to:
  /// **'تم استيعاب المعنى'**
  String get wordsGotIt;

  /// No description provided for @wordsClose.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get wordsClose;

  /// No description provided for @wordsMeaning.
  ///
  /// In ar, this message translates to:
  /// **'المعنى'**
  String get wordsMeaning;

  /// No description provided for @widgetNext.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة القادمة'**
  String get widgetNext;

  /// No description provided for @widgetIn.
  ///
  /// In ar, this message translates to:
  /// **'بعد'**
  String get widgetIn;

  /// No description provided for @widgetOpenApp.
  ///
  /// In ar, this message translates to:
  /// **'افتح التطبيق لتحديث المواقيت'**
  String get widgetOpenApp;

  /// No description provided for @widgetPrayerNames.
  ///
  /// In ar, this message translates to:
  /// **'الفجر,الظهر,العصر,المغرب,العشاء'**
  String get widgetPrayerNames;

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'طريق القرآن'**
  String get appTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageDevice.
  ///
  /// In ar, this message translates to:
  /// **'لغة الجهاز'**
  String get settingsLanguageDevice;

  /// No description provided for @audioChannelName.
  ///
  /// In ar, this message translates to:
  /// **'تلاوة القرآن'**
  String get audioChannelName;

  /// No description provided for @khatmaTitle.
  ///
  /// In ar, this message translates to:
  /// **'الختمة والورد اليومي'**
  String get khatmaTitle;

  /// No description provided for @khatmaReminderTitle.
  ///
  /// In ar, this message translates to:
  /// **'وردك اليومي'**
  String get khatmaReminderTitle;

  /// No description provided for @khatmaReminderBody.
  ///
  /// In ar, this message translates to:
  /// **'حان وقت ورد القرآن، {n} صفحات تنتظرك'**
  String khatmaReminderBody(int n);

  /// No description provided for @khatmaFinishedTitle.
  ///
  /// In ar, this message translates to:
  /// **'مبارك! أتممت الختمة'**
  String get khatmaFinishedTitle;

  /// No description provided for @khatmaFinishedDua.
  ///
  /// In ar, this message translates to:
  /// **'اللهم ارحمني بالقرآن واجعله لي إمامًا ونورًا وهدى ورحمة'**
  String get khatmaFinishedDua;

  /// No description provided for @khatmaAmeen.
  ///
  /// In ar, this message translates to:
  /// **'آمين'**
  String get khatmaAmeen;

  /// No description provided for @khatmaCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الختمة'**
  String get khatmaCancel;

  /// No description provided for @khatmaCancelConfirm.
  ///
  /// In ar, this message translates to:
  /// **'سيتم حذف تقدمك في هذه الختمة. هل أنت متأكد؟'**
  String get khatmaCancelConfirm;

  /// No description provided for @khatmaGoBack.
  ///
  /// In ar, this message translates to:
  /// **'تراجع'**
  String get khatmaGoBack;

  /// No description provided for @khatmaReminderTime.
  ///
  /// In ar, this message translates to:
  /// **'وقت التذكير'**
  String get khatmaReminderTime;

  /// No description provided for @khatmaChangeReminderTime.
  ///
  /// In ar, this message translates to:
  /// **'تغيير وقت التذكير'**
  String get khatmaChangeReminderTime;

  /// No description provided for @khatmaReminderOff.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف التذكير'**
  String get khatmaReminderOff;

  /// No description provided for @khatmaBehind.
  ///
  /// In ar, this message translates to:
  /// **'متأخر {n} صفحة عن الخطة'**
  String khatmaBehind(int n);

  /// No description provided for @khatmaAhead.
  ///
  /// In ar, this message translates to:
  /// **'متقدم {n} صفحة عن الخطة'**
  String khatmaAhead(int n);

  /// No description provided for @khatmaOnTrack.
  ///
  /// In ar, this message translates to:
  /// **'على الخطة تمامًا'**
  String get khatmaOnTrack;

  /// No description provided for @khatmaInDays.
  ///
  /// In ar, this message translates to:
  /// **'ختمة في {n} يوم'**
  String khatmaInDays(int n);

  /// No description provided for @khatmaDayOf.
  ///
  /// In ar, this message translates to:
  /// **'اليوم {day} من {total}'**
  String khatmaDayOf(int day, int total);

  /// No description provided for @khatmaPagesOf.
  ///
  /// In ar, this message translates to:
  /// **'{done} من {total} صفحة'**
  String khatmaPagesOf(int done, int total);

  /// No description provided for @khatmaDaysLeft.
  ///
  /// In ar, this message translates to:
  /// **'متبقي {n} يوم'**
  String khatmaDaysLeft(int n);

  /// No description provided for @khatmaNextWird.
  ///
  /// In ar, this message translates to:
  /// **'الورد التالي'**
  String get khatmaNextWird;

  /// No description provided for @khatmaTodayWird.
  ///
  /// In ar, this message translates to:
  /// **'ورد اليوم'**
  String get khatmaTodayWird;

  /// No description provided for @khatmaPageRange.
  ///
  /// In ar, this message translates to:
  /// **'صفحة {from} - {to}'**
  String khatmaPageRange(int from, int to);

  /// No description provided for @khatmaDoneToday.
  ///
  /// In ar, this message translates to:
  /// **'أنهيت ورد اليوم، بارك الله فيك'**
  String get khatmaDoneToday;

  /// No description provided for @khatmaFrom.
  ///
  /// In ar, this message translates to:
  /// **'من'**
  String get khatmaFrom;

  /// No description provided for @khatmaTo.
  ///
  /// In ar, this message translates to:
  /// **'إلى'**
  String get khatmaTo;

  /// No description provided for @khatmaEdgeAyah.
  ///
  /// In ar, this message translates to:
  /// **'{sura} • آية {n}'**
  String khatmaEdgeAyah(String sura, int n);

  /// No description provided for @khatmaStartReading.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ القراءة'**
  String get khatmaStartReading;

  /// No description provided for @khatmaCompleteWird.
  ///
  /// In ar, this message translates to:
  /// **'أتممت ورد اليوم'**
  String get khatmaCompleteWird;

  /// No description provided for @khatmaNoReminder.
  ///
  /// In ar, this message translates to:
  /// **'بدون تذكير يومي'**
  String get khatmaNoReminder;

  /// No description provided for @khatmaReminderAt.
  ///
  /// In ar, this message translates to:
  /// **'تذكير يومي الساعة {time}'**
  String khatmaReminderAt(String time);

  /// No description provided for @khatmaCompletedCount.
  ///
  /// In ar, this message translates to:
  /// **'ختمات مكتملة: {n}'**
  String khatmaCompletedCount(int n);

  /// No description provided for @khatmaStartNew.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ ختمة جديدة'**
  String get khatmaStartNew;

  /// No description provided for @khatmaSetupHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر المدة، وسنقسم لك المصحف وردًا يوميًا'**
  String get khatmaSetupHint;

  /// No description provided for @khatmaCompletedBefore.
  ///
  /// In ar, this message translates to:
  /// **'أتممت {n} ختمة من قبل'**
  String khatmaCompletedBefore(int n);

  /// No description provided for @khatmaDays.
  ///
  /// In ar, this message translates to:
  /// **'{n} يوم'**
  String khatmaDays(int n);

  /// No description provided for @khatmaPagesPerDay.
  ///
  /// In ar, this message translates to:
  /// **'{n} صفحة يوميًا تقريبًا'**
  String khatmaPagesPerDay(int n);

  /// No description provided for @khatmaDailyReminder.
  ///
  /// In ar, this message translates to:
  /// **'تذكير يومي'**
  String get khatmaDailyReminder;

  /// No description provided for @khatmaChangeTime.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الوقت'**
  String get khatmaChangeTime;

  /// No description provided for @khatmaStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الختمة'**
  String get khatmaStart;

  /// No description provided for @hijriTitle.
  ///
  /// In ar, this message translates to:
  /// **'التقويم الهجري'**
  String get hijriTitle;

  /// No description provided for @hijriToday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get hijriToday;

  /// No description provided for @hijriDate.
  ///
  /// In ar, this message translates to:
  /// **'{day} {month} {year} هـ'**
  String hijriDate(int day, String month, int year);

  /// No description provided for @hijriGregorianDate.
  ///
  /// In ar, this message translates to:
  /// **'{date} م'**
  String hijriGregorianDate(String date);

  /// No description provided for @hijriMonth1.
  ///
  /// In ar, this message translates to:
  /// **'محرم'**
  String get hijriMonth1;

  /// No description provided for @hijriMonth2.
  ///
  /// In ar, this message translates to:
  /// **'صفر'**
  String get hijriMonth2;

  /// No description provided for @hijriMonth3.
  ///
  /// In ar, this message translates to:
  /// **'ربيع الأول'**
  String get hijriMonth3;

  /// No description provided for @hijriMonth4.
  ///
  /// In ar, this message translates to:
  /// **'ربيع الآخر'**
  String get hijriMonth4;

  /// No description provided for @hijriMonth5.
  ///
  /// In ar, this message translates to:
  /// **'جمادى الأولى'**
  String get hijriMonth5;

  /// No description provided for @hijriMonth6.
  ///
  /// In ar, this message translates to:
  /// **'جمادى الآخرة'**
  String get hijriMonth6;

  /// No description provided for @hijriMonth7.
  ///
  /// In ar, this message translates to:
  /// **'رجب'**
  String get hijriMonth7;

  /// No description provided for @hijriMonth8.
  ///
  /// In ar, this message translates to:
  /// **'شعبان'**
  String get hijriMonth8;

  /// No description provided for @hijriMonth9.
  ///
  /// In ar, this message translates to:
  /// **'رمضان'**
  String get hijriMonth9;

  /// No description provided for @hijriMonth10.
  ///
  /// In ar, this message translates to:
  /// **'شوال'**
  String get hijriMonth10;

  /// No description provided for @hijriMonth11.
  ///
  /// In ar, this message translates to:
  /// **'ذو القعدة'**
  String get hijriMonth11;

  /// No description provided for @hijriMonth12.
  ///
  /// In ar, this message translates to:
  /// **'ذو الحجة'**
  String get hijriMonth12;

  /// No description provided for @hijriGregorianMonth1.
  ///
  /// In ar, this message translates to:
  /// **'يناير'**
  String get hijriGregorianMonth1;

  /// No description provided for @hijriGregorianMonth2.
  ///
  /// In ar, this message translates to:
  /// **'فبراير'**
  String get hijriGregorianMonth2;

  /// No description provided for @hijriGregorianMonth3.
  ///
  /// In ar, this message translates to:
  /// **'مارس'**
  String get hijriGregorianMonth3;

  /// No description provided for @hijriGregorianMonth4.
  ///
  /// In ar, this message translates to:
  /// **'أبريل'**
  String get hijriGregorianMonth4;

  /// No description provided for @hijriGregorianMonth5.
  ///
  /// In ar, this message translates to:
  /// **'مايو'**
  String get hijriGregorianMonth5;

  /// No description provided for @hijriGregorianMonth6.
  ///
  /// In ar, this message translates to:
  /// **'يونيو'**
  String get hijriGregorianMonth6;

  /// No description provided for @hijriGregorianMonth7.
  ///
  /// In ar, this message translates to:
  /// **'يوليو'**
  String get hijriGregorianMonth7;

  /// No description provided for @hijriGregorianMonth8.
  ///
  /// In ar, this message translates to:
  /// **'أغسطس'**
  String get hijriGregorianMonth8;

  /// No description provided for @hijriGregorianMonth9.
  ///
  /// In ar, this message translates to:
  /// **'سبتمبر'**
  String get hijriGregorianMonth9;

  /// No description provided for @hijriGregorianMonth10.
  ///
  /// In ar, this message translates to:
  /// **'أكتوبر'**
  String get hijriGregorianMonth10;

  /// No description provided for @hijriGregorianMonth11.
  ///
  /// In ar, this message translates to:
  /// **'نوفمبر'**
  String get hijriGregorianMonth11;

  /// No description provided for @hijriGregorianMonth12.
  ///
  /// In ar, this message translates to:
  /// **'ديسمبر'**
  String get hijriGregorianMonth12;

  /// No description provided for @hijriWeekday1.
  ///
  /// In ar, this message translates to:
  /// **'الإثنين'**
  String get hijriWeekday1;

  /// No description provided for @hijriWeekday2.
  ///
  /// In ar, this message translates to:
  /// **'الثلاثاء'**
  String get hijriWeekday2;

  /// No description provided for @hijriWeekday3.
  ///
  /// In ar, this message translates to:
  /// **'الأربعاء'**
  String get hijriWeekday3;

  /// No description provided for @hijriWeekday4.
  ///
  /// In ar, this message translates to:
  /// **'الخميس'**
  String get hijriWeekday4;

  /// No description provided for @hijriWeekday5.
  ///
  /// In ar, this message translates to:
  /// **'الجمعة'**
  String get hijriWeekday5;

  /// No description provided for @hijriWeekday6.
  ///
  /// In ar, this message translates to:
  /// **'السبت'**
  String get hijriWeekday6;

  /// No description provided for @hijriWeekday7.
  ///
  /// In ar, this message translates to:
  /// **'الأحد'**
  String get hijriWeekday7;

  /// No description provided for @hijriShortSat.
  ///
  /// In ar, this message translates to:
  /// **'سبت'**
  String get hijriShortSat;

  /// No description provided for @hijriShortSun.
  ///
  /// In ar, this message translates to:
  /// **'أحد'**
  String get hijriShortSun;

  /// No description provided for @hijriShortMon.
  ///
  /// In ar, this message translates to:
  /// **'إثنين'**
  String get hijriShortMon;

  /// No description provided for @hijriShortTue.
  ///
  /// In ar, this message translates to:
  /// **'ثلاثاء'**
  String get hijriShortTue;

  /// No description provided for @hijriShortWed.
  ///
  /// In ar, this message translates to:
  /// **'أربعاء'**
  String get hijriShortWed;

  /// No description provided for @hijriShortThu.
  ///
  /// In ar, this message translates to:
  /// **'خميس'**
  String get hijriShortThu;

  /// No description provided for @hijriShortFri.
  ///
  /// In ar, this message translates to:
  /// **'جمعة'**
  String get hijriShortFri;

  /// No description provided for @hijriOccasionNewYear.
  ///
  /// In ar, this message translates to:
  /// **'رأس السنة الهجرية'**
  String get hijriOccasionNewYear;

  /// No description provided for @hijriOccasionAshura.
  ///
  /// In ar, this message translates to:
  /// **'يوم عاشوراء'**
  String get hijriOccasionAshura;

  /// No description provided for @hijriOccasionMawlid.
  ///
  /// In ar, this message translates to:
  /// **'المولد النبوي'**
  String get hijriOccasionMawlid;

  /// No description provided for @hijriOccasionIsraMiraj.
  ///
  /// In ar, this message translates to:
  /// **'الإسراء والمعراج'**
  String get hijriOccasionIsraMiraj;

  /// No description provided for @hijriOccasionMidShaban.
  ///
  /// In ar, this message translates to:
  /// **'ليلة النصف من شعبان'**
  String get hijriOccasionMidShaban;

  /// No description provided for @hijriOccasionRamadanStart.
  ///
  /// In ar, this message translates to:
  /// **'أول رمضان'**
  String get hijriOccasionRamadanStart;

  /// No description provided for @hijriOccasionQadr.
  ///
  /// In ar, this message translates to:
  /// **'ليلة القدر (المرجّحة)'**
  String get hijriOccasionQadr;

  /// No description provided for @hijriOccasionFitr.
  ///
  /// In ar, this message translates to:
  /// **'عيد الفطر'**
  String get hijriOccasionFitr;

  /// No description provided for @hijriOccasionArafah.
  ///
  /// In ar, this message translates to:
  /// **'يوم عرفة'**
  String get hijriOccasionArafah;

  /// No description provided for @hijriOccasionAdha.
  ///
  /// In ar, this message translates to:
  /// **'عيد الأضحى'**
  String get hijriOccasionAdha;

  /// No description provided for @prayerFajr.
  ///
  /// In ar, this message translates to:
  /// **'الفجر'**
  String get prayerFajr;

  /// No description provided for @prayerSunrise.
  ///
  /// In ar, this message translates to:
  /// **'الشروق'**
  String get prayerSunrise;

  /// No description provided for @prayerDhuhr.
  ///
  /// In ar, this message translates to:
  /// **'الظهر'**
  String get prayerDhuhr;

  /// No description provided for @prayerAsr.
  ///
  /// In ar, this message translates to:
  /// **'العصر'**
  String get prayerAsr;

  /// No description provided for @prayerMaghrib.
  ///
  /// In ar, this message translates to:
  /// **'المغرب'**
  String get prayerMaghrib;

  /// No description provided for @prayerIsha.
  ///
  /// In ar, this message translates to:
  /// **'العشاء'**
  String get prayerIsha;

  /// No description provided for @prayerMethodEgyptian.
  ///
  /// In ar, this message translates to:
  /// **'الهيئة المصرية العامة للمساحة'**
  String get prayerMethodEgyptian;

  /// No description provided for @prayerMethodUmmAlQura.
  ///
  /// In ar, this message translates to:
  /// **'أم القرى (مكة)'**
  String get prayerMethodUmmAlQura;

  /// No description provided for @prayerMethodMwl.
  ///
  /// In ar, this message translates to:
  /// **'رابطة العالم الإسلامي'**
  String get prayerMethodMwl;

  /// No description provided for @prayerMethodKarachi.
  ///
  /// In ar, this message translates to:
  /// **'جامعة العلوم الإسلامية بكراتشي'**
  String get prayerMethodKarachi;

  /// No description provided for @prayerMethodDubai.
  ///
  /// In ar, this message translates to:
  /// **'دبي'**
  String get prayerMethodDubai;

  /// No description provided for @prayerMethodKuwait.
  ///
  /// In ar, this message translates to:
  /// **'الكويت'**
  String get prayerMethodKuwait;

  /// No description provided for @prayerMethodQatar.
  ///
  /// In ar, this message translates to:
  /// **'قطر'**
  String get prayerMethodQatar;

  /// No description provided for @prayerMethodTurkey.
  ///
  /// In ar, this message translates to:
  /// **'تركيا'**
  String get prayerMethodTurkey;

  /// No description provided for @prayerMethodNorthAmerica.
  ///
  /// In ar, this message translates to:
  /// **'أمريكا الشمالية'**
  String get prayerMethodNorthAmerica;

  /// No description provided for @prayerLocationOff.
  ///
  /// In ar, this message translates to:
  /// **'خدمة الموقع مغلقة، فعّلها من إعدادات الجهاز'**
  String get prayerLocationOff;

  /// No description provided for @prayerLocationPermission.
  ///
  /// In ar, this message translates to:
  /// **'نحتاج إذن الموقع لحساب مواقيت الصلاة واتجاه القبلة'**
  String get prayerLocationPermission;

  /// No description provided for @prayerLocationFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحديد موقعك الآن، حاول مرة أخرى'**
  String get prayerLocationFailed;

  /// No description provided for @prayerSoonTitle.
  ///
  /// In ar, this message translates to:
  /// **'باقي ٥ دقائق على صلاة {prayer}'**
  String prayerSoonTitle(String prayer);

  /// No description provided for @prayerSoonBody.
  ///
  /// In ar, this message translates to:
  /// **'استعد للصلاة وتوضأ'**
  String get prayerSoonBody;

  /// No description provided for @prayerNowTitle.
  ///
  /// In ar, this message translates to:
  /// **'حان الآن موعد صلاة {prayer}'**
  String prayerNowTitle(String prayer);

  /// No description provided for @prayerNowBody.
  ///
  /// In ar, this message translates to:
  /// **'حيّ على الصلاة، حيّ على الفلاح'**
  String get prayerNowBody;

  /// No description provided for @prayerTitle.
  ///
  /// In ar, this message translates to:
  /// **'مواقيت الصلاة'**
  String get prayerTitle;

  /// No description provided for @prayerUpdateLocation.
  ///
  /// In ar, this message translates to:
  /// **'تحديث الموقع'**
  String get prayerUpdateLocation;

  /// No description provided for @prayerTabTimes.
  ///
  /// In ar, this message translates to:
  /// **'المواقيت'**
  String get prayerTabTimes;

  /// No description provided for @prayerTabQibla.
  ///
  /// In ar, this message translates to:
  /// **'القبلة'**
  String get prayerTabQibla;

  /// No description provided for @prayerLocating.
  ///
  /// In ar, this message translates to:
  /// **'جاري تحديد موقعك…'**
  String get prayerLocating;

  /// No description provided for @prayerTryAgain.
  ///
  /// In ar, this message translates to:
  /// **'حاول مرة أخرى'**
  String get prayerTryAgain;

  /// No description provided for @prayerNotifySwitch.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه قبل الصلاة بخمس دقائق وعند دخولها'**
  String get prayerNotifySwitch;

  /// No description provided for @prayerTryNotification.
  ///
  /// In ar, this message translates to:
  /// **'جرّب شكل الإشعار'**
  String get prayerTryNotification;

  /// No description provided for @prayerCalcMethod.
  ///
  /// In ar, this message translates to:
  /// **'طريقة الحساب'**
  String get prayerCalcMethod;

  /// No description provided for @prayerHanafiAsr.
  ///
  /// In ar, this message translates to:
  /// **'العصر على المذهب الحنفي'**
  String get prayerHanafiAsr;

  /// No description provided for @prayerQiblaAligned.
  ///
  /// In ar, this message translates to:
  /// **'أنت في اتجاه القبلة ✓'**
  String get prayerQiblaAligned;

  /// No description provided for @prayerQiblaTurn.
  ///
  /// In ar, this message translates to:
  /// **'أدر الهاتف حتى يشير السهم إلى الكعبة'**
  String get prayerQiblaTurn;

  /// No description provided for @prayerNoCompass.
  ///
  /// In ar, this message translates to:
  /// **'البوصلة غير متاحة على هذا الجهاز، اتجاه القبلة {deg}° من الشمال'**
  String prayerNoCompass(String deg);

  /// No description provided for @prayerQiblaBearing.
  ///
  /// In ar, this message translates to:
  /// **'اتجاه القبلة: {deg}° من الشمال الجغرافي'**
  String prayerQiblaBearing(String deg);

  /// No description provided for @prayerHeading.
  ///
  /// In ar, this message translates to:
  /// **'اتجاه الهاتف: {deg}°'**
  String prayerHeading(String deg);

  /// No description provided for @prayerCalibrate.
  ///
  /// In ar, this message translates to:
  /// **'للدقة: ابعد الهاتف عن المعادن والمغناطيس، وحرّكه على شكل رقم 8 لمعايرة البوصلة'**
  String get prayerCalibrate;

  /// No description provided for @prayerDialNorth.
  ///
  /// In ar, this message translates to:
  /// **'ش'**
  String get prayerDialNorth;

  /// No description provided for @prayerDialEast.
  ///
  /// In ar, this message translates to:
  /// **'ق'**
  String get prayerDialEast;

  /// No description provided for @prayerDialSouth.
  ///
  /// In ar, this message translates to:
  /// **'ج'**
  String get prayerDialSouth;

  /// No description provided for @prayerDialWest.
  ///
  /// In ar, this message translates to:
  /// **'غ'**
  String get prayerDialWest;

  /// No description provided for @prayerNext.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة القادمة: {prayer}'**
  String prayerNext(String prayer);

  /// No description provided for @prayerRowNoLocation.
  ///
  /// In ar, this message translates to:
  /// **'حدّث موقعك لعرض مواقيت الصلاة'**
  String get prayerRowNoLocation;

  /// No description provided for @prayerRowRefresh.
  ///
  /// In ar, this message translates to:
  /// **'تحديث الموقع والمواقيت'**
  String get prayerRowRefresh;

  /// No description provided for @notifChannelDaily.
  ///
  /// In ar, this message translates to:
  /// **'تذكيرات يومية'**
  String get notifChannelDaily;

  /// No description provided for @notifChannelPrayer.
  ///
  /// In ar, this message translates to:
  /// **'مواقيت الصلاة'**
  String get notifChannelPrayer;

  /// No description provided for @notifChannelDailyAyah.
  ///
  /// In ar, this message translates to:
  /// **'آية اليوم'**
  String get notifChannelDailyAyah;

  /// No description provided for @dailyAyahTitle.
  ///
  /// In ar, this message translates to:
  /// **'آية اليوم • {sura} {n}'**
  String dailyAyahTitle(String sura, int n);

  /// No description provided for @audioVerseTitle.
  ///
  /// In ar, this message translates to:
  /// **'{sura} - آية {ayah}'**
  String audioVerseTitle(String sura, String ayah);

  /// No description provided for @audioSuraNumber.
  ///
  /// In ar, this message translates to:
  /// **'سورة {n}'**
  String audioSuraNumber(String n);

  /// No description provided for @audioReciterAlafasy.
  ///
  /// In ar, this message translates to:
  /// **'مشاري العفاسي'**
  String get audioReciterAlafasy;

  /// No description provided for @audioReciterAbdulBasitMurattal.
  ///
  /// In ar, this message translates to:
  /// **'عبد الباسط (مرتل)'**
  String get audioReciterAbdulBasitMurattal;

  /// No description provided for @audioReciterHusary.
  ///
  /// In ar, this message translates to:
  /// **'محمود خليل الحصري'**
  String get audioReciterHusary;

  /// No description provided for @audioReciterHusaryMujawwad.
  ///
  /// In ar, this message translates to:
  /// **'الحصري (مجود)'**
  String get audioReciterHusaryMujawwad;

  /// No description provided for @audioReciterMinshawi.
  ///
  /// In ar, this message translates to:
  /// **'محمد صديق المنشاوي'**
  String get audioReciterMinshawi;

  /// No description provided for @audioReciterMinshawiMujawwad.
  ///
  /// In ar, this message translates to:
  /// **'المنشاوي (مجود)'**
  String get audioReciterMinshawiMujawwad;

  /// No description provided for @audioReciterSudais.
  ///
  /// In ar, this message translates to:
  /// **'عبد الرحمن السديس'**
  String get audioReciterSudais;

  /// No description provided for @audioReciterShuraim.
  ///
  /// In ar, this message translates to:
  /// **'سعود الشريم'**
  String get audioReciterShuraim;

  /// No description provided for @audioReciterMuaiqly.
  ///
  /// In ar, this message translates to:
  /// **'ماهر المعيقلي'**
  String get audioReciterMuaiqly;

  /// No description provided for @audioReciterShatri.
  ///
  /// In ar, this message translates to:
  /// **'أبو بكر الشاطري'**
  String get audioReciterShatri;

  /// No description provided for @audioReciterAjamy.
  ///
  /// In ar, this message translates to:
  /// **'أحمد العجمي'**
  String get audioReciterAjamy;

  /// No description provided for @audioReciterHudhaify.
  ///
  /// In ar, this message translates to:
  /// **'علي الحذيفي'**
  String get audioReciterHudhaify;

  /// No description provided for @audioReciterAyyoub.
  ///
  /// In ar, this message translates to:
  /// **'محمد أيوب'**
  String get audioReciterAyyoub;

  /// No description provided for @audioReciterJibreel.
  ///
  /// In ar, this message translates to:
  /// **'محمد جبريل'**
  String get audioReciterJibreel;

  /// No description provided for @audioReciterBasfar.
  ///
  /// In ar, this message translates to:
  /// **'عبد الله بصفر'**
  String get audioReciterBasfar;

  /// No description provided for @audioReciterRifai.
  ///
  /// In ar, this message translates to:
  /// **'هاني الرفاعي'**
  String get audioReciterRifai;

  /// No description provided for @audioReciterHusaryTeacher.
  ///
  /// In ar, this message translates to:
  /// **'الحصري (المعلّم)'**
  String get audioReciterHusaryTeacher;

  /// No description provided for @audioReciterMinshawiKids.
  ///
  /// In ar, this message translates to:
  /// **'المنشاوي (المعلّم مع الأطفال)'**
  String get audioReciterMinshawiKids;

  /// No description provided for @audioReciterSowaid.
  ///
  /// In ar, this message translates to:
  /// **'أيمن سويد (تعليمي)'**
  String get audioReciterSowaid;

  /// No description provided for @playerDefaultTitle.
  ///
  /// In ar, this message translates to:
  /// **'ترتيل الآية الكريمة'**
  String get playerDefaultTitle;

  /// No description provided for @playerSpeed.
  ///
  /// In ar, this message translates to:
  /// **'سرعة التلاوة'**
  String get playerSpeed;

  /// No description provided for @playerRepeatEach.
  ///
  /// In ar, this message translates to:
  /// **'تكرار كل آية'**
  String get playerRepeatEach;

  /// No description provided for @playerTimes.
  ///
  /// In ar, this message translates to:
  /// **'{n, plural, zero{{n} مرات} one{مرة} two{{n} مرات} few{{n} مرات} many{{n} مرات} other{{n} مرات}}'**
  String playerTimes(int n);

  /// No description provided for @playerLoopRange.
  ///
  /// In ar, this message translates to:
  /// **'تكرار المقطع كاملًا'**
  String get playerLoopRange;

  /// No description provided for @playerLoopRangeHint.
  ///
  /// In ar, this message translates to:
  /// **'إعادة التشغيل من البداية عند الانتهاء'**
  String get playerLoopRangeHint;

  /// No description provided for @playerReciter.
  ///
  /// In ar, this message translates to:
  /// **'القارئ'**
  String get playerReciter;

  /// No description provided for @playerDownloadsHint.
  ///
  /// In ar, this message translates to:
  /// **'استمع بدون إنترنت'**
  String get playerDownloadsHint;

  /// No description provided for @playerPlaySequential.
  ///
  /// In ar, this message translates to:
  /// **'تشغيل متتابع من هذه الآية'**
  String get playerPlaySequential;

  /// No description provided for @playerPrevious.
  ///
  /// In ar, this message translates to:
  /// **'الآية السابقة'**
  String get playerPrevious;

  /// No description provided for @playerNext.
  ///
  /// In ar, this message translates to:
  /// **'الآية التالية'**
  String get playerNext;

  /// No description provided for @downloadsTitle.
  ///
  /// In ar, this message translates to:
  /// **'التنزيلات'**
  String get downloadsTitle;

  /// No description provided for @downloadsFailedSura.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل {sura}، تحقق من الإنترنت'**
  String downloadsFailedSura(String sura);

  /// No description provided for @downloadsFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر التحميل، تحقق من الإنترنت'**
  String get downloadsFailed;

  /// No description provided for @downloadsDeleteAllTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف كل التنزيلات'**
  String get downloadsDeleteAllTitle;

  /// No description provided for @downloadsDeleteAllBody.
  ///
  /// In ar, this message translates to:
  /// **'سيتم حذف {size} من الملفات الصوتية.'**
  String downloadsDeleteAllBody(String size);

  /// No description provided for @downloadsKeep.
  ///
  /// In ar, this message translates to:
  /// **'تراجع'**
  String get downloadsKeep;

  /// No description provided for @downloadsDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get downloadsDelete;

  /// No description provided for @downloadsDeleteAll.
  ///
  /// In ar, this message translates to:
  /// **'حذف الكل'**
  String get downloadsDeleteAll;

  /// No description provided for @downloadsReciter.
  ///
  /// In ar, this message translates to:
  /// **'القارئ: {name}'**
  String downloadsReciter(String name);

  /// No description provided for @downloadsUsedSpace.
  ///
  /// In ar, this message translates to:
  /// **'المساحة المستخدمة: {size}'**
  String downloadsUsedSpace(String size);

  /// No description provided for @downloadsCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get downloadsCancel;

  /// No description provided for @downloadsDownload.
  ///
  /// In ar, this message translates to:
  /// **'تحميل'**
  String get downloadsDownload;

  /// No description provided for @downloadsComplete.
  ///
  /// In ar, this message translates to:
  /// **'محمّلة بالكامل'**
  String get downloadsComplete;

  /// No description provided for @downloadsPartial.
  ///
  /// In ar, this message translates to:
  /// **'{done} من {total} آية'**
  String downloadsPartial(String done, String total);

  /// No description provided for @downloadsAyahs.
  ///
  /// In ar, this message translates to:
  /// **'{n} آية'**
  String downloadsAyahs(String n);

  /// No description provided for @downloadsCancelSura.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء التحميل'**
  String get downloadsCancelSura;

  /// No description provided for @downloadsSuraOffline.
  ///
  /// In ar, this message translates to:
  /// **'تحميل السورة للاستماع بدون إنترنت'**
  String get downloadsSuraOffline;

  /// No description provided for @settingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'المظهر والخط'**
  String get settingsTitle;

  /// No description provided for @settingsMode.
  ///
  /// In ar, this message translates to:
  /// **'الوضع'**
  String get settingsMode;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In ar, this message translates to:
  /// **'فاتح'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In ar, this message translates to:
  /// **'ليلي'**
  String get settingsThemeDark;

  /// No description provided for @settingsThemeSepia.
  ///
  /// In ar, this message translates to:
  /// **'ورقي'**
  String get settingsThemeSepia;

  /// No description provided for @settingsQuranFont.
  ///
  /// In ar, this message translates to:
  /// **'خط المصحف'**
  String get settingsQuranFont;

  /// No description provided for @settingsFontSize.
  ///
  /// In ar, this message translates to:
  /// **'حجم الخط: {size}'**
  String settingsFontSize(String size);

  /// No description provided for @settingsFontHafs.
  ///
  /// In ar, this message translates to:
  /// **'حفص'**
  String get settingsFontHafs;

  /// No description provided for @settingsFontMajeed.
  ///
  /// In ar, this message translates to:
  /// **'المجيد'**
  String get settingsFontMajeed;

  /// No description provided for @settingsFontNabi.
  ///
  /// In ar, this message translates to:
  /// **'نبي'**
  String get settingsFontNabi;

  /// No description provided for @loadingPreparing.
  ///
  /// In ar, this message translates to:
  /// **'جاري تهيئة المصحف الشريف... {percent}%'**
  String loadingPreparing(String percent);

  /// No description provided for @loadingNow.
  ///
  /// In ar, this message translates to:
  /// **'يتم التحميل الآن'**
  String get loadingNow;

  /// No description provided for @reciteTitle.
  ///
  /// In ar, this message translates to:
  /// **'التسميع بالصوت'**
  String get reciteTitle;

  /// No description provided for @reciteModeMemory.
  ///
  /// In ar, this message translates to:
  /// **'تسميع من الحفظ'**
  String get reciteModeMemory;

  /// No description provided for @reciteModeTalqeen.
  ///
  /// In ar, this message translates to:
  /// **'تلقين'**
  String get reciteModeTalqeen;

  /// No description provided for @reciteTalqeenDesc.
  ///
  /// In ar, this message translates to:
  /// **'يقرأ القارئ الآية، ثم يكررها الطفل. إن أخطأ أو تأخر تُعاد الآية'**
  String get reciteTalqeenDesc;

  /// No description provided for @reciteMemoryDesc.
  ///
  /// In ar, this message translates to:
  /// **'يقرأ الطفل من حفظه، وتظهر الكلمات كلما قرأها صحيحة'**
  String get reciteMemoryDesc;

  /// No description provided for @reciteStartFromAyah.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ من الآية {n}'**
  String reciteStartFromAyah(int n);

  /// No description provided for @reciteHelp.
  ///
  /// In ar, this message translates to:
  /// **'المساعدة'**
  String get reciteHelp;

  /// No description provided for @reciteHelpDesc.
  ///
  /// In ar, this message translates to:
  /// **'لو توقّف القارئ، يُنطق له الكلمة التالية ليكمل وحده'**
  String get reciteHelpDesc;

  /// No description provided for @reciteReciter.
  ///
  /// In ar, this message translates to:
  /// **'القارئ'**
  String get reciteReciter;

  /// No description provided for @reciteTalqeenDelayPrompt.
  ///
  /// In ar, this message translates to:
  /// **'تُعاد الآية إن لم يبدأ الطفل خلال:'**
  String get reciteTalqeenDelayPrompt;

  /// No description provided for @reciteHelpDelayPrompt.
  ///
  /// In ar, this message translates to:
  /// **'بعد كم ثانية من التوقف؟'**
  String get reciteHelpDelayPrompt;

  /// No description provided for @reciteSeconds.
  ///
  /// In ar, this message translates to:
  /// **'{n} ثوان'**
  String reciteSeconds(int n);

  /// No description provided for @reciteLenient.
  ///
  /// In ar, this message translates to:
  /// **'تساهل في النطق'**
  String get reciteLenient;

  /// No description provided for @reciteLenientDesc.
  ///
  /// In ar, this message translates to:
  /// **'للأطفال أو النطق غير الواضح'**
  String get reciteLenientDesc;

  /// No description provided for @reciteStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ التسميع'**
  String get reciteStart;

  /// No description provided for @reciteSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم السورة أو رقمها'**
  String get reciteSearchHint;

  /// No description provided for @reciteNoSura.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد سورة بهذا الاسم'**
  String get reciteNoSura;

  /// No description provided for @reciteAyahCount.
  ///
  /// In ar, this message translates to:
  /// **'{n} آية'**
  String reciteAyahCount(int n);

  /// No description provided for @reciteListenError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الاستماع، اضغط الميكروفون وحاول مرة أخرى'**
  String get reciteListenError;

  /// No description provided for @reciteSpeechUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'التعرّف على الصوت غير متاح على هذا الجهاز'**
  String get reciteSpeechUnavailable;

  /// No description provided for @reciteFinished.
  ///
  /// In ar, this message translates to:
  /// **'أتممت التسميع'**
  String get reciteFinished;

  /// No description provided for @reciteAccuracy.
  ///
  /// In ar, this message translates to:
  /// **'دقة التلاوة: {pct}%'**
  String reciteAccuracy(int pct);

  /// No description provided for @reciteHelpedWords.
  ///
  /// In ar, this message translates to:
  /// **'ساعدتك في {n} كلمة'**
  String reciteHelpedWords(int n);

  /// No description provided for @reciteOk.
  ///
  /// In ar, this message translates to:
  /// **'تم'**
  String get reciteOk;

  /// No description provided for @reciteShowText.
  ///
  /// In ar, this message translates to:
  /// **'إظهار النص'**
  String get reciteShowText;

  /// No description provided for @reciteHideText.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء النص'**
  String get reciteHideText;

  /// No description provided for @reciteAyahOf.
  ///
  /// In ar, this message translates to:
  /// **'الآية {n} من {total}'**
  String reciteAyahOf(String n, int total);

  /// No description provided for @reciteSkipAyah.
  ///
  /// In ar, this message translates to:
  /// **'تخطي الآية'**
  String get reciteSkipAyah;

  /// No description provided for @talqeenTitle.
  ///
  /// In ar, this message translates to:
  /// **'تلقين • {sura}'**
  String talqeenTitle(String sura);

  /// No description provided for @talqeenListening.
  ///
  /// In ar, this message translates to:
  /// **'أستمع…'**
  String get talqeenListening;

  /// No description provided for @talqeenChecking.
  ///
  /// In ar, this message translates to:
  /// **'أراجع قراءتك…'**
  String get talqeenChecking;

  /// No description provided for @talqeenCloudUnreachable.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الاتصال بخدمة التعرّف على الصوت'**
  String get talqeenCloudUnreachable;

  /// No description provided for @talqeenCloudFallback.
  ///
  /// In ar, this message translates to:
  /// **'تعذّرت الخدمة السحابية، أستخدم تعرّف الجهاز'**
  String get talqeenCloudFallback;

  /// No description provided for @talqeenFinished.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت! أتممت التلقين'**
  String get talqeenFinished;

  /// No description provided for @talqeenFirstTry.
  ///
  /// In ar, this message translates to:
  /// **'قرأت كل الآيات من أول مرة'**
  String get talqeenFirstTry;

  /// No description provided for @talqeenRepeats.
  ///
  /// In ar, this message translates to:
  /// **'أُعيدت الآيات {n} مرة حتى أتقنتها'**
  String talqeenRepeats(int n);

  /// No description provided for @talqeenHeard.
  ///
  /// In ar, this message translates to:
  /// **'سمعت: {text}'**
  String talqeenHeard(String text);

  /// No description provided for @talqeenMic.
  ///
  /// In ar, this message translates to:
  /// **'الميكروفون: {note}'**
  String talqeenMic(String note);

  /// No description provided for @talqeenIdle.
  ///
  /// In ar, this message translates to:
  /// **'اضغط ابدأ ليقرأ القارئ الآية'**
  String get talqeenIdle;

  /// No description provided for @talqeenQari.
  ///
  /// In ar, this message translates to:
  /// **'استمع للقارئ…'**
  String get talqeenQari;

  /// No description provided for @talqeenYourTurn.
  ///
  /// In ar, this message translates to:
  /// **'دورك! اقرأ الآية'**
  String get talqeenYourTurn;

  /// No description provided for @talqeenWellDone.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت!'**
  String get talqeenWellDone;

  /// No description provided for @talqeenRetry.
  ///
  /// In ar, this message translates to:
  /// **'لنسمعها مرة أخرى'**
  String get talqeenRetry;

  /// No description provided for @talqeenReplay.
  ///
  /// In ar, this message translates to:
  /// **'أعِد'**
  String get talqeenReplay;

  /// No description provided for @talqeenNext.
  ///
  /// In ar, this message translates to:
  /// **'التالية'**
  String get talqeenNext;

  /// No description provided for @hifzTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحفظ والمراجعة'**
  String get hifzTitle;

  /// No description provided for @hifzAdded.
  ///
  /// In ar, this message translates to:
  /// **'أُضيفت {n} آية من {sura} للمراجعة'**
  String hifzAdded(int n, String sura);

  /// No description provided for @hifzAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة للحفظ'**
  String get hifzAdd;

  /// No description provided for @hifzMine.
  ///
  /// In ar, this message translates to:
  /// **'محفوظاتي'**
  String get hifzMine;

  /// No description provided for @hifzDueToday.
  ///
  /// In ar, this message translates to:
  /// **'{n} آية للمراجعة اليوم'**
  String hifzDueToday(int n);

  /// No description provided for @hifzNoneDue.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مراجعة مستحقة اليوم'**
  String get hifzNoneDue;

  /// No description provided for @hifzSrsTip.
  ///
  /// In ar, this message translates to:
  /// **'التكرار المتباعد يثبّت الحفظ بأقل جهد'**
  String get hifzSrsTip;

  /// No description provided for @hifzAddTip.
  ///
  /// In ar, this message translates to:
  /// **'أضف سورة أو مقطعًا لتبدأ الحفظ'**
  String get hifzAddTip;

  /// No description provided for @hifzStartReview.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ المراجعة'**
  String get hifzStartReview;

  /// No description provided for @hifzEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لم تضف أي محفوظات بعد'**
  String get hifzEmpty;

  /// No description provided for @hifzProgress.
  ///
  /// In ar, this message translates to:
  /// **'{count} من {total} آية'**
  String hifzProgress(int count, int total);

  /// No description provided for @hifzRemove.
  ///
  /// In ar, this message translates to:
  /// **'إزالة من المحفوظات'**
  String get hifzRemove;

  /// No description provided for @hifzSearchSura.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن سورة'**
  String get hifzSearchSura;

  /// No description provided for @hifzRange.
  ///
  /// In ar, this message translates to:
  /// **'من الآية {from} إلى الآية {to}'**
  String hifzRange(int from, int to);

  /// No description provided for @hifzAddCount.
  ///
  /// In ar, this message translates to:
  /// **'إضافة {n} آية'**
  String hifzAddCount(int n);

  /// No description provided for @hifzReviewDone.
  ///
  /// In ar, this message translates to:
  /// **'أحسنت! انتهت المراجعة'**
  String get hifzReviewDone;

  /// No description provided for @hifzReviewSummary.
  ///
  /// In ar, this message translates to:
  /// **'{again, plural, =0{راجعت {n} آية} other{راجعت {n} آية، وأعدت {again} منها}}'**
  String hifzReviewSummary(int n, int again);

  /// No description provided for @hifzCounter.
  ///
  /// In ar, this message translates to:
  /// **'{n} من {total}'**
  String hifzCounter(int n, int total);

  /// No description provided for @hifzVerseRef.
  ///
  /// In ar, this message translates to:
  /// **'{sura} • آية {n}'**
  String hifzVerseRef(String sura, String n);

  /// No description provided for @hifzRecallPrompt.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ الآية من حفظك'**
  String get hifzRecallPrompt;

  /// No description provided for @hifzNextAyahPrompt.
  ///
  /// In ar, this message translates to:
  /// **'ما الآية التالية؟'**
  String get hifzNextAyahPrompt;

  /// No description provided for @hifzHint.
  ///
  /// In ar, this message translates to:
  /// **'تلميح'**
  String get hifzHint;

  /// No description provided for @hifzReveal.
  ///
  /// In ar, this message translates to:
  /// **'إظهار الآية'**
  String get hifzReveal;

  /// No description provided for @hifzListen.
  ///
  /// In ar, this message translates to:
  /// **'استمع للتصحيح'**
  String get hifzListen;

  /// No description provided for @hifzGradeAgain.
  ///
  /// In ar, this message translates to:
  /// **'نسيت'**
  String get hifzGradeAgain;

  /// No description provided for @hifzGradeHard.
  ///
  /// In ar, this message translates to:
  /// **'صعب'**
  String get hifzGradeHard;

  /// No description provided for @hifzGradeGood.
  ///
  /// In ar, this message translates to:
  /// **'جيد'**
  String get hifzGradeGood;

  /// No description provided for @hifzGradeEasy.
  ///
  /// In ar, this message translates to:
  /// **'سهل'**
  String get hifzGradeEasy;

  /// No description provided for @quizTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختبر حفظك'**
  String get quizTitle;

  /// No description provided for @quizNotEnough.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد آيات كافية لاختبار، اختر نطاقًا أكبر'**
  String get quizNotEnough;

  /// No description provided for @quizIntro.
  ///
  /// In ar, this message translates to:
  /// **'10 أسئلة: أكمل الآية، الآية التالية، ومن أي سورة'**
  String get quizIntro;

  /// No description provided for @quizBest.
  ///
  /// In ar, this message translates to:
  /// **'أفضل نتيجة: {n} من 10'**
  String quizBest(int n);

  /// No description provided for @quizFromMine.
  ///
  /// In ar, this message translates to:
  /// **'من محفوظاتي'**
  String get quizFromMine;

  /// No description provided for @quizFromMineDesc.
  ///
  /// In ar, this message translates to:
  /// **'أسئلة من الآيات التي تحفظها'**
  String get quizFromMineDesc;

  /// No description provided for @quizOneSura.
  ///
  /// In ar, this message translates to:
  /// **'سورة محددة'**
  String get quizOneSura;

  /// No description provided for @quizOneSuraDesc.
  ///
  /// In ar, this message translates to:
  /// **'اختر سورة واختبر نفسك'**
  String get quizOneSuraDesc;

  /// No description provided for @quizJuzAmma.
  ///
  /// In ar, this message translates to:
  /// **'جزء عمّ'**
  String get quizJuzAmma;

  /// No description provided for @quizJuzAmmaDesc.
  ///
  /// In ar, this message translates to:
  /// **'السور من النبأ إلى الناس'**
  String get quizJuzAmmaDesc;

  /// No description provided for @quizWhole.
  ///
  /// In ar, this message translates to:
  /// **'القرآن كاملًا'**
  String get quizWhole;

  /// No description provided for @quizWholeDesc.
  ///
  /// In ar, this message translates to:
  /// **'تحدٍّ من كل المصحف'**
  String get quizWholeDesc;

  /// No description provided for @quizCompleteAyah.
  ///
  /// In ar, this message translates to:
  /// **'أكمل الآية'**
  String get quizCompleteAyah;

  /// No description provided for @quizWhichSura.
  ///
  /// In ar, this message translates to:
  /// **'من أي سورة هذه الآية؟'**
  String get quizWhichSura;

  /// No description provided for @quizPerfect.
  ///
  /// In ar, this message translates to:
  /// **'ممتاز! 🌟'**
  String get quizPerfect;

  /// No description provided for @quizOver.
  ///
  /// In ar, this message translates to:
  /// **'انتهى الاختبار'**
  String get quizOver;

  /// No description provided for @quizScore.
  ///
  /// In ar, this message translates to:
  /// **'نتيجتك: {score} من {total}'**
  String quizScore(int score, int total);

  /// No description provided for @quizRoundTitle.
  ///
  /// In ar, this message translates to:
  /// **'{title} • {n} من {total}'**
  String quizRoundTitle(String title, int n, int total);

  /// No description provided for @quizNextQuestion.
  ///
  /// In ar, this message translates to:
  /// **'السؤال التالي'**
  String get quizNextQuestion;

  /// No description provided for @quizResult.
  ///
  /// In ar, this message translates to:
  /// **'النتيجة'**
  String get quizResult;

  /// No description provided for @quizSuraFallback.
  ///
  /// In ar, this message translates to:
  /// **'سورة {n}'**
  String quizSuraFallback(int n);

  /// No description provided for @statsTitle.
  ///
  /// In ar, this message translates to:
  /// **'إحصائياتي'**
  String get statsTitle;

  /// No description provided for @statsTodayVerses.
  ///
  /// In ar, this message translates to:
  /// **'آيات اليوم'**
  String get statsTodayVerses;

  /// No description provided for @statsLongest.
  ///
  /// In ar, this message translates to:
  /// **'أطول سلسلة'**
  String get statsLongest;

  /// No description provided for @statsDays.
  ///
  /// In ar, this message translates to:
  /// **'{n} يوم'**
  String statsDays(int n);

  /// No description provided for @statsVersesRead.
  ///
  /// In ar, this message translates to:
  /// **'آيات مقروءة'**
  String get statsVersesRead;

  /// No description provided for @statsOfMushaf.
  ///
  /// In ar, this message translates to:
  /// **'من المصحف'**
  String get statsOfMushaf;

  /// No description provided for @statsLast7Days.
  ///
  /// In ar, this message translates to:
  /// **'آخر 7 أيام'**
  String get statsLast7Days;

  /// No description provided for @statsAchievements.
  ///
  /// In ar, this message translates to:
  /// **'الإنجازات'**
  String get statsAchievements;

  /// No description provided for @statsStreakStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ سلسلتك اليوم بقراءة آية'**
  String get statsStreakStart;

  /// No description provided for @statsStreakActive.
  ///
  /// In ar, this message translates to:
  /// **'سلسلة متواصلة، أحسنت!'**
  String get statsStreakActive;

  /// No description provided for @statsStreakKeep.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ اليوم لتحافظ على سلسلتك'**
  String get statsStreakKeep;

  /// No description provided for @statsAchFirst.
  ///
  /// In ar, this message translates to:
  /// **'البداية'**
  String get statsAchFirst;

  /// No description provided for @statsAchFirstHint.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ أول آية'**
  String get statsAchFirstHint;

  /// No description provided for @statsAchWeek.
  ///
  /// In ar, this message translates to:
  /// **'أسبوع متواصل'**
  String get statsAchWeek;

  /// No description provided for @statsAchWeekHint.
  ///
  /// In ar, this message translates to:
  /// **'7 أيام متتالية'**
  String get statsAchWeekHint;

  /// No description provided for @statsAchMonth.
  ///
  /// In ar, this message translates to:
  /// **'شهر متواصل'**
  String get statsAchMonth;

  /// No description provided for @statsAchMonthHint.
  ///
  /// In ar, this message translates to:
  /// **'30 يومًا متتالية'**
  String get statsAchMonthHint;

  /// No description provided for @statsAchThousand.
  ///
  /// In ar, this message translates to:
  /// **'ألف آية'**
  String get statsAchThousand;

  /// No description provided for @statsAchThousandHint.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ 1000 آية'**
  String get statsAchThousandHint;

  /// No description provided for @statsAchAllSuras.
  ///
  /// In ar, this message translates to:
  /// **'جميع السور'**
  String get statsAchAllSuras;

  /// No description provided for @statsAchAllSurasHint.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ من كل السور الـ114'**
  String get statsAchAllSurasHint;

  /// No description provided for @statsAchKhatma.
  ///
  /// In ar, this message translates to:
  /// **'الختمة الأولى'**
  String get statsAchKhatma;

  /// No description provided for @statsAchKhatmaHint.
  ///
  /// In ar, this message translates to:
  /// **'أتمّ ختمة كاملة'**
  String get statsAchKhatmaHint;

  /// No description provided for @homeHijriCalendar.
  ///
  /// In ar, this message translates to:
  /// **'التقويم الهجري'**
  String get homeHijriCalendar;

  /// No description provided for @homeAppearance.
  ///
  /// In ar, this message translates to:
  /// **'المظهر والخط'**
  String get homeAppearance;

  /// No description provided for @homeSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث في السور والآيات...'**
  String get homeSearchHint;

  /// No description provided for @homeSuraIndex.
  ///
  /// In ar, this message translates to:
  /// **'فهرس السور'**
  String get homeSuraIndex;

  /// No description provided for @homeGregorianDate.
  ///
  /// In ar, this message translates to:
  /// **'{date} م'**
  String homeGregorianDate(String date);

  /// No description provided for @homeSuraNumber.
  ///
  /// In ar, this message translates to:
  /// **'سورة رقم {n}'**
  String homeSuraNumber(int n);

  /// No description provided for @homeContinueReading.
  ///
  /// In ar, this message translates to:
  /// **'متابعة القراءة'**
  String get homeContinueReading;

  /// No description provided for @homeLastReadAyah.
  ///
  /// In ar, this message translates to:
  /// **'الآية {n}'**
  String homeLastReadAyah(int n);

  /// No description provided for @homeContinue.
  ///
  /// In ar, this message translates to:
  /// **'استمر'**
  String get homeContinue;

  /// No description provided for @homeDailyAyahTime.
  ///
  /// In ar, this message translates to:
  /// **'وقت إشعار آية اليوم'**
  String get homeDailyAyahTime;

  /// No description provided for @homeDailyAyahScheduled.
  ///
  /// In ar, this message translates to:
  /// **'ستصلك آية كل يوم الساعة {time}'**
  String homeDailyAyahScheduled(String time);

  /// No description provided for @homeDailyAyah.
  ///
  /// In ar, this message translates to:
  /// **'آية اليوم'**
  String get homeDailyAyah;

  /// No description provided for @homeDailyAyahOff.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف الإشعار اليومي'**
  String get homeDailyAyahOff;

  /// No description provided for @homeDailyAyahOn.
  ///
  /// In ar, this message translates to:
  /// **'إشعار يومي'**
  String get homeDailyAyahOn;

  /// No description provided for @homeQuickPrayer.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة'**
  String get homeQuickPrayer;

  /// No description provided for @homeQuickQibla.
  ///
  /// In ar, this message translates to:
  /// **'القبلة'**
  String get homeQuickQibla;

  /// No description provided for @homeQuickKhatma.
  ///
  /// In ar, this message translates to:
  /// **'الختمة'**
  String get homeQuickKhatma;

  /// No description provided for @homeQuickHifz.
  ///
  /// In ar, this message translates to:
  /// **'الحفظ'**
  String get homeQuickHifz;

  /// No description provided for @homeQuickQuiz.
  ///
  /// In ar, this message translates to:
  /// **'اختبار'**
  String get homeQuickQuiz;

  /// No description provided for @homeQuickRecite.
  ///
  /// In ar, this message translates to:
  /// **'تسميع'**
  String get homeQuickRecite;

  /// No description provided for @homeQuickStats.
  ///
  /// In ar, this message translates to:
  /// **'إحصائياتي'**
  String get homeQuickStats;

  /// No description provided for @homeQuickDownloads.
  ///
  /// In ar, this message translates to:
  /// **'التنزيلات'**
  String get homeQuickDownloads;

  /// No description provided for @homeQuickAccess.
  ///
  /// In ar, this message translates to:
  /// **'الوصول السريع'**
  String get homeQuickAccess;

  /// No description provided for @homeKhatmaStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ ختمة جديدة'**
  String get homeKhatmaStart;

  /// No description provided for @homeKhatmaDoneToday.
  ///
  /// In ar, this message translates to:
  /// **'أنهيت ورد اليوم ✓'**
  String get homeKhatmaDoneToday;

  /// No description provided for @homeKhatmaToday.
  ///
  /// In ar, this message translates to:
  /// **'ورد اليوم'**
  String get homeKhatmaToday;

  /// No description provided for @homeKhatmaPitch.
  ///
  /// In ar, this message translates to:
  /// **'قسّم المصحف على أيام مع تذكير يومي'**
  String get homeKhatmaPitch;

  /// No description provided for @homeKhatmaProgress.
  ///
  /// In ar, this message translates to:
  /// **'صفحة {start} - {end} • {percent}% من الختمة'**
  String homeKhatmaProgress(int start, int end, String percent);

  /// No description provided for @homeMeccan.
  ///
  /// In ar, this message translates to:
  /// **'مكية'**
  String get homeMeccan;

  /// No description provided for @homeMedinan.
  ///
  /// In ar, this message translates to:
  /// **'مدنية'**
  String get homeMedinan;

  /// No description provided for @readerAyahCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} آية'**
  String readerAyahCount(int count);

  /// No description provided for @readerSuraAyah.
  ///
  /// In ar, this message translates to:
  /// **'{sura} • آية {aya}'**
  String readerSuraAyah(String sura, String aya);

  /// No description provided for @readerSuraNumber.
  ///
  /// In ar, this message translates to:
  /// **'سورة {n}'**
  String readerSuraNumber(int n);

  /// No description provided for @readerNotice.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه'**
  String get readerNotice;

  /// No description provided for @readerStopOrBackground.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد إيقاف التلاوة أم الاستمرار في الخلفية؟'**
  String get readerStopOrBackground;

  /// No description provided for @readerStop.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف'**
  String get readerStop;

  /// No description provided for @readerKeepPlaying.
  ///
  /// In ar, this message translates to:
  /// **'استمرار'**
  String get readerKeepPlaying;

  /// No description provided for @readerShowCards.
  ///
  /// In ar, this message translates to:
  /// **'عرض الآيات كبطاقات'**
  String get readerShowCards;

  /// No description provided for @readerShowFlow.
  ///
  /// In ar, this message translates to:
  /// **'عرض متصل كالمصحف'**
  String get readerShowFlow;

  /// No description provided for @readerSuraAyat.
  ///
  /// In ar, this message translates to:
  /// **'آيات السورة'**
  String get readerSuraAyat;

  /// No description provided for @readerQuranSura.
  ///
  /// In ar, this message translates to:
  /// **'سورة القران'**
  String get readerQuranSura;

  /// No description provided for @readerContinuePrompt.
  ///
  /// In ar, this message translates to:
  /// **'تريد تكملة القراءة من حيث توقفت؟'**
  String get readerContinuePrompt;

  /// No description provided for @readerYesContinue.
  ///
  /// In ar, this message translates to:
  /// **'نعم، متابعة'**
  String get readerYesContinue;

  /// No description provided for @readerStartOver.
  ///
  /// In ar, this message translates to:
  /// **'البدء من جديد'**
  String get readerStartOver;

  /// No description provided for @readerStopPlayback.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف التشغيل'**
  String get readerStopPlayback;

  /// No description provided for @readerPlayAll.
  ///
  /// In ar, this message translates to:
  /// **'تشغيل الكل'**
  String get readerPlayAll;

  /// No description provided for @readerMiniTitle.
  ///
  /// In ar, this message translates to:
  /// **'{sura} - آية {aya}'**
  String readerMiniTitle(String sura, int aya);

  /// No description provided for @readerPrevAyah.
  ///
  /// In ar, this message translates to:
  /// **'الآية السابقة'**
  String get readerPrevAyah;

  /// No description provided for @readerNextAyah.
  ///
  /// In ar, this message translates to:
  /// **'الآية التالية'**
  String get readerNextAyah;

  /// No description provided for @readerZoomOut.
  ///
  /// In ar, this message translates to:
  /// **'تصغير الخط'**
  String get readerZoomOut;

  /// No description provided for @readerZoomIn.
  ///
  /// In ar, this message translates to:
  /// **'تكبير الخط'**
  String get readerZoomIn;

  /// No description provided for @readerSourceMuyassar.
  ///
  /// In ar, this message translates to:
  /// **'التفسير الميسر'**
  String get readerSourceMuyassar;

  /// No description provided for @readerSourceMukhtasar.
  ///
  /// In ar, this message translates to:
  /// **'المختصر في تفسير القرآن'**
  String get readerSourceMukhtasar;

  /// No description provided for @readerSourceSaadi.
  ///
  /// In ar, this message translates to:
  /// **'تفسير السعدي'**
  String get readerSourceSaadi;

  /// No description provided for @readerMeaning.
  ///
  /// In ar, this message translates to:
  /// **'المعنى'**
  String get readerMeaning;

  /// No description provided for @readerSource.
  ///
  /// In ar, this message translates to:
  /// **'المصدر: {source}'**
  String readerSource(String source);

  /// No description provided for @readerTranslation.
  ///
  /// In ar, this message translates to:
  /// **'الترجمة'**
  String get readerTranslation;

  /// No description provided for @readerReplayWord.
  ///
  /// In ar, this message translates to:
  /// **'إعادة النطق'**
  String get readerReplayWord;

  /// No description provided for @readerAyahTafsir.
  ///
  /// In ar, this message translates to:
  /// **'تفسير الآية'**
  String get readerAyahTafsir;

  /// No description provided for @bookmarkTitle.
  ///
  /// In ar, this message translates to:
  /// **'العلامات'**
  String get bookmarkTitle;

  /// No description provided for @bookmarkAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get bookmarkAll;

  /// No description provided for @bookmarkEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد علامات بعد'**
  String get bookmarkEmpty;

  /// No description provided for @bookmarkEmptyHint.
  ///
  /// In ar, this message translates to:
  /// **'اضغط على أيقونة العلامة بجوار أي آية'**
  String get bookmarkEmptyHint;

  /// No description provided for @bookmarkSaved.
  ///
  /// In ar, this message translates to:
  /// **'علامة محفوظة'**
  String get bookmarkSaved;

  /// No description provided for @bookmarkAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة علامة'**
  String get bookmarkAdd;

  /// No description provided for @bookmarkEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل العلامة'**
  String get bookmarkEdit;

  /// No description provided for @bookmarkNoteHint.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة (اختياري)'**
  String get bookmarkNoteHint;

  /// No description provided for @bookmarkDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get bookmarkDelete;

  /// No description provided for @bookmarkSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get bookmarkSave;

  /// No description provided for @shareStyleEmerald.
  ///
  /// In ar, this message translates to:
  /// **'زمردي'**
  String get shareStyleEmerald;

  /// No description provided for @shareStyleNight.
  ///
  /// In ar, this message translates to:
  /// **'ليلي'**
  String get shareStyleNight;

  /// No description provided for @shareStylePaper.
  ///
  /// In ar, this message translates to:
  /// **'ورقي'**
  String get shareStylePaper;

  /// No description provided for @shareStylePattern.
  ///
  /// In ar, this message translates to:
  /// **'زخرفة'**
  String get shareStylePattern;

  /// No description provided for @shareText.
  ///
  /// In ar, this message translates to:
  /// **'نص'**
  String get shareText;

  /// No description provided for @shareAsImage.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة كصورة'**
  String get shareAsImage;

  /// No description provided for @searchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث بكلمة أو جزء من آية…'**
  String get searchHint;

  /// No description provided for @searchScopeText.
  ///
  /// In ar, this message translates to:
  /// **'نص الآيات'**
  String get searchScopeText;

  /// No description provided for @searchScopeTafsir.
  ///
  /// In ar, this message translates to:
  /// **'بالموضوع (التفسير)'**
  String get searchScopeTafsir;

  /// No description provided for @searchAllSuras.
  ///
  /// In ar, this message translates to:
  /// **'كل السور'**
  String get searchAllSuras;

  /// No description provided for @searchAllJuz.
  ///
  /// In ar, this message translates to:
  /// **'كل الأجزاء'**
  String get searchAllJuz;

  /// No description provided for @searchJuz.
  ///
  /// In ar, this message translates to:
  /// **'الجزء {n}'**
  String searchJuz(int n);

  /// No description provided for @searchTips.
  ///
  /// In ar, this message translates to:
  /// **'ابحث بدون تشكيل، بأي ترتيب للكلمات، أو اختر «بالموضوع» للبحث في معاني الآيات'**
  String get searchTips;

  /// No description provided for @searchNoResults.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج'**
  String get searchNoResults;

  /// No description provided for @searchSuras.
  ///
  /// In ar, this message translates to:
  /// **'السور'**
  String get searchSuras;

  /// No description provided for @searchCapped.
  ///
  /// In ar, this message translates to:
  /// **'تظهر أول 300 نتيجة، حدّد البحث أكثر'**
  String get searchCapped;

  /// No description provided for @searchHitRef.
  ///
  /// In ar, this message translates to:
  /// **'{sura} • آية {aya} • الجزء {juz}'**
  String searchHitRef(String sura, int aya, int juz);

  /// No description provided for @updateRequiredTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحديث مطلوب'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredBody.
  ///
  /// In ar, this message translates to:
  /// **'هذا الإصدار لم يعد مدعومًا. حدّث التطبيق للمتابعة.'**
  String get updateRequiredBody;

  /// No description provided for @updateAvailableTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحديث جديد متاح'**
  String get updateAvailableTitle;

  /// No description provided for @updateAvailableBody.
  ///
  /// In ar, this message translates to:
  /// **'حدّث التطبيق للحصول على أحدث المزايا والإصلاحات.'**
  String get updateAvailableBody;

  /// No description provided for @updateNow.
  ///
  /// In ar, this message translates to:
  /// **'حدّث الآن'**
  String get updateNow;

  /// No description provided for @updateLater.
  ///
  /// In ar, this message translates to:
  /// **'لاحقًا'**
  String get updateLater;

  /// No description provided for @audioPlayFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تشغيل التلاوة. تأكد من الاتصال بالإنترنت أو حمّل السورة.'**
  String get audioPlayFailed;

  /// No description provided for @audioClipFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تشغيل صوت الكلمة. تأكد من الاتصال بالإنترنت.'**
  String get audioClipFailed;

  /// No description provided for @homeLastReadAyahPage.
  ///
  /// In ar, this message translates to:
  /// **'الآية {n} • صفحة {page}'**
  String homeLastReadAyahPage(int n, int page);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'id', 'ms'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
    case 'ms':
      return AppLocalizationsMs();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
