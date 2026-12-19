import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:untitled/core/chip_row.dart';
import 'package:untitled/features/prayer/widgets/time_format.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/core/notifications.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/reader_controls.dart';
import 'package:untitled/features/azkar/azkar_data.dart';
import 'package:untitled/features/azkar/azkar_reminders.dart';
import 'package:untitled/features/prayer/prayer_background.dart';
import 'package:untitled/features/prayer/adhan_scheduler.dart';
import 'package:untitled/l10n/l10n.dart';

const _teal = Color(0xFF00695C);

String azkarCategoryName(AppLocalizations l, AzkarCategory c) => switch (c) {
      AzkarCategory.morning => l.azkarMorning,
      AzkarCategory.evening => l.azkarEvening,
      AzkarCategory.afterPrayer => l.azkarAfterPrayer,
      AzkarCategory.sleep => l.azkarSleep,
      AzkarCategory.waking => l.azkarWaking,
      AzkarCategory.home => l.azkarHome,
      AzkarCategory.food => l.azkarFood,
      AzkarCategory.travel => l.azkarTravel,
      AzkarCategory.istikhara => l.azkarIstikhara,
      AzkarCategory.ruqyah => l.azkarRuqyah,
    };

const _icons = {
  AzkarCategory.morning: Icons.wb_sunny_rounded,
  AzkarCategory.evening: Icons.nights_stay_rounded,
  AzkarCategory.afterPrayer: Icons.mosque_rounded,
  AzkarCategory.sleep: Icons.bedtime_rounded,
  AzkarCategory.waking: Icons.wb_twilight_rounded,
  AzkarCategory.home: Icons.home_rounded,
  AzkarCategory.food: Icons.restaurant_rounded,
  AzkarCategory.travel: Icons.flight_takeoff_rounded,
  AzkarCategory.istikhara: Icons.alt_route_rounded,
  AzkarCategory.ruqyah: Icons.healing_rounded,
};

/// Today's counts per dhikr ("morning_3" -> 2), under a key with today's
/// date so they start over each day; older days are dropped on load.
class _Counts {
  static const _prefix = 'azkar_done_';
  final String key;
  final Map<String, int> done;
  _Counts(this.key, this.done);

  static Future<_Counts> load() async {
    final p = await SharedPreferences.getInstance();
    final n = DateTime.now();
    final key = '$_prefix${n.year}-${n.month}-${n.day}';
    for (final k
        in p.getKeys().where((k) => k.startsWith(_prefix) && k != key)) {
      await p.remove(k);
    }
    final s = p.getString(key);
    return _Counts(key, s == null ? {} : Map<String, int>.from(jsonDecode(s)));
  }

  Future<void> save() async =>
      (await SharedPreferences.getInstance()).setString(key, jsonEncode(done));

  int of(AzkarCategory c, int i) => done['${c.name}_$i'] ?? 0;

  /// Finished dhikr in [c].
  int finished(AzkarCategory c) {
    final list = azkar[c]!;
    return [for (var i = 0; i < list.length; i++) i]
        .where((i) => of(c, i) >= list[i].count)
        .length;
  }
}

AppBar _appBar(String title,
        {List<Widget>? actions, PreferredSizeWidget? bottom}) =>
    AppBar(
      title: Text(title,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold)),
      centerTitle: true,
      backgroundColor: _teal,
      iconTheme: const IconThemeData(color: Colors.white),
      actions: actions,
      bottom: bottom,
    );

/// The four categories with today's progress.
class AzkarView extends StatefulWidget {
  const AzkarView({super.key});

  @override
  State<AzkarView> createState() => _AzkarViewState();
}

