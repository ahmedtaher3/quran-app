import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/data/mushaf_pages.dart';
import 'package:untitled/features/Koran/data/model/ayah.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/reader_controls.dart'
    show uiNum;
import 'package:untitled/features/Koran/presentation/view/widgets/sura_view_deatils.dart';
import 'package:untitled/features/khatma/khatma.dart';
import 'package:untitled/l10n/l10n.dart';

/// Reader ⋮ > "Go to juz or page": 30 juz, 60 hizb, or a page number.
/// Opens the reader at the first ayah there, in place of the current one.
Future<void> showGoToSheet(BuildContext context) => showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheet) => _GoToSheet(onVerse: (v) {
        Navigator.pop(sheet);
        // a jump isn't reading: don't count the pages skipped
        KhatmaReading.stop();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => VerseListView(
              suraNumber: v.sura,
              ayaNumber: v.ayaNumber,
              SuraName: v.suraName ?? '',
            ),
          ),
        );
      }),
    );

class _GoToSheet extends StatefulWidget {
  final ValueChanged<Verse> onVerse;
  const _GoToSheet({required this.onVerse});

  @override
  State<_GoToSheet> createState() => _GoToSheetState();
}

class _GoToSheetState extends State<_GoToSheet> {
  final _page = TextEditingController();

  @override
  void dispose() {
    _page.dispose();
    super.dispose();
  }

  // juz n starts at hizb quarter 8(n-1)+1, hizb n at 4(n-1)+1
  Future<void> _quarter(int q) async {
    final v = await DBHelper.getQuarterStart(q);
    if (v != null) widget.onVerse(v);
  }

  Future<void> _openPage() async {
    final n = int.tryParse(_page.text.trim());
    if (n == null || n < 1 || n > mushafPageCount) return;
    // ponytail: the app's page numbers are one off from the printed mushaf
    // for 56 ayahs; the mushaf view settles on the right page itself
    final v = await DBHelper.getPageEdge(n);
    if (v != null) widget.onVerse(v);
  }

  Widget _grid(int count, String Function(String) label, int Function(int) q) =>
      GridView.builder(
        padding: const EdgeInsets.all(12),
        // 3 across on a phone, more on a tablet
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 140, mainAxisExtent: 52,
            crossAxisSpacing: 8, mainAxisSpacing: 8),
        itemCount: count,
        itemBuilder: (_, i) => OutlinedButton(
          style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 6)),
          onPressed: () => _quarter(q(i + 1)),
          // the whole label always shows: shrink it, never cut it
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(label(uiNum(i + 1)), maxLines: 1, softWrap: false),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.7,
      child: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            Text(l.readerGoTo,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.heading)),
            TabBar(tabs: [
              Tab(text: l.goToJuzTab),
              Tab(text: l.goToHizbTab),
              Tab(text: l.goToPageTab),
            ]),
            Expanded(
              child: TabBarView(children: [
                _grid(30, l.readerJuzLabel, (n) => 8 * (n - 1) + 1),
                _grid(60, l.readerHizbLabel, (n) => 4 * (n - 1) + 1),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                      24, 24, 24, MediaQuery.viewInsetsOf(context).bottom + 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextField(
                        controller: _page,
                        autofocus: false,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                            labelText: l.goToPageHint,
                            border: const OutlineInputBorder()),
                        onSubmitted: (_) => _openPage(),
                      ),
                      const SizedBox(height: 16),
                      FilledButton(
                          onPressed: _openPage, child: Text(l.goToOpen)),
                    ],
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
