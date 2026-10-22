import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:untitled/core/app_theme.dart';

const _teal = Color(0xFF00695C);

// The package's Arabic month names have spelling slips, so names live here;
// the package is only used for the Umm al-Qura date conversion.
const hijriMonths = [
  "محرم", "صفر", "ربيع الأول", "ربيع الآخر", "جمادى الأولى", "جمادى الآخرة",
  "رجب", "شعبان", "رمضان", "شوال", "ذو القعدة", "ذو الحجة",
];
const gregorianMonths = [
  "يناير", "فبراير", "مارس", "أبريل", "مايو", "يونيو",
  "يوليو", "أغسطس", "سبتمبر", "أكتوبر", "نوفمبر", "ديسمبر",
];
// DateTime.weekday: 1 = Monday … 7 = Sunday
const weekdays = [
  "الإثنين", "الثلاثاء", "الأربعاء", "الخميس", "الجمعة", "السبت", "الأحد",
];

/// (month, day) → occasion
const _occasions = {
  (1, 1): "رأس السنة الهجرية",
  (1, 10): "يوم عاشوراء",
  (3, 12): "المولد النبوي",
  (7, 27): "الإسراء والمعراج",
  (8, 15): "ليلة النصف من شعبان",
  (9, 1): "أول رمضان",
  (9, 27): "ليلة القدر (المرجّحة)",
  (10, 1): "عيد الفطر",
  (12, 9): "يوم عرفة",
  (12, 10): "عيد الأضحى",
};

// The app font's space is almost zero-width next to digits ("11جمادى"),
// so spaces touching a number become en spaces.
String _wide(String s) => s.replaceAll(RegExp(r'(?<=\d) | (?=\d)'), '\u2002');

String hijriDate(int d, int m, int y) => _wide("$d ${hijriMonths[m - 1]} $y هـ");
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
    final occasion = _occasions[(_m, _sel)];

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text("التقويم الهجري",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: _teal,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          if (!_isThisMonth || _sel != _today.hDay)
            TextButton(
              onPressed: _goToday,
              child: const Text("اليوم", style: TextStyle(color: Colors.white)),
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
                  onPressed: () => _shift(1),
                  icon: const Icon(Icons.chevron_right_rounded)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (final d in ["سبت", "أحد", "إثنين", "ثلاثاء", "أربعاء", "خميس", "جمعة"])
                Expanded(
                  child: Center(
                    child: Text(d,
                        style: TextStyle(
                            fontSize: 11,
                            color: d == "جمعة" ? _teal : AppColors.subtle)),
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
                _day(d, first.add(Duration(days: d - 1))),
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
                Text("${gregorianText(selDate)} م",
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

  Widget _day(int d, DateTime g) {
    final today = _isThisMonth && d == _today.hDay;
    final sel = d == _sel;
    final special = _occasions.containsKey((_m, d));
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
