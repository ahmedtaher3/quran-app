import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/audio/audio_downloads.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/data/mushaf_pages.dart';
import 'package:untitled/features/Koran/data/model/ayah.dart';
import 'package:untitled/features/Koran/data/model/sura.dart';
import 'package:untitled/features/Koran/data/model/bookmark.dart';
import 'package:untitled/features/Koran/presentation/manager/cubit/verse_cubit.dart';
import 'package:untitled/features/Koran/presentation/manager/cubit/verse_state.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/audio_player_sheet.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/bookmark_sheet.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/go_to_sheet.dart';
import 'package:untitled/features/audio/quran_player.dart';
import 'package:untitled/l10n/l10n.dart';

/// Pieces shared by both reading modes (ayah cards and continuous text), so
/// the two stay feature-for-feature the same.

/// Asks whether to stop the recitation when leaving the reader mid-play.
/// Returns true when the reader may close.
Future<bool> confirmLeaveWhilePlaying(
    BuildContext context, VerseState state) async {
  if (state is VerseLoaded && state.playingAyahId != null) {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(context.l10n.readerNotice, style: const TextStyle(fontFamily: 'Hafs')),
        content: Text(
          context.l10n.readerStopOrBackground,
          style: const TextStyle(fontFamily: 'Hafs'),
        ),
        actions: [
          TextButton(
            onPressed: () {
              context.read<VerseCubit>().stopSequentialPlay();
              Navigator.pop(dialogContext, true);
            },
            child: Text(context.l10n.readerStop,
                style: const TextStyle(color: Colors.red, fontFamily: 'Hafs')),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(context.l10n.readerKeepPlaying, style: const TextStyle(color: Colors.teal)),
          ),
        ],
      ),
    );
    return result ?? false;
  }
  return true;
}

/// "Continue from where you stopped?" shown when a sura with a saved
/// position is opened.
void showContinueReadingDialog(
  BuildContext context, {
  required VoidCallback onContinue,
  required VoidCallback onRestart,
}) {
  Future.delayed(const Duration(milliseconds: 300), () {
    if (!context.mounted) return;
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.homeContinueReading),
        content: Text(context.l10n.readerContinuePrompt),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              onContinue();
            },
            child: Text(context.l10n.readerYesContinue),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              onRestart();
            },
            child: Text(context.l10n.readerStartOver),
          ),
        ],
      ),
    );
  });
}

/// Play-all button, or the mini player while this sura is reciting.
Widget? readerFab(BuildContext context, VerseState state, String suraName) {
  if (state is! VerseLoaded) return null;
  if (state.playingAyahId != null) {
    return MiniPlayer(
      verse: state.verses.firstWhere((v) => v.id == state.playingAyahId,
          orElse: () => state.verses.first),
      suraName: suraName,
      onStop: () => context.read<VerseCubit>().stopSequentialPlay(),
    );
  }
  return PlayAllButton(
    isPlaying: false,
    onTap: () => context.read<VerseCubit>().startSequentialPlay(),
  );
}

/// Plays one ayah and opens the player, which offers "continue from here".
void playSingleAyah(BuildContext context, Verse verse, {String? suraName}) {
  final name = suraName ?? context.read<VerseCubit>().suraName ?? '';
  QuranPlayer.instance.play([verse], suraName: name);
  showPlayerSheet(
    context,
    onPlaySequential: () => playSuraFrom(context, verse, name),
  );
}

/// Recites from [verse] to the end of its sura, which may not be the one
/// the reader opened (mushaf pages run on into the next sura).
Future<void> playSuraFrom(
    BuildContext context, Verse verse, String suraName) async {
  final cubit = context.read<VerseCubit>();
  if (verse.sura == cubit.currentSuraNumber) {
    return cubit.playSequentiallyFrom(verse.id);
  }
  final verses = await DBHelper.getVersesBySura(verse.sura);
  final start = verses.indexWhere((v) => v.id == verse.id);
  if (start != -1) {
    QuranPlayer.instance.play(verses, start: start, suraName: suraName);
  }
}

/// Add, recolor, re-note or remove the bookmark on [verse].
Future<void> editAyahBookmark(
    BuildContext context, Verse verse, Bookmark? bookmark) async {
  final cubit = context.read<VerseCubit>();
  final r = await showBookmarkSheet(context, bookmark);
  if (r == null) return;
  if (r.color == null) {
    await cubit.removeBookmark(verse.id);
  } else {
    await cubit.saveBookmark(verse, r.color!, r.note);
  }
}

