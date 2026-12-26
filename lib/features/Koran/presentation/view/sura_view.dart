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
          child: _ReadingCard(
            showKhatma: showKhatma,
            fresh: fresh,
            suraName: suraName,
            lastAya: lastAya,
            lastPage: state.lastReadPage,
            onIndex: onIndex,
            onContinue: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => VerseListView(
                    suraNumber: lastSuraNum,
                    SuraName: suraName,
                    ayaNumber: lastAya),
              ),
            ).then((_) {
              if (context.mounted) context.read<SuraCubit>().refreshLastRead();
            }),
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

/// The home reading card: «continue reading» on top, the khatma under it.
/// Reloads after the khatma screen or a khatma reading session moves it on.
class _ReadingCard extends StatefulWidget {
  final bool showKhatma; // Ramadan has its own khatma card
  final bool fresh; // nothing read yet
  final String suraName;
  final int? lastAya, lastPage;
  final VoidCallback onContinue, onIndex;
  const _ReadingCard(
      {required this.showKhatma,
      required this.fresh,
      required this.suraName,
      required this.lastAya,
      required this.lastPage,
      required this.onContinue,
      required this.onIndex});

  @override
  State<_ReadingCard> createState() => _ReadingCardState();
}

class _ReadingCardState extends State<_ReadingCard> {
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
    final k = _k;
    // two separate cards, so the khatma never reads as ordinary reading
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child:
          Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        _continue(context),
        if (widget.showKhatma && _loaded) ...[
          const SizedBox(height: 12),
          k == null ? _startKhatma(context) : _khatma(context, k),
        ],
      ]),
    );
  }

  // Nabi's tall ascent sits words high in buttons: center them
  static const _buttonText = TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.bold,
      height: 1.4,
      leadingDistribution: TextLeadingDistribution.even);
  static const _gold = Color(0xFFFFD54F);

  Widget _button(String label, VoidCallback onPressed,
          {required Color color, required Color textColor}) =>
      FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
            backgroundColor: color,
            foregroundColor: textColor,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            minimumSize: const Size(88, 44),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12))),
        child: Text(label,
            maxLines: 1, style: _buttonText.copyWith(color: textColor)),
      );

  Widget _continue(BuildContext context) {
    final l = context.l10n;
    final aya = widget.lastAya;
    final page = widget.lastPage;
    final small = TextStyle(color: AppColors.subtle, fontSize: 13);
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 16, 12),
      decoration: BoxDecoration(
        color: AppColors.tealSoft,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(
              child: Text(
                  widget.fresh ? l.homeStartReading : l.homeContinueReading,
                  style: small)),
          TextButton.icon(
            onPressed: widget.onIndex,
            style: TextButton.styleFrom(
                foregroundColor: AppColors.heading,
                visualDensity: VisualDensity.compact),
            icon: const Icon(Icons.list_rounded, size: 18),
            label: Text(l.homeSuraIndex, style: const TextStyle(fontSize: 13)),
          ),
        ]),
        Row(children: [
          Expanded(
            child: MergeSemantics(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.suraName,
                        style: TextStyle(
                            color: AppColors.text,
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    if (aya != null)
                      Text(
                          page == null
                              ? l.homeLastReadAyah(aya)
                              : l.homeLastReadAyahPage(aya, page),
                          style: small),
                  ]),
            ),
          ),
          const SizedBox(width: 12),
          _button(widget.fresh ? l.homeStart : l.homeContinue, widget.onContinue,
              color: const Color(0xFF00695C), textColor: Colors.white),
        ]),
      ]),
    );
  }

  /// The khatma's own filled card; a tap anywhere on it opens its screen.
  Widget _khatmaShell({required Widget child}) => Material(
        clipBehavior: Clip.antiAlias,
        borderRadius: BorderRadius.circular(24),
        color: Colors.transparent,
        child: Ink(
          decoration: const BoxDecoration(
              gradient: LinearGradient(
                  begin: AlignmentDirectional.topStart,
                  end: AlignmentDirectional.bottomEnd,
                  colors: [Color(0xFF00796B), Color(0xFF004D40)])),
          child: InkWell(
            onTap: () => _go(const KhatmaView()),
            child: Padding(padding: const EdgeInsets.all(16), child: child),
          ),
        ),
      );

  static const _title = TextStyle(
      color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold);
  static const _faded = TextStyle(color: Colors.white70, fontSize: 13);

  Widget _startKhatma(BuildContext context) {
    final l = context.l10n;
    return _khatmaShell(
      child: Row(children: [
        const Icon(Icons.track_changes_rounded, color: _gold, size: 36),
        const SizedBox(width: 14),
        Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.homeKhatmaStart, style: _title),
            Text(l.homeKhatmaPitch, style: _faded),
          ]),
        ),
        const Icon(Icons.chevron_right_rounded, color: Colors.white70),
      ]),
    );
  }

  Widget _khatma(BuildContext context, Khatma k) {
    final l = context.l10n;
    final now = DateTime.now();
    return _khatmaShell(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          SizedBox.square(
            dimension: 64,
            child: Stack(alignment: Alignment.center, children: [
              Positioned.fill(
                child: CircularProgressIndicator(
                    value: k.progress,
                    strokeWidth: 6,
                    color: _gold,
                    backgroundColor: Colors.white24),
              ),
              Text('\u2066${k.percent}%\u2069',
                  textScaler: TextScaler.noScaling,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold)),
            ]),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(k.isOpen ? l.khatmaOpenTitle : l.homeKhatmaYours,
                      style: _title),
                  if (!k.isOpen)
                    Text(l.khatmaDayOf(k.dayNumber(now), k.days),
                        style: _faded),
                  Text(
                      k.isOpen
                          ? l.khatmaFromPage(k.wirdStart)
                          : k.doneToday(now)
                              ? l.homeKhatmaDoneToday
                              : '${l.homeKhatmaToday}: ${l.khatmaPageRange(k.wirdStart, k.wirdEnd)}',
                      style: _faded),
                ]),
          ),
        ]),
        const SizedBox(height: 14),
        _button(l.homeKhatmaContinue, () => _readWird(k),
            color: _gold, textColor: const Color(0xFF3E2723)),
      ]),
    );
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
