import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';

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
    Locale('bn'),
    Locale('en'),
    Locale('fr'),
    Locale('id'),
    Locale('ms'),
    Locale('tr'),
    Locale('ur')
  ];

  /// No description provided for @tafsirGrouped.
  ///
  /// In ar, this message translates to:
  /// **'تفسير هذه الآية مذكور ضمن تفسير الآيات: ⁨{keys}⁩'**
  String tafsirGrouped(String keys);

  /// No description provided for @tafsirNone.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد تفسير متاح حالياً'**
  String get tafsirNone;

  /// No description provided for @tafsirAyah.
  ///
  /// In ar, this message translates to:
  /// **'آية ⁨{n}⁩'**
  String tafsirAyah(int n);

  /// No description provided for @tafsirOf.
  ///
  /// In ar, this message translates to:
  /// **'تفسير ⁨{name}⁩'**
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
  /// **'الختمة والقراءة اليومية'**
  String get khatmaTitle;

  /// No description provided for @khatmaReminderTitle.
  ///
  /// In ar, this message translates to:
  /// **'ختمتك اليوم'**
  String get khatmaReminderTitle;

  /// No description provided for @khatmaReminderBody.
  ///
  /// In ar, this message translates to:
  /// **'حان وقت قراءة اليوم من ختمتك، ⁨{n}⁩ صفحات تنتظرك'**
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
  /// **'متأخر ⁨{n}⁩ صفحة عن الخطة'**
  String khatmaBehind(int n);

  /// No description provided for @khatmaAhead.
  ///
  /// In ar, this message translates to:
  /// **'متقدم ⁨{n}⁩ صفحة عن الخطة'**
  String khatmaAhead(int n);

  /// No description provided for @khatmaOnTrack.
  ///
  /// In ar, this message translates to:
  /// **'على الخطة تمامًا'**
  String get khatmaOnTrack;

  /// No description provided for @khatmaInDays.
  ///
  /// In ar, this message translates to:
  /// **'ختمة في ⁨{n}⁩ يوم'**
  String khatmaInDays(int n);

  /// No description provided for @khatmaDayOf.
  ///
  /// In ar, this message translates to:
  /// **'اليوم ⁨{day}⁩ من ⁨{total}⁩'**
  String khatmaDayOf(int day, int total);

  /// No description provided for @khatmaPagesOf.
  ///
  /// In ar, this message translates to:
  /// **'⁨{done}⁩ من ⁨{total}⁩ صفحة'**
  String khatmaPagesOf(int done, int total);

  /// No description provided for @khatmaDaysLeft.
  ///
  /// In ar, this message translates to:
  /// **'متبقي ⁨{n}⁩ يوم'**
  String khatmaDaysLeft(int n);

  /// No description provided for @khatmaNextWird.
  ///
  /// In ar, this message translates to:
  /// **'القراءة القادمة'**
  String get khatmaNextWird;

  /// No description provided for @khatmaTodayWird.
  ///
  /// In ar, this message translates to:
  /// **'قراءة اليوم'**
  String get khatmaTodayWird;

  /// No description provided for @khatmaPageRange.
  ///
  /// In ar, this message translates to:
  /// **'صفحة ⁨{from}⁩ - ⁨{to}⁩'**
  String khatmaPageRange(int from, int to);

  /// No description provided for @khatmaDoneToday.
  ///
  /// In ar, this message translates to:
  /// **'أنجزت قراءة اليوم، بارك الله فيك'**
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
  /// **'⁨{sura}⁩ • آية ⁨{n}⁩'**
  String khatmaEdgeAyah(String sura, int n);

  /// No description provided for @khatmaStartReading.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ القراءة'**
  String get khatmaStartReading;

  /// No description provided for @khatmaCompleteWird.
  ///
  /// In ar, this message translates to:
  /// **'أتممت قراءة اليوم'**
  String get khatmaCompleteWird;

  /// No description provided for @khatmaNoReminder.
  ///
  /// In ar, this message translates to:
  /// **'بدون تذكير يومي'**
  String get khatmaNoReminder;

  /// No description provided for @khatmaReminderAt.
  ///
  /// In ar, this message translates to:
  /// **'تذكير يومي الساعة ⁨{time}⁩'**
  String khatmaReminderAt(String time);

  /// No description provided for @khatmaCompletedCount.
  ///
  /// In ar, this message translates to:
  /// **'ختمات مكتملة: ⁨{n}⁩'**
  String khatmaCompletedCount(int n);

  /// No description provided for @khatmaStartNew.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ ختمة جديدة'**
  String get khatmaStartNew;

  /// No description provided for @khatmaSetupHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر المدة، وسنقسم لك المصحف على قراءة يومية'**
  String get khatmaSetupHint;

  /// No description provided for @khatmaCompletedBefore.
  ///
  /// In ar, this message translates to:
  /// **'أتممت ⁨{n}⁩ ختمة من قبل'**
  String khatmaCompletedBefore(int n);

  /// No description provided for @khatmaDays.
  ///
  /// In ar, this message translates to:
  /// **'⁨{n}⁩ يوم'**
  String khatmaDays(int n);

  /// No description provided for @khatmaPagesPerDay.
  ///
  /// In ar, this message translates to:
  /// **'⁨{n}⁩ صفحة يوميًا تقريبًا'**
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

  /// No description provided for @khatmaOpen.
  ///
  /// In ar, this message translates to:
  /// **'مفتوحة'**
  String get khatmaOpen;

  /// No description provided for @khatmaOpenTitle.
  ///
  /// In ar, this message translates to:
  /// **'ختمة مفتوحة'**
  String get khatmaOpenTitle;

  /// No description provided for @khatmaOpenHint.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ على راحتك من غير موعد نهائي، ونحفظ لك مكانك'**
  String get khatmaOpenHint;

  /// No description provided for @khatmaReminderBodyOpen.
  ///
  /// In ar, this message translates to:
  /// **'ختمتك تنتظرك'**
  String get khatmaReminderBodyOpen;

  /// No description provided for @khatmaFromPage.
  ///
  /// In ar, this message translates to:
  /// **'من صفحة ⁨{n}⁩'**
  String khatmaFromPage(int n);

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
  /// **'⁨{day}⁩ ⁨{month}⁩ ⁨{year}⁩ هـ'**
  String hijriDate(int day, String month, int year);

  /// No description provided for @hijriGregorianDate.
  ///
  /// In ar, this message translates to:
  /// **'⁨{date}⁩ م'**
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

  /// No description provided for @prayerMethodSingapore.
  ///
  /// In ar, this message translates to:
  /// **'سنغافورة وماليزيا وإندونيسيا'**
  String get prayerMethodSingapore;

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
  /// **'باقي ⁨5⁩ دقائق على صلاة ⁨{prayer}⁩'**
  String prayerSoonTitle(String prayer);

  /// No description provided for @prayerSoonBody.
  ///
  /// In ar, this message translates to:
  /// **'استعد للصلاة وتوضأ'**
  String get prayerSoonBody;

  /// No description provided for @prayerNowTitle.
  ///
  /// In ar, this message translates to:
  /// **'حان الآن موعد صلاة ⁨{prayer}⁩'**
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
  /// **'البوصلة غير متاحة على هذا الجهاز، اتجاه القبلة ⁦{deg}°⁩ من الشمال'**
  String prayerNoCompass(String deg);

  /// No description provided for @prayerQiblaBearing.
  ///
  /// In ar, this message translates to:
  /// **'اتجاه القبلة: ⁦{deg}°⁩ من الشمال الجغرافي'**
  String prayerQiblaBearing(String deg);

  /// No description provided for @prayerHeading.
  ///
  /// In ar, this message translates to:
  /// **'اتجاه الهاتف: ⁦{deg}°⁩'**
  String prayerHeading(String deg);

  /// No description provided for @prayerCalibrate.
  ///
  /// In ar, this message translates to:
  /// **'للدقة: ابعد الهاتف عن المعادن والمغناطيس، وحرّكه على شكل رقم ⁨8⁩ لمعايرة البوصلة'**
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
  /// **'الصلاة القادمة: ⁨{prayer}⁩'**
  String prayerNext(String prayer);

  /// No description provided for @prayerRowNoLocation.
  ///
  /// In ar, this message translates to:
  /// **'حدّد موقعك لمواقيت الصلاة واتجاه القبلة'**
  String get prayerRowNoLocation;

  /// No description provided for @prayerRowNoLocationHint.
  ///
  /// In ar, this message translates to:
  /// **'اضغط هنا لاستخدام موقعك أو اختيار مدينتك'**
  String get prayerRowNoLocationHint;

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
  /// **'آية اليوم • ⁨{sura}⁩ ⁨{n}⁩'**
  String dailyAyahTitle(String sura, int n);

  /// No description provided for @audioVerseTitle.
  ///
  /// In ar, this message translates to:
  /// **'⁨{sura}⁩ - آية ⁨{ayah}⁩'**
  String audioVerseTitle(String sura, String ayah);

  /// No description provided for @audioSuraNumber.
  ///
  /// In ar, this message translates to:
  /// **'سورة ⁨{n}⁩'**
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
  /// **'تعذّر تحميل ⁨{sura}⁩، تحقق من الإنترنت'**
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
  /// **'سيتم حذف ⁨{size}⁩ من الملفات الصوتية.'**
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
  /// **'القارئ: ⁨{name}⁩'**
  String downloadsReciter(String name);

  /// No description provided for @downloadsUsedSpace.
  ///
  /// In ar, this message translates to:
  /// **'المساحة المستخدمة: ⁨{size}⁩'**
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
  /// **'⁨{done}⁩ من ⁨{total}⁩ آية'**
  String downloadsPartial(String done, String total);

  /// No description provided for @downloadsAyahs.
  ///
  /// In ar, this message translates to:
  /// **'⁨{n}⁩ آية'**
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
  /// **'الإعدادات'**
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

  /// No description provided for @settingsWordSpacing.
  ///
  /// In ar, this message translates to:
  /// **'المسافة بين الكلمات'**
  String get settingsWordSpacing;

  /// No description provided for @settingsFontSize.
  ///
  /// In ar, this message translates to:
  /// **'حجم الخط: ⁨{size}⁩'**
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
  /// **'جاري تهيئة المصحف الشريف... ⁦{percent}%⁩'**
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
  /// **'ابدأ من الآية ⁨{n}⁩'**
  String reciteStartFromAyah(int n);

  /// No description provided for @reciteHelp.
  ///
  /// In ar, this message translates to:
  /// **'ذكّرني بالكلمة إذا توقفت'**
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
  /// **'⁨{n}⁩ ثوان'**
  String reciteSeconds(int n);

  /// No description provided for @reciteLenient.
  ///
  /// In ar, this message translates to:
  /// **'اقبل النطق غير الواضح (للأطفال)'**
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
  /// **'⁨{n}⁩ آية'**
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
  /// **'دقة التلاوة: ⁦{pct}%⁩'**
  String reciteAccuracy(int pct);

  /// No description provided for @reciteHelpedWords.
  ///
  /// In ar, this message translates to:
  /// **'ساعدتك في ⁨{n}⁩ كلمة'**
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
  /// **'الآية ⁨{n}⁩ من ⁨{total}⁩'**
  String reciteAyahOf(String n, int total);

  /// No description provided for @reciteSkipAyah.
  ///
  /// In ar, this message translates to:
  /// **'تخطي الآية'**
  String get reciteSkipAyah;

  /// No description provided for @talqeenTitle.
  ///
  /// In ar, this message translates to:
  /// **'تلقين • ⁨{sura}⁩'**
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
  /// **'أُعيدت الآيات ⁨{n}⁩ مرة حتى أتقنتها'**
  String talqeenRepeats(int n);

  /// No description provided for @talqeenHeard.
  ///
  /// In ar, this message translates to:
  /// **'سمعت: ⁨{text}⁩'**
  String talqeenHeard(String text);

  /// No description provided for @talqeenMic.
  ///
  /// In ar, this message translates to:
  /// **'الميكروفون: ⁨{note}⁩'**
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
  /// **'أُضيفت ⁨{n}⁩ آية من ⁨{sura}⁩ للمراجعة'**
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
  /// **'⁨{n}⁩ آية للمراجعة اليوم'**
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
  /// **'⁨{count}⁩ من ⁨{total}⁩ آية'**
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
  /// **'من الآية ⁨{from}⁩ إلى الآية ⁨{to}⁩'**
  String hifzRange(int from, int to);

  /// No description provided for @hifzAddCount.
  ///
  /// In ar, this message translates to:
  /// **'إضافة ⁨{n}⁩ آية'**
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
  /// **'⁨{n}⁩ من ⁨{total}⁩'**
  String hifzCounter(int n, int total);

  /// No description provided for @hifzVerseRef.
  ///
  /// In ar, this message translates to:
  /// **'⁨{sura}⁩ • آية ⁨{n}⁩'**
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
  /// **'⁨10⁩ أسئلة: أكمل الآية، الآية التالية، ومن أي سورة'**
  String get quizIntro;

  /// No description provided for @quizBest.
  ///
  /// In ar, this message translates to:
  /// **'أفضل نتيجة: ⁨{n}⁩ من ⁨10⁩'**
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
  /// **'نتيجتك: ⁨{score}⁩ من ⁨{total}⁩'**
  String quizScore(int score, int total);

  /// No description provided for @quizRoundTitle.
  ///
  /// In ar, this message translates to:
  /// **'⁨{title}⁩ • ⁨{n}⁩ من ⁨{total}⁩'**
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
  /// **'سورة ⁨{n}⁩'**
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
  /// **'⁨{n}⁩ يوم'**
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
  /// **'آخر ⁨7⁩ أيام'**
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
  /// **'⁨7⁩ أيام متتالية'**
  String get statsAchWeekHint;

  /// No description provided for @statsAchMonth.
  ///
  /// In ar, this message translates to:
  /// **'شهر متواصل'**
  String get statsAchMonth;

  /// No description provided for @statsAchMonthHint.
  ///
  /// In ar, this message translates to:
  /// **'⁨30⁩ يومًا متتالية'**
  String get statsAchMonthHint;

  /// No description provided for @statsAchThousand.
  ///
  /// In ar, this message translates to:
  /// **'ألف آية'**
  String get statsAchThousand;

  /// No description provided for @statsAchThousandHint.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ ⁨1000⁩ آية'**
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
  /// **'الإعدادات'**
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
  /// **'⁨{date}⁩ م'**
  String homeGregorianDate(String date);

  /// No description provided for @homeSuraNumber.
  ///
  /// In ar, this message translates to:
  /// **'سورة رقم ⁨{n}⁩'**
  String homeSuraNumber(int n);

  /// No description provided for @homeContinueReading.
  ///
  /// In ar, this message translates to:
  /// **'متابعة القراءة'**
  String get homeContinueReading;

  /// No description provided for @homeLastReadAyah.
  ///
  /// In ar, this message translates to:
  /// **'الآية ⁨{n}⁩'**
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
  /// **'ستصلك آية كل يوم الساعة ⁨{time}⁩'**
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

  /// No description provided for @homeQuickLibrary.
  ///
  /// In ar, this message translates to:
  /// **'المكتبة'**
  String get homeQuickLibrary;

  /// No description provided for @homeQuickAccess.
  ///
  /// In ar, this message translates to:
  /// **'الوصول السريع'**
  String get homeQuickAccess;

  /// No description provided for @homeStartReading.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ القراءة'**
  String get homeStartReading;

  /// No description provided for @homeStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ'**
  String get homeStart;

  /// No description provided for @homeQuickHifzRecite.
  ///
  /// In ar, this message translates to:
  /// **'الحفظ والتسميع'**
  String get homeQuickHifzRecite;

  /// No description provided for @homeKhatmaYours.
  ///
  /// In ar, this message translates to:
  /// **'ختمتك'**
  String get homeKhatmaYours;

  /// No description provided for @homeKhatmaContinue.
  ///
  /// In ar, this message translates to:
  /// **'متابعة الختمة'**
  String get homeKhatmaContinue;

  /// No description provided for @homeKhatmaStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ ختمة جديدة'**
  String get homeKhatmaStart;

  /// No description provided for @homeKhatmaDoneToday.
  ///
  /// In ar, this message translates to:
  /// **'أنجزت قراءة اليوم ✓'**
  String get homeKhatmaDoneToday;

  /// No description provided for @homeKhatmaToday.
  ///
  /// In ar, this message translates to:
  /// **'قراءة اليوم'**
  String get homeKhatmaToday;

  /// No description provided for @homeKhatmaPitch.
  ///
  /// In ar, this message translates to:
  /// **'قسّم المصحف على أيام مع تذكير يومي'**
  String get homeKhatmaPitch;

  /// No description provided for @homeKhatmaProgress.
  ///
  /// In ar, this message translates to:
  /// **'صفحة ⁨{start}⁩ - ⁨{end}⁩ • ⁦{percent}%⁩ من الختمة'**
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
  /// **'⁨{count}⁩ آية'**
  String readerAyahCount(int count);

  /// No description provided for @readerSuraAyah.
  ///
  /// In ar, this message translates to:
  /// **'⁨{sura}⁩ • آية ⁨{aya}⁩'**
  String readerSuraAyah(String sura, String aya);

  /// No description provided for @readerSuraNumber.
  ///
  /// In ar, this message translates to:
  /// **'سورة ⁨{n}⁩'**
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
  /// **'⁨{sura}⁩ - آية ⁨{aya}⁩'**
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
  /// **'المصدر: ⁨{source}⁩'**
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
  /// **'الجزء ⁨{n}⁩'**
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
  /// **'تظهر أول ⁨300⁩ نتيجة، حدّد البحث أكثر'**
  String get searchCapped;

  /// No description provided for @searchHitRef.
  ///
  /// In ar, this message translates to:
  /// **'⁨{sura}⁩ • آية ⁨{aya}⁩ • الجزء ⁨{juz}⁩'**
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
  /// **'الآية ⁨{n}⁩ • صفحة ⁨{page}⁩'**
  String homeLastReadAyahPage(int n, int page);

  /// No description provided for @prayerSettingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات الصلاة'**
  String get prayerSettingsTitle;

  /// No description provided for @prayerAlertsSection.
  ///
  /// In ar, this message translates to:
  /// **'التنبيهات'**
  String get prayerAlertsSection;

  /// No description provided for @prayerAlertOnTime.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه عند دخول وقت الصلاة'**
  String get prayerAlertOnTime;

  /// No description provided for @prayerAlertOnTimeHint.
  ///
  /// In ar, this message translates to:
  /// **'الصلوات الخمس، والشروق بدون تنبيه'**
  String get prayerAlertOnTimeHint;

  /// No description provided for @prayerTryAdhan.
  ///
  /// In ar, this message translates to:
  /// **'جرّب الأذان'**
  String get prayerTryAdhan;

  /// No description provided for @prayerTryAdhanHint.
  ///
  /// In ar, this message translates to:
  /// **'يصلك تنبيه تجريبي خلال ثوانٍ'**
  String get prayerTryAdhanHint;

  /// No description provided for @prayerTryAdhanSent.
  ///
  /// In ar, this message translates to:
  /// **'سيصلك أذان تجريبي خلال ثوانٍ'**
  String get prayerTryAdhanSent;

  /// No description provided for @prayerExactOn.
  ///
  /// In ar, this message translates to:
  /// **'المنبهات الدقيقة مفعّلة'**
  String get prayerExactOn;

  /// No description provided for @prayerExactOnHint.
  ///
  /// In ar, this message translates to:
  /// **'الأذان يصل في وقته بالضبط'**
  String get prayerExactOnHint;

  /// No description provided for @prayerExactOff.
  ///
  /// In ar, this message translates to:
  /// **'المنبهات الدقيقة غير مفعّلة'**
  String get prayerExactOff;

  /// No description provided for @prayerExactOffHint.
  ///
  /// In ar, this message translates to:
  /// **'قد يتأخر الأذان. اضغط للتفعيل'**
  String get prayerExactOffHint;

  /// No description provided for @prayerPerPrayerSection.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه كل صلاة'**
  String get prayerPerPrayerSection;

  /// No description provided for @prayerCalcSection.
  ///
  /// In ar, this message translates to:
  /// **'الحساب'**
  String get prayerCalcSection;

  /// No description provided for @prayerAsrTime.
  ///
  /// In ar, this message translates to:
  /// **'وقت العصر'**
  String get prayerAsrTime;

  /// No description provided for @prayerAsrHanafiHint.
  ///
  /// In ar, this message translates to:
  /// **'الحنفي (ظل المثلين)'**
  String get prayerAsrHanafiHint;

  /// No description provided for @prayerAsrStandardHint.
  ///
  /// In ar, this message translates to:
  /// **'الجمهور (ظل المثل)'**
  String get prayerAsrStandardHint;

  /// No description provided for @prayerAsrStandard.
  ///
  /// In ar, this message translates to:
  /// **'الجمهور'**
  String get prayerAsrStandard;

  /// No description provided for @prayerAsrHanafi.
  ///
  /// In ar, this message translates to:
  /// **'الحنفي'**
  String get prayerAsrHanafi;

  /// No description provided for @prayerAsrStandardShort.
  ///
  /// In ar, this message translates to:
  /// **'العصر الجمهور'**
  String get prayerAsrStandardShort;

  /// No description provided for @prayerAsrHanafiShort.
  ///
  /// In ar, this message translates to:
  /// **'العصر الحنفي'**
  String get prayerAsrHanafiShort;

  /// No description provided for @prayerHijriSection.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ الهجري'**
  String get prayerHijriSection;

  /// No description provided for @prayerHijriAdjustHint.
  ///
  /// In ar, this message translates to:
  /// **'عدّل يومًا أو يومين حسب رؤية الهلال في بلدك'**
  String get prayerHijriAdjustHint;

  /// No description provided for @prayerHijriMinusDay.
  ///
  /// In ar, this message translates to:
  /// **'يوم أقل'**
  String get prayerHijriMinusDay;

  /// No description provided for @prayerHijriPlusDay.
  ///
  /// In ar, this message translates to:
  /// **'يوم زيادة'**
  String get prayerHijriPlusDay;

  /// No description provided for @prayerHomeScreenSection.
  ///
  /// In ar, this message translates to:
  /// **'الشاشة الرئيسية'**
  String get prayerHomeScreenSection;

  /// No description provided for @prayerAddWidget.
  ///
  /// In ar, this message translates to:
  /// **'أضف ويدجت المواقيت'**
  String get prayerAddWidget;

  /// No description provided for @prayerAddWidgetHint.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة القادمة وعدّ تنازلي على الشاشة الرئيسية'**
  String get prayerAddWidgetHint;

  /// No description provided for @prayerLocationSection.
  ///
  /// In ar, this message translates to:
  /// **'الموقع'**
  String get prayerLocationSection;

  /// No description provided for @prayerCurrentLocation.
  ///
  /// In ar, this message translates to:
  /// **'موقعك الحالي'**
  String get prayerCurrentLocation;

  /// No description provided for @prayerUpdateFromCurrent.
  ///
  /// In ar, this message translates to:
  /// **'تحديث من موقعي الحالي'**
  String get prayerUpdateFromCurrent;

  /// No description provided for @prayerPickCity.
  ///
  /// In ar, this message translates to:
  /// **'اختيار المدينة يدويًا'**
  String get prayerPickCity;

  /// No description provided for @prayerMovedTitle.
  ///
  /// In ar, this message translates to:
  /// **'يبدو أنك في مكان آخر'**
  String get prayerMovedTitle;

  /// No description provided for @prayerMovedBody.
  ///
  /// In ar, this message translates to:
  /// **'حدّث الموقع لتصبح المواقيت واتجاه القبلة صحيحة هنا.'**
  String get prayerMovedBody;

  /// No description provided for @prayerMovedAction.
  ///
  /// In ar, this message translates to:
  /// **'تحديث'**
  String get prayerMovedAction;

  /// No description provided for @prayerLateTitle.
  ///
  /// In ar, this message translates to:
  /// **'قد يتأخر الأذان بضع دقائق'**
  String get prayerLateTitle;

  /// No description provided for @prayerLateBody.
  ///
  /// In ar, this message translates to:
  /// **'اسمح بـ«المنبهات والتذكيرات» ليُرفع الأذان في وقته بالضبط.'**
  String get prayerLateBody;

  /// No description provided for @prayerLateAction.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل'**
  String get prayerLateAction;

  /// No description provided for @prayerHide.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء'**
  String get prayerHide;

  /// No description provided for @prayerHeroSemantics.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة القادمة ⁨{prayer}⁩ الساعة ⁨{time}⁩، بعد ⁨{hours}⁩ ساعة و{minutes} دقيقة'**
  String prayerHeroSemantics(
      String prayer, String time, int hours, int minutes);

  /// No description provided for @prayerTomorrow.
  ///
  /// In ar, this message translates to:
  /// **'غدًا'**
  String get prayerTomorrow;

  /// No description provided for @prayerSince.
  ///
  /// In ar, this message translates to:
  /// **'بعد ⁨{prayer}⁩ ⁨{time}⁩'**
  String prayerSince(String prayer, String time);

  /// No description provided for @prayerElapsed.
  ///
  /// In ar, this message translates to:
  /// **'مضى ⁦{pct}%⁩ من الوقت'**
  String prayerElapsed(int pct);

  /// No description provided for @prayerAdhanOn.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه الأذان مفعّل'**
  String get prayerAdhanOn;

  /// No description provided for @prayerAdhanOff.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه الأذان متوقف'**
  String get prayerAdhanOff;

  /// No description provided for @prayerRemaining.
  ///
  /// In ar, this message translates to:
  /// **'متبقٍ'**
  String get prayerRemaining;

  /// No description provided for @prayerSunriseNote.
  ///
  /// In ar, this message translates to:
  /// **'للعلم، ليس وقت صلاة'**
  String get prayerSunriseNote;

  /// No description provided for @prayerUpcoming.
  ///
  /// In ar, this message translates to:
  /// **'القادمة'**
  String get prayerUpcoming;

  /// No description provided for @prayerAlertTooltip.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه ⁨{prayer}⁩: ⁨{mode}⁩'**
  String prayerAlertTooltip(String prayer, String mode);

  /// No description provided for @prayerAlertTitle.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه صلاة ⁨{prayer}⁩'**
  String prayerAlertTitle(String prayer);

  /// No description provided for @prayerAlertAllOff.
  ///
  /// In ar, this message translates to:
  /// **'التنبيه العام متوقف. فعّله من الإعدادات ليعمل هذا الاختيار.'**
  String get prayerAlertAllOff;

  /// No description provided for @prayerAlertType.
  ///
  /// In ar, this message translates to:
  /// **'نوع التنبيه'**
  String get prayerAlertType;

  /// No description provided for @prayerAlertAdhan.
  ///
  /// In ar, this message translates to:
  /// **'أذان'**
  String get prayerAlertAdhan;

  /// No description provided for @prayerAlertNotify.
  ///
  /// In ar, this message translates to:
  /// **'إشعار'**
  String get prayerAlertNotify;

  /// No description provided for @prayerAlertOff.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف'**
  String get prayerAlertOff;

  /// No description provided for @prayerReminderBefore.
  ///
  /// In ar, this message translates to:
  /// **'تذكير قبل الصلاة'**
  String get prayerReminderBefore;

  /// No description provided for @prayerReminderNone.
  ///
  /// In ar, this message translates to:
  /// **'بدون'**
  String get prayerReminderNone;

  /// No description provided for @prayerMinutesShort.
  ///
  /// In ar, this message translates to:
  /// **'⁨{n}⁩ د'**
  String prayerMinutesShort(int n);

  /// No description provided for @prayerReminderOnly.
  ///
  /// In ar, this message translates to:
  /// **'سيصلك التذكير فقط، دون تنبيه عند دخول الوقت.'**
  String get prayerReminderOnly;

  /// No description provided for @prayerAlertSummaryReminder.
  ///
  /// In ar, this message translates to:
  /// **'⁨{mode}⁩ • تذكير قبلها بـ ⁨{n}⁩ د'**
  String prayerAlertSummaryReminder(String mode, int n);

  /// No description provided for @prayerReminderTitle.
  ///
  /// In ar, this message translates to:
  /// **'بعد ⁨{n}⁩ دقيقة: صلاة ⁨{prayer}⁩'**
  String prayerReminderTitle(int n, String prayer);

  /// No description provided for @prayerIntroTitle.
  ///
  /// In ar, this message translates to:
  /// **'مواقيت دقيقة لمكانك'**
  String get prayerIntroTitle;

  /// No description provided for @prayerIntroBody.
  ///
  /// In ar, this message translates to:
  /// **'نستخدم موقعك التقريبي لحساب مواقيت الصلاة واتجاه القبلة. يبقى الموقع على جهازك ولا يُرسل لأي مكان.'**
  String get prayerIntroBody;

  /// No description provided for @prayerUseMyLocation.
  ///
  /// In ar, this message translates to:
  /// **'استخدام موقعي'**
  String get prayerUseMyLocation;

  /// No description provided for @prayerSearchCity.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن مدينة'**
  String get prayerSearchCity;

  /// No description provided for @prayerNoCity.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مدينة بهذا الاسم'**
  String get prayerNoCity;

  /// No description provided for @adhanName.
  ///
  /// In ar, this message translates to:
  /// **'الأذان'**
  String get adhanName;

  /// No description provided for @adhanFajr.
  ///
  /// In ar, this message translates to:
  /// **'أذان الفجر'**
  String get adhanFajr;

  /// No description provided for @adhanTestTitle.
  ///
  /// In ar, this message translates to:
  /// **'أذان تجريبي'**
  String get adhanTestTitle;

  /// No description provided for @adhanTestBody.
  ///
  /// In ar, this message translates to:
  /// **'هكذا يصلك تنبيه دخول وقت الصلاة'**
  String get adhanTestBody;

  /// No description provided for @notifAdhanChannelDesc.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه عند دخول وقت كل صلاة'**
  String get notifAdhanChannelDesc;

  /// No description provided for @notifStopAdhan.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف الأذان'**
  String get notifStopAdhan;

  /// No description provided for @notifPrayerNotifyChannel.
  ///
  /// In ar, this message translates to:
  /// **'وقت الصلاة (إشعار)'**
  String get notifPrayerNotifyChannel;

  /// No description provided for @notifPrayerNotifyChannelDesc.
  ///
  /// In ar, this message translates to:
  /// **'إشعار بنغمة عادية للصلوات المضبوطة على «إشعار»'**
  String get notifPrayerNotifyChannelDesc;

  /// No description provided for @notifReminderChannelDesc.
  ///
  /// In ar, this message translates to:
  /// **'تذكير قبل دخول وقت الصلاة بدقائق'**
  String get notifReminderChannelDesc;

  /// No description provided for @adhanSoundTitle.
  ///
  /// In ar, this message translates to:
  /// **'صوت الأذان'**
  String get adhanSoundTitle;

  /// No description provided for @adhanSoundAllPrayers.
  ///
  /// In ar, this message translates to:
  /// **'كل الصلوات'**
  String get adhanSoundAllPrayers;

  /// No description provided for @adhanSoundFajrHint.
  ///
  /// In ar, this message translates to:
  /// **'أذان الفجر فيه «الصلاة خير من النوم»، فيمكنك اختيار صوت خاص به.'**
  String get adhanSoundFajrHint;

  /// No description provided for @adhanSoundAllHint.
  ///
  /// In ar, this message translates to:
  /// **'الصوت الذي يُرفع به الأذان عند دخول وقت كل صلاة.'**
  String get adhanSoundAllHint;

  /// No description provided for @adhanSoundOnPhone.
  ///
  /// In ar, this message translates to:
  /// **'على هاتفك'**
  String get adhanSoundOnPhone;

  /// No description provided for @adhanSoundSame.
  ///
  /// In ar, this message translates to:
  /// **'نفس صوت الأذان'**
  String get adhanSoundSame;

  /// No description provided for @adhanSoundBuiltin.
  ///
  /// In ar, this message translates to:
  /// **'أذان الحرم المكي • عبدالملك الملا'**
  String get adhanSoundBuiltin;

  /// No description provided for @adhanSoundBuiltinHint.
  ///
  /// In ar, this message translates to:
  /// **'مدمج في التطبيق، يعمل بدون إنترنت'**
  String get adhanSoundBuiltinHint;

  /// No description provided for @adhanSoundDefaultTone.
  ///
  /// In ar, this message translates to:
  /// **'نغمة الإشعار الافتراضية'**
  String get adhanSoundDefaultTone;

  /// No description provided for @adhanSoundDefaultToneHint.
  ///
  /// In ar, this message translates to:
  /// **'نغمة الهاتف المعتادة'**
  String get adhanSoundDefaultToneHint;

  /// No description provided for @adhanSoundFile.
  ///
  /// In ar, this message translates to:
  /// **'ملف من هاتفك'**
  String get adhanSoundFile;

  /// No description provided for @adhanSoundFileHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر أي ملف صوتي لديك'**
  String get adhanSoundFileHint;

  /// No description provided for @adhanSoundDownloadable.
  ///
  /// In ar, this message translates to:
  /// **'أصوات تُحمَّل مرة واحدة'**
  String get adhanSoundDownloadable;

  /// No description provided for @adhanSoundCatalogTip.
  ///
  /// In ar, this message translates to:
  /// **'اضغط على أي صوت ليُحمَّل مرة واحدة ويصبح صوت الأذان، ثم يعمل دون إنترنت. زر التشغيل يُسمعك عيّنة أولًا.'**
  String get adhanSoundCatalogTip;

  /// No description provided for @adhanSoundLoadingList.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ تحميل قائمة الأصوات…'**
  String get adhanSoundLoadingList;

  /// No description provided for @adhanSoundListFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل قائمة الأصوات'**
  String get adhanSoundListFailed;

  /// No description provided for @adhanSoundListFailedHint.
  ///
  /// In ar, this message translates to:
  /// **'تأكد من الاتصال بالإنترنت وحاول مجددًا'**
  String get adhanSoundListFailedHint;

  /// No description provided for @retryAction.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retryAction;

  /// No description provided for @adhanSoundComingSoon.
  ///
  /// In ar, this message translates to:
  /// **'أصوات المؤذنين قريبًا'**
  String get adhanSoundComingSoon;

  /// No description provided for @adhanSoundComingSoonHint.
  ///
  /// In ar, this message translates to:
  /// **'تُضاف هنا دون تحديث التطبيق'**
  String get adhanSoundComingSoonHint;

  /// No description provided for @adhanSoundStopSample.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف العيّنة'**
  String get adhanSoundStopSample;

  /// No description provided for @adhanSoundPlaySample.
  ///
  /// In ar, this message translates to:
  /// **'تشغيل عيّنة'**
  String get adhanSoundPlaySample;

  /// No description provided for @adhanSoundPlaySampleOf.
  ///
  /// In ar, this message translates to:
  /// **'تشغيل عيّنة من ⁨{name}⁩'**
  String adhanSoundPlaySampleOf(String name);

  /// No description provided for @adhanSoundFajrVersion.
  ///
  /// In ar, this message translates to:
  /// **'نسخة الفجر'**
  String get adhanSoundFajrVersion;

  /// No description provided for @adhanSoundSample.
  ///
  /// In ar, this message translates to:
  /// **'عيّنة'**
  String get adhanSoundSample;

  /// No description provided for @adhanSoundLoading.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التحميل…'**
  String get adhanSoundLoading;

  /// No description provided for @adhanSoundDownloaded.
  ///
  /// In ar, this message translates to:
  /// **'صوت محمّل'**
  String get adhanSoundDownloaded;

  /// No description provided for @adhanSoundFailed.
  ///
  /// In ar, this message translates to:
  /// **'حدثت مشكلة، حاول مجددًا'**
  String get adhanSoundFailed;

  /// No description provided for @adhanSoundDenied.
  ///
  /// In ar, this message translates to:
  /// **'نحتاج إذن التخزين ليتمكن الهاتف من تشغيل الصوت'**
  String get adhanSoundDenied;

  /// No description provided for @adhanSoundDownloadStopped.
  ///
  /// In ar, this message translates to:
  /// **'توقف التحميل. تأكد من الاتصال وحاول مجددًا'**
  String get adhanSoundDownloadStopped;

  /// No description provided for @adhanSoundTooBig.
  ///
  /// In ar, this message translates to:
  /// **'الملف أكبر من ⁨20⁩ م.ب، اختر ملفًا أصغر'**
  String get adhanSoundTooBig;

  /// No description provided for @adhanSoundPreviewFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تشغيل العيّنة. تأكد من الاتصال وحاول مجددًا'**
  String get adhanSoundPreviewFailed;

  /// No description provided for @adhanSoundSet.
  ///
  /// In ar, this message translates to:
  /// **'{kind, select, fajr{أصبح صوت أذان الفجر} other{أصبح صوت الأذان}}'**
  String adhanSoundSet(String kind);

  /// No description provided for @adhanSoundDownloadedSet.
  ///
  /// In ar, this message translates to:
  /// **'{kind, select, fajr{تم التحميل، وأصبح صوت أذان الفجر} other{تم التحميل، وأصبح صوت الأذان}}'**
  String adhanSoundDownloadedSet(String kind);

  /// No description provided for @adhanSoundCopiedSet.
  ///
  /// In ar, this message translates to:
  /// **'{kind, select, fajr{نُسخ الملف داخل التطبيق، وأصبح صوت أذان الفجر} other{نُسخ الملف داخل التطبيق، وأصبح صوت الأذان}}'**
  String adhanSoundCopiedSet(String kind);

  /// No description provided for @qiblaAccuracy.
  ///
  /// In ar, this message translates to:
  /// **'دقة البوصلة: ⁨{level}⁩'**
  String qiblaAccuracy(String level);

  /// No description provided for @qiblaAccHigh.
  ///
  /// In ar, this message translates to:
  /// **'عالية'**
  String get qiblaAccHigh;

  /// No description provided for @qiblaAccMedium.
  ///
  /// In ar, this message translates to:
  /// **'متوسطة'**
  String get qiblaAccMedium;

  /// No description provided for @qiblaAccLow.
  ///
  /// In ar, this message translates to:
  /// **'منخفضة'**
  String get qiblaAccLow;

  /// No description provided for @qiblaAccUnknown.
  ///
  /// In ar, this message translates to:
  /// **'غير معروفة'**
  String get qiblaAccUnknown;

  /// No description provided for @qiblaCalibrate.
  ///
  /// In ar, this message translates to:
  /// **'معايرة'**
  String get qiblaCalibrate;

  /// No description provided for @qiblaLowAccuracy.
  ///
  /// In ar, this message translates to:
  /// **'دقة البوصلة منخفضة، والاتجاه قد يكون غير صحيح.'**
  String get qiblaLowAccuracy;

  /// No description provided for @qiblaCalibrateTitle.
  ///
  /// In ar, this message translates to:
  /// **'معايرة البوصلة'**
  String get qiblaCalibrateTitle;

  /// No description provided for @qiblaCalibrateTip1.
  ///
  /// In ar, this message translates to:
  /// **'حرّك الهاتف في الهواء على شكل الرقم ⁨8⁩، من ⁨3⁩ إلى ⁨4⁩ مرات.'**
  String get qiblaCalibrateTip1;

  /// No description provided for @qiblaCalibrateTip2.
  ///
  /// In ar, this message translates to:
  /// **'ابتعد عن الأجهزة المعدنية والمغناطيس وجرابات المغناطيس.'**
  String get qiblaCalibrateTip2;

  /// No description provided for @qiblaCalibrateTip3.
  ///
  /// In ar, this message translates to:
  /// **'أمسك الهاتف أفقيًا موازيًا للأرض وأنت تقرأ الاتجاه.'**
  String get qiblaCalibrateTip3;

  /// No description provided for @qiblaNoSensor.
  ///
  /// In ar, this message translates to:
  /// **'هذا الجهاز لا يحتوي على حساس بوصلة، فهنا طرق بديلة لمعرفة الاتجاه.'**
  String get qiblaNoSensor;

  /// No description provided for @qiblaToward.
  ///
  /// In ar, this message translates to:
  /// **'نحو ⁨{dir}⁩، من الشمال الجغرافي'**
  String qiblaToward(String dir);

  /// No description provided for @qiblaBySun.
  ///
  /// In ar, this message translates to:
  /// **'بالشمس'**
  String get qiblaBySun;

  /// No description provided for @qiblaRight.
  ///
  /// In ar, this message translates to:
  /// **'يمينًا'**
  String get qiblaRight;

  /// No description provided for @qiblaLeft.
  ///
  /// In ar, this message translates to:
  /// **'يسارًا'**
  String get qiblaLeft;

  /// No description provided for @qiblaSunTurn.
  ///
  /// In ar, this message translates to:
  /// **'قف مواجهًا الشمس، ثم استدر ⁨{dir}⁩ بمقدار ⁦{deg}°⁩ تقريبًا لتواجه القبلة.'**
  String qiblaSunTurn(String dir, int deg);

  /// No description provided for @qiblaSunDown.
  ///
  /// In ar, this message translates to:
  /// **'الشمس غير ظاهرة الآن. استخدم الاتجاه بالدرجات أو محراب أقرب مسجد.'**
  String get qiblaSunDown;

  /// No description provided for @qiblaAroundYou.
  ///
  /// In ar, this message translates to:
  /// **'من حولك'**
  String get qiblaAroundYou;

  /// No description provided for @qiblaMihrab.
  ///
  /// In ar, this message translates to:
  /// **'محراب أي مسجد قريب يشير إلى القبلة.'**
  String get qiblaMihrab;

  /// No description provided for @qiblaReading.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ قراءة البوصلة…'**
  String get qiblaReading;

  /// No description provided for @qiblaTurn.
  ///
  /// In ar, this message translates to:
  /// **'استدر ⁨{dir}⁩ ⁦{deg}°⁩'**
  String qiblaTurn(String dir, int deg);

  /// No description provided for @qiblaYourHeading.
  ///
  /// In ar, this message translates to:
  /// **'اتجاهك'**
  String get qiblaYourHeading;

  /// No description provided for @qiblaDeclination.
  ///
  /// In ar, this message translates to:
  /// **'الانحراف المغناطيسي'**
  String get qiblaDeclination;

  /// No description provided for @qiblaFooter.
  ///
  /// In ar, this message translates to:
  /// **'القبلة محسوبة من الشمال الجغرافي. أمسك الهاتف أفقيًا وابتعد عن المعادن والمغناطيس.'**
  String get qiblaFooter;

  /// No description provided for @qiblaDirN.
  ///
  /// In ar, this message translates to:
  /// **'الشمال'**
  String get qiblaDirN;

  /// No description provided for @qiblaDirNE.
  ///
  /// In ar, this message translates to:
  /// **'الشمال الشرقي'**
  String get qiblaDirNE;

  /// No description provided for @qiblaDirE.
  ///
  /// In ar, this message translates to:
  /// **'الشرق'**
  String get qiblaDirE;

  /// No description provided for @qiblaDirSE.
  ///
  /// In ar, this message translates to:
  /// **'الجنوب الشرقي'**
  String get qiblaDirSE;

  /// No description provided for @qiblaDirS.
  ///
  /// In ar, this message translates to:
  /// **'الجنوب'**
  String get qiblaDirS;

  /// No description provided for @qiblaDirSW.
  ///
  /// In ar, this message translates to:
  /// **'الجنوب الغربي'**
  String get qiblaDirSW;

  /// No description provided for @qiblaDirW.
  ///
  /// In ar, this message translates to:
  /// **'الغرب'**
  String get qiblaDirW;

  /// No description provided for @qiblaDirNW.
  ///
  /// In ar, this message translates to:
  /// **'الشمال الغربي'**
  String get qiblaDirNW;

  /// No description provided for @readerJuzLabel.
  ///
  /// In ar, this message translates to:
  /// **'الجزء ⁨{n}⁩'**
  String readerJuzLabel(String n);

  /// No description provided for @readerHizbLabel.
  ///
  /// In ar, this message translates to:
  /// **'الحزب ⁨{n}⁩'**
  String readerHizbLabel(String n);

  /// No description provided for @readerHizbQuarter.
  ///
  /// In ar, this message translates to:
  /// **'ربع الحزب ⁨{n}⁩'**
  String readerHizbQuarter(String n);

  /// No description provided for @readerHizbHalf.
  ///
  /// In ar, this message translates to:
  /// **'نصف الحزب ⁨{n}⁩'**
  String readerHizbHalf(String n);

  /// No description provided for @readerHizbThreeQuarters.
  ///
  /// In ar, this message translates to:
  /// **'ثلاثة أرباع الحزب ⁨{n}⁩'**
  String readerHizbThreeQuarters(String n);

  /// No description provided for @readerPrevSura.
  ///
  /// In ar, this message translates to:
  /// **'السورة السابقة'**
  String get readerPrevSura;

  /// No description provided for @readerNextSura.
  ///
  /// In ar, this message translates to:
  /// **'السورة التالية'**
  String get readerNextSura;

  /// No description provided for @readerMore.
  ///
  /// In ar, this message translates to:
  /// **'المزيد'**
  String get readerMore;

  /// No description provided for @readerFontSize.
  ///
  /// In ar, this message translates to:
  /// **'حجم الخط'**
  String get readerFontSize;

  /// No description provided for @readerCancelDownloadPct.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء التحميل (⁦{pct}٪⁩)'**
  String readerCancelDownloadPct(String pct);

  /// No description provided for @readerSuraDownloaded.
  ///
  /// In ar, this message translates to:
  /// **'السورة محمّلة'**
  String get readerSuraDownloaded;

  /// No description provided for @readerDownloadSura.
  ///
  /// In ar, this message translates to:
  /// **'تحميل السورة'**
  String get readerDownloadSura;

  /// No description provided for @readerRecitationSettings.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات التلاوة'**
  String get readerRecitationSettings;

  /// No description provided for @readerPlayAyah.
  ///
  /// In ar, this message translates to:
  /// **'تشغيل الآية'**
  String get readerPlayAyah;

  /// No description provided for @readerPlayFromAyah.
  ///
  /// In ar, this message translates to:
  /// **'تشغيل من هذه الآية'**
  String get readerPlayFromAyah;

  /// No description provided for @readerTafsir.
  ///
  /// In ar, this message translates to:
  /// **'التفسير'**
  String get readerTafsir;

  /// No description provided for @readerWordMeanings.
  ///
  /// In ar, this message translates to:
  /// **'معاني الكلمات'**
  String get readerWordMeanings;

  /// No description provided for @readerShareAyah.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة الآية'**
  String get readerShareAyah;

  /// No description provided for @readerAyahOptions.
  ///
  /// In ar, this message translates to:
  /// **'خيارات الآية'**
  String get readerAyahOptions;

  /// No description provided for @readerSajdaMark.
  ///
  /// In ar, this message translates to:
  /// **'موضع سجدة'**
  String get readerSajdaMark;

  /// No description provided for @audioAyahLoadFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل الآية. تأكد من الاتصال بالإنترنت أو حمّل السورة.'**
  String get audioAyahLoadFailed;

  /// No description provided for @prayerAutoLocation.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الموقع تلقائيًا'**
  String get prayerAutoLocation;

  /// No description provided for @prayerAutoLocationOn.
  ///
  /// In ar, this message translates to:
  /// **'يتبع مكانك'**
  String get prayerAutoLocationOn;

  /// No description provided for @prayerAutoLocationOff.
  ///
  /// In ar, this message translates to:
  /// **'اختر من مدنك المحفوظة أو أضف مدينة'**
  String get prayerAutoLocationOff;

  /// No description provided for @prayerAddCity.
  ///
  /// In ar, this message translates to:
  /// **'إضافة مدينة'**
  String get prayerAddCity;

  /// No description provided for @prayerRemoveCity.
  ///
  /// In ar, this message translates to:
  /// **'حذف المدينة'**
  String get prayerRemoveCity;

  /// No description provided for @readerModeTipTitle.
  ///
  /// In ar, this message translates to:
  /// **'ثلاث طرق للقراءة'**
  String get readerModeTipTitle;

  /// No description provided for @readerModeTipBody.
  ///
  /// In ar, this message translates to:
  /// **'من هذا الزر تختار بين بطاقات الآيات، والنص المتصل، وصفحات المصحف كما في المصحف المطبوع.'**
  String get readerModeTipBody;

  /// No description provided for @readerModeTipOk.
  ///
  /// In ar, this message translates to:
  /// **'فهمت'**
  String get readerModeTipOk;

  /// No description provided for @ramadanMode.
  ///
  /// In ar, this message translates to:
  /// **'وضع رمضان'**
  String get ramadanMode;

  /// No description provided for @ramadanModeAuto.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي'**
  String get ramadanModeAuto;

  /// No description provided for @ramadanModeOn.
  ///
  /// In ar, this message translates to:
  /// **'تشغيل'**
  String get ramadanModeOn;

  /// No description provided for @ramadanModeOff.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف'**
  String get ramadanModeOff;

  /// No description provided for @ramadanModeHint.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي: يظهر في شهر رمضان حسب التاريخ الهجري. تشغيل: لمعاينته في أي وقت.'**
  String get ramadanModeHint;

  /// No description provided for @ramadanKareem.
  ///
  /// In ar, this message translates to:
  /// **'رمضان كريم'**
  String get ramadanKareem;

  /// No description provided for @ramadanTodayDay.
  ///
  /// In ar, this message translates to:
  /// **'اليوم ⁨{day}⁩ من رمضان'**
  String ramadanTodayDay(String day);

  /// No description provided for @ramadanStartsOn.
  ///
  /// In ar, this message translates to:
  /// **'أول رمضان ⁨{date}⁩'**
  String ramadanStartsOn(String date);

  /// No description provided for @ramadanUntilIftar.
  ///
  /// In ar, this message translates to:
  /// **'باقي على الإفطار'**
  String get ramadanUntilIftar;

  /// No description provided for @ramadanUntilImsak.
  ///
  /// In ar, this message translates to:
  /// **'باقي على الإمساك'**
  String get ramadanUntilImsak;

  /// No description provided for @ramadanImsak.
  ///
  /// In ar, this message translates to:
  /// **'الإمساك'**
  String get ramadanImsak;

  /// No description provided for @ramadanIftar.
  ///
  /// In ar, this message translates to:
  /// **'الإفطار'**
  String get ramadanIftar;

  /// No description provided for @ramadanIftarDuaTitle.
  ///
  /// In ar, this message translates to:
  /// **'دعاء الإفطار'**
  String get ramadanIftarDuaTitle;

  /// No description provided for @ramadanIftarDuaMeaning.
  ///
  /// In ar, this message translates to:
  /// **'رواه أبو داود'**
  String get ramadanIftarDuaMeaning;

  /// No description provided for @ramadanKhatmaTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختم القرآن في رمضان'**
  String get ramadanKhatmaTitle;

  /// No description provided for @ramadanKhatmaPitch.
  ///
  /// In ar, this message translates to:
  /// **'ختمة في ⁨{days}⁩ يوم • ⁨{pages}⁩ صفحة يوميًا'**
  String ramadanKhatmaPitch(String days, String pages);

  /// No description provided for @ramadanKhatmaStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ'**
  String get ramadanKhatmaStart;

  /// No description provided for @ramadanImsakiya.
  ///
  /// In ar, this message translates to:
  /// **'إمساكية رمضان'**
  String get ramadanImsakiya;

  /// No description provided for @ramadanImsakiyaTitle.
  ///
  /// In ar, this message translates to:
  /// **'إمساكية رمضان ⁨{year}⁩ هـ'**
  String ramadanImsakiyaTitle(String year);

  /// No description provided for @ramadanNoLocation.
  ///
  /// In ar, this message translates to:
  /// **'حدّد موقعك في شاشة مواقيت الصلاة لتظهر مواعيد الإمساك والإفطار.'**
  String get ramadanNoLocation;

  /// No description provided for @ramadanOpenPrayer.
  ///
  /// In ar, this message translates to:
  /// **'فتح مواقيت الصلاة'**
  String get ramadanOpenPrayer;

  /// No description provided for @ramadanDayCol.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get ramadanDayCol;

  /// No description provided for @ramadanImsakBefore.
  ///
  /// In ar, this message translates to:
  /// **'الإمساك قبل الفجر'**
  String get ramadanImsakBefore;

  /// No description provided for @ramadanSuhoorAlert.
  ///
  /// In ar, this message translates to:
  /// **'تذكير السحور'**
  String get ramadanSuhoorAlert;

  /// No description provided for @ramadanSuhoorAlertHint.
  ///
  /// In ar, this message translates to:
  /// **'قبل الإمساك بـ ⁨{m}⁩ دقيقة، في أيام رمضان فقط'**
  String ramadanSuhoorAlertHint(String m);

  /// No description provided for @ramadanIftarAlert.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه الإفطار'**
  String get ramadanIftarAlert;

  /// No description provided for @ramadanIftarAlertHint.
  ///
  /// In ar, this message translates to:
  /// **'عند المغرب، في أيام رمضان فقط'**
  String get ramadanIftarAlertHint;

  /// No description provided for @ramadanSuhoorNotifTitle.
  ///
  /// In ar, this message translates to:
  /// **'السحور'**
  String get ramadanSuhoorNotifTitle;

  /// No description provided for @ramadanSuhoorNotifBody.
  ///
  /// In ar, this message translates to:
  /// **'باقي ⁨{m}⁩ دقيقة على الإمساك. تسحّروا فإن في السحور بركة'**
  String ramadanSuhoorNotifBody(String m);

  /// No description provided for @ramadanIftarNotifTitle.
  ///
  /// In ar, this message translates to:
  /// **'حان وقت الإفطار'**
  String get ramadanIftarNotifTitle;

  /// No description provided for @ramadanIftarNotifBody.
  ///
  /// In ar, this message translates to:
  /// **'ذهب الظمأ وابتلّت العروق وثبت الأجر إن شاء الله'**
  String get ramadanIftarNotifBody;

  /// No description provided for @backupTitle.
  ///
  /// In ar, this message translates to:
  /// **'النسخ الاحتياطي'**
  String get backupTitle;

  /// No description provided for @backupHint.
  ///
  /// In ar, this message translates to:
  /// **'احفظ علاماتك وختمتك وحفظك وموضع قراءتك وإعداداتك في ملف واحد، لتنقلها إلى هاتف جديد أو بعد إعادة التثبيت.'**
  String get backupHint;

  /// No description provided for @backupExport.
  ///
  /// In ar, this message translates to:
  /// **'تصدير نسخة'**
  String get backupExport;

  /// No description provided for @backupExportHint.
  ///
  /// In ar, this message translates to:
  /// **'احفظ الملف في «الملفات» أو iCloud Drive أو Google Drive، أو أرسله لنفسك'**
  String get backupExportHint;

  /// No description provided for @backupRestore.
  ///
  /// In ar, this message translates to:
  /// **'استعادة من ملف'**
  String get backupRestore;

  /// No description provided for @backupRestoreHint.
  ///
  /// In ar, this message translates to:
  /// **'تحل بيانات الملف محل بياناتك الحالية على هذا الهاتف'**
  String get backupRestoreHint;

  /// No description provided for @backupExportFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تصدير النسخة.'**
  String get backupExportFailed;

  /// No description provided for @backupInvalid.
  ///
  /// In ar, this message translates to:
  /// **'هذا الملف ليس نسخة احتياطية من التطبيق.'**
  String get backupInvalid;

  /// No description provided for @backupTooNew.
  ///
  /// In ar, this message translates to:
  /// **'هذه النسخة من إصدار أحدث من التطبيق. حدّث التطبيق ثم أعد المحاولة.'**
  String get backupTooNew;

  /// No description provided for @backupConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'استعادة هذه النسخة؟'**
  String get backupConfirmTitle;

  /// No description provided for @backupConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'نسخة بتاريخ {date}\n\nالعلامات: {bookmarks}\nآيات الحفظ: {cards}\nأيام القراءة: {days}\nالإعدادات: {settings}\n\nستحل محل بياناتك الحالية على هذا الهاتف، ولا يمكن التراجع.'**
  String backupConfirmBody(
      DateTime date, int bookmarks, int cards, int days, int settings);

  /// No description provided for @backupConfirmAction.
  ///
  /// In ar, this message translates to:
  /// **'استعادة'**
  String get backupConfirmAction;

  /// No description provided for @backupRestored.
  ///
  /// In ar, this message translates to:
  /// **'تمت استعادة بياناتك.'**
  String get backupRestored;

  /// No description provided for @backupRestoreFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّرت الاستعادة، ولم تتغير بياناتك.'**
  String get backupRestoreFailed;

  /// No description provided for @homeQuickAzkar.
  ///
  /// In ar, this message translates to:
  /// **'الأذكار'**
  String get homeQuickAzkar;

  /// No description provided for @azkarTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأذكار'**
  String get azkarTitle;

  /// No description provided for @azkarMorning.
  ///
  /// In ar, this message translates to:
  /// **'أذكار الصباح'**
  String get azkarMorning;

  /// No description provided for @azkarEvening.
  ///
  /// In ar, this message translates to:
  /// **'أذكار المساء'**
  String get azkarEvening;

  /// No description provided for @azkarAfterPrayer.
  ///
  /// In ar, this message translates to:
  /// **'أذكار بعد الصلاة'**
  String get azkarAfterPrayer;

  /// No description provided for @azkarSleep.
  ///
  /// In ar, this message translates to:
  /// **'أذكار النوم'**
  String get azkarSleep;

  /// No description provided for @azkarProgress.
  ///
  /// In ar, this message translates to:
  /// **'⁨{done}⁩ من ⁨{total}⁩'**
  String azkarProgress(String done, String total);

  /// No description provided for @azkarRepeat.
  ///
  /// In ar, this message translates to:
  /// **'التكرار: ⁨{count}⁩'**
  String azkarRepeat(String count);

  /// No description provided for @azkarTapHint.
  ///
  /// In ar, this message translates to:
  /// **'اضغط على الذكر لتعدّه'**
  String get azkarTapHint;

  /// No description provided for @azkarAllDone.
  ///
  /// In ar, this message translates to:
  /// **'أتممتَ أذكار هذا القسم، تقبّل الله منك'**
  String get azkarAllDone;

  /// No description provided for @azkarRemindersTitle.
  ///
  /// In ar, this message translates to:
  /// **'تذكيرات الأذكار'**
  String get azkarRemindersTitle;

  /// No description provided for @azkarMorningReminder.
  ///
  /// In ar, this message translates to:
  /// **'تذكير أذكار الصباح'**
  String get azkarMorningReminder;

  /// No description provided for @azkarEveningReminder.
  ///
  /// In ar, this message translates to:
  /// **'تذكير أذكار المساء'**
  String get azkarEveningReminder;

  /// No description provided for @azkarReminderTime.
  ///
  /// In ar, this message translates to:
  /// **'وقت التذكير'**
  String get azkarReminderTime;

  /// No description provided for @azkarReminderBody.
  ///
  /// In ar, this message translates to:
  /// **'حان وقت أذكارك، دقائق مع ذكر الله'**
  String get azkarReminderBody;

  /// No description provided for @salawatReminder.
  ///
  /// In ar, this message translates to:
  /// **'التذكير بالصلاة على النبي ﷺ'**
  String get salawatReminder;

  /// No description provided for @salawatHint.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه لطيف خلال اليوم لتصلّي على النبي ﷺ'**
  String get salawatHint;

  /// No description provided for @salawatEvery.
  ///
  /// In ar, this message translates to:
  /// **'كل'**
  String get salawatEvery;

  /// No description provided for @salawatMinutes.
  ///
  /// In ar, this message translates to:
  /// **'⁨{n}⁩ دقيقة'**
  String salawatMinutes(String n);

  /// No description provided for @salawatHour.
  ///
  /// In ar, this message translates to:
  /// **'ساعة'**
  String get salawatHour;

  /// No description provided for @salawatTwoHours.
  ///
  /// In ar, this message translates to:
  /// **'ساعتان'**
  String get salawatTwoHours;

  /// No description provided for @salawatFrom.
  ///
  /// In ar, this message translates to:
  /// **'من الساعة'**
  String get salawatFrom;

  /// No description provided for @salawatTo.
  ///
  /// In ar, this message translates to:
  /// **'إلى الساعة'**
  String get salawatTo;

  /// No description provided for @salawatSilent.
  ///
  /// In ar, this message translates to:
  /// **'شغّل الصوت حتى والموبايل صامت'**
  String get salawatSilent;

  /// No description provided for @salawatSilentHint.
  ///
  /// In ar, this message translates to:
  /// **'يُسمع التذكير على صوت المنبّه حتى لو الموبايل على الوضع الصامت'**
  String get salawatSilentHint;

  /// No description provided for @salawatSilentChannel.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة على النبي ﷺ (حتى في الوضع الصامت)'**
  String get salawatSilentChannel;

  /// No description provided for @notifAzkarChannel.
  ///
  /// In ar, this message translates to:
  /// **'تذكير الأذكار'**
  String get notifAzkarChannel;

  /// No description provided for @notifSalawatChannel.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة على النبي ﷺ'**
  String get notifSalawatChannel;

  /// No description provided for @notifNewsChannel.
  ///
  /// In ar, this message translates to:
  /// **'المناسبات والأخبار'**
  String get notifNewsChannel;

  /// No description provided for @readerModeChoose.
  ///
  /// In ar, this message translates to:
  /// **'طريقة العرض'**
  String get readerModeChoose;

  /// No description provided for @readerModeCards.
  ///
  /// In ar, this message translates to:
  /// **'بطاقات الآيات'**
  String get readerModeCards;

  /// No description provided for @readerModeFlow.
  ///
  /// In ar, this message translates to:
  /// **'نص متصل'**
  String get readerModeFlow;

  /// No description provided for @readerModeMushaf.
  ///
  /// In ar, this message translates to:
  /// **'صفحات المصحف'**
  String get readerModeMushaf;

  /// No description provided for @mushafOffline.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل هذه الصفحة. تُحمَّل صفحات المصحف من الإنترنت أول مرة ثم تبقى محفوظة، تحقق من الاتصال وأعد المحاولة.'**
  String get mushafOffline;

  /// No description provided for @mushafDownloadAll.
  ///
  /// In ar, this message translates to:
  /// **'تحميل المصحف كاملًا (⁨{size}⁩)'**
  String mushafDownloadAll(String size);

  /// No description provided for @mushafDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف المصحف المحفوظ (⁨{size}⁩)'**
  String mushafDelete(String size);

  /// No description provided for @mushafDeleteTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف صفحات المصحف المحفوظة؟'**
  String get mushafDeleteTitle;

  /// No description provided for @mushafDeleteBody.
  ///
  /// In ar, this message translates to:
  /// **'ستُحذف ⁨{size}⁩، وتُحمَّل الصفحات من جديد عند قراءتها.'**
  String mushafDeleteBody(String size);

  /// No description provided for @a11yAyah.
  ///
  /// In ar, this message translates to:
  /// **'⁨{sura}⁩، الآية ⁨{n}⁩'**
  String a11yAyah(String sura, String n);

  /// No description provided for @a11yAyahOptionsFor.
  ///
  /// In ar, this message translates to:
  /// **'خيارات ⁨{sura}⁩، الآية ⁨{n}⁩'**
  String a11yAyahOptionsFor(String sura, String n);

  /// No description provided for @a11yPlay.
  ///
  /// In ar, this message translates to:
  /// **'تشغيل'**
  String get a11yPlay;

  /// No description provided for @a11yPause.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف مؤقت'**
  String get a11yPause;

  /// No description provided for @a11yRemaining.
  ///
  /// In ar, this message translates to:
  /// **'المتبقي ⁨{n}⁩'**
  String a11yRemaining(String n);

  /// No description provided for @a11yCount.
  ///
  /// In ar, this message translates to:
  /// **'عُدّ'**
  String get a11yCount;

  /// No description provided for @a11yCorrect.
  ///
  /// In ar, this message translates to:
  /// **'إجابة صحيحة'**
  String get a11yCorrect;

  /// No description provided for @a11yWrong.
  ///
  /// In ar, this message translates to:
  /// **'إجابة خاطئة'**
  String get a11yWrong;

  /// No description provided for @reciteSetupTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسميع ⁨{sura}⁩'**
  String reciteSetupTitle(String sura);

  /// No description provided for @reciteHowTitle.
  ///
  /// In ar, this message translates to:
  /// **'كيف تسمّع؟'**
  String get reciteHowTitle;

  /// No description provided for @reciteModeMemoryTitle.
  ///
  /// In ar, this message translates to:
  /// **'من حفظي'**
  String get reciteModeMemoryTitle;

  /// No description provided for @reciteModeMemorySub.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ، ونتابعك كلمة كلمة'**
  String get reciteModeMemorySub;

  /// No description provided for @reciteModeTalqeenTitle.
  ///
  /// In ar, this message translates to:
  /// **'خلف الشيخ'**
  String get reciteModeTalqeenTitle;

  /// No description provided for @reciteModeTalqeenSub.
  ///
  /// In ar, this message translates to:
  /// **'الشيخ يقرأ وأنت تردّد'**
  String get reciteModeTalqeenSub;

  /// No description provided for @reciteAyatTitle.
  ///
  /// In ar, this message translates to:
  /// **'الآيات'**
  String get reciteAyatTitle;

  /// No description provided for @reciteFromAyah.
  ///
  /// In ar, this message translates to:
  /// **'من آية'**
  String get reciteFromAyah;

  /// No description provided for @reciteToAyah.
  ///
  /// In ar, this message translates to:
  /// **'إلى آية'**
  String get reciteToAyah;

  /// No description provided for @reciteWholeSura.
  ///
  /// In ar, this message translates to:
  /// **'السورة كلها'**
  String get reciteWholeSura;

  /// No description provided for @reciteAyatRange.
  ///
  /// In ar, this message translates to:
  /// **'الآيات {from}–{to}'**
  String reciteAyatRange(String from, String to);

  /// No description provided for @reciteRoundsTitle.
  ///
  /// In ar, this message translates to:
  /// **'كم مرة؟'**
  String get reciteRoundsTitle;

  /// No description provided for @reciteRounds.
  ///
  /// In ar, this message translates to:
  /// **'{n, plural, =1{مرة} =2{مرتين} few{{n} مرات} other{{n} مرة}}'**
  String reciteRounds(int n);

  /// No description provided for @reciteMoreSettings.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات أخرى'**
  String get reciteMoreSettings;

  /// No description provided for @reciteGo.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ'**
  String get reciteGo;

  /// No description provided for @reciteLess.
  ///
  /// In ar, this message translates to:
  /// **'إنقاص ⁨{label}⁩'**
  String reciteLess(String label);

  /// No description provided for @reciteMore.
  ///
  /// In ar, this message translates to:
  /// **'زيادة ⁨{label}⁩'**
  String reciteMore(String label);

  /// No description provided for @reciteTypeNumber.
  ///
  /// In ar, this message translates to:
  /// **'اضغط لكتابة الرقم'**
  String get reciteTypeNumber;

  /// No description provided for @reciteAyahN.
  ///
  /// In ar, this message translates to:
  /// **'الآية ⁨{n}⁩'**
  String reciteAyahN(String n);

  /// No description provided for @reciteRoundOf.
  ///
  /// In ar, this message translates to:
  /// **'المرة ⁨{n}⁩ من ⁨{total}⁩'**
  String reciteRoundOf(String n, String total);

  /// No description provided for @hifzHeroTitle.
  ///
  /// In ar, this message translates to:
  /// **'سمّع بصوتك'**
  String get hifzHeroTitle;

  /// No description provided for @hifzHeroSub.
  ///
  /// In ar, this message translates to:
  /// **'اختر السورة والآيات وابدأ'**
  String get hifzHeroSub;

  /// No description provided for @firstRunLocationTitle.
  ///
  /// In ar, this message translates to:
  /// **'مواقيت الصلاة في مكانك'**
  String get firstRunLocationTitle;

  /// No description provided for @firstRunLocationBody.
  ///
  /// In ar, this message translates to:
  /// **'نحتاج إلى موقعك لنحسب مواقيت الصلاة واتجاه القبلة في مدينتك بدقة. لا نشارك موقعك مع أحد.'**
  String get firstRunLocationBody;

  /// No description provided for @firstRunExactTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأذان في وقته بالضبط'**
  String get firstRunExactTitle;

  /// No description provided for @firstRunExactBody.
  ///
  /// In ar, this message translates to:
  /// **'ليُرفع الأذان في دقيقته تمامًا، فعّل «المنبهات والتذكيرات» للتطبيق في الصفحة التالية.'**
  String get firstRunExactBody;

  /// No description provided for @firstRunAllow.
  ///
  /// In ar, this message translates to:
  /// **'موافق'**
  String get firstRunAllow;

  /// No description provided for @firstRunSkip.
  ///
  /// In ar, this message translates to:
  /// **'تخطي'**
  String get firstRunSkip;

  /// No description provided for @notifPromptTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات متوقفة'**
  String get notifPromptTitle;

  /// No description provided for @notifPromptBody.
  ///
  /// In ar, this message translates to:
  /// **'الأذان وتذكير الصلاة على النبي والأذكار لن تصلك والإشعارات متوقفة. فعّلها من الإعدادات لتصلك في وقتها.'**
  String get notifPromptBody;

  /// No description provided for @notifPromptOpen.
  ///
  /// In ar, this message translates to:
  /// **'فتح الإعدادات'**
  String get notifPromptOpen;

  /// No description provided for @notifPromptLater.
  ///
  /// In ar, this message translates to:
  /// **'ذكّرني لاحقًا'**
  String get notifPromptLater;

  /// No description provided for @notifPromptNever.
  ///
  /// In ar, this message translates to:
  /// **'لا تذكّرني مرة أخرى'**
  String get notifPromptNever;

  /// No description provided for @readerGoTo.
  ///
  /// In ar, this message translates to:
  /// **'انتقل إلى جزء أو صفحة'**
  String get readerGoTo;

  /// No description provided for @goToJuzTab.
  ///
  /// In ar, this message translates to:
  /// **'الأجزاء'**
  String get goToJuzTab;

  /// No description provided for @goToHizbTab.
  ///
  /// In ar, this message translates to:
  /// **'الأحزاب'**
  String get goToHizbTab;

  /// No description provided for @goToPageTab.
  ///
  /// In ar, this message translates to:
  /// **'صفحة'**
  String get goToPageTab;

  /// No description provided for @goToPageHint.
  ///
  /// In ar, this message translates to:
  /// **'رقم الصفحة من ⁨1⁩ إلى ⁨604⁩'**
  String get goToPageHint;

  /// No description provided for @goToOpen.
  ///
  /// In ar, this message translates to:
  /// **'افتح'**
  String get goToOpen;

  /// No description provided for @tafsirDownload.
  ///
  /// In ar, this message translates to:
  /// **'تنزيل التفسير كاملًا للقراءة بدون إنترنت'**
  String get tafsirDownload;

  /// No description provided for @tafsirDownloaded.
  ///
  /// In ar, this message translates to:
  /// **'متاح بدون إنترنت'**
  String get tafsirDownloaded;

  /// No description provided for @tafsirDownloading.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التنزيل ⁦{pct}٪⁩ — اضغط للإلغاء'**
  String tafsirDownloading(String pct);

  /// No description provided for @hifzRecite.
  ///
  /// In ar, this message translates to:
  /// **'سمّع الآية'**
  String get hifzRecite;

  /// No description provided for @hifzListeningTap.
  ///
  /// In ar, this message translates to:
  /// **'أسمعك… اضغط عند الانتهاء'**
  String get hifzListeningTap;

  /// No description provided for @hifzHeardScore.
  ///
  /// In ar, this message translates to:
  /// **'سمعتُ ⁨{ok}⁩ من ⁨{total}⁩ كلمة صحيحة — التقييم المقترح مُعلَّم'**
  String hifzHeardScore(String ok, String total);

  /// No description provided for @azkarWaking.
  ///
  /// In ar, this message translates to:
  /// **'أذكار الاستيقاظ'**
  String get azkarWaking;

  /// No description provided for @azkarHome.
  ///
  /// In ar, this message translates to:
  /// **'الخروج من المنزل ودخوله'**
  String get azkarHome;

  /// No description provided for @azkarFood.
  ///
  /// In ar, this message translates to:
  /// **'أذكار الطعام'**
  String get azkarFood;

  /// No description provided for @azkarTravel.
  ///
  /// In ar, this message translates to:
  /// **'أذكار السفر'**
  String get azkarTravel;

  /// No description provided for @azkarIstikhara.
  ///
  /// In ar, this message translates to:
  /// **'دعاء الاستخارة'**
  String get azkarIstikhara;

  /// No description provided for @azkarRuqyah.
  ///
  /// In ar, this message translates to:
  /// **'الرقية الشرعية'**
  String get azkarRuqyah;

  /// No description provided for @azkarAfterPrayerReminder.
  ///
  /// In ar, this message translates to:
  /// **'تذكير أذكار بعد الصلاة'**
  String get azkarAfterPrayerReminder;

  /// No description provided for @azkarAfterPrayerReminderHint.
  ///
  /// In ar, this message translates to:
  /// **'بعد كل أذان بعشر دقائق'**
  String get azkarAfterPrayerReminderHint;

  /// No description provided for @azkarAfterPrayerBody.
  ///
  /// In ar, this message translates to:
  /// **'لا تنسَ أذكار ما بعد الصلاة'**
  String get azkarAfterPrayerBody;

  /// No description provided for @seerahArabicOnly.
  ///
  /// In ar, this message translates to:
  /// **'المكتبة متاحة بالعربية حاليًا.'**
  String get seerahArabicOnly;

  /// No description provided for @widgetWird.
  ///
  /// In ar, this message translates to:
  /// **'قراءة اليوم: صفحة ⁨{from}⁩ - ⁨{to}⁩'**
  String widgetWird(String from, String to);

  /// No description provided for @statsWeekGoal.
  ///
  /// In ar, this message translates to:
  /// **'هدف الأسبوع'**
  String get statsWeekGoal;

  /// No description provided for @statsWeekGoalSet.
  ///
  /// In ar, this message translates to:
  /// **'اضغط لتحديد عدد الآيات التي تريد قراءتها كل أسبوع'**
  String get statsWeekGoalSet;

  /// No description provided for @statsWeekGoalProgress.
  ///
  /// In ar, this message translates to:
  /// **'⁨{done}⁩ من ⁨{goal}⁩ آية في آخر ⁨7⁩ أيام'**
  String statsWeekGoalProgress(String done, String goal);

  /// No description provided for @statsGoalOff.
  ///
  /// In ar, this message translates to:
  /// **'بدون هدف'**
  String get statsGoalOff;

  /// No description provided for @statsHifzSettled.
  ///
  /// In ar, this message translates to:
  /// **'آيات ثبتت في الحفظ'**
  String get statsHifzSettled;

  /// No description provided for @statsListening.
  ///
  /// In ar, this message translates to:
  /// **'وقت الاستماع'**
  String get statsListening;

  /// No description provided for @statsHoursMinutes.
  ///
  /// In ar, this message translates to:
  /// **'⁨{h}⁩ س ⁨{m}⁩ د'**
  String statsHoursMinutes(String h, String m);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'bn',
        'en',
        'fr',
        'id',
        'ms',
        'tr',
        'ur'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'id':
      return AppLocalizationsId();
    case 'ms':
      return AppLocalizationsMs();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
