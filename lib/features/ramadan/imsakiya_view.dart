import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/core/notifications.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/reader_controls.dart'
    show uiNum;
import 'package:untitled/features/hijri/hijri_calendar_view.dart'
    show gregorianMonths, weekdays;
import 'package:untitled/features/prayer/adhan_scheduler.dart';
import 'package:untitled/features/prayer/hijri_date.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/features/prayer/prayer_view.dart';
import 'package:untitled/features/prayer/widgets/time_format.dart';
import 'package:untitled/features/ramadan/ramadan.dart';
import 'package:adhan/adhan.dart';
import 'package:untitled/l10n/l10n.dart';

/// Every day of this (or the coming) Ramadan with imsak, fajr, maghrib and
/// isha; today highlighted.
class ImsakiyaView extends StatefulWidget {
  const ImsakiyaView({super.key});

  @override
  State<ImsakiyaView> createState() => _ImsakiyaViewState();
}

class _ImsakiyaViewState extends State<ImsakiyaView> {
  late Future<(PrayerSettings?, RamadanPrefs, int)> _data = _load();

  Future<(PrayerSettings?, RamadanPrefs, int)> _load() async => (
        await PrayerStore.load(),
        await RamadanPrefs.load(),
        await HijriDate.loadAdjust()
      );

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final now = DateTime.now();
    return FutureBuilder(
      future: _data,
      builder: (context, snap) {
        final d = snap.data;
        final adjust = d?.$3 ?? 0;
        final year =
            hijriOn(ramadanDates(now, adjust: adjust).first, adjust).hYear;
        return Scaffold(
          backgroundColor: AppColors.bg,
          appBar: AppBar(
            title: Text(l.ramadanImsakiyaTitle('$year')),
            backgroundColor: AppColors.bg,
            foregroundColor: AppColors.text,
            surfaceTintColor: Colors.transparent,
          ),
          body: d == null
              ? const Center(child: CircularProgressIndicator())
              : d.$1 == null
                  ? _noLocation(context)
                  : _table(context, d.$1!, d.$2, adjust, now),
        );
      },
    );
  }

  Widget _noLocation(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.location_on_outlined,
                  size: 56, color: AppColors.heading),
              const SizedBox(height: 12),
              Text(context.l10n.ramadanNoLocation,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: AppColors.text)),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const PrayerView()))
                    .then((_) {
                  if (mounted) setState(() => _data = _load());
                }),
                child: Text(context.l10n.ramadanOpenPrayer),
              ),
            ],
          ),
        ),
      );

  Widget _table(BuildContext context, PrayerSettings s, RamadanPrefs p,
      int adjust, DateTime now) {
    final days = imsakiya(s, now, adjust: adjust, imsakMinutes: p.imsakMinutes);
    final today = days.indexWhere((r) => DateUtils.isSameDay(r.date, now));
    final head = TextStyle(
        fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.heading);
    // 58 at normal size; the two date lines grow with the text size
    final rowHeight = 30 + MediaQuery.textScalerOf(context).scale(28);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
          child: Text(
              '${context.l10n.ramadanImsakBefore}: ${context.l10n.prayerMinutesShort(p.imsakMinutes)}',
              style: TextStyle(fontSize: 13, color: AppColors.subtle)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: _cells([
            Text(context.l10n.ramadanDayCol, style: head),
            Text(context.l10n.ramadanImsak, style: head),
            Text(prayerNames[Prayer.fajr]!, style: head),
            Text(prayerNames[Prayer.maghrib]!, style: head),
            Text(prayerNames[Prayer.isha]!, style: head),
          ]),
        ),
        Expanded(
          child: ListView.builder(
            itemExtent: rowHeight,
            // open on today, a couple of rows down from the top
            controller: ScrollController(
                initialScrollOffset: today > 2 ? (today - 2) * rowHeight : 0),
            padding: EdgeInsets.fromLTRB(
                12, 0, 12, 16 + MediaQuery.paddingOf(context).bottom),
            itemCount: days.length,
            itemBuilder: (context, i) => _row(context, s, days[i], i == today),
          ),
        ),
      ],
    );
  }

  Widget _row(BuildContext context, PrayerSettings s, RamadanDay r, bool on) {
    final fg = on ? AppColors.onSelected : AppColors.text;
    final sub = on ? AppColors.onSelected : AppColors.subtle;
    Widget time(DateTime t, {bool bold = false}) => FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(prayerTime(context, s.wall(t)),
              style: TextStyle(
                  fontSize: 14,
                  color: fg,
                  fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
        );
    final l = context.l10n;
    String at(DateTime t) => prayerTime(context, s.wall(t));
    // a row is read as one line, column names included, not cell by cell
    return Semantics(
      container: true,
      label:
          '${l.ramadanDayCol} ${uiNum(r.day)}, ${weekdays[r.date.weekday - 1]} '
          '${r.date.day} ${gregorianMonths[r.date.month - 1]}. '
          '${l.ramadanImsak} ${at(r.imsak)}, ${prayerNames[Prayer.fajr]} ${at(r.fajr)}, '
          '${prayerNames[Prayer.maghrib]} ${at(r.maghrib)}, ${prayerNames[Prayer.isha]} ${at(r.isha)}',
      excludeSemantics: true,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: on ? AppColors.selected : AppColors.surface,
          borderRadius: BorderRadius.circular(14),
        ),
        child: _cells([
          Row(
            children: [
              SizedBox(
                width: 26,
                child: Text(uiNum(r.day),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold, color: fg)),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(weekdays[r.date.weekday - 1],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: fg)),
                    Text('${r.date.day} ${gregorianMonths[r.date.month - 1]}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 11, color: sub)),
                  ],
                ),
              ),
            ],
          ),
          time(r.imsak, bold: true),
          time(r.fajr),
          time(r.maghrib, bold: true),
          time(r.isha),
        ]),
      ),
    );
  }

  /// Day column wider than the four time columns.
  Widget _cells(List<Widget> c) => Row(
        children: [
          Expanded(flex: 7, child: c[0]),
          for (final w in c.skip(1))
            Expanded(
                flex: 4,
                child: Padding(
                    padding: const EdgeInsetsDirectional.only(start: 4),
                    child: w)),
        ],
      );
}

