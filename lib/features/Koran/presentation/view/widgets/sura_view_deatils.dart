import 'package:untitled/features/khatma/khatma.dart';
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:untitled/features/audio/quran_player.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/data/model/ayah.dart';
import 'package:untitled/features/Koran/data/model/sura.dart';
import 'package:untitled/features/Koran/data/repo/quran_repository.dart';
import 'package:untitled/features/Koran/presentation/manager/cubit/verse_cubit.dart';
import 'package:untitled/features/Koran/presentation/manager/cubit/verse_state.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/verse_card.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/reader_controls.dart';
import 'package:untitled/features/Koran/presentation/view/flow_sura_view.dart';
import 'package:untitled/features/Koran/presentation/view/mushaf_view.dart';
import 'package:untitled/l10n/l10n.dart';

class VerseListView extends StatefulWidget {
  final int suraNumber;
  final String SuraName;
  final int? ayaNumber;
  /// Start reciting from the first ayah as soon as it opens (a downloaded
  /// sura tapped in «تنزيلات التلاوة»).
  final bool autoPlay;
  const VerseListView(
      {super.key,
      required this.suraNumber,
      this.ayaNumber,
      this.autoPlay = false,
      required this.SuraName});
  @override
  State<VerseListView> createState() => _VerseListViewState();
}

class _VerseListViewState extends State<VerseListView> {
  final ScrollController _scrollController = ScrollController();
  final Map<int, GlobalKey> verseKeys = {};

  bool _hasScrolledToInitialAyah = false;
  bool _shouldScrollToSavedPosition = false; // New flag
  int? _flashHighlightVerseId;
  int? _lastScrolledAyahId;

  GlobalKey _verseKeyFor(int verseId) {
    return verseKeys.putIfAbsent(verseId, () => GlobalKey());
  }

  int _seeking = 0; // the app is scrolling, not the reader
  bool _userScrolling = false;

  RenderBox? _cardBox(int verseId) {
    final box = verseKeys[verseId]?.currentContext?.findRenderObject();
    return box is RenderBox && box.attached ? box : null;
  }

  RenderBox get _viewport => _scrollController
      .position.context.storageContext
      .findRenderObject() as RenderBox;

