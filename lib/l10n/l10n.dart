import 'package:flutter/widgets.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/Koran/data/model/sura.dart';
import 'app_localizations.dart';

export 'app_localizations.dart';

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// For code without a BuildContext (notifications, services, widgets data).
AppLocalizations get l10n => AppSettings.instance.l10n;

/// Sura title in the UI language: the Arabic name, or its transliteration.
String suraTitle(Sura s) => AppSettings.instance.isArabic ? s.name : s.englishName;
