import 'package:flutter/material.dart';
import 'package:untitled/features/prayer/widgets/time_format.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/features/Koran/data/model/sura.dart';
import 'package:untitled/features/Koran/data/repo/quran_repository.dart';
import 'package:untitled/features/Koran/presentation/manager/sura_cubit/sura_cubit.dart';
import 'package:untitled/features/Koran/presentation/manager/sura_cubit/sura_state.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/sura_view_deatils.dart';
import 'package:untitled/search_view.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/khatma/khatma.dart';
import 'package:untitled/features/daily/daily_ayah.dart';
import 'package:untitled/core/notifications.dart';
import 'package:untitled/features/Koran/data/model/ayah.dart';
import 'package:untitled/features/stats/stats_view.dart';
import 'package:untitled/features/hifz/hifz_view.dart';
import 'package:untitled/features/settings/settings_view.dart';
import 'package:untitled/features/prayer/prayer_row.dart';
import 'package:untitled/features/hijri/hijri_calendar_view.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:untitled/features/quiz/quiz_view.dart';
import 'package:untitled/features/seerah/seerah_views.dart';
import 'package:untitled/features/khatma/khatma_view.dart';
import 'package:untitled/features/azkar/azkar_view.dart';
import 'package:untitled/features/Koran/presentation/view/bookmarks_view.dart';
import 'package:untitled/features/ramadan/ramadan.dart';
import 'package:untitled/features/ramadan/ramadan_home.dart';
import 'package:untitled/l10n/l10n.dart';

class SuraView extends StatelessWidget {
  SuraView({super.key});

