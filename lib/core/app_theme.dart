import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/l10n/app_localizations.dart';

enum ThemeChoice { system, light, dark, sepia }

/// How the reader shows a sura: ayah cards, continuous reflowed text, or
/// the printed mushaf's pages.
enum ReadingMode { cards, flow, mushaf }

/// Saved mode, or the old on/off flow switch for users from before
/// [ReadingMode] existed.
ReadingMode readingModeFrom(String? saved, bool? legacyFlow) =>
    ReadingMode.values.asNameMap()[saved] ??
    (legacyFlow == true ? ReadingMode.flow : ReadingMode.cards);

class _Palette {
  final Color bg, surface, text, subtle;
  const _Palette(this.bg, this.surface, this.text, this.subtle);
}

const _light = _Palette(
    Color(0xFFF9FBF9), Colors.white, Color(0xDD000000), Color(0xFF757575));
const _dark = _Palette(
    Color(0xFF0E1716), Color(0xFF1A2725), Color(0xFFE8EFEE), Color(0xFF9DB0AD));
const _sepia = _Palette(
    Color(0xFFF3EAD7), Color(0xFFFBF5E8), Color(0xFF3B2E1E), Color(0xFF7A6A55));

/// App-wide look + reader preferences. The whole app rebuilds when this
/// changes (MaterialApp listens), so plain static getters stay in sync.
class AppSettings extends ChangeNotifier {
  AppSettings._();
  static final instance = AppSettings._();

  ThemeChoice theme = ThemeChoice.system;
  String quranFont = 'Hafs';
  double quranSize = 26;
  /// Extra space between words in the Arabic UI font (Nabi's own is narrow).
  double wordSpacing = 5;
  ReadingMode readingMode = ReadingMode.cards;
  /// Saved choice: null = never picked (Arabic), [followDevice] = device language.
  String? language;
  static const followDevice = 'device';

  static const languages = {
    'ar': 'العربية',
    'en': 'English',
    'id': 'Bahasa Indonesia',
    'ms': 'Bahasa Melayu',
    'ur': 'اردو',
    'tr': 'Türkçe',
    'fr': 'Français',
    'bn': 'বাংলা',
  };

  /// First supported device language, else English. Old Android reports
  /// Indonesian as "in".
  static String get deviceLanguage {
    for (final l in PlatformDispatcher.instance.locales) {
      final c = l.languageCode == 'in' ? 'id' : l.languageCode;
      if (languages.containsKey(c)) return c;
    }
    return 'en';
  }

  Locale get locale => Locale(switch (language) {
        null => 'ar', // Arabic until the user picks another language
        followDevice => deviceLanguage,
        final c => c,
      });
  bool get isArabic => locale.languageCode == 'ar';

  /// Sura names in Arabic script for Arabic and Urdu readers.
  bool get arabicSuraNames => isArabic || locale.languageCode == 'ur';

  /// The sura's English meaning ("The Opening") only where English is read;
  /// Turkish, French and Bengali readers know the names themselves.
  bool get englishSuraMeaning => const {'en', 'id', 'ms'}.contains(locale.languageCode);
  AppLocalizations get l10n => lookupAppLocalizations(locale);

  /// Device language changed while following the device.
  void localeChanged() {
    if (language == followDevice) notifyListeners();
  }

  /// [code]: a language code or [followDevice].
  Future<void> setLanguage(String code) async {
    language = code;
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setString('language', code);
  }