class _AzkarViewState extends State<AzkarView> {
  _Counts? _counts;
  AzkarPrefs? _prefs;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final c = await _Counts.load();
    final p = await AzkarPrefs.load();
    if (mounted) {
      setState(() {
        _counts = c;
        _prefs = p;
      });
    }
  }

  Future<void> _openReminders() async {
    await Navigator.push(
        context, MaterialPageRoute(builder: (_) => const AzkarSettingsView()));
    final p = await AzkarPrefs.load();
    if (mounted) setState(() => _prefs = p);
  }

  /// The salawat reminder right on the azkar screen: the switch, and its
  /// options open right under it once it's on.
  // options folded into one summary line once set: open, they took half an
  // SE's screen above the azkar themselves
  bool _salawatOpen = false;

  Widget _salawatCard(AzkarPrefs p) {
    final l = context.l10n;
    void changed() {
      setState(() {});
      applyAzkarPrefs(p, salawat: true);
    }

    return Card(
      elevation: 0,
      color: AppColors.tealSoft,
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: AnimatedSize(
        duration: const Duration(milliseconds: 200),
        alignment: Alignment.topCenter,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SwitchListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              secondary: Icon(Icons.favorite_rounded, color: AppColors.heading),
              title: Text(l.salawatReminder,
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: AppColors.text)),
              subtitle: p.salawatOn ? null : Text(l.salawatHint),
              value: p.salawatOn,
              onChanged: (v) {
                p.salawatOn = v;
                _salawatOpen = v; // just turned on: show its choices
                changed();
              },
            ),
            if (p.salawatOn) ...[
              Divider(height: 1, color: AppColors.border),
              ListTile(
                dense: true,
                title: Text(
                    '${context.l10n.salawatEvery} ${salawatInterval(context, p.salawatEvery)} • '
                    '${clockTime(context, TimeOfDay(hour: p.salawatFrom, minute: 0))}'
                    ' – '
                    '${clockTime(context, TimeOfDay(hour: p.salawatTo, minute: 0))}',
                    style: TextStyle(color: AppColors.text)),
                trailing: Icon(
                    _salawatOpen
                        ? Icons.expand_less_rounded
                        : Icons.expand_more_rounded,
                    color: AppColors.heading),
                onTap: () => setState(() => _salawatOpen = !_salawatOpen),
              ),
              if (_salawatOpen) ...[
                SalawatOptions(p, onChanged: changed),
                const SizedBox(height: 8),
              ],
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final counts = _counts;
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: _appBar(l.azkarTitle, actions: [
        IconButton(
          tooltip: l.azkarRemindersTitle,
          icon: const Icon(Icons.settings_rounded),
          onPressed: _openReminders,
        ),
      ]),
      body: counts == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_prefs != null) _salawatCard(_prefs!),
                for (final c in AzkarCategory.values)
                  _categoryCard(context, c, counts),
              ],
            ),
    );
  }

  Widget _categoryCard(BuildContext context, AzkarCategory c, _Counts counts) {
    final total = azkar[c]!.length;
    final done = counts.finished(c);
    final complete = done == total;
    return Card(
      elevation: 0,
      color: AppColors.surface,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side:
            BorderSide(color: complete ? AppColors.success : AppColors.border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () async {
          await Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => _AzkarListView(category: c, counts: counts)));
          if (mounted) setState(() {}); // same counts object, new numbers
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    color: AppColors.tealSoft, shape: BoxShape.circle),
                child: Icon(_icons[c], color: AppColors.heading),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(azkarCategoryName(context.l10n, c),
                        style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppColors.text)),
                    const SizedBox(height: 8),
                    // the "3 of 8" beside it says the same
                    ExcludeSemantics(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: done / total,
                          minHeight: 6,
                          backgroundColor: AppColors.border,
                          color: complete ? AppColors.success : _teal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              complete
                  ? Icon(Icons.check_circle_rounded,
                      color: AppColors.success,
                      semanticLabel:
                          context.l10n.azkarProgress(uiNum(done), uiNum(total)))
                  : Text(context.l10n.azkarProgress(uiNum(done), uiNum(total)),
                      style: TextStyle(color: AppColors.subtle)),
            ],
          ),
        ),
      ),
    );
  }
}

class _AzkarListView extends StatefulWidget {
  final AzkarCategory category;
  final _Counts counts;
  const _AzkarListView({required this.category, required this.counts});

  @override
  State<_AzkarListView> createState() => _AzkarListViewState();
}

