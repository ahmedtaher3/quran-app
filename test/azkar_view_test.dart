import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/features/azkar/azkar_view.dart';
import 'package:untitled/l10n/l10n.dart';

void main() {
  for (final lang in ['ar', 'en']) {
    testWidgets('azkar screens render and count ($lang)', (t) async {
      SharedPreferences.setMockInitialValues({'salawat_on': true});
      await t.binding.setSurfaceSize(const Size(375, 812));
      await t.pumpWidget(MaterialApp(
        locale: Locale(lang),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const AzkarView(),
      ));
      await t.pumpAndSettle();
      // salawat card on top, then the categories (lazy list: only visible ones build)
      expect(find.byType(Card), findsAtLeastNWidgets(3));
      expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);
      await t.tap(find.byType(Card).at(1));
      await t.pumpAndSettle();
      await t.tap(find.byType(Card).first);
      await t.pumpAndSettle();
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
      await t.tap(find.byType(BackButton));
      await t.pumpAndSettle();
      await t.tap(find.byIcon(Icons.settings_rounded));
      await t.pumpAndSettle();
      expect(find.byType(ChoiceChip), findsNWidgets(4));
    });
  }
}
