import 'package:flutter/material.dart';
import 'package:untitled/core/chip_row.dart';
import 'package:untitled/features/prayer/widgets/time_format.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/core/notifications.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/data/model/ayah.dart';
import 'package:untitled/features/Koran/data/model/sura.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/sura_view_deatils.dart';
import 'package:untitled/features/khatma/khatma.dart';
import 'package:untitled/l10n/l10n.dart';

const _teal = Color(0xFF00695C);

class KhatmaView extends StatefulWidget {
  const KhatmaView({super.key});

  @override
  State<KhatmaView> createState() => _KhatmaViewState();
}

class _KhatmaViewState extends State<KhatmaView> {
  bool _loading = true;
  bool _finishing = false;
  Khatma? _k;
  int _completed = 0;
  Verse? _from, _to;
  List<Sura> _suras = [];

  @override
  void initState() {
    super.initState();
    KhatmaReading.saved.addListener(_load);
    _load();
  }

  @override
  void dispose() {
    KhatmaReading.saved.removeListener(_load);
    super.dispose();
  }

  Future<void> _load() async {
    var k = await KhatmaStore.load();
    // two loads can overlap (a save while the screen loads): finish once
    if (k != null && k.finished && !_finishing) {
      _finishing = true;
      // read to the end, in the reader or by «أتممت الورد»
      await KhatmaStore.incrementCompleted();
      await KhatmaStore.clear();
      await Notifications.cancel(Notifications.wirdReminderId);
      k = null;
      _finishing = false; // cleared now: a later khatma can finish too
      if (mounted) _showFinished();
    }
    final completed = await KhatmaStore.completedCount();
    Verse? from, to;
    if (k != null && k.finished) k = null; // the other load is finishing it
    if (k != null) {
      from = await DBHelper.getPageEdge(k.wirdStart);
      to = await DBHelper.getPageEdge(k.wirdEnd, last: true);
      if (_suras.isEmpty) _suras = await DBHelper.getSuras();
    }
    if (!mounted) return;
    setState(() {
      _k = k;
      _completed = completed;
      _from = from;
      _to = to;
      _loading = false;
    });
  }

  Future<void> _start(int days, TimeOfDay? reminder) async {
    final k = Khatma(
      days: days,
      start: DateTime.now(),
      reminderHour: reminder?.hour,
      reminderMinute: reminder?.minute,
    );
    await KhatmaStore.save(k);
    await _syncReminder(k);
    _load();
  }

  Future<void> _syncReminder(Khatma k) async {
    if (k.reminderHour != null) await Notifications.requestPermission();
    await KhatmaStore.syncReminder(k);
  }

  Future<void> _completeWird() async {
    final k = _k!;
    await DBHelper.logPages(k.wirdStart, k.wirdEnd);
    await KhatmaStore.save(k.copyWith(currentPage: k.wirdEnd + 1));
    _load(); // finishing is handled there
  }