class _AzkarListViewState extends State<_AzkarListView> {
  void _tap(int i) {
    final c = widget.category;
    final counts = widget.counts;
    if (counts.of(c, i) >= azkar[c]![i].count) return;
    HapticFeedback.lightImpact();
    setState(() => counts.done['${c.name}_$i'] = counts.of(c, i) + 1);
    counts.save();
    // the card's label changes, but a screen reader doesn't re-read it
    final l = context.l10n;
    final list = azkar[c]!;
    SemanticsService.sendAnnouncement(
        View.of(context),
        counts.finished(c) == list.length
            ? l.azkarAllDone
            : l.a11yRemaining(uiNum(list[i].count - counts.of(c, i))),
        Directionality.of(context));
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.category;
    final list = azkar[c]!;
    final done = widget.counts.finished(c);
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: _appBar(
        azkarCategoryName(context.l10n, c),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: done / list.length,
            // "Morning adhkar: 3 of 8" (the value must stay a number)
            semanticsLabel: '${azkarCategoryName(context.l10n, c)}: '
                '${context.l10n.azkarProgress(uiNum(done), uiNum(list.length))}',
            backgroundColor: Colors.white24,
            color: Colors.white,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              done == list.length
                  ? context.l10n.azkarAllDone
                  : context.l10n.azkarTapHint,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: done == list.length
                      ? AppColors.success
                      : AppColors.subtle),
            ),
          ),
          for (var i = 0; i < list.length; i++)
            _DhikrCard(
              dhikr: list[i],
              done: widget.counts.of(c, i),
              onTap: () => _tap(i),
            ),
        ],
      ),
    );
  }
}

final _ayahNumber = RegExp('﴿([٠-٩]+)﴾');

class _DhikrCard extends StatelessWidget {
  final Dhikr dhikr;
  final int done;
  final VoidCallback onTap;
  const _DhikrCard(
      {required this.dhikr, required this.done, required this.onTap});

  /// Quran text in the mushaf font, its ﴿n﴾ drawn like the reader does.
  InlineSpan _text() {
    if (!dhikr.quran) {
      // the UI font is Latin-only outside Arabic, so name the Arabic one
      return TextSpan(
          text: dhikr.text,
          style: TextStyle(
              fontFamily: 'Nabi',
              fontSize: 20,
              height: 1.9,
              color: AppColors.text));
    }
    final style = AppSettings.instance.quranStyle(scale: 0.85);
    final spans = <InlineSpan>[];
    var at = 0;
    for (final m in _ayahNumber.allMatches(dhikr.text)) {
      spans.add(TextSpan(text: dhikr.text.substring(at, m.start)));
      final n = int.parse(
          m.group(1)!.split('').map((d) => '٠١٢٣٤٥٦٧٨٩'.indexOf(d)).join());
      spans.add(ayahNumberSpan(n, style));
      at = m.end;
    }
    spans.add(TextSpan(text: dhikr.text.substring(at)));
    return TextSpan(style: style, children: spans);
  }

