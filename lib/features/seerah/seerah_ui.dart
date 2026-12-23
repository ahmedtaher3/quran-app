import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/seerah/seerah_data.dart';

/// Colors of the seerah screens: the app's teal and amber on desert sand,
/// with dark-theme twins.
class SC {
  static bool get _d => AppSettings.instance.isDark;
  static Color get teal => _d ? const Color(0xFF4DB6AC) : const Color(0xFF00695C);
  static const amber = Color(0xFFFFB300);
  static const onAmber = Color(0xFF3B2E1E);
  static Color get sand => _d ? const Color(0xFF1C1E18) : const Color(0xFFFBF5E8);
  static Color get dune => _d ? const Color(0xFF24261E) : const Color(0xFFF5ECD9);
  static Color get road => _d ? const Color(0xFF3A3528) : const Color(0xFFEAD9B6);
  static Color get sandText => _d ? const Color(0xFFCDBB95) : const Color(0xFF6B5A41);
  static Color get sandLine => _d ? const Color(0xFF4A4232) : const Color(0xFFCDBB95);
  static Color get tealSoft => _d ? const Color(0xFF1F3A36) : const Color(0xFFDDF0EC);
  static Color get tealDeep => _d ? const Color(0xFF80CBC4) : const Color(0xFF00574C);
  /// Ink on sand: labels, dots, icons over the map and hero.
  static Color get ink => _d ? const Color(0xFFF3EAD7) : const Color(0xFF3B2E1E);
  static Color get pill => _d ? const Color(0xFF3B2E1E) : const Color(0xFF3B2E1E);
  static Color get noteBg => _d ? const Color(0xFF3A3220) : const Color(0xFFFFF6DE);
  static Color get noteText => _d ? const Color(0xFFFFCA6B) : const Color(0xFF6B4A00);
  static Color get blueSoft => _d ? const Color(0xFF1E2B38) : const Color(0xFFE9F1FA);
  static Color get blue => _d ? const Color(0xFF90B4D8) : const Color(0xFF2F5E8C);
  static Color get sea => _d ? const Color(0xFF0F2A35) : const Color(0xFFD8E8EE);
  static Color get land => _d ? const Color(0xFF4A4230) : const Color(0xFFF7EEDB);
  static Color get landFar => _d ? const Color(0xFF2C281F) : const Color(0xFFE6DCC6);
}

/// The seerah is Arabic text from an Arabic book, so its screens read
/// right to left whatever the app language.
// ponytail: Arabic-only screens until the translations exist.
class SeerahRtl extends StatelessWidget {
  final Widget child;
  const SeerahRtl({super.key, required this.child});
  @override
  Widget build(BuildContext context) => Theme(
      // the app's teal bar, as on every other screen (these were white)
      data: Theme.of(context).copyWith(
          appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF00695C),
              foregroundColor: Colors.white,
              centerTitle: true)),
      child: Directionality(
          textDirection: TextDirection.rtl,
          child: DefaultTextStyle.merge(
              style: const TextStyle(fontFamily: 'Nabi'), child: child)));
}

/// A number in the UI's Western digits, in an isolate (FSI..PDI): bare, a
/// number beside a space and "·" pulls the space to its far side
/// ("المرحلة1 ·المولد").
String arDigits(Object n) => '\u2068$n\u2069';

/// «ثابت» in teal, «رواية السيرة» in sand: what Ibn Kathir says of it.
class GradeBadge extends StatelessWidget {
  final Grade grade;
  final String by;
  /// The sand label: «سيرة» in the Seerah, «رواية» in the Prophets.
  final String word;
  const GradeBadge(this.grade, this.by, {this.word = 'سيرة', super.key});

  @override
  Widget build(BuildContext context) {
    final thabit = grade == Grade.thabit;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
          color: thabit ? SC.tealSoft : SC.sand,
          borderRadius: BorderRadius.circular(12),
          border: thabit ? null : Border.all(color: SC.sandLine)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(thabit ? Icons.verified_rounded : Icons.menu_book_rounded,
            size: 15, color: thabit ? SC.tealDeep : SC.sandText),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
              by.isEmpty
                  ? (thabit ? 'ثابت' : word == 'سيرة' ? 'من روايات السيرة' : 'من الروايات')
                  : '${thabit ? 'ثابت' : word} • $by',
              style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: thabit ? SC.tealDeep : SC.sandText)),
        ),
      ]),
    );
  }
}

class KindChip extends StatelessWidget {
  final EventKind kind;
  const KindChip(this.kind, {super.key});
  @override
  Widget build(BuildContext context) {
    final (label, bg, fg) = switch (kind) {
      EventKind.ghazwa => ('غزوة', SC.tealSoft, SC.tealDeep),
      EventKind.sariyya => ('سرية', SC.sand, SC.sandText),
      EventKind.event => ('حدث', SC.blueSoft, SC.blue),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration:
          BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
      child: Text(label,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: fg)),
    );
  }
}

/// Bordered white card used across the seerah screens.
class SCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;
  const SCard(
      {super.key,
      required this.child,
      this.padding = const EdgeInsets.all(16),
      this.onTap,
      this.color});
  @override
  Widget build(BuildContext context) => Material(
        color: color ?? AppColors.surface,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: AppColors.border)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
            onTap: onTap, child: Padding(padding: padding, child: child)),
      );
}

Widget sectionTitle(String t) => Padding(
      padding: const EdgeInsets.only(top: 6, bottom: 8),
      child: Text(t,
          style: TextStyle(
              fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.heading)),
    );

/// Shows the cited paragraphs of the book, with a link to the chapter.
Future<void> showOriginal(BuildContext context, Seerah s, List<Ref> refs,
    {String? title}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => SeerahRtl(
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        maxChildSize: 0.92,
        builder: (context, sc) => ListView(
          controller: sc,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
          children: [
            Text(title ?? 'النص الأصلي',
                style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            Text(s.booksOf(refs.map((r) => r.chapter)),
                style: TextStyle(fontSize: 13, color: AppColors.subtle)),
            if (refs.any((r) => r.paras.any((p) =>
                s.chapters[r.chapter]?.paras[p]?.contains('[…]') ?? false)))
              Text('[…] كلام في غير موضوع البطاقة، وتجده في الفصل كاملًا',
                  style: TextStyle(fontSize: 13, color: AppColors.subtle)),
            const SizedBox(height: 12),
            for (final r in refs) ...[
              Text(s.chapters[r.chapter]?.title ?? '',
                  style: TextStyle(
                      fontSize: 14, fontWeight: FontWeight.bold, color: SC.tealDeep)),
              const SizedBox(height: 6),
              for (final p in r.paras)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(s.chapters[r.chapter]?.paras[p] ?? '',
                      style: const TextStyle(fontSize: 16, height: 1.9)),
                ),
              ChapterLink(s.chapters[r.chapter]),
              const SizedBox(height: 16),
            ],
          ],
        ),
      ),
    ),
  );
}

class ChapterLink extends StatelessWidget {
  final SourceChapter? ch;
  const ChapterLink(this.ch, {super.key});
  @override
  Widget build(BuildContext context) {
    if (ch == null) return const SizedBox();
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: TextButton.icon(
        style: TextButton.styleFrom(
            minimumSize: const Size(44, 44), foregroundColor: SC.teal),
        onPressed: () => openUrl(ch!.url),
        icon: const Icon(Icons.open_in_new_rounded, size: 18),
        label: const Text('اقرأ الفصل كاملًا في الكتاب'),
      ),
    );
  }
}

Future<void> openUrl(String url) =>
    launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