  /// Scrolls until [verseId] sits [alignment] of the way down the list.
  Future<void> _scrollToVerse({
    required List<Verse> verses,
    required int verseId,
    double alignment = 0.5,
  }) async {
    final index = verses.indexWhere((v) => v.id == verseId);
    if (index == -1) return;
    _seeking++;
    try {
      // the list builds lazily: hop towards the ayah until its card exists
      for (var attempt = 0; attempt < 30; attempt++) {
        if (!mounted ||
            _userScrolling ||
            !_scrollController.hasClients ||
            !_scrollController.position.hasContentDimensions) {
          return;
        }
        final target = verseKeys[verseId]?.currentContext;
        if (target != null) {
          await Scrollable.ensureVisible(
            target,
            alignment: alignment,
            // "reduce motion", or came from far away: don't animate
            duration: attempt > 0 || MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
          if (mounted) DBHelper.logVerses(_visibleAyahIds(verses));
          return;
        }
        _scrollController.jumpTo(_estimateOffset(verses, index));
        await WidgetsBinding.instance.endOfFrame;
      }
    } finally {
      _seeking--;
    }
  }

  /// Rough offset of card [index], from the cards laid out right now.
  double _estimateOffset(List<Verse> verses, int index) {
    final pos = _scrollController.position;
    final built = <(int, RenderBox)>[
      for (var i = 0; i < verses.length; i++)
        if (_cardBox(verses[i].id) case final box?) (i, box)
    ];
    double offset;
    if (built.isEmpty) {
      offset = (pos.maxScrollExtent + pos.viewportDimension) *
          index /
          verses.length;
    } else {
      final average = built.fold(0.0, (sum, c) => sum + c.$2.size.height) /
          built.length;
      final (i, box) = index > built.last.$1 ? built.last : built.first;
      offset = pos.pixels +
          box.localToGlobal(Offset.zero, ancestor: _viewport).dy +
          (index - i) * average;
    }
    return offset.clamp(pos.minScrollExtent, pos.maxScrollExtent);
  }

  Future<void> _scrollToInitialAyah(VerseLoaded state) async {
    if (!mounted) return;
    if (_hasScrolledToInitialAyah || widget.ayaNumber == null) return;

    final target =
        state.verses.where((v) => v.ayaNumber == widget.ayaNumber).firstOrNull;
    if (target == null) return;
    // once: every state change calls this, and two scrolls would fight
    _hasScrolledToInitialAyah = true;

    await _scrollToVerse(
        verses: state.verses, verseId: target.id, alignment: 0);
    if (!mounted) return;
    _flashHighlight(target.id);
    _cubit.updateReadingPosition(widget.suraNumber, target.id);
  }

  // دالة لمتابعة الآية التي تعمل حالياً وعمل Scroll إليها
  void _scrollToPlayingVerse(VerseLoaded state) {
    if (state.playingAyahId == null ||
        state.playingAyahId == _lastScrolledAyahId) return;

    final index = state.verses.indexWhere((v) => v.id == state.playingAyahId);
    if (index != -1) {
      _lastScrolledAyahId =
          state.playingAyahId; // حفظ الآية لعدم تكرار الـ Scroll
      _scrollToVerse(verses: state.verses, verseId: state.playingAyahId!);
    }
  }

  /// 🔥 دالة الحصول على الآية الموجودة في منتصف الشاشة
  int? _getMiddleAyahId(List verses) {
    try {
      final screenHeight = MediaQuery.of(context).size.height;
      final middleY = screenHeight / 2;

      for (var v in verses) {
        final ctx = verseKeys[v.id]?.currentContext;
        if (ctx == null) continue;

        final render = ctx.findRenderObject() as RenderBox?;
        if (render == null) continue;

        final pos = render.localToGlobal(Offset.zero).dy;
        final h = render.size.height;

        if (pos <= middleY && pos + h >= middleY) {
          return v.id;
        }
      }
    } catch (_) {}
    return null;
  }

  /// The first ayah with a quarter of it still showing: where to continue from,
  /// so it is never one further down than what was being read.
  int? _topAyahId(List<Verse> verses) {
    if (!_scrollController.hasClients) return null;
    final view = _viewport;
    for (final v in verses) {
      final box = _cardBox(v.id);
      if (box == null) continue;
      final top = box.localToGlobal(Offset.zero, ancestor: view).dy;
      final enough = math.min(box.size.height, view.size.height) / 4;
      if (top + box.size.height >= enough) return v.id;
    }
    return null;
  }

  /// Verses fully or partly on screen — counted as read for stats.
  List<int> _visibleAyahIds(List<Verse> verses) {
    final h = MediaQuery.of(context).size.height;
    final ids = <int>[];
    for (final v in verses) {
      final ctx = verseKeys[v.id]?.currentContext;
      final box = ctx?.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) continue;
      final top = box.localToGlobal(Offset.zero).dy;
      if (top < h && top + box.size.height > 0) ids.add(v.id);
    }
    return ids;
  }

  bool _loggedInitial = false;

  void _flashHighlight(int verseId) {
    if (!mounted) return;
    setState(() {
      _flashHighlightVerseId = verseId;
    });
    Future.delayed(Duration(seconds: 1), () {
      if (!mounted) return;
      if (_flashHighlightVerseId == verseId) {
        setState(() {
          _flashHighlightVerseId = null;
        });
      }
    });
  }

  /// hizbQuarter of the ayah being read, for the juz in the header.
  final _quarter = ValueNotifier<int>(0);

  void _trackQuarter(List<Verse> verses) {
    final id = _getMiddleAyahId(verses);
    final v = verses.where((v) => v.id == id).firstOrNull;
    if (v != null && v.hizbQuarter > 0) _quarter.value = v.hizbQuarter;
  }

  StreamSubscription<PlayerFailure>? _failures;
  Set<int> _quarterStarts = {}; // ayahs that open a hizb quarter (۞)

  // Readers alive. Next/previous sura builds the new reader before the old
  // one is disposed, so only the last one to close may release the wakelock.
  static int _alive = 0;

  @override
  void initState() {
    super.initState();
    // keep the screen on while reading or listening, in both modes
    _alive++;
    WakelockPlus.enable();
    _failures = QuranPlayer.instance.failures.listen(_showFailure);
    if (widget.autoPlay) {
      _cubit.stream
          .firstWhere((s) => s is VerseLoaded)
          .then((_) => _cubit.playFromStart(), onError: (_) {});
    }
    DBHelper.quarterStarts(widget.suraNumber).then((s) {
      if (mounted) setState(() => _quarterStarts = s);
    });
  }