  @override
  Widget build(BuildContext context) {
    final left = dhikr.count - done;
    final finished = left <= 0;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 250);
    return AnimatedOpacity(
      duration: duration,
      opacity: finished ? 0.45 : 1,
      child: Card(
        elevation: 0,
        color: AppColors.surface,
        margin: const EdgeInsets.symmetric(vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
              color: finished ? AppColors.success : AppColors.border),
        ),
        clipBehavior: Clip.antiAlias,
        // read as: the dhikr, its source, "3 remaining"; double tap counts
        child: Semantics(
          label: _spoken(context),
          button: !finished,
          onTap: finished ? null : onTap,
          onTapHint: finished ? null : context.l10n.a11yCount,
          excludeSemantics: true,
          child: InkWell(
            onTap: finished ? null : onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // a finished dhikr folds to its first lines
                  AnimatedSize(
                    duration: duration,
                    alignment: AlignmentDirectional.topCenter,
                    child: Text.rich(
                      _text(),
                      textDirection:
                          TextDirection.rtl, // Arabic in every UI language
                      maxLines: finished ? 2 : null,
                      overflow: finished ? TextOverflow.ellipsis : null,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          dhikr.count > 1
                              ? '${dhikr.source} • ${context.l10n.azkarRepeat(uiNum(dhikr.count))}'
                              : dhikr.source,
                          style:
                              TextStyle(fontSize: 13, color: AppColors.subtle),
                        ),
                      ),
                      Container(
                        constraints: const BoxConstraints(minWidth: 40),
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: finished
                              ? AppColors.successSoft
                              : AppColors.tealSoft,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: finished
                            ? Icon(Icons.check_rounded,
                                color: AppColors.success)
                            : Text(uiNum(left),
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.heading)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Text with the ayah numbers in words, the source, and what's left.
  String _spoken(BuildContext context) {
    final l = context.l10n;
    final text = dhikr.text.replaceAllMapped(_ayahNumber, (m) {
      final n = m.group(1)!.split('').map('٠١٢٣٤٥٦٧٨٩'.indexOf).join();
      return '(${l.tafsirAyah(int.parse(n))})';
    });
    final left = (dhikr.count - done).clamp(0, dhikr.count);
    return '$text\n${dhikr.source}\n${l.a11yRemaining(uiNum(left))}';
  }
}

/// Saves [p] and reschedules what changed; shared by the settings screen
/// and the salawat switch on the azkar screen.
Future<void> applyAzkarPrefs(AzkarPrefs p,
    {bool daily = false,
    bool salawat = false,
    bool afterPrayer = false}) async {
  await p.save();
  if (p.morningOn || p.eveningOn || p.salawatOn || p.afterPrayerOn) {
    await Notifications.requestPermission();
  }
  if (daily) await AzkarReminders.syncDaily(p);
  if (afterPrayer) await AdhanScheduler.reschedule(); // plans it with the adhan
  if (salawat) {
    await AzkarReminders.refillSalawat();
    await PrayerBackground.ensurePeriodic(); // keeps salawat topped up
  }
}

String salawatInterval(BuildContext context, int m) => switch (m) {
      60 => context.l10n.salawatHour,
      120 => context.l10n.salawatTwoHours,
      _ => context.l10n.salawatMinutes(uiNum(m)),
    };

/// Interval, hours and (Android) the silent-mode switch of the salawat
/// reminder; shown under its switch on the azkar screen and in settings.
class SalawatOptions extends StatelessWidget {
  final AzkarPrefs p;
  final VoidCallback onChanged; // after p changed: save and reschedule
  const SalawatOptions(this.p, {super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    String time(int h) => clockTime(context, TimeOfDay(hour: h, minute: 0));
    Widget hourPicker(String label, int value, Iterable<int> hours,
            ValueChanged<int> pick) =>
        ListTile(
          dense: true,
          title: Text(label),
          trailing: DropdownButton<int>(
            value: value,
            underline: const SizedBox(),
            items: [
              for (final h in hours)
                DropdownMenuItem(value: h, child: Text(time(h))),
            ],
            onChanged: (h) {
              if (h == null) return;
              pick(h);
              onChanged();
            },
          ),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 16, 4),
          child: ChipRow(
            children: [
              Text(l.salawatEvery),
              for (final m in AzkarReminders.salawatIntervals)
                ChoiceChip(
                  label: Text(salawatInterval(context, m)),
                  selected: p.salawatEvery == m,
                  selectedColor: AppColors.selected,
                  backgroundColor: AppColors.surface,
                  side: BorderSide(color: AppColors.border),
                  labelStyle: TextStyle(
                      color: p.salawatEvery == m
                          ? AppColors.onSelected
                          : AppColors.text),
                  onSelected: (_) {
                    p.salawatEvery = m;
                    onChanged();
                  },
                ),
            ],
          ),
        ),
        hourPicker(
            l.salawatFrom, p.salawatFrom, [for (var h = 0; h < 23; h++) h],
            (h) {
          p.salawatFrom = h;
          if (p.salawatTo <= h) p.salawatTo = h + 1;
        }),
        hourPicker(
            l.salawatTo,
            p.salawatTo,
            [for (var h = p.salawatFrom + 1; h < 24; h++) h],
            (h) => p.salawatTo = h),
        // iOS can't sound through the silent switch
        if (Platform.isAndroid)
          SwitchListTile(
            dense: true,
            secondary: Icon(Icons.volume_up_rounded, color: AppColors.heading),
            title: Text(l.salawatSilent),
            subtitle: Text(l.salawatSilentHint),
            value: p.salawatSilent,
            onChanged: (v) {
              p.salawatSilent = v;
              onChanged();
            },
          ),
      ],
    );
  }
}

/// Morning/evening reminders and the salawat reminder.
class AzkarSettingsView extends StatefulWidget {
  const AzkarSettingsView({super.key});

  @override
  State<AzkarSettingsView> createState() => _AzkarSettingsViewState();
}

class _AzkarSettingsViewState extends State<AzkarSettingsView> {
  AzkarPrefs? _p;

  @override
  void initState() {
    super.initState();
    AzkarPrefs.load().then((p) {
      if (mounted) setState(() => _p = p);
    });
  }

  Future<void> _apply(
      {bool daily = false, bool salawat = false, bool afterPrayer = false}) {
    setState(() {});
    return applyAzkarPrefs(_p!,
        daily: daily, salawat: salawat, afterPrayer: afterPrayer);
  }

  String _time(int minute) =>
      clockTime(context, TimeOfDay(hour: minute ~/ 60, minute: minute % 60));

  /// Picking a time also turns the reminder on.
  Future<void> _pickTime(bool morning) async {
    final p = _p!;
    final m = morning ? p.morningMinute : p.eveningMinute;
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: m ~/ 60, minute: m % 60),
      helpText: context.l10n.azkarReminderTime,
    );
    if (t == null) return;
    if (morning) {
      p
        ..morningMinute = t.hour * 60 + t.minute
        ..morningOn = true;
    } else {
      p
        ..eveningMinute = t.hour * 60 + t.minute
        ..eveningOn = true;
    }
    await _apply(daily: true);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final p = _p;
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: _appBar(l.azkarRemindersTitle),
      body: p == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                ListTile(
                  leading: Icon(_icons[AzkarCategory.morning],
                      color: AppColors.heading),
                  title: Text(l.azkarMorningReminder),
                  subtitle: Text(_time(p.morningMinute)),
                  onTap: () => _pickTime(true),
                  trailing: Switch(
                    value: p.morningOn,
                    onChanged: (v) {
                      p.morningOn = v;
                      _apply(daily: true);
                    },
                  ),
                ),
                ListTile(
                  leading: Icon(_icons[AzkarCategory.evening],
                      color: AppColors.heading),
                  title: Text(l.azkarEveningReminder),
                  subtitle: Text(_time(p.eveningMinute)),
                  onTap: () => _pickTime(false),
                  trailing: Switch(
                    value: p.eveningOn,
                    onChanged: (v) {
                      p.eveningOn = v;
                      _apply(daily: true);
                    },
                  ),
                ),
                Divider(color: AppColors.border),
                SwitchListTile(
                  secondary:
                      Icon(Icons.favorite_rounded, color: AppColors.heading),
                  title: Text(l.salawatReminder),
                  subtitle: Text(l.salawatHint),
                  value: p.salawatOn,
                  onChanged: (v) {
                    p.salawatOn = v;
                    _apply(salawat: true);
                  },
                ),
                if (p.salawatOn)
                  SalawatOptions(p, onChanged: () => _apply(salawat: true)),
                Divider(color: AppColors.border),
                SwitchListTile(
                  secondary: Icon(_icons[AzkarCategory.afterPrayer],
                      color: AppColors.heading),
                  title: Text(l.azkarAfterPrayerReminder),
                  subtitle: Text(l.azkarAfterPrayerReminderHint),
                  value: p.afterPrayerOn,
                  onChanged: (v) {
                    p.afterPrayerOn = v;
                    _apply(afterPrayer: true);
                  },
                ),
              ],
            ),
    );
  }
}
