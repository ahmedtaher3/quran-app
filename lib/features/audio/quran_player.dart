import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:just_audio/just_audio.dart';
import 'package:untitled/features/stats/stats.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/data/model/ayah.dart';
import 'package:untitled/features/Koran/data/model/sura.dart';
import 'package:untitled/features/audio/audio_downloads.dart';
import 'package:untitled/l10n/l10n.dart';

class Reciter {
  /// "<bitrate>/<edition>" on cdn.islamic.network, or
  /// "everyayah:<folder>" on everyayah.com
  final String id;
  final String name;
  final bool forKids; // teaching recitation
  const Reciter(this.id, this.name, {this.forKids = false});
}

/// Names follow the UI language, so this is rebuilt on each read.
List<Reciter> get reciters => [
      Reciter('128/ar.alafasy', l10n.audioReciterAlafasy),
      Reciter('192/ar.abdulbasitmurattal', l10n.audioReciterAbdulBasitMurattal),
      Reciter('128/ar.husary', l10n.audioReciterHusary),
      Reciter('128/ar.husarymujawwad', l10n.audioReciterHusaryMujawwad),
      Reciter('128/ar.minshawi', l10n.audioReciterMinshawi),
      Reciter('64/ar.minshawimujawwad', l10n.audioReciterMinshawiMujawwad),
      Reciter('192/ar.abdurrahmaansudais', l10n.audioReciterSudais),
      Reciter('64/ar.saoodshuraym', l10n.audioReciterShuraim),
      Reciter('128/ar.mahermuaiqly', l10n.audioReciterMuaiqly),
      Reciter('128/ar.shaatree', l10n.audioReciterShatri),
      Reciter('128/ar.ahmedajamy', l10n.audioReciterAjamy),
      Reciter('128/ar.hudhaify', l10n.audioReciterHudhaify),
      Reciter('128/ar.muhammadayyoub', l10n.audioReciterAyyoub),
      Reciter('128/ar.muhammadjibreel', l10n.audioReciterJibreel),
      Reciter('192/ar.abdullahbasfar', l10n.audioReciterBasfar),
      Reciter('192/ar.hanirifai', l10n.audioReciterRifai),
      // teaching recitations (slow, clear; good for children and talqeen)
      Reciter('everyayah:Husary_Muallim_128kbps', l10n.audioReciterHusaryTeacher,
          forKids: true),
      Reciter('everyayah:Minshawy_Teacher_128kbps', l10n.audioReciterMinshawiKids,
          forKids: true),
      Reciter('everyayah:Ayman_Sowaid_64kbps', l10n.audioReciterSowaid,
          forKids: true),
    ];

final _suras = <int, Sura>{};

/// Caches sura names for [verseTitle] (non-Arabic UI shows transliterations).
Future<void> loadSuraTitles() async {
  if (_suras.isEmpty) {
    for (final s in await DBHelper.getSuras()) {
      _suras[s.number] = s;
    }
  }
}

/// "Sura - Ayah N" in the UI language.
String verseTitle(Verse v, [String? suraName]) {
  final s = _suras[v.sura];
  final name = AppSettings.instance.isArabic
      ? v.suraName ?? suraName
      : s == null
          ? null
          : suraTitle(s);
  return l10n.audioVerseTitle(
      name ?? l10n.audioSuraNumber('${v.sura}'), '${v.ayaNumber}');
}

/// quran.com recitation ids for reciters that have word timings.
const _qdcIds = {
  '128/ar.alafasy': 7,
  '192/ar.abdulbasitmurattal': 2,
  '128/ar.husary': 6,
  'everyayah:Husary_Muallim_128kbps': 12,
  '128/ar.minshawi': 9,
  '64/ar.minshawimujawwad': 8,
  '192/ar.abdurrahmaansudais': 3,
  '64/ar.saoodshuraym': 10,
  '128/ar.shaatree': 4,
  '192/ar.hanirifai': 5,
};

