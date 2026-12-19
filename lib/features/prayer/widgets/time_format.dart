import 'package:flutter/material.dart';

/// "4:58 م", kept in that order inside Arabic text. TimeOfDay.format in
/// Arabic lets the bidi algorithm split the digits ("58: 4م"); an LTR
/// isolate around "h:mm" keeps them together. Honors the 24-hour setting.
String prayerTime(BuildContext context, DateTime t) {
  final mm = t.minute.toString().padLeft(2, '0');
  if (MediaQuery.alwaysUse24HourFormatOf(context)) {
    return '\u2066${t.hour.toString().padLeft(2, '0')}:$mm\u2069';
  }
  final h = t.hour % 12 == 0 ? 12 : t.hour % 12;
  final loc = MaterialLocalizations.of(context); // ص / م in Arabic
  final ampm = t.hour < 12 ? loc.anteMeridiemAbbreviation : loc.postMeridiemAbbreviation;
  return '\u2066$h:$mm\u2069 $ampm';
}

/// Keeps numbers like "+5.1°" in order inside Arabic text.
String ltr(String s) => '\u2066$s\u2069';

/// [prayerTime] for a [TimeOfDay]: reminders and pickers, same order and
/// spacing as the prayer times ("8:00 م", not "8:00م").
String clockTime(BuildContext context, TimeOfDay t) =>
    prayerTime(context, DateTime(2000, 1, 1, t.hour, t.minute));