  /// The «فهرس السور» heading, for the Quran card's index button.
  final _indexKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SuraCubit(QuranRepository())..loadSuras(),
      child: Builder(
        builder: (builderContext) => ValueListenableBuilder<bool>(
          valueListenable: Ramadan.active,
          builder: (_, ramadan, __) => Scaffold(
            backgroundColor: AppColors.bg,
            body: CustomScrollView(
              slivers: [
                // tight header icons so the dates get the room; the tap
                // target is still padded to 48x48 (no compact density)
                IconButtonTheme(
                  data: IconButtonThemeData(
                    style: IconButton.styleFrom(
                      padding: const EdgeInsets.all(6),
                      minimumSize: const Size(36, 36),
                    ),
                  ),
                  child: SliverAppBar(
                    pinned: true,
                    toolbarHeight: 64,
                    backgroundColor: const Color(0xFF00695C),
                    centerTitle: false,
                    titleSpacing: 16,
                    actionsPadding: const EdgeInsetsDirectional.only(end: 8),
                    title: const _TodayDates(),
                    actions: [
                      IconButton(
                        tooltip: context.l10n.homeHijriCalendar,
                        icon: const Icon(Icons.calendar_month_rounded,
                            color: Colors.white),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const HijriCalendarView()),
                        ),
                      ),
                      IconButton(
                        tooltip: context.l10n.settingsTitle,
                        icon: const Icon(Icons.settings_rounded,
                            color: Colors.white),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SettingsView()),
                        ),
                      ),
                      IconButton(
                        tooltip: context.l10n.bookmarkTitle,
                        icon: const Icon(Icons.bookmarks_rounded,
                            color: Colors.white),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const BookmarksView()),
                        ).then((_) =>
                            builderContext.read<SuraCubit>().refreshLastRead()),
                      ),
                    ],
                    flexibleSpace: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: ramadan
                              ? ramadanSky()
                              : const [Color(0xFF004D40), Color(0xFF00796B)],
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                        ),
                      ),
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 20, bottom: 10),
                    child: Column(
                      children: [
                        // Ramadan mode: its own top, regular home below
                        if (ramadan) ...[
                          const RamadanHome(),
                          const SizedBox(height: 16),
                        ],
                        // Search Bar - NOW WRAPPED CAREFULLY
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          // read as a button, not as placeholder text
                          child: Semantics(
                            button: true,
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const SearchScreen()),
                                );
                              },
                              borderRadius: BorderRadius.circular(16),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.03),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                  border: Border.all(color: AppColors.tealSoft),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.search,
                                        color: Colors.teal.shade700),
                                    const SizedBox(width: 12),
                                    Text(
                                      context.l10n.homeSearchHint,
                                      style: TextStyle(
                                          color: Colors.grey.shade500,
                                          fontSize: 16),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        // the Quran first: continue, start, or the index
                        // Ramadan home has its own khatma card
                        _LastReadWidget(showKhatma: !ramadan, onIndex: () {
                          final c = _indexKey.currentContext;
                          if (c != null) {
                            Scrollable.ensureVisible(c,
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeOutCubic);
                          }
                        }),
                        const SizedBox(height: 16),
                        const _QuickActions(),
                        const SizedBox(height: 12),
                        const PrayerRow(),
                        const SizedBox(height: 12),
                        const _DailyAyahCard(),
                        const SizedBox(height: 4),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  key: _indexKey,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    child: Row(
                      children: [
                        Container(
                          width: 4,
                          height: 20,
                          decoration: BoxDecoration(
                            color: Colors.teal,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          context.l10n.homeSuraIndex,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.heading,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                BlocBuilder<SuraCubit, SuraState>(
                  builder: (context, state) {
                    if (state is SuraLoading) {
                      return const SliverFillRemaining(
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    if (state is SuraLoaded) {
                      return SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final s = state.suras[index];
                            return SuraItemCard(sura: s);
                          },
                          childCount: state.suras.length,
                        ),
                      );
                    }
                    return const SliverToBoxAdapter(child: SizedBox());
                  },
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 30)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Today's Hijri and Gregorian dates under the header; tap for the calendar.
class _TodayDates extends StatelessWidget {
  const _TodayDates();

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final h = HijriCalendar.fromDate(now);
    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => const HijriCalendarView())),
      // scale down rather than clip when the actions leave little room
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(hijriText(h),
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold)),
            Text(context.l10n.homeGregorianDate(gregorianText(now)),
                style: const TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

/// The Quran card at the top of home: continue where the reader stopped,
/// or start at al-Fatiha on a fresh install; plus a jump to the index, and
/// under it the khatma: start one, or today's wird and how far along.
class _LastReadWidget extends StatelessWidget {
  final VoidCallback onIndex;
  final bool showKhatma;
  const _LastReadWidget({required this.onIndex, this.showKhatma = true});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SuraCubit, SuraState>(
      builder: (context, state) {
        if (state is! SuraLoaded) return const SizedBox();
        final fresh = state.lastReadSura == null;
        final lastSuraNum = state.lastReadSura ?? 1;
        final lastAya = fresh ? null : state.lastReadAya;
        String suraName = context.l10n.homeSuraNumber(lastSuraNum);

        try {
          final sura = state.suras.firstWhere((s) => s.number == lastSuraNum);
          suraName = suraTitle(sura);
        } catch (_) {}

        return TweenAnimationBuilder<double>(
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 800),
          tween: Tween(begin: 0.0, end: 1.0),
          curve: Curves.easeOutBack,
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(0, 20 * (1 - value)),
              child: Opacity(
                opacity: value.clamp(0.0, 1.0),
                child: child,
              ),
            );
          },
          child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  colors: [Color(0xFF00695C), Color(0xFF00897B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Stack(
                  children: [
                    Positioned(
                      right: -30,
                      bottom: -30,
                      child: Icon(
                        Icons.auto_stories,
                        size: 120,
                        color: Colors.white.withOpacity(0.1),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(children: [
                      // one unit for screen readers: "Continue reading, sura,
                      // ayah", then the Continue button's action
                      MergeSemantics(child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.menu_book_rounded,
                                        color: Colors.white70, size: 18),
                                    const SizedBox(width: 8),
                                    Text(
                                      fresh
                                          ? context.l10n.homeStartReading
                                          : context.l10n.homeContinueReading,
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 14,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  suraName,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (lastAya != null)
                                  Text(
                                    state.lastReadPage == null
                                        ? context.l10n.homeLastReadAyah(lastAya)
                                        : context.l10n.homeLastReadAyahPage(
                                            lastAya, state.lastReadPage!),
                                    style: const TextStyle(
                                        color: Colors.white70, fontSize: 14),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          // both buttons as wide as the wider one, but never
                          // more than ~40% of the card: with large text they
                          // grew and squeezed "الآية 13 • صفحة 3" onto two lines
                          ConstrainedBox(
                            constraints: BoxConstraints(
                                maxWidth:
                                    MediaQuery.sizeOf(context).width * 0.36),
                            child: IntrinsicWidth(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Material(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => VerseListView(
                                              suraNumber: lastSuraNum,
                                              SuraName: suraName,
                                              ayaNumber: lastAya,
                                            ),
                                          ),
                                        ).then((_) {
                                          // تحديث البيانات فور العودة من القراءة
                                          context
                                              .read<SuraCubit>()
                                              .refreshLastRead();
                                        });
                                      },
                                      borderRadius: BorderRadius.circular(12),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 10),
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            textAlign: TextAlign.center,
                                            maxLines: 1,
                                            fresh
                                                ? context.l10n.homeStart
                                                : context.l10n.homeContinue,
                                            // Nabi's tall ascent sat the word
                                            // high in the button: center it
                                            style: TextStyle(
                                              color: Colors.teal.shade800,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                              height: 1.4,
                                              leadingDistribution:
                                                  TextLeadingDistribution.even,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  OutlinedButton(
                                    onPressed: onIndex,
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.white,
                                      side: const BorderSide(
                                          color: Colors.white54),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12)),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(context.l10n.homeSuraIndex,
                                          maxLines: 1,
                                          style: const TextStyle(fontSize: 13)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      )),
                      if (showKhatma) ...[
                        const SizedBox(height: 16),
                        const Divider(height: 1, color: Colors.white24),
                        const SizedBox(height: 14),
                        const _KhatmaStrip(),
                      ],
                      ]),
                    ),
                  ],
                ),
              ),
            ),
        );
      },
    );
  }
}

