import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/core/notifications.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/l10n/l10n.dart';

const totalPages = 604;

/// One active khatma, stored as JSON in prefs. Progress is page-based:
/// [currentPage] is the next page to read.
class Khatma {
  /// 0 = open khatma: no end date and no daily portion.
  final int days;
  final DateTime start;
  final int currentPage;
  final int? reminderHour;
  final int? reminderMinute;

  Khatma({
    required this.days,
    required this.start,
    this.currentPage = 1,
    this.reminderHour,
    this.reminderMinute,
  });

  bool get isOpen => days == 0;
  int get dailyPages => isOpen ? 0 : (totalPages / days).ceil();
  int get pagesDone => currentPage - 1;
  double get progress => pagesDone / totalPages;
  bool get finished => currentPage > totalPages;

  /// One decimal under 10%, so a few pages don't still read as 0.
  String get percent {
    final p = progress * 100;
    return p.toStringAsFixed(p > 0 && p < 10 ? 1 : 0);
  }

  int get wirdStart => currentPage;

  /// End of the day's portion [currentPage] falls in. Fixed while reading
  /// through it: counting from currentPage would push it on every page.
  int get wirdEnd => isOpen
      ? totalPages
      : ((pagesDone ~/ dailyPages + 1) * dailyPages).clamp(1, totalPages);

  /// Read up to the end of [page]. Never goes back, and isn't capped at
  /// today's wird.
  Khatma readThrough(int page) => page < currentPage
      ? this
      : copyWith(currentPage: page.clamp(1, totalPages) + 1);

  /// 1-based day number since start (today counts).
  int dayNumber(DateTime now) =>
      // utc dates: a 23h DST day would otherwise truncate to 0 days
      DateTime.utc(now.year, now.month, now.day)
          .difference(DateTime.utc(start.year, start.month, start.day))
          .inDays +
      1;

  /// Positive = pages behind schedule, negative = ahead.
  /// Today's wird isn't overdue yet, so only past days count.
  int pagesBehind(DateTime now) {
    if (isOpen) return 0;
    final expected = ((dayNumber(now) - 1) * dailyPages).clamp(0, totalPages);
    return expected - pagesDone;
  }

  bool doneToday(DateTime now) =>
      !isOpen &&
      pagesDone >= (dayNumber(now) * dailyPages).clamp(0, totalPages);

  int daysLeft(DateTime now) => (days - dayNumber(now) + 1).clamp(0, days);

  Khatma copyWith({int? currentPage, int? reminderHour, int? reminderMinute,
      bool clearReminder = false}) {
    return Khatma(
      days: days,
      start: start,
      currentPage: currentPage ?? this.currentPage,
      reminderHour: clearReminder ? null : reminderHour ?? this.reminderHour,
      reminderMinute:
          clearReminder ? null : reminderMinute ?? this.reminderMinute,
    );
  }

  Map<String, dynamic> toJson() => {
        'days': days,
        'start': start.millisecondsSinceEpoch,
        'currentPage': currentPage,
        'reminderHour': reminderHour,
        'reminderMinute': reminderMinute,
      };

  factory Khatma.fromJson(Map<String, dynamic> j) => Khatma(
        days: j['days'],
        start: DateTime.fromMillisecondsSinceEpoch(j['start']),
        currentPage: j['currentPage'],
        reminderHour: j['reminderHour'],
        reminderMinute: j['reminderMinute'],
      );
}

class KhatmaStore {
  static const _key = 'khatma';
  static const _doneKey = 'khatma_completed_count';

  static Future<Khatma?> load() async {
    final s = (await SharedPreferences.getInstance()).getString(_key);
    return s == null ? null : Khatma.fromJson(jsonDecode(s));
  }

  static Future<void> save(Khatma k) async {
    await (await SharedPreferences.getInstance())
        .setString(_key, jsonEncode(k.toJson()));
  }

  static Future<void> clear() async {
    await (await SharedPreferences.getInstance()).remove(_key);
  }

  /// Plans (or cancels) the daily reminder; its text is fixed in the
  /// current UI language, so call again after a language change.
  static Future<void> syncReminder(Khatma? k) async {
    if (k == null || k.finished || k.reminderHour == null) {
      await Notifications.cancel(Notifications.wirdReminderId);
      return;
    }
    await Notifications.scheduleDaily(
      id: Notifications.wirdReminderId,
      hour: k.reminderHour!,
      minute: k.reminderMinute ?? 0,
      title: l10n.khatmaReminderTitle,
      body: k.isOpen
          ? l10n.khatmaReminderBodyOpen
          : l10n.khatmaReminderBody(k.dailyPages),
    );
  }

  static Future<int> completedCount() async =>
      (await SharedPreferences.getInstance()).getInt(_doneKey) ?? 0;

  static Future<void> incrementCompleted() async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_doneKey, (p.getInt(_doneKey) ?? 0) + 1);
  }
}

/// Reading opened from the khatma («ابدأ القراءة»): every page read to its
/// end moves the khatma on by itself, across suras and past today's wird,
/// until the last reader closes. «أتممت الورد» stays for reading done
/// elsewhere (a printed mushaf).
class KhatmaReading {
  /// Bumps after each save, so an open khatma screen can refresh.
  static final saved = ValueNotifier<int>(0);
  static Future<void> _queue = Future.value();

  static bool get on => DBHelper.onVersesRead != null;
  static void start() => DBHelper.onVersesRead = _saw;
  static void stop() => DBHelper.onVersesRead = null;

  // one at a time: a slow save must not overwrite a later, further one
  static void _saw(Iterable<int> ids) {
    final seen = ids.toList();
    _enqueue(() => DBHelper.pageReadThrough(seen));
  }

  /// The reader turned the mushaf page to [page]: the ones before it are
  /// read, without waiting for it to settle.
  static void turnedTo(int page) {
    if (on) _enqueue(() async => page - 1);
  }

  static void _enqueue(Future<int?> Function() page) =>
      _queue = _queue.then((_) async {
        final through = await page();
        final k = await KhatmaStore.load();
        if (k == null || k.finished || through == null) return;
        final next = k.readThrough(through);
        if (next.currentPage == k.currentPage) return; // re-reading
        await KhatmaStore.save(next);
        saved.value++;
      }).catchError((_) {});
}
