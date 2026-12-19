import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/data/model/ayah.dart';
import 'package:untitled/features/Koran/data/model/bookmark.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/reader_controls.dart';
import 'package:untitled/features/Koran/presentation/manager/cubit/verse_cubit.dart';
import 'package:untitled/words_dialog.dart';
import 'package:untitled/features/tafsir/tafsir_sheet.dart';
import 'package:untitled/features/tafsir/ayah_translation.dart';
import 'package:untitled/features/share/share_ayah.dart';
import 'package:untitled/features/audio/quran_player.dart';
import 'package:untitled/l10n/l10n.dart';

class VerseCard extends StatelessWidget {
  final Verse verse;
  final bool highlight; // <<< الجديد
  final Bookmark? bookmark;
  final bool isPlaying;
  final bool quarterStart; // opens a hizb quarter (۞)

  const VerseCard({
    super.key,
    required this.verse,
    this.highlight = false,
    this.bookmark,
    this.isPlaying = false,
    this.quarterStart = false,
  });

  TextStyle get _verseStyle => AppSettings.instance.quranStyle();

  bool isBasmala(String text) {
    final normalized = text
        .replaceAll("ٱ", "ا")
        .replaceAll("ٰ", "")
        .replaceAll("ـ", "")
        .replaceAll("ً", "")
        .replaceAll("ٌ", "")
        .replaceAll("ٍ", "")
        .replaceAll("َ", "")
        .replaceAll("ُ", "")
        .replaceAll("ِ", "")
        .replaceAll("ّ", "")
        .replaceAll("ْ", "")
        .trim();

    return normalized == "بسم الله الرحمن الرحيم";
  }

  @override
  Widget build(BuildContext context) {
    if (isBasmala(verse.text)) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: Center(
          child: Column(
            children: [
              Container(
                width: 100,
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.teal.shade300,
                      Colors.transparent
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                verse.text,
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: AppSettings.instance.quranStyle(
                    scale: 1.2,
                    color: AppSettings.instance.isDark
                        ? Colors.teal.shade200
                        : Colors.teal.shade800),
              ),
              const SizedBox(height: 20),
              Container(
                width: 100,
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.teal.shade300,
                      Colors.transparent
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final l = context.l10n;
    // no cubit in tests that build a card on its own
    final suraName =
        context.read<VerseCubit?>()?.suraName ?? verse.suraName ?? '';
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: highlight
            ? (AppSettings.instance.isDark
                ? const Color(0xFF1F3A35)
                : const Color(0xFFF1F8E9))
            : AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: bookmark != null
              ? Color(bookmark!.color)
              : highlight
                  ? Colors.teal.shade200
                  : AppColors.surface,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: highlight
                ? Colors.teal.withOpacity(0.1)
                : Colors.black.withOpacity(0.03),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
            child: Column(
              children: [
                if (bookmark != null)
                  _BookmarkBadge(bookmark: bookmark!),
                // Arabic text, RTL in every UI language, ending with its
                // number in the mushaf's ornate brackets ﴿١٢﴾. Screen readers
                // get "Al-Baqara, ayah 5" and the text instead of the glyphs.
                Semantics(
                  label: '${l.a11yAyah(suraName, uiNum(verse.ayaNumber ?? 0))}\n${verse.text}',
                  excludeSemantics: true,
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: _AyahText(
                        text: verse.text,
                        number: verse.ayaNumber ?? 0,
                        style: _verseStyle,
                        recited: isPlaying),
                  ),
                ),
                AyahTranslation(sura: verse.sura, aya: verse.ayaNumber ?? 0),
                // the juz / hizb is in the header; only a sajda is noted here
                if (verse.sajda != 0) ...[
                  const SizedBox(height: 8),
                  _Mark(context.l10n.readerSajdaMark),
                ],
              ],
            ),
          ),
          // Action Bar: the 48pt targets need no extra vertical padding; at 8
          // the bar took a quarter of each card, two ayahs a screen on an SE
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.tealSoft.withOpacity(0.5),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(24),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ActionButton(
                  label: l.readerShareAyah,
                  icon: Icons.ios_share_rounded,
                  color: Colors.purple.shade400,
                  onTap: () => showShareAyah(context, verse,
                      suraName: context.read<VerseCubit>().suraName),
                ),
                _ActionButton(
                  label: l.readerWordMeanings,
                  icon: Icons.language_rounded,
                  color: Colors.blue.shade700,
                  onTap: () async {
                    final words = await DBHelper.getWordsByAyah(verse.id);
                    showDialog(
                      context: context,
                      builder: (_) => WordsDialog(words: words),
                    );
                  },
                ),
                _ActionButton(
                  label: l.readerTafsir,
                  icon: Icons.auto_stories_rounded,
                  color: Colors.orange.shade800,
                  onTap: () => showTafsirSheet(context, verse),
                ),
                _ActionButton(
                  label: bookmark != null ? l.bookmarkEdit : l.bookmarkAdd,
                  icon: bookmark != null
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: bookmark != null
                      ? Color(bookmark!.color)
                      : AppColors.subtle,
                  onTap: () => editAyahBookmark(context, verse, bookmark),
                ),
                IconButton.filled(
                  tooltip: l.readerPlayAyah,
                  icon: const Icon(Icons.play_arrow_rounded),
                  onPressed: () => playSingleAyah(context, verse),
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFF00695C),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(48, 48),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Mushaf margin note: start of a hizb quarter, or a sajda.
class _Mark extends StatelessWidget {
  final String text;
  const _Mark(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.tealSoft,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text,
          style: TextStyle(
              fontSize: 13,
              color: AppColors.heading,
              fontWeight: FontWeight.w600)),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // 48x48 tap target around the same 42px tile
    return Tooltip(
      message: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: SizedBox.square(
          dimension: 48,
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
          ),
        ),
      ),
    );
  }
}

class _BookmarkBadge extends StatelessWidget {
  final Bookmark bookmark;
  const _BookmarkBadge({required this.bookmark});

  @override
  Widget build(BuildContext context) {
    final c = Color(bookmark.color);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: c.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.bookmark_rounded, color: c, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              bookmark.note ?? context.l10n.bookmarkSaved,
              style: TextStyle(fontSize: 14, color: c, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

/// Ayah text with its number at the end; while [recited], the word being
/// recited is highlighted.
class _AyahText extends StatelessWidget {
  final String text;
  final int number;
  final TextStyle style;
  final bool recited;
  const _AyahText(
      {required this.text,
      required this.number,
      required this.style,
      required this.recited});

  Widget _build(int? pos) {
    final words = text.split(RegExp(r'\s+'));
    final marker = TextStyle(
        color: AppSettings.instance.isDark ? Colors.teal.shade200 : Colors.teal.shade700);
    return Text.rich(
      TextSpan(children: [
        if (pos == null || pos > words.length)
          TextSpan(text: text)
        else
          for (var i = 0; i < words.length; i++) ...[
            TextSpan(text: words[i], style: i + 1 == pos ? recitedWordStyle() : null),
            if (i < words.length - 1) const TextSpan(text: ' '),
          ],
        // no-break space: the number never starts a line on its own
        const TextSpan(text: '\u00A0'),
        ayahNumberSpan(number, marker),
      ]),
      textAlign: TextAlign.center,
      style: style,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!recited) return _build(null);
    return StreamBuilder<int?>(
      stream: QuranPlayer.instance.currentWord,
      builder: (context, snap) => _build(snap.data), // 1-based
    );
  }
}
