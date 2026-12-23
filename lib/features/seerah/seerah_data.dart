import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Seerah content: stages → events, summarized from Ibn Kathir's
/// «البداية والنهاية». Every card cites the paragraphs it summarizes, and
/// those paragraphs ship with the app so the reader can check the original.
/// Built by the content script (docs/seerah-content-sample-badr.md).
// ponytail: one bundled JSON asset; moves to a downloadable pack with the
// rest of the library when packs exist.
class Seerah {
  /// Which section of the library, a key of [_labels]. Same shape, same
  /// screens; the words are what differ.
  final String id;
  static const _labels = {
    'seerah': (
      name: 'السيرة النبوية',
      tagline: 'من المولد إلى الوفاة',
      stage: 'المرحلة',
      stages: 'مرحلة',
      sira: 'سيرة',
      siraNote: '«سيرة»: من روايات أهل السيرة لم يحكم عليها. وما ضعّفه المؤلف لم يُذكر.',
    ),
    'prophets': (
      name: 'قصص الأنبياء',
      tagline: 'من آدم إلى عيسى عليهما السلام',
      stage: 'القصة',
      stages: 'قصة',
      sira: 'رواية',
      siraNote:
          '«رواية»: عن الصحابة أو التابعين لم يحكم عليها المؤلف. وما ضعّفه أو نُقل عن أهل الكتاب لم يُذكر.',
    ),
    'sahaba': (
      name: 'سير الصحابة',
      tagline: 'رضي الله عنهم أجمعين',
      stage: 'السيرة',
      stages: 'سيرة',
      sira: 'رواية',
      siraNote: '«رواية»: ذكرها المؤلف ولم يحكم عليها. وما ضعّفه لم يُذكر.',
    ),
  };
  static final ids = _labels.keys.toList();

  String get name => _labels[id]!.name;
  String get tagline => _labels[id]!.tagline;
  String get stageWord => _labels[id]!.stage;
  String get stagesWord => _labels[id]!.stages;
  String get siraWord => _labels[id]!.sira;
  String get siraNote => _labels[id]!.siraNote;

  final String bookTitle, bookAuthor, bookUrl;
  final List<SeerahStage> stages;
  final Map<String, SeerahEvent> events;
  final Map<String, SourceChapter> chapters;

  /// Short bios keyed by canonical name; [aliases] maps the other spellings
  /// events use ("عائشة") to it ("عائشة أم المؤمنين").
  final Map<String, Person> people;
  final Map<String, String> aliases;

  Seerah._(this.id, this.bookTitle, this.bookAuthor, this.bookUrl, this.stages,
      this.events, this.chapters, this.people, this.aliases);

  static final _cache = <String, Seerah>{};
  static Future<Seerah> load([String id = 'seerah']) async => _cache[id] ??=
      Seerah.fromJson(jsonDecode(await rootBundle.loadString('assets/$id/$id.json')), id: id);

  /// Whether this book's events have a hijri year and a place on the map.
  bool get isSeerah => id == 'seerah';

  /// Share of this book's events read.
  double get done =>
      ordered.where((e) => SeerahProgress.read.contains(e.id)).length / ordered.length;

  /// The last event opened in this book.
  SeerahEvent? get lastOpened => events[SeerahProgress.last[id]];

  factory Seerah.fromJson(Map<String, dynamic> j, {String id = 'seerah'}) {
    final events = <String, SeerahEvent>{};
    final stages = <SeerahStage>[];
    for (final (i, s) in (j['stages'] as List).indexed) {
      final ev = [
        for (final e in s['events'] as List)
          events[e['id']] = SeerahEvent.fromJson(e, s['id'], i)
      ];
      stages.add(SeerahStage(s['id'], s['title'], s['years'], s['era'], i, ev));
    }
    return Seerah._(
      id,
      j['source']['title'],
      j['source']['author'],
      j['source']['url'],
      stages,
      events,
      {
        for (final c in (j['chapters'] as Map).entries)
          c.key: SourceChapter(c.value['title'], c.value['url'],
              {for (final p in (c.value['paras'] as Map).entries) int.parse(p.key): p.value},
              book: c.value['book'])
      },
      {
        for (final p in (j['people'] as Map? ?? const {}).entries)
          p.key: Person(p.key, p.value['role'], p.value['text'],
              Grade.values.byName(p.value['grade']), Ref.list(p.value['refs']))
      },
      {for (final a in (j['aliases'] as Map? ?? const {}).entries) a.key: a.value as String},
    );
  }

  /// «Book • author» of the chapters [keys]: usually this section's one book.
  String booksOf(Iterable<String> keys) => {
        for (final k in keys) chapters[k]?.book ?? '$bookTitle • $bookAuthor'
      }.join('\n');

  /// The bio for a name as an event lists it, if there is one.
  Person? person(String name) => people[aliases[name] ?? name];

  /// Events that list [p], in reading order.
  List<SeerahEvent> eventsWith(Person p) =>
      [for (final e in ordered) if (e.people.any((n) => (aliases[n] ?? n) == p.name)) e];