class PlayAllButton extends StatelessWidget {
  final bool isPlaying;
  final VoidCallback onTap;

  const PlayAllButton({super.key, required this.isPlaying, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = isPlaying
        ? [const Color(0xFFC62828), const Color(0xFFB71C1C)]
        : [const Color(0xFF00695C), const Color(0xFF004D40)];
    // the shadow sits on the outer box: drawn by Ink it was clipped to the
    // FAB's rectangular Material, a pale box behind the pill over the text
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: (isPlaying ? Colors.red : Colors.teal).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: Ink(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: colors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: 28,
                ),
                const SizedBox(width: 8),
                Text(
                  isPlaying ? context.l10n.readerStopPlayback : context.l10n.readerPlayAll,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MiniPlayer extends StatelessWidget {
  final Verse verse;
  final String suraName;
  final VoidCallback onStop;
  const MiniPlayer(
      {super.key,
      required this.verse,
      required this.suraName,
      required this.onStop});

  @override
  Widget build(BuildContext context) {
    final qp = QuranPlayer.instance;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Material(
        elevation: 8,
        shadowColor: Colors.teal.withOpacity(0.3),
        color: const Color(0xFF004D40),
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => showPlayerSheet(context),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              children: [
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(context.l10n.readerMiniTitle(suraName, verse.ayaNumber ?? 0),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                      Text(qp.reciterName,
                          maxLines: 1,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: context.l10n.readerPrevAyah,
                  icon: const Icon(Icons.skip_next_rounded, color: Colors.white),
                  onPressed: qp.previous,
                ),
                StreamBuilder<bool>(
                  stream: qp.player.playingStream,
                  initialData: qp.player.playing,
                  builder: (_, snap) => IconButton(
                    tooltip: snap.data == true
                        ? context.l10n.a11yPause
                        : context.l10n.a11yPlay,
                    icon: Icon(
                        snap.data == true
                            ? Icons.pause_circle_filled_rounded
                            : Icons.play_circle_fill_rounded,
                        color: Colors.white,
                        size: 40),
                    onPressed: () => snap.data == true
                        ? qp.player.pause()
                        : qp.player.play(),
                  ),
                ),
                IconButton(
                  tooltip: context.l10n.readerNextAyah,
                  icon: const Icon(Icons.skip_previous_rounded,
                      color: Colors.white),
                  onPressed: qp.next,
                ),
                IconButton(
                  tooltip: context.l10n.readerStop,
                  icon: const Icon(Icons.close_rounded, color: Colors.white70),
                  onPressed: onStop,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Highlight for the word being recited (also the tapped word in the
/// continuous view): amber that stays readable on both themes.
TextStyle recitedWordStyle() => AppSettings.instance.isDark
    ? const TextStyle(color: Color(0xFFFFE082), backgroundColor: Color(0x40FFB300))
    : TextStyle(color: Colors.teal.shade900, backgroundColor: const Color(0x40FFB300));

/// Both bundled Arabic fonts (Hafs, Nabi) draw Arabic-Indic digits tiny.
/// A family name that doesn't exist falls back to the platform font
/// (SF Arabic / Noto), whose digits are full size.
const systemDigitsFont = 'SystemDigits';

/// ﴿١٢﴾ for ayah [n], digits in the platform font, larger and bold.
/// Same text length as the plain string (2 + digits), for offset math.
TextSpan ayahNumberSpan(int n, TextStyle style, {GestureRecognizer? recognizer}) {
  final digits = TextStyle(
      fontFamily: systemDigitsFont,
      fontSize: AppSettings.instance.quranSize * 0.6,
      fontWeight: FontWeight.bold);
  return TextSpan(style: style, children: [
    TextSpan(text: '﴿', recognizer: recognizer),
    TextSpan(text: arNum(n), style: digits, recognizer: recognizer),
    TextSpan(text: '﴾', recognizer: recognizer),
  ]);
}

typedef SpokenAyah = ({String sura, int aya, String text, VoidCallback open});

/// What a screen reader gets for a run of ayahs (a flow paragraph, a mushaf
/// page): the text in one piece with each number spoken ("Ayah 5") instead
/// of the ornate ﴿٥﴾, and each ayah's menu as a custom action. Underneath,
/// every word is its own tap target (read one by one) or a mushaf glyph
/// code (read as noise).
Widget ayahsSemantics(
    BuildContext context, List<SpokenAyah> ayahs, Widget child) {
  final l = context.l10n;
  return Semantics(
    container: true,
    textDirection: TextDirection.rtl,
    label: [for (final a in ayahs) '${a.text} (${l.tafsirAyah(a.aya)})']
        .join(' '),
    customSemanticsActions: {
      for (final a in ayahs)
        CustomSemanticsAction(
            label: l.a11yAyahOptionsFor(a.sura, uiNum(a.aya))): a.open,
    },
    child: ExcludeSemantics(child: child),
  );
}

const _arDigits = '٠١٢٣٤٥٦٧٨٩';

/// [n] in Arabic-Indic digits, as the mushaf prints them.
String arNum(int n) =>
    '$n'.split('').map((d) => _arDigits[int.parse(d)]).join();

/// [n] in the UI's digits: Western (123) in every language, like the times
/// and dates; only the mushaf's own ayah markers use [arNum]. Isolated
/// (FSI..PDI) so a space beside it stays on its side in RTL text.
String uiNum(int n) => AppSettings.instance.isArabic ? '\u2068$n\u2069' : '$n';

int juzOf(int hizbQuarter) => (hizbQuarter - 1) ~/ 8 + 1;

/// What the ayah opening quarter [hizbQuarter] starts, as the mushaf's
/// margin says it: "الجزء ٣", "الحزب ٦", "ربع الحزب ٦", ...
String quarterLabel(int hizbQuarter) {
  final q = hizbQuarter - 1;
  final hizb = uiNum(q ~/ 4 + 1);
  switch (q % 4) {
    case 0:
      return q % 8 == 0
          ? l10n.readerJuzLabel(uiNum(q ~/ 8 + 1))
          : l10n.readerHizbLabel(hizb);
    case 1:
      return l10n.readerHizbQuarter(hizb);
    case 2:
      return l10n.readerHizbHalf(hizb);
    default:
      return l10n.readerHizbThreeQuarters(hizb);
  }
}

/// Previous / next sura at the end of a sura, in both reading modes.
class SuraNavFooter extends StatelessWidget {
  final int sura;
  final void Function(Sura) onOpen;
  const SuraNavFooter({super.key, required this.sura, required this.onOpen});

  static Future<List<Sura>>? _suras; // read once; the list never changes

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Sura>>(
      future: _suras ??= DBHelper.getSuras(),
      builder: (context, snap) {
        final all = snap.data;
        if (all == null) return const SizedBox(height: 72);
        Sura? find(int n) => all.where((s) => s.number == n).firstOrNull;
        final prev = find(sura - 1), next = find(sura + 1);
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Row(
            children: [
              if (prev != null)
                Expanded(
                  child: _SuraNavButton(
                      sura: prev, forward: false, onTap: () => onOpen(prev)),
                ),
              if (prev != null && next != null) const SizedBox(width: 12),
              if (next != null)
                Expanded(
                  child: _SuraNavButton(
                      sura: next, forward: true, onTap: () => onOpen(next)),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _SuraNavButton extends StatelessWidget {
  final Sura sura;
  final bool forward;
  final VoidCallback onTap;
  const _SuraNavButton(
      {required this.sura, required this.forward, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const teal = Color(0xFF00695C);
    // the outlined "previous" button needs a lighter teal on dark
    final outline = AppSettings.instance.isDark ? const Color(0xFF4DB6AC) : teal;
    final fg = forward ? Colors.white : outline;
    // text at the start (right in Arabic), the arrow alone at the far end
    final label = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(forward ? context.l10n.readerNextSura : context.l10n.readerPrevSura,
            style: TextStyle(color: fg.withValues(alpha: 0.8), fontSize: 12)),
        Text(suraTitle(sura),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                color: fg, fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
    // arrow_back/forward mirror in RTL, so "forward" points left
    final arrow = Icon(forward ? Icons.arrow_forward : Icons.arrow_back,
        color: fg, size: 20);
    return Material(
      color: forward ? teal : Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: forward ? teal : outline),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: forward
                ? [Expanded(child: label), const SizedBox(width: 8), arrow]
                : [arrow, const SizedBox(width: 8), Expanded(child: label)],
          ),
        ),
      ),
    );
  }
}

const _teal = Color(0xFF00695C);

/// "الجزء ٣ · الحزب ٥" for the ayah at [hizbQuarter] (1..240).
String juzHizbLabel(int hizbQuarter) {
  final q = hizbQuarter - 1;
  return '${l10n.readerJuzLabel(uiNum(q ~/ 8 + 1))} • ${l10n.readerHizbLabel(uiNum(q ~/ 4 + 1))}';
}

/// The reader's header, the same in both modes: back, the sura's name with
/// the juz being read under it (follows the scroll), the reading-mode
/// switch, and a ⋮ menu holding everything else.
PreferredSizeWidget readerAppBar(
    {required int sura,
    required String suraName,
    required ValueListenable<int> quarter}) {
  return AppBar(
    backgroundColor: _teal,
    iconTheme: const IconThemeData(color: Colors.white),
    centerTitle: true,
    // shrink long names rather than cut them
    title: FittedBox(
      fit: BoxFit.scaleDown,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(suraName, style: const TextStyle(color: Colors.white)),
          ValueListenableBuilder<int>(
            valueListenable: quarter,
            builder: (_, q, __) => q <= 0
                ? const SizedBox.shrink()
                : Text(juzHizbLabel(q),
                    style: const TextStyle(
                        fontFamily: systemDigitsFont,
                        color: Colors.white70,
                        fontSize: 12.5)),
          ),
        ],
      ),
    ),
    actions: [const ReadingModeButton(), ReaderMenu(sura: sura)],
  );
}

/// Cards <-> continuous mushaf, always visible in the header. The first
/// time a reader opens, a tip points at it.
class ReadingModeButton extends StatefulWidget {
  const ReadingModeButton({super.key});

  @override
  State<ReadingModeButton> createState() => _ReadingModeButtonState();
}

class _ReadingModeButtonState extends State<ReadingModeButton> {
  static const _seenKey = 'reader_mode_tip_seen_v2'; // v2: mushaf pages added
  static bool _shownThisRun = false;

  @override
  void initState() {
    super.initState();
    _maybeShowTip();
  }

  Future<void> _maybeShowTip() async {
    if (_shownThisRun) return;
    final p = await SharedPreferences.getInstance();
    if (p.getBool(_seenKey) ?? false) return;
    _shownThisRun = true;
    await Future.delayed(const Duration(milliseconds: 700)); // let the page settle
    if (!mounted) return;
    await p.setBool(_seenKey, true);
    if (!mounted) return;
    showFeatureTip(context,
        title: l10n.readerModeTipTitle, body: l10n.readerModeTipBody);
  }

  static IconData _icon(ReadingMode m) => switch (m) {
        ReadingMode.cards => Icons.view_agenda_outlined,
        ReadingMode.flow => Icons.subject_rounded,
        ReadingMode.mushaf => Icons.menu_book_rounded,
      };

  static String _label(BuildContext context, ReadingMode m) => switch (m) {
        ReadingMode.cards => context.l10n.readerModeCards,
        ReadingMode.flow => context.l10n.readerModeFlow,
        ReadingMode.mushaf => context.l10n.readerModeMushaf,
      };

  @override
  Widget build(BuildContext context) {
    final s = AppSettings.instance;
    // a chooser, not a cycle: three modes are easier picked by name
    return PopupMenuButton<ReadingMode>(
      tooltip: context.l10n.readerModeChoose,
      // always the mushaf icon: the button reads as "reading mode", the
      // menu's check mark shows which one is on
      icon: const Icon(Icons.menu_book_rounded, color: Colors.white),
      onSelected: (m) => s.update(readingMode: m),
      itemBuilder: (_) => [
        for (final m in ReadingMode.values)
          PopupMenuItem(
            value: m,
            child: Row(
              children: [
                Icon(_icon(m), color: _teal),
                const SizedBox(width: 12),
                Expanded(child: Text(_label(context, m))),
                if (m == s.readingMode)
                  Icon(Icons.check_rounded, color: AppColors.heading),
              ],
            ),
          ),
      ],
    );
  }
}

/// Dims the screen except a ring around the widget of [context], with a
/// short explanation; any tap closes it.
void showFeatureTip(BuildContext context,
    {required String title, required String body}) {
  final box = context.findRenderObject() as RenderBox?;
  if (box == null || !box.attached) return;
  final target = box.localToGlobal(Offset.zero) & box.size;
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (ctx) {
      final screen = MediaQuery.sizeOf(ctx);
      // hugs the icon: 0.75 × the 48pt button reached over the status bar
      final hole = Rect.fromCircle(
          center: target.center, radius: target.shortestSide * 0.55);
      return Material(
        type: MaterialType.transparency,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: entry.remove,
          child: Stack(
            children: [
              Positioned.fill(child: CustomPaint(painter: _TipScrim(hole))),
              Positioned(
                top: hole.bottom + 14,
                left: 20,
                right: 20,
                child: Align(
                  // bubble on the button's side of the screen
                  alignment: hole.center.dx > screen.width / 2
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 320),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(18, 16, 18, 10),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: const [
                          BoxShadow(color: Color(0x44000000), blurRadius: 16)
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title,
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.heading)),
                          const SizedBox(height: 6),
                          Text(body,
                              style: TextStyle(
                                  fontSize: 14, height: 1.5, color: AppColors.text)),
                          Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: TextButton(
                              onPressed: entry.remove,
                              child: Text(l10n.readerModeTipOk),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
  Overlay.of(context, rootOverlay: true).insert(entry);
}

class _TipScrim extends CustomPainter {
  final Rect hole;
  const _TipScrim(this.hole);

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addOval(hole);
    canvas.drawPath(path, Paint()..color = const Color(0xB3000000));
    canvas.drawCircle(hole.center, hole.width / 2,
        Paint()
          ..color = const Color(0xFFFFCA28)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5);
  }

  @override
  bool shouldRepaint(_TipScrim old) => old.hole != hole;
}

enum _MenuItem { goTo, fontSize, download, mushafDownload, recitation }

/// ⋮ menu: font size, reading mode, offline download, recitation settings.
/// A running download also shows as a ring beside it, tap to cancel.
class ReaderMenu extends StatefulWidget {
  final int sura;
  const ReaderMenu({super.key, required this.sura});

  @override
  State<ReaderMenu> createState() => _ReaderMenuState();
}

class _ReaderMenuState extends State<ReaderMenu> {
  final _dl = AudioDownloads.instance;
  bool _complete = false; // every ayah downloaded for the current reciter

  @override
  void initState() {
    super.initState();
    _check();
    _checkMushaf();
  }

  Future<void> _check() async {
    final total = (await DBHelper.getVersesBySura(widget.sura)).length;
    final done = await _dl.downloadedCount(
        QuranPlayer.instance.reciterId, widget.sura);
    if (mounted) setState(() => _complete = done >= total);
  }

  Future<void> _download() async {
    try {
      await _dl.downloadSura(widget.sura);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(context.l10n.downloadsFailed)));
      }
    }
    _check();
  }

  final _mushaf = MushafStore.instance;
  int _mushafBytes = 0; // the whole mushaf is on disk when > 0

  Future<void> _checkMushaf() async {
    final bytes = await _mushaf.isComplete() ? await _mushaf.totalBytes() : 0;
    if (mounted) setState(() => _mushafBytes = bytes);
  }

  Future<void> _downloadMushaf() async {
    try {
      await _mushaf.downloadAll();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.downloadsFailed)));
      }
    }
    _checkMushaf();
  }

  Future<void> _deleteMushaf() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.mushafDeleteTitle),
        content: Text(context.l10n.mushafDeleteBody(formatBytes(_mushafBytes))),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(context.l10n.downloadsKeep)),
          TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(context.l10n.downloadsDelete,
                  style: TextStyle(color: AppColors.danger))),
        ],
      ),
    );
    if (ok != true) return;
    await _mushaf.deleteAll();
    _checkMushaf();
  }

  void _onSelected(_MenuItem item) {
    switch (item) {
      case _MenuItem.goTo:
        showGoToSheet(context);
      case _MenuItem.mushafDownload:
        if (_mushaf.progress.value != null) {
          _mushaf.cancel();
        } else if (_mushafBytes > 0) {
          _deleteMushaf();
        } else {
          _downloadMushaf();
        }
      case _MenuItem.fontSize:
        showFontSizeSheet(context);
      case _MenuItem.download:
        if (_dl.progress.value.containsKey(widget.sura)) {
          _dl.cancel(widget.sura);
        } else {
          _download();
        }
      case _MenuItem.recitation:
        // the reciter may change, and downloads are per reciter
        showPlayerSheet(context, settingsOnly: true).then((_) => _check());
    }
  }

  PopupMenuItem<_MenuItem> _item(_MenuItem value, IconData icon, String label,
          {bool enabled = true}) =>
      PopupMenuItem(
        value: value,
        enabled: enabled,
        child: Row(
          children: [
            Icon(icon, color: enabled ? _teal : Colors.grey),
            const SizedBox(width: 12),
            Text(label),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([_dl.progress, _mushaf.progress]),
      builder: (context, _) {
        final p = _dl.progress.value[widget.sura];
        final mp = _mushaf.progress.value;
        final mushafMode =
            AppSettings.instance.readingMode == ReadingMode.mushaf;
        Widget ring(double v, String tip, VoidCallback cancel) => IconButton(
              tooltip: tip,
              onPressed: cancel,
              icon: SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                    value: v, strokeWidth: 2.5, color: Colors.white),
              ),
            );
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (p != null)
              ring(p, context.l10n.downloadsCancelSura,
                  () => _dl.cancel(widget.sura))
            else if (mp != null)
              ring(mp, context.l10n.downloadsCancel, _mushaf.cancel),
            PopupMenuButton<_MenuItem>(
              tooltip: context.l10n.readerMore,
              icon: const Icon(Icons.more_vert_rounded, color: Colors.white),
              onSelected: _onSelected,
              itemBuilder: (_) {
                return [
                  _item(_MenuItem.goTo, Icons.menu_book_rounded,
                      context.l10n.readerGoTo),
                  // mushaf pages are sized to the screen
                  if (!mushafMode)
                    _item(_MenuItem.fontSize, Icons.format_size_rounded,
                        context.l10n.readerFontSize),
                  if (p != null)
                    _item(_MenuItem.download, Icons.close_rounded,
                        context.l10n.readerCancelDownloadPct(uiNum((p * 100).round())))
                  else if (_complete)
                    _item(_MenuItem.download, Icons.offline_pin_rounded,
                        context.l10n.readerSuraDownloaded, enabled: false)
                  else
                    _item(_MenuItem.download, Icons.download_rounded,
                        context.l10n.readerDownloadSura),
                  if (mushafMode)
                    if (mp != null)
                      _item(_MenuItem.mushafDownload, Icons.close_rounded,
                          context.l10n.readerCancelDownloadPct(uiNum((mp * 100).round())))
                    else if (_mushafBytes > 0)
                      _item(_MenuItem.mushafDownload, Icons.delete_outline_rounded,
                          context.l10n.mushafDelete(formatBytes(_mushafBytes)))
                    else
                      _item(_MenuItem.mushafDownload, Icons.download_for_offline_rounded,
                          context.l10n.mushafDownloadAll(formatBytes(mushafFullBytes))),
                  _item(_MenuItem.recitation, Icons.tune_rounded,
                      context.l10n.readerRecitationSettings),
                ];
              },
            ),
          ],
        );
      },
    );
  }
}