  /// Font family id -> display name in the UI language.
  static Map<String, String> get fonts {
    final t = instance.l10n;
    return {
      'Hafs': t.settingsFontHafs,
      'Majeed': t.settingsFontMajeed,
      'Nabi': t.settingsFontNabi
    };
  }

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    theme = ThemeChoice.values.byName(p.getString('theme') ?? 'system');
    quranFont = p.getString('quran_font') ?? 'Hafs';
    quranSize = p.getDouble('quran_size') ?? 26;
    wordSpacing = p.getDouble('word_spacing') ?? 5;
    readingMode =
        readingModeFrom(p.getString('reading_mode'), p.getBool('flow_reading'));
    language = p.getString('language');
  }

  /// After a backup restore: re-read the saved choices and redraw.
  Future<void> reload() async {
    await load();
    notifyListeners();
    _rebuildAll();
  }

  Future<void> update(
      {ThemeChoice? theme,
      String? quranFont,
      double? quranSize,
      double? wordSpacing,
      ReadingMode? readingMode}) async {
    this.readingMode = readingMode ?? this.readingMode;
    this.theme = theme ?? this.theme;
    this.quranFont = quranFont ?? this.quranFont;
    this.quranSize = quranSize ?? this.quranSize;
    this.wordSpacing = wordSpacing ?? this.wordSpacing;
    notifyListeners();
    _rebuildAll();
    final p = await SharedPreferences.getInstance();
    await p.setString('theme', this.theme.name);
    await p.setString('quran_font', this.quranFont);
    await p.setDouble('quran_size', this.quranSize);
    await p.setDouble('word_spacing', this.wordSpacing);
    await p.setString('reading_mode', this.readingMode.name);
  }

  /// Called when the OS switches light/dark while on "system".
  void platformChanged() {
    if (theme != ThemeChoice.system) return;
    notifyListeners();
    _rebuildAll();
  }

  // ponytail: screens read colors from static getters instead of
  // Theme.of(context) (~100 call sites), so mark every element dirty the
  // way hot reload does. Keeps navigation and state; fine for a rare action.
  void _rebuildAll() {
    void mark(Element e) {
      e.markNeedsBuild();
      e.visitChildren(mark);
    }

    WidgetsBinding.instance.rootElement?.visitChildren(mark);
  }

  bool get isDark =>
      theme == ThemeChoice.dark ||
      (theme == ThemeChoice.system &&
          PlatformDispatcher.instance.platformBrightness == Brightness.dark);

  _Palette get _p => isDark
      ? _dark
      : theme == ThemeChoice.sepia
          ? _sepia
          : _light;

  TextStyle quranStyle({double scale = 1, Color? color}) => TextStyle(
        fontFamily: quranFont,
        fontSize: quranSize * scale,
        height: 2.0,
        color: color ?? AppColors.text,
        wordSpacing: 0, // Quran keeps its own spacing
      );

  TextTheme get _wordSpaced {
    final ws = TextStyle(wordSpacing: wordSpacing);
    return TextTheme(
      displayLarge: ws, displayMedium: ws, displaySmall: ws,
      headlineLarge: ws, headlineMedium: ws, headlineSmall: ws,
      titleLarge: ws, titleMedium: ws, titleSmall: ws,
      bodyLarge: ws, bodyMedium: ws, bodySmall: ws,
      labelLarge: ws, labelMedium: ws, labelSmall: ws,
    );
  }

  ThemeData get themeData {
    final base = ColorScheme.fromSeed(
      seedColor: const Color(0xFF00695C),
      brightness: isDark ? Brightness.dark : Brightness.light,
      primary: isDark ? const Color(0xFF4DB6AC) : const Color(0xFF00695C),
      secondary: const Color(0xFFFFB300),
      surface: _p.surface,
      onSurface: _p.text,
    );
    return ThemeData(
      colorScheme: base,
      useMaterial3: true,
      // Nabi has no proper Latin glyphs (spaces collapse), so other languages
      // use the system font; Quran text sets its own font via quranStyle.
      fontFamily: isArabic ? 'Nabi' : null,
      // Nabi's space glyph is very narrow, so words run together; widen it
      // app-wide (ThemeData merges this over the default text theme).
      textTheme: isArabic ? _wordSpaced : null,
      scaffoldBackgroundColor: _p.bg,
      cardColor: _p.surface,
      canvasColor: _p.surface,
      bottomSheetTheme: BottomSheetThemeData(backgroundColor: _p.surface),
      dialogTheme: DialogThemeData(backgroundColor: _p.surface),
      // every ChoiceChip: readable selected state on all themes
      chipTheme: ChipThemeData(
        selectedColor: AppColors.selected,
        checkmarkColor: AppColors.onSelected,
        side: BorderSide(color: AppColors.border),
        // plain styles: a WidgetStateTextStyle here lost its color and left
        // unselected labels blank on the light theme
        labelStyle: TextStyle(color: _p.text),
        secondaryLabelStyle: TextStyle(color: AppColors.onSelected),
      ),
    );
  }
}

/// Surface colors that follow the current theme.
class AppColors {
  static _Palette get _p => AppSettings.instance._p;
  static Color get bg => _p.bg;
  static Color get surface => _p.surface;
  static Color get text => _p.text;
  static Color get subtle => _p.subtle;
  static bool get _dark => AppSettings.instance.isDark;
  /// Section headings (teal 900 on light is invisible on dark).
  static Color get heading =>
      _dark ? const Color(0xFF80CBC4) : const Color(0xFF004D40);
  /// Soft tinted fills used behind icons/chips.
  static Color get tealSoft =>
      _dark ? const Color(0xFF1F3A36) : const Color(0xFFE0F2F1);
  static Color get amberSoft =>
      _dark ? const Color(0xFF3A3220) : const Color(0xFFFFF8E1);
  /// Mushaf page: warm paper in light, the theme's own surface otherwise.
  static Color get paper =>
      _dark || AppSettings.instance.theme == ThemeChoice.sepia
          ? _p.surface
          : const Color(0xFFFFF9EE);

  // Design tokens: pick from these instead of Colors.x.shade50 / white,
  // which only work on the light theme.
  /// Hairlines and idle outlines.
  static Color get border =>
      _dark ? const Color(0xFF2E403D) : const Color(0xFFE0E0E0);
  /// Selected chip / option fill, and the text on it.
  static Color get selected =>
      _dark ? const Color(0xFF00564C) : const Color(0xFFB2DFDB);
  static Color get onSelected =>
      _dark ? Colors.white : const Color(0xFF004D40);
  /// Right / wrong answer: strong color for borders and icons, soft fill.
  static Color get success =>
      _dark ? const Color(0xFF81C784) : const Color(0xFF2E7D32);
  static Color get successSoft =>
      _dark ? const Color(0xFF1B3A24) : const Color(0xFFE8F5E9);
  static Color get danger =>
      _dark ? const Color(0xFFE57373) : const Color(0xFFC62828);
  static Color get dangerSoft =>
      _dark ? const Color(0xFF3D1F1F) : const Color(0xFFFFEBEE);
  /// Notes and highlights in amber (special word, tips).
  static Color get amberText =>
      _dark ? const Color(0xFFFFCA6B) : const Color(0xFFE65100);
}
