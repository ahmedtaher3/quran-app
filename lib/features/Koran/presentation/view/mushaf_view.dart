import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/data/model/ayah.dart';
import 'package:untitled/features/Koran/data/model/sura.dart';
import 'package:untitled/features/Koran/data/mushaf_pages.dart';
import 'package:untitled/features/Koran/presentation/manager/cubit/verse_cubit.dart';
import 'package:untitled/features/Koran/presentation/manager/cubit/verse_state.dart';
import 'package:untitled/features/Koran/presentation/view/flow_sura_view.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/reader_controls.dart';
import 'package:untitled/features/audio/quran_player.dart';
import 'package:untitled/features/khatma/khatma.dart';
import 'package:untitled/l10n/l10n.dart';

const _flashBg = Color(0x40FFCA28); // ayah just jumped to, or its menu open
const _playingBg = Color(0x2600897B); // ayah being recited
const _basmala = 'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ';

/// A page's lines with the app's verses for its words.
class _Page {
  final List<MushafLine> lines;
  final List<Verse> verses; // in reading order
  final Map<(int, int), Verse> _byKey;
  _Page(this.lines, this.verses)
      : _byKey = {for (final v in verses) (v.sura, v.ayaNumber ?? 0): v};

  Verse? verseOf(MushafWord w) => _byKey[(w.sura, w.aya)];

  /// Glyph widths at font size 100, per text line, measured once.
  List<List<double>>? _widths;
  double _lineHeight100 = 0; // tallest glyph box, at size 100
  List<List<double>> widths(String family) => _widths ??= () {
        final style = TextStyle(fontFamily: family, fontSize: 100);
        double measure(String s) {
          final p = TextPainter(
              text: TextSpan(text: s, style: style),
              textDirection: TextDirection.rtl)
            ..layout();
          final w = p.width;
          _lineHeight100 = math.max(_lineHeight100, p.height);
          p.dispose();
          return w;
        }

        return [
          for (final l in lines) [for (final w in l.words) measure(w.code)]
        ];
      }();
}

/// The printed Madinah mushaf a page at a time: its 15 lines, line breaks
/// and glyphs. Swipes like a paper mushaf (the next page comes from the
/// left) and runs on across suras. Tap or long-press an ayah for the same
/// actions as an ayah card.
///
/// Needs the [VerseCubit] from [VerseListView] above it.
class MushafView extends StatefulWidget {
  final int sura;
  final String suraName;
  final int? ayaNumber; // open at this ayah's page
  final ValueNotifier<int> quarter; // hizbQuarter of the page, for the header
  const MushafView(
      {super.key,
      required this.sura,
      required this.suraName,
      required this.quarter,
      this.ayaNumber});

  @override
  State<MushafView> createState() => _MushafViewState();
}

class _MushafViewState extends State<MushafView> {
  final _pages = <int, Future<_Page>>{};
  Map<int, Sura> _suras = {};
  PageController? _controller;
  int _page = 1;
  bool _jumping = false; // the app turns the page, not the reader
  DateTime _lastTurn = DateTime(0); // the reader's own last page turn
  Timer? _settle;
  int? _flashAyah;
  int? _playing; // verse id being recited, any sura
  // follow the recitation of this sura, or of one started from its pages;
  // not whatever else plays in the background
  late int _followSura = widget.sura;
  StreamSubscription<Verse?>? _recited;
  int? _word; // position of the word being recited in [_playing]
  StreamSubscription<int?>? _recitedWord;

  @override
  void initState() {
    super.initState();
    final qp = QuranPlayer.instance;
    _playing = qp.player.playing ? qp.current?.id : null;
    _recited = qp.currentVerse.listen(_onRecited);
    // the same word timing the cards and continuous text follow
    _recitedWord = qp.currentWord.listen((w) {
      if (mounted && w != _word) setState(() => _word = w);
    });
    _open();
  }

