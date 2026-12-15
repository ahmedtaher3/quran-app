import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:untitled/features/recite/matcher.dart' show normalizeArabic;
import 'package:untitled/features/seerah/seerah_data.dart';

/// Search by meaning, two layers:
/// 1. on the phone, always: Arabic folded, prefixes/suffixes stripped, words
///    matched by root-ish stem and a few synonyms, across titles, summaries,
///    places, people and every card's text;
/// 2. AI, when a key is built in: the model reads the events' titles and
///    summaries and picks the ones that answer the question. It can only
///    return ids that exist, so it never invents an event.

const _stop = {'في', 'من', 'الي', 'علي', 'عن', 'ما', 'ماذا', 'هل', 'كيف', 'متي', 'اين', 'لماذا',
  'مين', 'ايه', 'امتي', 'ازاي', 'ليه', 'فين', 'هو', 'هي', 'الذي', 'التي', 'كان', 'قصه', 'يعني'};

/// Everyday words -> the words the book uses.
const _syn = {
  'معركه': ['غزوه'], 'حرب': ['غزوه', 'قتال'], 'قتال': ['غزوه'], 'معارك': ['غزوه'],
  'ولاده': ['مولد'], 'ميلاد': ['مولد'], 'اتولد': ['مولد'], 'ولد': ['مولد'],
  'موت': ['وفاه'], 'مات': ['وفاه'], 'ماتت': ['وفاه'], 'توفي': ['وفاه'],
  'زوج': ['زواج'], 'اتجوز': ['زواج'], 'تزوج': ['زواج'], 'مراته': ['زواج', 'خديجه'],
  'هاجر': ['هجره'], 'سفر': ['هجره', 'خروج'], 'رحله': ['هجره', 'خروج', 'اسراء'],
  'نزول': ['وحي'], 'اقرا': ['وحي', 'حراء'], 'جبريل': ['وحي', 'ملك'],
  'اسلم': ['اسلام'], 'دخل': ['اسلام'], 'صلح': ['حديبيه'], 'معاهده': ['صلح', 'صحيفه'],
  'حصار': ['مقاطعه', 'شعب', 'خندق'], 'عذاب': ['تعذيب', 'اذي'], 'اضطهاد': ['تعذيب', 'اذي'],
  'صلاه': ['صلاه', 'معراج'], 'صيام': ['صيام', 'رمضان'], 'ملوك': ['كتب'], 'رسائل': ['كتب'],
};

final _prefix = RegExp(r'^(وال|فال|بال|كال|لل|ال|و|ف)(?=..)');
final _suffix = RegExp(r'(ات|ون|ين|ها|هم|يه|ه)$');

String _stem(String w) {
  var s = w.replaceFirst(_prefix, '');
  if (s.length > 4) s = s.replaceFirst(_suffix, '');
  return s;
}

List<String> _words(String q) =>
    normalizeArabic(q).split(RegExp(r'\s+')).where((w) => w.length > 1 && !_stop.contains(w)).toList();

class _Doc {
  final SeerahEvent e;
  final String title, top, body;
  _Doc(this.e)
      : title = _norm(e.title),
        top = _norm([e.summary, e.place ?? '', ...e.people, ...e.cards.map((c) => c.title)].join(' ')),
        body = _norm(e.cards.map((c) => c.text).join(' '));
  static String _norm(String s) => normalizeArabic(s).split(RegExp(r'\s+')).map(_stem).join(' ');
}

class SeerahSearch {
  final Seerah s;
  late final _docs = [for (final e in s.ordered) _Doc(e)];
  SeerahSearch(this.s);

  /// Local ranking; every query word (or its synonym) must hit somewhere.
  List<SeerahEvent> local(String q) {
    final ws = _words(q);
    if (ws.isEmpty) return const [];
    final scored = <(SeerahEvent, double)>[];
    for (final d in _docs) {
      var score = 0.0;
      for (final w in ws) {
        final forms = {_stem(w), for (final x in _syn[w] ?? _syn[_stem(w)] ?? const <String>[]) _stem(x)};
        double best = 0;
        for (final f in forms) {
          if (f.length < 2) continue;
          if (d.title.contains(f)) {
            best = 6;
          } else if (d.top.contains(f)) {
            best = best < 3 ? 3 : best;
          } else if (d.body.contains(f)) {
            best = best < 1 ? 1 : best;
          }
        }
        if (best == 0) {
          score = 0;
          break;
        }
        score += best;
      }
      if (score > 0) scored.add((d.e, score));
    }
    scored.sort((a, b) => b.$2.compareTo(a.$2));
    return [for (final x in scored) x.$1];
  }

  static const _key = String.fromEnvironment('ANTHROPIC_API_KEY');
  static bool get aiEnabled => _key.isNotEmpty;

  late final _catalog = [
    for (final e in s.ordered) '${e.id}: ${e.title} — ${e.summary} ${e.people.take(6).join('، ')}'
  ].join('\n');

  /// Events that answer [q], best first. Throws on any failure so callers
  /// fall back to [local].
  // ponytail: key in the binary; a small proxy (Cloudflare Worker) before scale
  Future<List<SeerahEvent>> ai(String q) async {
    final res = await http
        .post(Uri.parse('https://api.anthropic.com/v1/messages'),
            headers: {
              'x-api-key': _key,
              'anthropic-version': '2026-10-21',
              'anthropic-beta': 'server-side-fallback-2026-07-01',
              'content-type': 'application/json',
            },
            body: jsonEncode({
              'model': 'claude-opus-5-5',
              'max_tokens': 2000,
              'fallbacks': 'default',
              'output_config': {
                'effort': 'low',
                'format': {
                  'type': 'json_schema',
                  'schema': {
                    'type': 'object',
                    'properties': {
                      'ids': {'type': 'array', 'items': {'type': 'string'}}
                    },
                    'required': ['ids'],
                    'additionalProperties': false,
                  },
                },
              },
              // the catalog never changes: cached, so each search pays for
              // the question only
              'system': [
                {
                  'type': 'text',
                  'text': 'أنت محرك بحث في أحداث السيرة النبوية داخل تطبيق. أمامك قائمة الأحداث '
                      '(المعرّف: العنوان — الملخص — الأعلام). المستخدم يكتب كلمة أو سؤالًا بالفصحى أو العامية. '
                      'اختر الأحداث التي تجيب سؤاله أو تتعلق به بالمعنى، الأقرب أولًا، بحد أقصى ٨. '
                      'استعمل المعرّفات كما هي في القائمة فقط، وأعد قائمة فارغة إن لم يتعلق شيء.\n\n$_catalog',
                  'cache_control': {'type': 'ephemeral', 'ttl': '1h'},
                }
              ],
              'messages': [
                {'role': 'user', 'content': q}
              ],
            }))
        .timeout(const Duration(seconds: 20));
    if (res.statusCode != 200) throw Exception('search ${res.statusCode}');
    final j = jsonDecode(utf8.decode(res.bodyBytes));
    if (j['stop_reason'] != 'end_turn') throw Exception('search ${j['stop_reason']}');
    final text = (j['content'] as List).firstWhere((b) => b['type'] == 'text')['text'] as String;
    final ids = (jsonDecode(text)['ids'] as List).cast<String>();
    return [for (final id in ids) if (s.events[id] != null) s.events[id]!];
  }
}