  /// Events in reading order across all stages.
  late final List<SeerahEvent> ordered = [for (final s in stages) ...s.events];

  SeerahEvent? next(SeerahEvent e) {
    final i = ordered.indexOf(e);
    return i + 1 < ordered.length ? ordered[i + 1] : null;
  }
}

class SeerahStage {
  final String id, title, years, era;
  final int index;
  final List<SeerahEvent> events;
  SeerahStage(this.id, this.title, this.years, this.era, this.index, this.events);
}

enum EventKind { ghazwa, sariyya, event }

/// thabit: Quran, or a report Ibn Kathir authenticates. sira: narrated by
/// the seerah authors without his authentication.
enum Grade { thabit, sira }

class Ref {
  final String chapter;
  final List<int> paras;
  Ref(this.chapter, this.paras);
  static List<Ref> list(dynamic j) => [
        for (final r in (j as List? ?? const []))
          Ref(r['ch'], [for (final p in r['p'] as List) p as int])
      ];
}

class Person {
  final String name, role, text;
  final Grade grade;
  final List<Ref> refs;
  Person(this.name, this.role, this.text, this.grade, this.refs);
}

class StoryCard {
  final String title, text, by;
  final Grade grade;
  final List<Ref> refs;
  StoryCard(this.title, this.text, this.by, this.grade, this.refs);
}

class Fact {
  final String label, value, by;
  final String? khilaf;
  final Grade grade;
  final List<Ref> refs;
  Fact(this.label, this.value, this.by, this.khilaf, this.grade, this.refs);
}

class VerseRef {
  final int sura, from, to;
  final String? note;
  VerseRef(this.sura, this.from, this.to, this.note);
}

class Hadith {
  final String text, by, grade;
  final List<Ref> refs;
  Hadith(this.text, this.by, this.grade, this.refs);
}

class SeerahEvent {
  final String id, title, summary, stageId;
  final int stageIndex;
  final EventKind kind;
  final String? when, place;
  /// Hijri year, negative before the Hijra; only orders the map's slider.
  final int year;
  /// Approximate location for the map, null where the event has no one place.
  final double? lat, lon;
  final List<StoryCard> cards;
  final List<Fact> facts;
  final List<VerseRef> verses;
  final List<Hadith> hadith;
  final List<String> people;

  SeerahEvent.fromJson(Map<String, dynamic> j, this.stageId, this.stageIndex)
      : id = j['id'],
        title = j['title'],
        summary = j['summary'] ?? '',
        kind = EventKind.values.byName(j['kind']),
        when = j['when']?['text'],
        place = j['place'],
        year = j['year'],
        lat = (j['lat'] as num?)?.toDouble(),
        lon = (j['lon'] as num?)?.toDouble(),
        cards = [
          for (final c in j['cards'] as List)
            StoryCard(c['title'], c['text'], c['by'] ?? '',
                Grade.values.byName(c['grade']), Ref.list(c['refs']))
        ],
        facts = [
          for (final f in j['facts'] as List? ?? const [])
            Fact(f['label'], f['value'], f['by'] ?? '', f['khilaf'],
                Grade.values.byName(f['grade']), Ref.list(f['refs']))
        ],
        verses = [
          for (final v in j['verses'] as List? ?? const [])
            VerseRef(v['sura'], v['from'], v['to'], v['note'])
        ],
        hadith = [
          for (final h in j['hadith'] as List? ?? const [])
            Hadith(h['text'], h['by'] ?? '', h['grade'] ?? '', Ref.list(h['refs']))
        ],
        people = [for (final p in j['people'] as List? ?? const []) p as String];

  /// Every chapter this event cites, in first-use order.
  List<String> get chapterKeys => {
        for (final c in cards) ...c.refs.map((r) => r.chapter),
        for (final f in facts) ...f.refs.map((r) => r.chapter),
        for (final h in hadith) ...h.refs.map((r) => r.chapter),
      }.toList();
}

class SourceChapter {
  final String title, url;
  final Map<int, String> paras;

  /// «title • author» when it isn't the section's main book.
  final String? book;
  SourceChapter(this.title, this.url, this.paras, {this.book});
}

/// Which events were read (ids are unique across books), and the last one
/// opened in each book.
class SeerahProgress {
  static const _readKey = 'seerah_read';
  static Set<String> read = {};
  static Map<String, String> last = {};

  // the Seerah's key predates the other books: 'seerah_last'
  static String _lastKey(String book) => '${book}_last';

  static Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    read = (p.getStringList(_readKey) ?? const []).toSet();
    last = {
      for (final b in Seerah.ids)
        if (p.getString(_lastKey(b)) case final id?) b: id
    };
  }

  static Future<void> open(Seerah s, String id) async {
    last[s.id] = id;
    await (await SharedPreferences.getInstance()).setString(_lastKey(s.id), id);
  }

  static bool isLast(String id) => last.containsValue(id);

  static Future<void> markRead(String id, {bool value = true}) async {
    value ? read.add(id) : read.remove(id);
    await (await SharedPreferences.getInstance())
        .setStringList(_readKey, read.toList());
  }
}
