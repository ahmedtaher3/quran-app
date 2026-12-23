import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/features/seerah/seerah_map.dart';
import 'package:untitled/features/seerah/seerah_views.dart';
import 'package:untitled/features/seerah/seerah_data.dart';
import 'package:untitled/features/seerah/seerah_scene.dart';
import 'package:untitled/features/seerah/seerah_search.dart';

void main() {
  test('seerah asset parses and every cited paragraph ships with it', () {
    final s = Seerah.fromJson(
        jsonDecode(File('assets/seerah/seerah.json').readAsStringSync()));
    expect(s.stages, hasLength(15));
    for (final e in s.ordered) {
      expect(e.cards, isNotEmpty, reason: e.id);
      final refs = [
        for (final c in e.cards) ...c.refs,
        for (final f in e.facts) ...f.refs,
        for (final h in e.hadith) ...h.refs,
      ];
      for (final r in refs) {
        for (final p in r.paras) {
          expect(s.chapters[r.chapter]?.paras[p], isNotNull,
              reason: '${e.id} → ${r.chapter}#$p');
        }
      }
    }
  });
  test('every person an event lists has a bio, and its source ships', () {
    final s = Seerah.fromJson(
        jsonDecode(File('assets/seerah/seerah.json').readAsStringSync()));
    for (final e in s.ordered) {
      for (final n in e.people) {
        final p = s.person(n);
        expect(p, isNotNull, reason: '${e.id}: $n');
        expect(s.eventsWith(p!), contains(e), reason: n);
        for (final r in p.refs) {
          for (final i in r.paras) {
            expect(s.chapters[r.chapter]?.paras[i], isNotNull, reason: '$n → ${r.chapter}#$i');
          }
        }
      }
    }
  });
  for (final (book, least) in [('prophets', 18), ('sahaba', 40)]) {
  test('$book: refs and bios ship, ids never clash with the other books', () {
    final p = Seerah.fromJson(
        jsonDecode(File('assets/$book/$book.json').readAsStringSync()),
        id: book);
    expect(p.stages.length, greaterThanOrEqualTo(least));
    for (final other in Seerah.ids.where((b) => b != book)) {
      final s = Seerah.fromJson(
          jsonDecode(File('assets/$other/$other.json').readAsStringSync()), id: other);
      expect(p.events.keys.toSet().intersection(s.events.keys.toSet()), isEmpty);
    }
    for (final e in p.ordered) {
      expect(e.cards, isNotEmpty, reason: e.id);
      expect(e.lat, isNull, reason: e.id);
      final refs = [
        for (final c in e.cards) ...c.refs,
        for (final f in e.facts) ...f.refs,
        for (final h in e.hadith) ...h.refs,
        for (final n in e.people) ...?p.person(n)?.refs,
      ];
      for (final n in e.people) {
        expect(p.person(n), isNotNull, reason: '${e.id}: $n');
      }
      for (final r in refs) {
        for (final i in r.paras) {
          expect(p.chapters[r.chapter]?.paras[i], isNotNull, reason: '${e.id} → ${r.chapter}#$i');
        }
      }
    }
  });
  }

  test('search finds events by meaning, not only the exact words', () {
    final s = Seerah.fromJson(
        jsonDecode(File('assets/seerah/seerah.json').readAsStringSync()));
    final q = SeerahSearch(s);
    String top(String x) => q.local(x).map((e) => e.title).take(3).join(' | ');
    expect(top('معركة بدر'), contains('غزوة بدر'));
    expect(top('مين أول واحد أسلم'), contains('أول من أسلم'));
    expect(top('موت خديجة'), contains('وفاة خديجة'));
    expect(top('اتجوز خديجة'), contains('الزواج من خديجة'));
    expect(top('الهجره للحبشه'), contains('الهجرة إلى الحبشة'));
    expect(q.local('زززز'), isEmpty);
  });

  test('every event gets a scene', () {
    final s = Seerah.fromJson(
        jsonDecode(File('assets/seerah/seerah.json').readAsStringSync()));
    final by = <Scene, int>{};
    for (final e in s.ordered) {
      by.update(sceneOf(e), (n) => n + 1, ifAbsent: () => 1);
    }
    expect(by.length, greaterThan(4), reason: '$by');
  });

  testWidgets('story page swipes card to card; map lists a place', (t) async {
    SharedPreferences.setMockInitialValues({});
    await SeerahProgress.load();
    final s = Seerah.fromJson(
        jsonDecode(File('assets/seerah/seerah.json').readAsStringSync()));
    final e = s.ordered.firstWhere((e) => e.cards.length > 2);
    await t.pumpWidget(MaterialApp(home: SeerahEventView(s, e)));
    await t.pumpAndSettle();
    expect(find.text(e.cards[0].title), findsOneWidget);
    await t.tap(find.text('التالي'));
    await t.pumpAndSettle();
    expect(find.text(e.cards[1].title), findsOneWidget);
    await t.tap(find.text('السابق'));
    await t.pumpAndSettle();
    expect(find.text(e.cards[0].title), findsOneWidget);

    await t.pumpWidget(MaterialApp(home: SeerahMapView(s, initial: e)));
    await t.pumpAndSettle();
    expect(find.text('أماكن السيرة'), findsOneWidget);
    expect(find.byType(ListTile), findsWidgets);
  });
}