/// Font size with a live preview, so it can be tuned without reopening the
/// menu for every step. Applies to both reading modes.
void showFontSizeSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    useSafeArea: true,
    builder: (_) => const _FontSizeSheet(),
  );
}

class _FontSizeSheet extends StatelessWidget {
  const _FontSizeSheet();

  static const _min = 18.0, _max = 44.0;

  @override
  Widget build(BuildContext context) {
    final s = AppSettings.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        final size = s.quranSize.clamp(_min, _max).toDouble();
        void set(double v) => s.update(quranSize: v.clamp(_min, _max));
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(context.l10n.readerFontSize,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.heading)),
              const SizedBox(height: 16),
              Text('بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
                  textAlign: TextAlign.center,
                  style: s.quranStyle(color: AppColors.heading)),
              const SizedBox(height: 12),
              Row(
                children: [
                  IconButton.filledTonal(
                    tooltip: context.l10n.readerZoomOut,
                    icon: const Icon(Icons.text_decrease_rounded),
                    onPressed: size <= _min ? null : () => set(size - 2),
                  ),
                  Expanded(
                    child: Slider(
                      min: _min,
                      max: _max,
                      divisions: 13,
                      value: size,
                      label: uiNum(size.round()),
                      onChanged: set,
                    ),
                  ),
                  IconButton.filledTonal(
                    tooltip: context.l10n.readerZoomIn,
                    icon: const Icon(Icons.text_increase_rounded),
                    onPressed: size >= _max ? null : () => set(size + 2),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