class _DailyAyahCard extends StatefulWidget {
  const _DailyAyahCard();

  @override
  State<_DailyAyahCard> createState() => _DailyAyahCardState();
}

class _DailyAyahCardState extends State<_DailyAyahCard> {
  Verse? _v;
  bool _on = false;
  int _hour = 8;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final v = await ayahOfDay();
    final (on, hour) = await DailyAyahPrefs.load();
    if (mounted) {
      setState(() {
        _v = v;
        _on = on;
        _hour = hour;
      });
    }
  }

  Future<void> _toggleReminder() async {
    if (_on) {
      await DailyAyahPrefs.save(false, _hour);
      setState(() => _on = false);
      return;
    }
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: _hour, minute: 0),
      helpText: context.l10n.homeDailyAyahTime,
    );
    if (t == null) return;
    await Notifications.requestPermission();
    await DailyAyahPrefs.save(true, t.hour);
    if (!mounted) return;
    setState(() {
      _on = true;
      _hour = t.hour;
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content:
            Text(context.l10n.homeDailyAyahScheduled(clockTime(context, t)))));
  }

  @override
  Widget build(BuildContext context) {
    final v = _v;
    if (v == null) return const SizedBox.shrink();
    final suraName = _suraTitleOf(context, v.sura, v.suraName);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Material(
        color: AppColors.amberSoft,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VerseListView(
                suraNumber: v.sura,
                SuraName: suraName,
                ayaNumber: v.ayaNumber,
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(8, 12, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.wb_sunny_rounded,
                        color: Colors.amber.shade800, size: 20),
                    const SizedBox(width: 8),
                    Text(context.l10n.homeDailyAyah,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.amber.shade900)),
                    const Spacer(),
                    IconButton(
                      tooltip: _on
                          ? context.l10n.homeDailyAyahOff
                          : context.l10n.homeDailyAyahOn,
                      icon: Icon(
                          _on
                              ? Icons.notifications_active_rounded
                              : Icons.notifications_none_rounded,
                          color: Colors.amber.shade800),
                      onPressed: _toggleReminder,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 4, left: 8),
                  // ayah text stays RTL in every UI language
                  child: SizedBox(
                    width: double.infinity,
                    child: Text(
                      v.text,
                      textDirection: TextDirection.rtl,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontFamily: AppSettings.instance.quranFont,
                          fontSize: 20,
                          height: 1.9),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(context.l10n.readerSuraAyah(suraName, '${v.ayaNumber}'),
                    style:
                        TextStyle(color: Colors.grey.shade700, fontSize: 13)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    void go(Widget page) =>
        Navigator.push(context, MaterialPageRoute(builder: (_) => page))
            .then((_) {
          if (context.mounted) context.read<SuraCubit>().refreshLastRead();
        });
    final l = context.l10n;
    // two rows of three; prayer and qibla live in the prayer card, the
    // index behind the Quran card
    final items = <(IconData, String, Color, Widget)>[
      (
        Icons.auto_awesome_rounded,
        l.homeQuickAzkar,
        Colors.green.shade700,
        const AzkarView()
      ),
      (
        Icons.track_changes_rounded,
        l.homeQuickKhatma,
        Colors.amber.shade800,
        const KhatmaView()
      ),
      (
        Icons.psychology_rounded,
        l.homeQuickHifzRecite,
        Colors.indigo,
        const HifzView()
      ),
      (Icons.quiz_rounded, l.homeQuickQuiz, Colors.purple, const QuizView()),
      (
        Icons.insights_rounded,
        l.homeQuickStats,
        Colors.orange.shade800,
        const StatsView()
      ),
      (
        Icons.local_library_rounded,
        l.homeQuickLibrary,
        const Color(0xFF8D6E3F),
        const SeerahLibraryView()
      ),
    ];
    // grid that grows down instead of scrolling sideways: 3x2 on phones,
    // one row of 6 once there is room (iPad), so no row is left half empty
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 10, start: 4),
            child: Text(l.homeQuickAccess,
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.heading)),
          ),
          LayoutBuilder(
            builder: (context, c) {
              final cols = c.maxWidth >= items.length * 90 ? items.length : 3;
              return GridView(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cols,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  // fixed height: 3 columns make wide tiles, not tall ones
                  mainAxisExtent: 88,
                ),
                shrinkWrap: true,
                // otherwise it inherits the safe-area insets as padding
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                // not the primary scroller: it took the home page's
                // controller, so a tap on the status bar no longer scrolled
                // the page to the top
                primary: false,
                children: [
                  for (final (icon, label, color, page) in items)
                    // read as a button by VoiceOver / TalkBack, not as text
                    Semantics(
                      button: true,
                      child: Material(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(18),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () => go(page),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              border:
                                  Border.all(color: color.withOpacity(0.18)),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(9),
                                  decoration: BoxDecoration(
                                    color: color.withOpacity(0.12),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(icon, color: color, size: 24),
                                ),
                                const SizedBox(height: 6),
                                // shrinks a long name (Bengali, Urdu) rather
                                // than cut it
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 4),
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(label,
                                        maxLines: 1,
                                        style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

/// The khatma part of the Quran card. Reloads after the khatma screen or
/// a khatma reading session moves it on.
class _KhatmaStrip extends StatefulWidget {
  const _KhatmaStrip();

  @override
  State<_KhatmaStrip> createState() => _KhatmaStripState();
}

class _KhatmaStripState extends State<_KhatmaStrip> {
  Khatma? _k;
  bool _loaded = false;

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
    final k = await KhatmaStore.load();
    if (mounted) {
      setState(() {
        _k = k;
        _loaded = true;
      });
    }
  }

  Future<void> _go(Widget page) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    if (!mounted) return;
    await _load();
    if (!mounted) return;
    context.read<SuraCubit>().refreshLastRead();
    // read to page 604 from here: the khatma screen congratulates and closes it
    if (_k?.finished ?? false) _go(const KhatmaView());
  }

  /// Straight into today's wird, counted as it's read.
  Future<void> _readWird(Khatma k) async {
    if (k.finished) return _go(const KhatmaView());
    final v = await DBHelper.getPageEdge(k.wirdStart);
    if (v == null || !mounted) return;
    final st = context.read<SuraCubit>().state;
    final sura = st is SuraLoaded
        ? st.suras.where((s) => s.number == v.sura).firstOrNull
        : null;
    KhatmaReading.start(); // stops when the last reader closes
    _go(VerseListView(
        suraNumber: v.sura,
        SuraName: sura == null ? (v.suraName ?? '') : suraTitle(sura),
        ayaNumber: v.ayaNumber));
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) return const SizedBox(height: 44);
    final l = context.l10n;
    final k = _k;
    if (k == null) {
      return InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _go(const KhatmaView()),
        child: Row(children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
                color: Colors.white24, shape: BoxShape.circle),
            child: const Icon(Icons.track_changes_rounded,
                color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.homeKhatmaStart,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              Text(l.homeKhatmaPitch,
                  style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
            ]),
          ),
          const Icon(Icons.chevron_right_rounded, color: Colors.white70),
        ]),
      );
    }
    final done = k.doneToday(DateTime.now());
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _go(const KhatmaView()),
        child: Row(children: [
          const Icon(Icons.track_changes_rounded, color: Color(0xFFFFD54F), size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(done ? l.homeKhatmaDoneToday : l.homeKhatmaToday,
                style: const TextStyle(
                    color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
          ),
          Text('\u2066${k.percent}%\u2069',
              style: const TextStyle(
                  color: Color(0xFFFFD54F), fontSize: 15, fontWeight: FontWeight.bold)),
          const Icon(Icons.chevron_right_rounded, color: Colors.white70),
        ]),
      ),
      const SizedBox(height: 8),
      ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: LinearProgressIndicator(
            value: k.progress,
            minHeight: 6,
            color: const Color(0xFFFFD54F),
            backgroundColor: Colors.white24),
      ),
      const SizedBox(height: 8),
      Row(children: [
        Expanded(
          child: Text(
              l.khatmaPageRange(k.wirdStart, k.wirdEnd),
              style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
        ),
        const SizedBox(width: 8),
        FilledButton.icon(
          onPressed: () => _readWird(k),
          style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFFFD54F),
              foregroundColor: const Color(0xFF3E2723),
              visualDensity: VisualDensity.compact,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          icon: const Icon(Icons.play_arrow_rounded, size: 18),
          label: Text(l.khatmaStartReading,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        ),
      ]),
    ]);
  }
}

