import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/l10n/l10n.dart';

const _teal = Color(0xFF00695C);

// The package's Arabic month names have spelling slips (and it has no id/ms),
// so names live in l10n; the package is only used for the Umm al-Qura date
// conversion. Getters: they follow the UI language.
List<String> get hijriMonths => [
      l10n.hijriMonth1,
      l10n.hijriMonth2,
      l10n.hijriMonth3,
      l10n.hijriMonth4,
      l10n.hijriMonth5,
      l10n.hijriMonth6,
      l10n.hijriMonth7,
      l10n.hijriMonth8,
      l10n.hijriMonth9,
      l10n.hijriMonth10,
      l10n.hijriMonth11,
      l10n.hijriMonth12,
    ];
List<String> get gregorianMonths => [
      l10n.hijriGregorianMonth1,
      l10n.hijriGregorianMonth2,
      l10n.hijriGregorianMonth3,
      l10n.hijriGregorianMonth4,
      l10n.hijriGregorianMonth5,
      l10n.hijriGregorianMonth6,
      l10n.hijriGregorianMonth7,
      l10n.hijriGregorianMonth8,
      l10n.hijriGregorianMonth9,
      l10n.hijriGregorianMonth10,
      l10n.hijriGregorianMonth11,
      l10n.hijriGregorianMonth12,
    ];
// DateTime.weekday: 1 = Monday … 7 = Sunday
List<String> get weekdays => [
      l10n.hijriWeekday1,
      l10n.hijriWeekday2,
      l10n.hijriWeekday3,
      l10n.hijriWeekday4,
      l10n.hijriWeekday5,
      l10n.hijriWeekday6,
      l10n.hijriWeekday7,
    ];

/// (month, day) → occasion
Map<(int, int), String> get _occasions => {
      (1, 1): l10n.hijriOccasionNewYear,
      (1, 10): l10n.hijriOccasionAshura,
      (3, 12): l10n.hijriOccasionMawlid,
      (7, 27): l10n.hijriOccasionIsraMiraj,
      (8, 15): l10n.hijriOccasionMidShaban,
      (9, 1): l10n.hijriOccasionRamadanStart,
      (9, 27): l10n.hijriOccasionQadr,
      (10, 1): l10n.hijriOccasionFitr,
      (12, 9): l10n.hijriOccasionArafah,
      (12, 10): l10n.hijriOccasionAdha,
    };

// The app font's space is almost zero-width next to digits ("11جمادى"),
// so spaces touching a number become en spaces.
// Nabi's narrow spaces need widening next to digits; other UIs use the system font
String _wide(String s) => AppSettings.instance.isArabic
    ? s.replaceAll(RegExp(r'(?<=\d) | (?=\d)'), '\u2002')
    : s;

String hijriDate(int d, int m, int y) =>
    _wide(l10n.hijriDate(d, hijriMonths[m - 1], y));
String hijriText(HijriCalendar h) => hijriDate(h.hDay, h.hMonth, h.hYear);
String gregorianText(DateTime d) =>
    _wide("${d.day} ${gregorianMonths[d.month - 1]} ${d.year}");

DateTime _toGregorian(int y, int m, int d) =>
    HijriCalendar().hijriToGregorian(y, m, d);

class HijriCalendarView extends StatefulWidget {
  const HijriCalendarView({super.key});

  @override
  State<HijriCalendarView> createState() => _HijriCalendarViewState();
}

class _HijriCalendarViewState extends State<HijriCalendarView> {
  final _today = HijriCalendar.now();
  late int _y = _today.hYear, _m = _today.hMonth;
  late int _sel = _today.hDay;

  bool get _isThisMonth => _y == _today.hYear && _m == _today.hMonth;

  void _shift(int by) => setState(() {
        final i = _y * 12 + (_m - 1) + by;
        _y = i ~/ 12;
        _m = i % 12 + 1;
        _sel = _isThisMonth ? _today.hDay : 1;
      });

  void _goToday() => setState(() {
        _y = _today.hYear;
        _m = _today.hMonth;
        _sel = _today.hDay;
      });

  @override
  Widget build(BuildContext context) {
    final first = _toGregorian(_y, _m, 1);
    final days = HijriCalendar().getDaysInMonth(_y, _m);
    final last = first.add(Duration(days: days - 1));
    final lead = (first.weekday + 1) % 7; // week starts Saturday: Sat → 0
    final selDate = first.add(Duration(days: _sel - 1));
    final occasions = _occasions;
    final occasion = occasions[(_m, _sel)];
    final l = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(l.hijriTitle,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: _teal,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          if (!_isThisMonth || _sel != _today.hDay)
            TextButton(
              onPressed: _goToday,
              child: Text(l.hijriToday,
                  style: const TextStyle(color: Colors.white)),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              // chevrons mirror in RTL: chevron_left points right here (outward)
              IconButton(
                  tooltip:
                      MaterialLocalizations.of(context).previousMonthTooltip,
                  onPressed: () => _shift(-1),
                  icon: const Icon(Icons.chevron_left_rounded)),
              Expanded(
                child: Column(
                  children: [
                    Text(_wide("${hijriMonths[_m - 1]} $_y"),
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.heading)),
                    Text(
                      _wide(first.month == last.month
                          ? "${gregorianMonths[first.month - 1]} ${first.year}"
                          : "${gregorianMonths[first.month - 1]}\u2002–\u2002${gregorianMonths[last.month - 1]} ${last.year}"),
                      style: TextStyle(fontSize: 13, color: AppColors.subtle),
                    ),
                  ],
                ),
              ),
              IconButton(
                  tooltip: MaterialLocalizations.of(context).nextMonthTooltip,
                  onPressed: () => _shift(1),
                  icon: const Icon(Icons.chevron_right_rounded)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (final d in [
                l.hijriShortSat,
                l.hijriShortSun,
                l.hijriShortMon,
                l.hijriShortTue,
                l.hijriShortWed,
                l.hijriShortThu,
                l.hijriShortFri
              ])
                Expanded(
                  child: Center(
                    child: Text(d,
                        style: TextStyle(
                            fontSize: 11,
                            color: d == l.hijriShortFri
                                ? _teal
                                : AppColors.subtle)),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: 7,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 0.8,
            children: [
              for (var i = 0; i < lead; i++) const SizedBox(),
              for (var d = 1; d <= days; d++)
                _day(d, first.add(Duration(days: d - 1)),
                    occasions.containsKey((_m, d))),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.tealSoft),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(weekdays[selDate.weekday - 1],
                    style: TextStyle(fontSize: 13, color: AppColors.subtle)),
                const SizedBox(height: 4),
                Text(hijriDate(_sel, _m, _y),
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.heading)),
                const SizedBox(height: 2),
                Text(l.hijriGregorianDate(gregorianText(selDate)),
                    style: TextStyle(fontSize: 15, color: AppColors.text)),
                if (occasion != null) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded,
                          size: 18, color: Color(0xFFFFA000)),
                      const SizedBox(width: 6),
                      Text(occasion,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFFFA000))),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _day(int d, DateTime g, bool special) {
    final today = _isThisMonth && d == _today.hDay;
    final sel = d == _sel;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => setState(() => _sel = d),
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: sel ? _teal : (today ? AppColors.tealSoft : null),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("$d",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: sel ? Colors.white : AppColors.text)),
            Text("${g.day}",
                style: TextStyle(
                    fontSize: 10,
                    color: sel ? Colors.white70 : AppColors.subtle)),
            Container(
              width: 4,
              height: 4,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: special
                    ? (sel ? Colors.white : const Color(0xFFFFA000))
                    : Colors.transparent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