  Future<void> _showFinished() {
    return showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title:
            Text(context.l10n.khatmaFinishedTitle, textAlign: TextAlign.center),
        content: Text(
          context.l10n.khatmaFinishedDua,
          textAlign: TextAlign.center,
          style: const TextStyle(height: 1.8),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.khatmaAmeen),
          ),
        ],
      ),
    );
  }

  Future<void> _cancelKhatma() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(context.l10n.khatmaCancel),
        content: Text(context.l10n.khatmaCancelConfirm),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(context.l10n.khatmaGoBack)),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.l10n.khatmaCancel,
                style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await KhatmaStore.clear();
    await Notifications.cancel(Notifications.wirdReminderId);
    _load();
  }

  Future<void> _editReminder() async {
    final k = _k!;
    final t = await showTimePicker(
      context: context,
      initialTime:
          TimeOfDay(hour: k.reminderHour ?? 20, minute: k.reminderMinute ?? 0),
      helpText: context.l10n.khatmaReminderTime,
    );
    if (t == null) return;
    final next = k.copyWith(reminderHour: t.hour, reminderMinute: t.minute);
    await KhatmaStore.save(next);
    await _syncReminder(next);
    _load();
  }

  Future<void> _disableReminder() async {
    final next = _k!.copyWith(clearReminder: true);
    await KhatmaStore.save(next);
    await _syncReminder(next);
    _load();
  }

  void _openWird() {
    final v = _from;
    if (v == null) return;
    KhatmaReading.start(); // stops when the last reader closes
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VerseListView(
          suraNumber: v.sura,
          SuraName: _suraName(v),
          ayaNumber: v.ayaNumber,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(context.l10n.khatmaTitle,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: _teal,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          if (_k != null)
            PopupMenuButton<String>(
              onSelected: (v) {
                if (v == 'reminder') _editReminder();
                if (v == 'no_reminder') _disableReminder();
                if (v == 'cancel') _cancelKhatma();
              },
              itemBuilder: (_) => [
                PopupMenuItem(
                    value: 'reminder',
                    child: Text(context.l10n.khatmaChangeReminderTime)),
                if (_k!.reminderHour != null)
                  PopupMenuItem(
                      value: 'no_reminder',
                      child: Text(context.l10n.khatmaReminderOff)),
                PopupMenuItem(
                    value: 'cancel',
                    child: Text(context.l10n.khatmaCancel,
                        style: const TextStyle(color: Colors.red))),
              ],
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _k == null
              ? _Setup(completed: _completed, onStart: _start)
              : _active(_k!),
    );
  }

  Widget _active(Khatma k) {
    final now = DateTime.now();
    final behind = k.pagesBehind(now);
    final l = context.l10n;
    final status = behind > 0
        ? l.khatmaBehind(behind)
        : behind < 0
            ? l.khatmaAhead(-behind)
            : l.khatmaOnTrack;
    final statusColor = behind > 0 ? Colors.orange.shade800 : _teal;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // progress
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF004D40), Color(0xFF00897B)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 110,
                height: 110,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: k.progress,
                      strokeWidth: 10,
                      backgroundColor: Colors.white24,
                      valueColor:
                          const AlwaysStoppedAnimation(Color(0xFFFFB300)),
                    ),
                    Center(
                      child: Text(
                        "\u2066${k.percent}%\u2069",
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(k.isOpen ? l.khatmaOpenTitle : l.khatmaInDays(k.days),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    if (!k.isOpen)
                      _whiteLine(l.khatmaDayOf(k.dayNumber(now), k.days)),
                    _whiteLine(l.khatmaPagesOf(k.pagesDone, totalPages)),
                    if (!k.isOpen)
                      _whiteLine(l.khatmaDaysLeft(k.daysLeft(now))),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!k.isOpen) ...[
          const SizedBox(height: 12),
          Center(
            child: Text(status,
                style: TextStyle(
                    color: statusColor, fontWeight: FontWeight.bold)),
          ),
        ],
        const SizedBox(height: 20),

        // today's wird
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 6)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(Icons.today_rounded, color: _teal),
                  const SizedBox(width: 8),
                  Text(k.doneToday(now) ? l.khatmaNextWird : l.khatmaTodayWird,
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: _teal)),
                  const Spacer(),
                  Text(
                    k.isOpen
                        ? l.khatmaFromPage(k.wirdStart)
                        : l.khatmaPageRange(k.wirdStart, k.wirdEnd),
                    style: TextStyle(color: AppColors.subtle),
                  ),
                ],
              ),
              if (k.doneToday(now))
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(l.khatmaDoneToday,
                      style: TextStyle(color: Colors.green.shade700)),
                ),
              const SizedBox(height: 16),
              _edge(l.khatmaFrom, _from),
              if (!k.isOpen) ...[
                const SizedBox(height: 8),
                _edge(l.khatmaTo, _to),
              ],
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _openWird,
                icon: const Icon(Icons.menu_book_rounded),
                label: Text(l.homeKhatmaContinue),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _teal,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(0, 52),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
              ),
              // an open khatma has no daily portion to tick off
              if (!k.isOpen) ...[
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _completeWird,
                icon: const Icon(Icons.check_circle_rounded),
                label: Text(l.khatmaCompleteWird),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _teal,
                  minimumSize: const Size(0, 52),
                  side: const BorderSide(color: _teal),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
              ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        ListTile(
          leading: const Icon(Icons.notifications_active_rounded, color: _teal),
          title: Text(k.reminderHour == null
              ? l.khatmaNoReminder
              : l.khatmaReminderAt(clockTime(
                  context,
                  TimeOfDay(
                      hour: k.reminderHour!, minute: k.reminderMinute ?? 0)))),
          trailing: const Icon(Icons.edit_rounded, size: 18),
          onTap: _editReminder,
        ),
        if (_completed > 0)
          ListTile(
            leading: const Icon(Icons.emoji_events_rounded,
                color: Color(0xFFFFB300)),
            title: Text(l.khatmaCompletedCount(_completed)),
          ),
      ],
    );
  }

  String _suraName(Verse v) {
    for (final s in _suras) {
      if (s.number == v.sura) return suraTitle(s);
    }
    return v.suraName ?? '';
  }

  Widget _whiteLine(String t) => Padding(
        padding: const EdgeInsets.only(top: 2),
        child: Text(t, style: const TextStyle(color: Colors.white70)),
      );

  Widget _edge(String label, Verse? v) {
    return Row(
      children: [
        // min width keeps the Arabic layout; longer labels (Sampai) grow
        Container(
          constraints: const BoxConstraints(minWidth: 36),
          padding: const EdgeInsetsDirectional.only(end: 6),
          child: Text(label, style: TextStyle(color: AppColors.subtle)),
        ),
        Expanded(
          child: Text(
            v == null
                ? "..."
                : context.l10n.khatmaEdgeAyah(_suraName(v), v.ayaNumber ?? 0),
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

class _Setup extends StatefulWidget {
  final int completed;
  final Future<void> Function(int days, TimeOfDay? reminder) onStart;
  const _Setup({required this.completed, required this.onStart});

  @override
  State<_Setup> createState() => _SetupState();
}

class _SetupState extends State<_Setup> {
  static const _presets = [7, 10, 15, 30, 60, 90];
  int _days = 30;
  TimeOfDay? _reminder = const TimeOfDay(hour: 20, minute: 0);
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final open = _days == 0;
    final pages = open ? 0 : (totalPages / _days).ceil();
    final l = context.l10n;
    // the start button stays pinned under the list: at its end it sat half
    // off-screen on an SE and looked cut
    return Column(children: [
      Expanded(
          child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Icon(Icons.auto_stories_rounded,
              size: 72, color: Colors.teal.shade200),
          const SizedBox(height: 12),
          Text(
            l.khatmaStartNew,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: _teal),
          ),
          const SizedBox(height: 6),
          Text(
            l.khatmaSetupHint,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.subtle),
          ),
          if (widget.completed > 0) ...[
            const SizedBox(height: 8),
            Text(l.khatmaCompletedBefore(widget.completed),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFFFFA000))),
          ],
          const SizedBox(height: 28),
          ChipRow(
            alignment: MainAxisAlignment.center,
            children: [
              ChoiceChip(
                label: Text(l.khatmaOpen),
                selected: open,
                onSelected: (_) => setState(() => _days = 0),
              ),
              for (final d in _presets)
                ChoiceChip(
                  label: Text(l.khatmaDays(d)),
                  selected: _days == d,
                  onSelected: (_) => setState(() => _days = d),
                ),
            ],
          ),
          const SizedBox(height: 16),
          if (open)
            Text(l.khatmaOpenHint,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold))
          else ...[
            Slider(
              value: _days.toDouble(),
              min: 2,
              max: 365,
              divisions: 363,
              label: l.khatmaDays(_days),
              onChanged: (v) => setState(() => _days = v.round()),
            ),
            Center(
              child: Text(
                l.khatmaPagesPerDay(pages),
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
          const SizedBox(height: 20),
          SwitchListTile(
            value: _reminder != null,
            onChanged: (on) => setState(() =>
                _reminder = on ? const TimeOfDay(hour: 20, minute: 0) : null),
            title: Text(l.khatmaDailyReminder),
            subtitle:
                _reminder == null ? null : Text(clockTime(context, _reminder!)),
            secondary: const Icon(Icons.alarm_rounded, color: _teal),
          ),
          if (_reminder != null)
            TextButton(
              onPressed: () async {
                final t = await showTimePicker(
                    context: context, initialTime: _reminder!);
                if (t != null) setState(() => _reminder = t);
              },
              child: Text(l.khatmaChangeTime),
            ),
        ],
      )),
      SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: ElevatedButton(
            onPressed: _busy
                ? null
                : () async {
                    setState(() => _busy = true);
                    await widget.onStart(_days, _reminder);
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: _teal,
              foregroundColor: Colors.white,
              minimumSize: const Size(0, 54),
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            child: Text(l.khatmaStart,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    ]);
  }
}