  /// Next / previous sura replaces this reader instead of stacking readers.
  void _openSura(Sura s) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
          builder: (_) =>
              VerseListView(suraNumber: s.number, SuraName: s.name)),
    );
  }

  Widget _footer() => SuraNavFooter(sura: widget.suraNumber, onOpen: _openSura);

  void _showFailure(PlayerFailure f) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(f.message),
        duration: const Duration(seconds: 6),
        action:
            SnackBarAction(label: context.l10n.retryAction, onPressed: f.retry),
      ));
  }

  @override
  void dispose() {
    _failures?.cancel();
    if (--_alive == 0) {
      WakelockPlus.disable();
      KhatmaReading.stop();
    }
    _cubit.close(); // playback itself carries on in the background
    _scrollController.dispose();
    _quarter.dispose();
    super.dispose();
  }

  // One cubit for both modes: switching keeps playback, bookmarks and the
  // reading position.
  late final _cubit = VerseCubit(QuranRepository())
    ..suraName = widget.SuraName
    ..loadVerses(widget.suraNumber,
        // in a khatma the next sura starts at its top: resuming further
        // down would count the pages skipped
        skipContinueDialog: widget.ayaNumber != null ||
            widget.autoPlay ||
            KhatmaReading.on);

  ReadingMode? _wasMode;

  /// Ayah number of the saved reading spot, to reopen there after the
  /// reader switches mode.
  int? _spotAya() {
    final s = _cubit.state;
    if (s is! VerseLoaded) return null;
    return s.verses
        .where((v) => v.id == _cubit.lastViewedAyahId)
        .firstOrNull
        ?.ayaNumber;
  }

  @override
  Widget build(BuildContext context) {
    final mode = AppSettings.instance.readingMode;
    final switched = _wasMode != null && _wasMode != mode;
    _wasMode = mode;
    if (switched && mode == ReadingMode.cards) {
      // resume at the spot, not the ayah the screen was first opened at
      _hasScrolledToInitialAyah = true;
      _resumeCardsAtSpot();
    }
    // only read when the flow / mushaf view is created, i.e. on a switch
    final startAya = (switched ? _spotAya() : null) ?? widget.ayaNumber;
    return BlocProvider.value(
      value: _cubit,
      child: switch (mode) {
        ReadingMode.cards => _cards(),
        ReadingMode.flow => FlowSuraView(
            sura: widget.suraNumber,
            suraName: widget.SuraName,
            ayaNumber: startAya,
            footer: _footer(),
            quarter: _quarter,
          ),
        ReadingMode.mushaf => MushafView(
            sura: widget.suraNumber,
            suraName: widget.SuraName,
            ayaNumber: startAya,
            quarter: _quarter,
          ),
      },
    );
  }

  /// Switched from another mode: open the cards where the reader was.
  void _resumeCardsAtSpot() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final s = _cubit.state;
      final id = _cubit.lastViewedAyahId;
      if (!mounted || s is! VerseLoaded || id == null) return;
      _scrollToVerse(verses: s.verses, verseId: id, alignment: 0);
      _flashHighlight(id);
    });
  }

  Widget _cards() {
    return BlocBuilder<VerseCubit, VerseState>(
      builder: (context, state) {
        return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) async {
              if (didPop) return;
              final shouldPop = await confirmLeaveWhilePlaying(context, state);
              if (shouldPop && context.mounted) {
                Navigator.of(context).pop();
              }
            },
            // the list's own controller as the primary one, so a tap on the
            // status bar scrolls the sura back to its start
            child: PrimaryScrollController(
              controller: _scrollController,
              child: Scaffold(
                backgroundColor: AppColors.bg,
                appBar: readerAppBar(
                    sura: widget.suraNumber,
                    suraName: widget.SuraName,
                    quarter: _quarter),
                body: Builder(
                  builder: (innerContext) {
                    return NotificationListener<ScrollNotification>(
                      onNotification: (n) {
                        if (state is VerseLoaded) _trackQuarter(state.verses);
                        if (n is ScrollStartNotification &&
                            n.dragDetails != null) {
                          _userScrolling = true;
                        }
                        if (n is! ScrollEndNotification) return false;
                        final byReader = _userScrolling;
                        _userScrolling = false;
                        // hops towards a far ayah show cards nobody reads
                        if (_seeking > 0 && !byReader) return true;
                        if (state is VerseLoaded) {
                          final seen = _visibleAyahIds(state.verses);
                          DBHelper.logVerses(seen);
                          innerContext.read<VerseCubit>().sawAyahs(seen);
                          // only the reader's own scroll moves the spot, so
                          // jumps the app makes never drift it
                          final spot =
                              byReader ? _topAyahId(state.verses) : null;
                          if (spot != null) {
                            innerContext
                                .read<VerseCubit>()
                                .updateReadingPosition(widget.suraNumber, spot);
                          }
                        }
                        return true;
                      },
                      child: CustomScrollView(
                        controller: _scrollController,
                        slivers: [
                          SliverToBoxAdapter(
                            child: BlocListener<VerseCubit, VerseState>(
                              listener: (context, state) {
                                if (state is VerseLoaded) {
                                  if (_quarter.value == 0 &&
                                      state.verses.isNotEmpty) {
                                    _quarter.value =
                                        state.verses.first.hizbQuarter;
                                  }
                                  // short suras may never scroll: log what's
                                  // on screen after the reader had time to read
                                  if (!_loggedInitial) {
                                    _loggedInitial = true;
                                    Future.delayed(const Duration(seconds: 5),
                                        () {
                                      if (mounted) {
                                        DBHelper.logVerses(
                                            _visibleAyahIds(state.verses));
                                      }
                                    });
                                  }
                                  // التمرير للآية التي تعمل حالياً
                                  if (state.playingAyahId != null) {
                                    _scrollToPlayingVerse(state);
                                  }

                                  if (!_hasScrolledToInitialAyah &&
                                      widget.ayaNumber != null) {
                                    WidgetsBinding.instance
                                        .addPostFrameCallback((_) {
                                      _scrollToInitialAyah(state);
                                    });
                                  }

                                  // التمرير للموضع المحفوظ عند الضغط على "نعم، متابعة"
                                  if (_shouldScrollToSavedPosition &&
                                      state.lastViewedAyahId != null) {
                                    _shouldScrollToSavedPosition = false;
                                    WidgetsBinding.instance
                                        .addPostFrameCallback((_) {
                                      _scrollToVerse(
                                        verses: state.verses,
                                        verseId: state.lastViewedAyahId!,
                                        alignment: 0,
                                      );
                                      _flashHighlight(state.lastViewedAyahId!);
                                    });
                                  }

                                  if (state.showContinueDialog) {
                                    final cubit = context.read<VerseCubit>();
                                    showContinueReadingDialog(
                                      context,
                                      onContinue: () {
                                        if (!mounted) return;
                                        setState(() {
                                          _shouldScrollToSavedPosition = true;
                                        });
                                        cubit.continueFromLastAyah();
                                      },
                                      onRestart: () => cubit
                                          .resetProgress(widget.suraNumber),
                                    );
                                  }
                                }
                              },
                              child: const SizedBox(),
                            ),
                          ),
                          BlocBuilder<VerseCubit, VerseState>(
                            builder: (context, state) {
                              if (state is VerseLoading) {
                                return const SliverFillRemaining(
                                  child: Center(
                                      child: CircularProgressIndicator()),
                                );
                              }
                              if (state is VerseLoaded) {
                                // the basmala heads every sura but 1 (its
                                // first ayah) and 9, as in the other modes
                                final basmala = widget.suraNumber != 1 &&
                                    widget.suraNumber != 9;
                                return SliverMainAxisGroup(slivers: [
                                  if (basmala)
                                    SliverToBoxAdapter(
                                      child: Padding(
                                        padding: const EdgeInsets.fromLTRB(
                                            16, 16, 16, 4),
                                        child: Text(
                                          'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
                                          textAlign: TextAlign.center,
                                          style: AppSettings.instance
                                              .quranStyle(
                                                  scale: 1.05,
                                                  color: AppColors.heading),
                                        ),
                                      ),
                                    ),
                                  SliverPadding(
                                    padding: const EdgeInsets.only(bottom: 20),
                                    sliver: SliverList(
                                      delegate: SliverChildBuilderDelegate(
                                        (context, index) {
                                          final verse = state.verses[index];
                                          return VerseCard(
                                            key: _verseKeyFor(verse.id),
                                            verse: verse,
                                            bookmark: state.bookmarks[verse.id],
                                            quarterStart: _quarterStarts
                                                .contains(verse.id),
                                            isPlaying:
                                                verse.id == state.playingAyahId,
                                            highlight: verse.id ==
                                                    _flashHighlightVerseId ||
                                                verse.id ==
                                                    state.lastViewedAyahId ||
                                                verse.id == state.playingAyahId,
                                          );
                                        },
                                        childCount: state.verses.length,
                                      ),
                                    ),
                                  ),
                                ]);
                              }
                              return const SliverToBoxAdapter(
                                  child: SizedBox());
                            },
                          ),
                          SliverToBoxAdapter(
                            // clear of the play button / mini player
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 90),
                              child: _footer(),
                            ),
                          ),
                        ],
                      ),
                    ); // NotificationListener
                  },
                ),
                floatingActionButton:
                    readerFab(context, state, widget.SuraName),
                floatingActionButtonLocation:
                    FloatingActionButtonLocation.centerFloat,
              ),
            ));
      },
    );
  }
}