/// Ramadan block of the app settings: mode, imsak offset, the two
/// alerts and a way to the imsakiya.
class RamadanSettingsSection extends StatefulWidget {
  const RamadanSettingsSection({super.key});

  @override
  State<RamadanSettingsSection> createState() => _RamadanSettingsSectionState();
}

class _RamadanSettingsSectionState extends State<RamadanSettingsSection> {
  RamadanPrefs? _p;

  @override
  void initState() {
    super.initState();
    RamadanPrefs.load().then((p) {
      if (mounted) setState(() => _p = p);
    });
  }

  Future<void> _set(RamadanPrefs p) async {
    if ((p.suhoor && !_p!.suhoor) || (p.iftar && !_p!.iftar)) {
      await Notifications.requestPermission();
    }
    setState(() => _p = p);
    await p.save();
    await Ramadan.refresh();
    // ids 500..529 replan inside the adhan queue; no-op without a location
    await AdhanScheduler.reschedule();
  }

  Widget _chips<T>(List<T> values, T selected, String Function(T) label,
          void Function(T) onPick) =>
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final v in values)
            ChoiceChip(
              label: Text(label(v)),
              selected: v == selected,
              onSelected: (_) => onPick(v),
            ),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final p = _p;
    if (p == null) return const SizedBox.shrink();
    final l = context.l10n;
    final label =
        TextStyle(fontWeight: FontWeight.bold, color: AppColors.subtle);
    final primary = Theme.of(context).colorScheme.primary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.ramadanMode, style: label),
        const SizedBox(height: 8),
        _chips(
          RamadanMode.values,
          p.mode,
          (m) => switch (m) {
            RamadanMode.auto => l.ramadanModeAuto,
            RamadanMode.on => l.ramadanModeOn,
            RamadanMode.off => l.ramadanModeOff,
          },
          (m) => _set(p.copyWith(mode: m)),
        ),
        const SizedBox(height: 6),
        Text(l.ramadanModeHint,
            style: TextStyle(fontSize: 12, color: AppColors.subtle)),
        const SizedBox(height: 16),
        Text(l.ramadanImsakBefore, style: label),
        const SizedBox(height: 8),
        _chips(RamadanPrefs.imsakOptions, p.imsakMinutes, l.prayerMinutesShort,
            (m) => _set(p.copyWith(imsakMinutes: m))),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: p.suhoor,
          onChanged: (v) => _set(p.copyWith(suhoor: v)),
          title: Text(l.ramadanSuhoorAlert),
          subtitle: Text(l.ramadanSuhoorAlertHint('${p.suhoorMinutes}')),
          secondary: Icon(Icons.nightlight_round, color: primary),
        ),
        if (p.suhoor)
          _chips(RamadanPrefs.suhoorOptions, p.suhoorMinutes,
              l.prayerMinutesShort, (m) => _set(p.copyWith(suhoorMinutes: m))),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: p.iftar,
          onChanged: (v) => _set(p.copyWith(iftar: v)),
          title: Text(l.ramadanIftarAlert),
          subtitle: Text(l.ramadanIftarAlertHint),
          secondary: Icon(Icons.wb_twilight_rounded, color: primary),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.table_rows_rounded, color: primary),
          title: Text(l.ramadanImsakiya),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const ImsakiyaView())),
        ),
      ],
    );
  }
}