  @override
  void dispose() {
    _recited?.cancel();
    _recitedWord?.cancel();
    _settle?.cancel();
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _open() async {
    _suras = {for (final s in await DBHelper.getSuras()) s.number: s};
    final verses = await DBHelper.getVersesBySura(widget.sura);
    if (verses.isEmpty) return;
    final target =
        verses.where((v) => v.ayaNumber == widget.ayaNumber).firstOrNull ??
            verses.first;
    final page = await _pageOf(target);
    if (!mounted) return;
    setState(() {
      _page = page;
      _controller = PageController(initialPage: page - 1);
    });
    widget.quarter.value = target.hizbQuarter;
    if (widget.ayaNumber != null) _flash(target.id);
    _prefetch(page);
    _settle = Timer(const Duration(seconds: 3), () => _settled(page, false));
  }

  Future<_Page> _data(int page) => _pages[page] ??= () async {
        try {
          final lines = await MushafStore.instance.load(page);
          final words = [for (final l in lines) ...l.words];
          final verses = await DBHelper.getVerseRange(
              (sura: words.first.sura, aya: words.first.aya),
              (sura: words.last.sura, aya: words.last.aya));
          return _Page(lines, verses);
        } catch (_) {
          _pages.remove(page); // retry on the next visit
          rethrow;
        }
      }();

  void _prefetch(int page) {
    for (final p in [page + 1, page - 1]) {
      if (p >= 1 && p <= mushafPageCount) _data(p).ignore();
    }
  }

  /// The page [v] is printed on. The app's own page numbers follow another
  /// print for 56 ayahs (one page off), so the page's data settles it.
  Future<int> _pageOf(Verse v) async {
    var page = v.page.clamp(1, mushafPageCount);
    for (var i = 0; i < 2; i++) {
      try {
        final d = await _data(page);
        if (v.id < d.verses.first.id && page > 1) {
          page--;
        } else if (v.id > d.verses.last.id && page < mushafPageCount) {
          page++;
        } else {
          break;
        }
      } catch (_) {
        break; // offline: the app's page is close enough
      }
    }
    return page;
  }

  Future<void> _goTo(int page) async {
    final c = _controller;
    if (c == null || !c.hasClients || page == _page) return;
    _jumping = true;
    try {
      // "reduce motion" turns the page without the slide
      if ((page - _page).abs() == 1 &&
          !MediaQuery.disableAnimationsOf(context)) {
        await c.animateToPage(page - 1,
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOut);
      } else {
        c.jumpToPage(page - 1);
      }
    } finally {
      _jumping = false;
    }
  }

  Future<void> _showAyah(Verse v) async {
    final page = await _pageOf(v);
    if (mounted) await _goTo(page);
  }

  void _flash(int id) {
    setState(() => _flashAyah = id);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted && _flashAyah == id) setState(() => _flashAyah = null);
    });
  }

  /// Turns to the ayah being recited, unless the reader just turned away.
  void _onRecited(Verse? v) {
    if (!mounted) return;
    setState(() => _playing = v?.id);
    final userTurned =
        DateTime.now().difference(_lastTurn) < const Duration(seconds: 5);
    if (v != null && v.sura == _followSura && !userTurned) _showAyah(v);
  }

  void _onPageChanged(int index) {
    final page = index + 1;
    _page = page;
    final byReader = !_jumping;
    if (byReader) {
      _lastTurn = DateTime.now();
      KhatmaReading.turnedTo(page);
    }
    _prefetch(page);
    _data(page).then((d) {
      if (mounted && _page == page) {
        widget.quarter.value = d.verses.first.hizbQuarter;
      }
    }).ignore(); // the page itself shows the error
    _settle?.cancel();
    _settle = Timer(const Duration(seconds: 3), () => _settled(page, byReader));
  }

  /// The reader stayed on [page]: count it as read and, if they turned to
  /// it themselves, continue from here next time. Pages the app turned to
  /// aren't saved, so the spot never drifts.
  Future<void> _settled(int page, bool byReader) async {
    final _Page d;
    try {
      d = await _data(page);
    } catch (_) {
      return;
    }
    DBHelper.logVerses(d.verses.map((v) => v.id));
    final own = d.verses.where((v) => v.sura == widget.sura).firstOrNull;
    if (byReader && own != null && mounted) {
      context.read<VerseCubit>().updateReadingPosition(widget.sura, own.id);
    }
  }

  String _suraName(int sura) => sura == widget.sura
      ? widget.suraName
      : _suras[sura] != null
          ? suraTitle(_suras[sura]!)
          : '';

  Future<void> _onAyah(Verse v) async {
    HapticFeedback.selectionClick();
    final state = context.read<VerseCubit>().state;
    // the cubit only holds the opened sura's bookmarks
    final bookmark = (state is VerseLoaded ? state.bookmarks[v.id] : null) ??
        (await DBHelper.getBookmarks(sura: v.sura))
            .where((b) => b.verseId == v.id)
            .firstOrNull;
    if (!mounted) return;
    _followSura = v.sura;
    setState(() => _flashAyah = v.id);
    await showAyahActions(context, v,
        suraName: _suraName(v.sura), bookmark: bookmark);
    if (mounted) setState(() => _flashAyah = null);
  }

  void _onState(BuildContext context, VerseState state) {
    if (state is! VerseLoaded || !state.showContinueDialog) return;
    final cubit = context.read<VerseCubit>();
    showContinueReadingDialog(
      context,
      onContinue: () async {
        final id = cubit.lastViewedAyahId;
        final v = id == null ? null : await DBHelper.getVerseById(id);
        if (v == null || !mounted) return;
        _flash(v.id);
        _showAyah(v);
      },
      onRestart: () => cubit.resetProgress(widget.sura),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VerseCubit, VerseState>(
      listener: _onState,
      builder: (context, state) {
        final fab = readerFab(context, state, widget.suraName);
        final c = _controller;
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) async {
            if (didPop) return;
            final ok = await confirmLeaveWhilePlaying(context, state);
            if (ok && context.mounted) Navigator.of(context).pop();
          },
          child: Scaffold(
            backgroundColor: AppColors.paper,
            appBar: readerAppBar(
                sura: widget.sura,
                suraName: widget.suraName,
                quarter: widget.quarter),
            body: c == null
                ? const Center(child: CircularProgressIndicator())
                : PageView.builder(
                    controller: c,
                    // next page from the left, like a paper mushaf, in
                    // every UI language
                    reverse: Directionality.of(context) == TextDirection.ltr,
                    itemCount: mushafPageCount,
                    onPageChanged: _onPageChanged,
                    itemBuilder: (context, i) => _pageAt(i + 1),
                  ),
            // below the page, never over its last line
            bottomNavigationBar: fab == null
                ? null
                : SafeArea(
                    top: false,
                    child:
                        Column(mainAxisSize: MainAxisSize.min, children: [fab]),
                  ),
          ),
        );
      },
    );
  }

  Widget _pageAt(int page) {
    return FutureBuilder<_Page>(
      future: _data(page),
      builder: (context, snap) {
        final d = snap.data;
        if (snap.hasError) return _offline();
        if (d == null) return const Center(child: CircularProgressIndicator());
        final first = d.verses.first;
        final chrome = TextStyle(color: AppColors.subtle, fontSize: 13);
        final firstSura =
            d.lines.firstWhere((l) => l.kind == LineKind.text).words.first.sura;
        return SafeArea(
          top: false,
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 4),
            child: Column(
              children: [
                // the printed page's margin: sura on one side, juz on the
                // other, page number below
                Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    Text(_suras[firstSura]?.name ?? '', style: chrome),
                    const Spacer(),
                    Text(
                        context.l10n
                            .readerJuzLabel(uiNum(juzOf(first.hizbQuarter))),
                        style: chrome),
                  ],
                ),
                const SizedBox(height: 4),
                Expanded(
                  child: _MushafPage(
                    page: page,
                    data: d,
                    suras: _suras,
                    flashAyah: _flashAyah,
                    playingAyah: _playing,
                    playingWord: _word,
                    onAyah: _onAyah,
                  ),
                ),
                Text(uiNum(page), style: chrome),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _offline() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_rounded, size: 48, color: AppColors.subtle),
            const SizedBox(height: 12),
            Text(context.l10n.mushafOffline,
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.text, height: 1.5)),
            const SizedBox(height: 16),
            FilledButton.icon(
              // the failed load was forgotten, so rebuilding fetches again
              onPressed: () => setState(() {}),
              icon: const Icon(Icons.refresh_rounded),
              label: Text(context.l10n.retryAction),
            ),
          ],
        ),
      ),
    );
  }
}