class SuraItemCard extends StatelessWidget {
  final Sura sura;
  const SuraItemCard({super.key, required this.sura});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 500),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.scale(
            scale: 0.95 + (0.05 * value),
            child: child,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VerseListView(
                  suraNumber: sura.number, SuraName: suraTitle(sura)),
            ),
          ).then((_) {
            if (context.mounted) context.read<SuraCubit>().refreshLastRead();
          }),
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Number Badge, read as "Surah 2"
                Semantics(
                  label: context.l10n.readerSuraNumber(sura.number),
                  excludeSemantics: true,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        Icons.brightness_7_rounded,
                        size: 50,
                        color: AppColors.tealSoft.withOpacity(0.5),
                      ),
                      Text(
                        sura.number.toString(),
                        style: TextStyle(
                          color: Colors.teal.shade800,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        suraTitle(sura),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text,
                        ),
                      ),
                      if (AppSettings.instance.englishSuraMeaning)
                        Text(
                          sura.englishNameTranslation,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 13, color: Colors.grey.shade600),
                        ),
                      const SizedBox(height: 4),
                      // wraps at large text sizes
                      Text(
                        "${sura.revelationType == 'Meccan' ? context.l10n.homeMeccan : context.l10n.homeMedinan} • ${context.l10n.readerAyahCount(sura.ayahs)}",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded,
                    size: 16, color: Colors.grey.shade300),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Sura title in the UI language by number; [fallback] (the DB's Arabic
/// name) until the sura list has loaded.
String _suraTitleOf(BuildContext context, int n, String? fallback) {
  for (final s in context.watch<SuraCubit>().allSuras) {
    if (s.number == n) return suraTitle(s);
  }
  return fallback ?? '';
}