/// Audio url + word segments ([_, wordPos, startMs, endMs]) for one verse.
class VerseTiming {
  final String url;
  final List<List<int>> segments;
  VerseTiming(this.url, this.segments);

  /// Last word that has started by [ms]; holds through the gaps between
  /// words so the highlight doesn't flicker.
  int? wordAt(int ms) {
    int? word;
    for (final s in segments) {
      if (s.length >= 4 && ms >= s[2]) word = s[1];
    }
    return word;
  }
}

/// A play that failed (offline, server down), for the screen to show with a
/// retry button.
class PlayerFailure {
  final String message;
  final Future<void> Function() retry;
  const PlayerFailure(this.message, this.retry);
}

/// The app's only audio player (just_audio_background allows one).
/// A queue is a list of verses; "repeat each ayah N times" is done by
/// putting each verse N times in the playlist, "repeat range" by LoopMode.all.
class QuranPlayer {
  QuranPlayer._() {
    player.playerStateStream.listen(ListenTime.onState);
  }
  static final instance = QuranPlayer._();

  final player = AudioPlayer();

  final _failures = StreamController<PlayerFailure>.broadcast();
  DateTime _lastFailure = DateTime(0);

  /// Failed plays. A load error can surface both from the load call and on
  /// the player's event stream, so repeats within 2s are dropped.
  Stream<PlayerFailure> get failures => _failures.stream;

  void _fail(String message, Future<void> Function() retry) {
    final now = DateTime.now();
    if (now.difference(_lastFailure) < const Duration(seconds: 2)) return;
    _lastFailure = now;
    _failures.add(PlayerFailure(message, retry));
  }

  List<Verse> _queue = [];
  String? _suraName;
  int _repeatEach = 1;

  String reciterId = reciters.first.id;
  double speed = 1.0;
  int repeatEach = 1; // applied on next play()
  bool loopRange = false;

  /// The verse currently playing (null when idle, done, or on a word clip).
  late final Stream<Verse?> currentVerse = _currentVerse();

  Stream<Verse?> _currentVerse() {
    final out = StreamController<Verse?>.broadcast();
    Verse? last;
    var lastSet = false;
    void push() {
      final st = player.processingState;
      final v = (st == ProcessingState.idle || st == ProcessingState.completed)
          ? null
          : current;
      if (lastSet && v?.id == last?.id) return;
      lastSet = true;
      last = v;
      out.add(v);
    }

    player.currentIndexStream.listen((_) => push());
    player.processingStateStream.listen((_) => push());
    return out.stream;
  }

  /// Queue index [play] is loading. Until the load finishes,
  /// player.currentIndex still points into the previous source (often a word
  /// clip at 0), which would report the sura's first ayah as playing.
  int? _starting;

  Verse? get current {
    if (_queue.isEmpty) return null;
    final s = _starting;
    if (s != null) return _queue[s.clamp(0, _queue.length - 1)];
    final i = player.currentIndex;
    if (i == null) return null;
    return _queue[(i ~/ _repeatEach).clamp(0, _queue.length - 1)];
  }

  /// verseId -> timing, for the current reciter's loaded suras.
  final Map<int, VerseTiming> _timing = {};
  String? _timingReciter;

  bool get hasWordTiming => _qdcIds.containsKey(reciterId);

  /// 1-based position of the word being recited, or null.
  late final Stream<int?> currentWord = player.positionStream
      .map((pos) => _timing[current?.id]?.wordAt(pos.inMilliseconds))
      .distinct()
      .asBroadcastStream();