/// One page drawn as printed: every text line in the page's own QCF font,
/// full lines justified to the same width, short ones (a sura's last)
/// centered.
class _MushafPage extends StatelessWidget {
  final int page;
  final _Page data;
  final Map<int, Sura> suras;
  final int? flashAyah, playingAyah, playingWord;
  final void Function(Verse) onAyah;
  const _MushafPage(
      {required this.page,
      required this.data,
      required this.suras,
      required this.flashAyah,
      required this.playingAyah,
      required this.playingWord,
      required this.onAyah});

  static const _gap = 0.25; // between words, in em

  @override
  Widget build(BuildContext context) {
    String sura(int n) => suras[n] == null ? '' : suraTitle(suras[n]!);
    return ayahsSemantics(
      context,
      [
        for (final v in data.verses)
          (
            sura: sura(v.sura),
            aya: v.ayaNumber ?? 0,
            text: v.text,
            open: () => onAyah(v),
          ),
      ],
      _lines(),
    );
  }

  Widget _lines() {
    final family = MushafStore.fontFamily(page);
    final widths = data.widths(family);
    final natural = [
      for (final w in widths)
        // each word is padded by half a gap on both sides
        w.fold(0.0, (a, b) => a + b) + _gap * 100 * w.length
    ];
    final widest = natural.reduce(math.max);
    return LayoutBuilder(builder: (context, c) {
      final lineH = c.maxHeight / 15;
      // the widest line fills the width, unless the height runs out first
      final size = math.min(
              c.maxWidth / widest * 100, lineH / data._lineHeight100 * 100) *
          0.99; // glyph widths round a little differently per size
      final blockW = widest * size / 100 + 1; // + float slack
      final style =
          TextStyle(fontFamily: family, fontSize: size, color: AppColors.text);
      // pages 1-2 have 8 lines, centered as printed
      return Center(
          child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < data.lines.length; i++)
            SizedBox(
              height: lineH,
              width: blockW,
              child: switch (data.lines[i].kind) {
                LineKind.header => _header(data.lines[i].sura, lineH),
                LineKind.basmala => _basmalaLine(lineH),
                LineKind.text => _textLine(data.lines[i],
                    justify: page > 2 && natural[i] >= widest * 0.85,
                    style: style,
                    gap: _gap * size),
              },
            ),
        ],
      ));
    });
  }

  Widget _textLine(MushafLine line,
      {required bool justify, required TextStyle style, required double gap}) {
    return Row(
      textDirection: TextDirection.rtl,
      mainAxisAlignment:
          justify ? MainAxisAlignment.spaceBetween : MainAxisAlignment.center,
      children: [
        for (final w in line.words) _word(w, style, gap),
      ],
    );
  }

  Widget _word(MushafWord w, TextStyle style, double gap) {
    final v = data.verseOf(w);
    final bg = v == null
        ? null
        : v.id == flashAyah
            ? _flashBg
            : v.id == playingAyah
                // the word being recited stands out within its ayah, as in
                // the other two reading modes
                ? (w.pos > 0 && w.pos == playingWord
                    ? recitedWordStyle().backgroundColor
                    : _playingBg)
                : null;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: v == null ? null : () => onAyah(v),
      onLongPress: v == null ? null : () => onAyah(v),
      child: Container(
        color: bg,
        padding: EdgeInsets.symmetric(horizontal: gap / 2),
        // sized to fit already; the glyphs are this page's only
        child: Text(w.code, style: style, textScaler: TextScaler.noScaling),
      ),
    );
  }

  Widget _header(int sura, double lineH) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: lineH * 0.08),
      decoration: BoxDecoration(
        color: AppColors.tealSoft,
        border: Border.all(color: AppColors.heading.withValues(alpha: 0.6)),
        borderRadius: BorderRadius.circular(lineH),
      ),
      alignment: Alignment.center,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(suras[sura]?.name ?? '',
            textScaler: TextScaler.noScaling,
            style: TextStyle(
                fontFamily: 'Hafs',
                fontSize: lineH * 0.5,
                height: 1.3,
                color: AppColors.heading)),
      ),
    );
  }

  Widget _basmalaLine(double lineH) {
    return Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(_basmala,
            textScaler: TextScaler.noScaling,
            style: TextStyle(
                fontFamily: 'Hafs',
                fontSize: lineH * 0.55,
                height: 1.3,
                color: AppColors.text)),
      ),
    );
  }
}