  Future<void> _loadTiming(List<Verse> verses) async {
    final rec = _qdcIds[reciterId];
    if (_timingReciter != reciterId) {
      _timing.clear();
      _timingReciter = reciterId;
    }
    if (rec == null) return;
    final suras = verses.map((v) => v.sura).toSet();
    for (final sura in suras) {
      if (verses.any((v) => v.sura == sura && !_timing.containsKey(v.id))) {
        try {
          final files = await _fetchChapter(rec, sura);
          final idByKey = {
            for (final v in verses.where((v) => v.sura == sura))
              '${v.sura}:${v.ayaNumber}': v.id
          };
          for (final f in files) {
            final id = idByKey[f['verse_key']];
            if (id == null) continue;
            _timing[id] = VerseTiming(
              _absUrl(f['url'] as String),
              [
                for (final seg in (f['segments'] as List? ?? []))
                  // some recitations send numbers as strings
                  [for (final n in seg as List) num.parse('$n').toInt()]
              ],
            );
          }
        } catch (_) {
          // offline/API down: fall back to plain audio without word timing
        }
      }
    }
  }

  static String _absUrl(String u) => u.startsWith('http')
      ? u
      : u.startsWith('//')
          ? 'https:$u'
          : 'https://verses.quran.com/$u';

  Future<List> _fetchChapter(int rec, int sura) async {
    final db = await DBHelper.database;
    final hit = await db.query('audio_timing',
        where: 'recitation = ? AND sura = ?', whereArgs: [rec, sura]);
    if (hit.isNotEmpty) return jsonDecode(hit.first['json'] as String);

    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final req = await client.getUrl(Uri.parse(
          'https://api.quran.com/api/v4/recitations/$rec/by_chapter/$sura?fields=segments&per_page=300'));
      final res = await req.close();
      if (res.statusCode != 200) throw HttpException('${res.statusCode}');
      final files =
          jsonDecode(await res.transform(utf8.decoder).join())['audio_files']
              as List;
      await db.insert('audio_timing',
          {'recitation': rec, 'sura': sura, 'json': jsonEncode(files)});
      return files;
    } finally {
      client.close();
    }
  }

  List<Verse> get queue => _queue;
  String? get suraName => _suraName;

  Future<void> loadPrefs() async {
    final p = await SharedPreferences.getInstance();
    reciterId = p.getString('reciter') ?? reciterId;
    speed = p.getDouble('play_speed') ?? 1.0;
    repeatEach = p.getInt('repeat_each') ?? 1;
    loopRange = p.getBool('loop_range') ?? false;
  }

  Future<void> _savePrefs() async {
    final p = await SharedPreferences.getInstance();
    await p.setString('reciter', reciterId);
    await p.setDouble('play_speed', speed);
    await p.setInt('repeat_each', repeatEach);
    await p.setBool('loop_range', loopRange);
  }

  String _remoteUrl(Verse v) {
    final timed = _timing[v.id]?.url;
    if (timed != null) return timed;
    if (reciterId.startsWith('everyayah:')) {
      String pad(int n) => n.toString().padLeft(3, '0');
      return 'https://everyayah.com/data/${reciterId.substring(10)}/'
          '${pad(v.sura)}${pad(v.ayaNumber ?? 0)}.mp3';
    }
    return 'https://cdn.islamic.network/quran/audio/$reciterId/${v.id}.mp3';
  }

  /// Same urls playback would stream, so downloads keep word timings aligned.
  Future<List<String>> remoteUrls(List<Verse> verses) async {
    await _loadTiming(verses);
    return verses.map(_remoteUrl).toList();
  }

  AudioSource _sourceFor(Verse v, MediaItem tag) {
    final local = AudioDownloads.instance.localFile(reciterId, v.id);
    return local != null
        ? AudioSource.file(local.path, tag: tag)
        : AudioSource.uri(Uri.parse(_remoteUrl(v)), tag: tag);
  }

  String get reciterName => reciters
      .firstWhere((r) => r.id == reciterId, orElse: () => reciters[0])
      .name;

  /// [once]: ignore the listener's repeat/loop settings (used by talqeen,
  /// which drives its own repetition).
  Future<void> play(List<Verse> verses,
      {int start = 0, String? suraName, bool once = false}) async {
    if (verses.isEmpty) return;
    await _loadTiming(verses);
    await loadSuraTitles();
    _queue = verses;
    _suraName = suraName;
    _repeatEach = once ? 1 : repeatEach;
    final sources = <AudioSource>[
      for (final v in verses)
        for (var r = 0; r < _repeatEach; r++)
          _sourceFor(
            v,
            MediaItem(
              id: '${v.id}-$r',
              album: reciterName,
              title: verseTitle(v, suraName),
              artist: reciterName,
            ),
          ),
    ];
    final load = ++_loads;
    _starting = start;
    try {
      // Drop whatever is still loading first (usually a word clip): if its
      // server is unreachable, its error would otherwise land on this load
      // and the recitation would never start.
      await player.stop();
      await player.setAudioSources(sources, initialIndex: start * _repeatEach);
      await player.setLoopMode(loopRange && !once ? LoopMode.all : LoopMode.off);
      await player.setSpeed(speed);
    } catch (e) {
      // offline: leave the player idle. If a newer play/clip/stop replaced
      // this load, the queue is theirs now and there is nothing to report.
      if (load == _loads) {
        _queue = [];
        _fail(l10n.audioPlayFailed,
            () => play(verses, start: start, suraName: suraName, once: once));
      }
      return;
    } finally {
      if (load == _loads) _starting = null;
    }
    if (load == _loads) player.play(); // not stopped or replaced meanwhile
  }

  int _loads = 0; // bumped by every play/clip so a stale load can tell

  /// One-off clip (word pronunciation); replaces any queue.
  Future<void> playClip(String url, {String title = ''}) async {
    final load = ++_loads;
    _starting = null;
    _queue = [];
    try {
      await player.setAudioSource(AudioSource.uri(Uri.parse(url),
          tag: MediaItem(id: url, title: title)));
      await player.setLoopMode(LoopMode.off);
    } catch (_) {
      // word audio unreachable; stay quiet if another play replaced it
      if (load == _loads) {
        _fail(l10n.audioClipFailed,
            () => playClip(url, title: title));
      }
      return;
    }
    if (load == _loads) player.play();
  }

  Future<void> stop() async {
    _loads++;
    _starting = null;
    _queue = [];
    await player.stop();
  }

  Future<void> next() async {
    final i = player.currentIndex;
    if (i == null) return;
    final target = (i ~/ _repeatEach + 1) * _repeatEach;
    if (target < (player.sequence.length)) {
      await player.seek(Duration.zero, index: target);
    }
  }

  Future<void> previous() async {
    final i = player.currentIndex;
    if (i == null) return;
    final target = ((i ~/ _repeatEach) - 1) * _repeatEach;
    await player.seek(Duration.zero, index: target < 0 ? 0 : target);
  }

  Future<void> setSpeed(double s) async {
    speed = s;
    await player.setSpeed(s);
    await _savePrefs();
  }

  Future<void> setLoopRange(bool on) async {
    loopRange = on;
    await player.setLoopMode(on ? LoopMode.all : LoopMode.off);
    await _savePrefs();
  }

  /// Takes effect immediately by rebuilding the queue at the current verse.
  Future<void> setRepeatEach(int n) async {
    repeatEach = n;
    await _savePrefs();
    await _restartAtCurrent();
  }

  Future<void> setReciter(String id) async {
    reciterId = id;
    await _savePrefs();
    await _restartAtCurrent();
  }

  Future<void> _restartAtCurrent() async {
    final cur = current;
    if (cur == null || !player.playing) return;
    await play(_queue, start: _queue.indexOf(cur), suraName: _suraName);
  }

  /// Log played verses for stats, and report ayahs that fail to load
  /// mid-queue. Call once at startup.
  void startLogging() {
    player.playbackEventStream.listen((_) {}, onError: (Object e, _) {
      // during play() the load error is reported there
      if (_starting != null || _queue.isEmpty) return;
      final q = _queue, name = _suraName, at = current;
      final i = at == null ? 0 : q.indexOf(at);
      _fail(l10n.audioAyahLoadFailed,
          () => play(q, start: i < 0 ? 0 : i, suraName: name));
    });
    currentVerse.listen((v) {
      if (v != null) DBHelper.logVerses([v.id], onScreen: false);
    });
  }
}
