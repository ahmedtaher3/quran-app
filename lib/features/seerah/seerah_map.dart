import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/seerah/seerah_data.dart';
import 'package:untitled/features/seerah/seerah_ui.dart';
import 'package:untitled/features/seerah/seerah_views.dart';

// Western Arabia, simplified, (lon, lat). Shapes only: places are drawn from
// the events' own coordinates.
const List<(double, double)> _arabia = [
  (35.0, 29.55), (34.9, 29.3), (34.7, 28.7), (34.57, 28.05), (35.2, 28.05),
  (35.69, 27.35), (36.2, 26.7), (36.45, 26.23), (36.9, 25.5), (37.25, 25.0),
  (37.5, 24.35), (38.06, 24.09), (38.45, 23.75), (38.8, 23.35), (39.03, 22.8),
  (39.1, 22.2), (39.15, 21.5), (39.3, 20.9), (39.6, 20.4), (40.27, 20.15),
  (40.7, 19.7), (41.07, 19.13), (41.4, 18.6), (42.0, 17.5), (44.0, 17.0), (46.0, 20.0),
  (46.0, 33.5), (36.0, 33.5), (35.3, 32.5), (34.9, 31)
];
const List<(double, double)> _africa = [
  (32.5, 30.0), (32.6, 29.6), (33.2, 28.4), (33.8, 27.2), (34.3, 26.1),
  (35.5, 24.0), (35.6, 23.1), (36.9, 22.0), (37.3, 21.0), (37.2, 19.6),
  (37.5, 18.6), (38.6, 18.0), (30.0, 18.0), (30.0, 30.0)
];
const List<(double, double)> _sinai = [
  (34.9, 29.5), (34.45, 28.2), (34.3, 27.75), (33.6, 28.2), (33.1, 28.8),
  (32.6, 29.9), (32.6, 31.2), (34.3, 31.3)
];
const _towns = {
  'مكة': (39.83, 21.42),
  'المدينة': (39.61, 24.47),
};

/// Equirectangular projection of a lon/lat box onto the canvas.
class _Proj {
  final double lon0, lat1, k;
  _Proj(Size s, {double lon0 = 34.2, double lon1 = 41.6, double lat0 = 20.6})
      : lon0 = lon0,
        k = s.width / ((lon1 - lon0) * math.cos(24.5 * math.pi / 180)),
        lat1 = lat0 + s.height / (s.width / ((lon1 - lon0) * math.cos(24.5 * math.pi / 180)));
  Offset call(double lon, double lat) =>
      Offset((lon - lon0) * k * math.cos(24.5 * math.pi / 180), (lat1 - lat) * k);
  Path poly(List<(double, double)> pts) {
    final p = Path()..moveTo(call(pts[0].$1, pts[0].$2).dx, call(pts[0].$1, pts[0].$2).dy);
    for (final (x, y) in pts.skip(1)) {
      final o = call(x, y);
      p.lineTo(o.dx, o.dy);
    }
    return p..close();
  }
}

class _MapPainter extends CustomPainter {
  final List<SeerahEvent> events;
  final SeerahEvent? selected;
  final bool small;
  _MapPainter(this.events, this.selected, {this.small = false});

  @override
  void paint(Canvas c, Size s) {
    final pr = small
        ? _Proj(s, lon0: 37.6, lon1: 41.2, lat0: 20.9)
        : _Proj(s);
    c.drawRect(Offset.zero & s, Paint()..color = SC.sea);
    c.drawPath(pr.poly(_africa), Paint()..color = SC.landFar);
    c.drawPath(pr.poly(_sinai), Paint()..color = SC.landFar);
    c.drawPath(pr.poly(_arabia), Paint()..color = SC.land);
    c.drawPath(
        pr.poly(_arabia),
        Paint()
          ..color = SC.sandLine
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5);
    // the Hijra, Makkah → Madinah, dashed along the coast road
    final route = [(39.83, 21.42), (39.5, 22.2), (39.2, 23.0), (39.35, 23.9), (39.61, 24.47)];
    for (var i = 0; i < route.length - 1; i++) {
      final a = pr(route[i].$1, route[i].$2), b = pr(route[i + 1].$1, route[i + 1].$2);
      final n = ((b - a).distance / 8).floor();
      for (var j = 0; j < n; j += 2) {
        c.drawLine(Offset.lerp(a, b, j / n)!, Offset.lerp(a, b, (j + 1) / n)!,
            Paint()
              ..color = SC.teal.withOpacity(.55)
              ..strokeWidth = 2.5
              ..strokeCap = StrokeCap.round);
      }
    }
    for (final (name, (lon, lat)) in _towns.entries.map((e) => (e.key, e.value))) {
      final o = pr(lon, lat);
      c.drawCircle(o, small ? 5 : 7, Paint()..color = SC.ink);
      _label(c, name, o + Offset(0, small ? 14 : 18), bold: true, size: small ? 12 : 14);
    }
    final seen = <String>{};
    for (final e in events) {
      if (e.lat == null || !seen.add('${e.lat},${e.lon}')) continue;
      final o = pr(e.lon!, e.lat!);
      final sel = selected != null && selected!.lat == e.lat && selected!.lon == e.lon;
      c.drawCircle(o, sel ? 11 : 6, Paint()..color = sel ? SC.amber : SC.teal);
      c.drawCircle(
          o,
          sel ? 11 : 6,
          Paint()
            ..color = Colors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2);
      // a long place («من المسجد الحرام إلى…») stays in the card, not on the map
      if (sel && e.place != null && e.place!.length <= 18 && !_towns.containsKey(e.place)) {
        _label(c, e.place!, o - const Offset(0, 22), bold: true, size: small ? 13 : 15);
      }
    }
  }

  void _label(Canvas c, String t, Offset at, {bool bold = false, double size = 13}) {
    final tp = TextPainter(
        text: TextSpan(
            text: t,
            style: TextStyle(
                fontFamily: 'Nabi',
                fontSize: size,
                fontWeight: bold ? FontWeight.bold : FontWeight.normal,
                color: SC.ink,
                shadows: [Shadow(color: SC.land, blurRadius: 4), Shadow(color: SC.land, blurRadius: 8)])),
        textDirection: TextDirection.rtl)
      ..layout();
    tp.paint(c, at - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(_MapPainter o) => o.selected != selected || o.events != events;
}

/// Small map of one event's place, for the details tab.
class MiniMap extends StatelessWidget {
  final SeerahEvent e;
  const MiniMap(this.e, {super.key});
  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          height: 170,
          child: CustomPaint(
              painter: _MapPainter([e], e, small: e.lat! < 25.5 && e.lat! > 20.9 && e.lon! > 37.6)),
        ),
      );
}

/// Events grouped by where they happened: one pin per place.
class SeerahPlace {
  final String name;
  final double lat, lon;
  final List<SeerahEvent> events;
  SeerahPlace(this.name, this.lat, this.lon, this.events);
}

/// The short name a pin shows: «غار حراء، جبل بأعلى مكة» -> «غار حراء».
String shortPlace(SeerahEvent e) {
  final p = (e.place ?? e.title).split(RegExp(r'[،,(:·]|ثم| إلى ')).first.trim();
  return p.length <= 16 ? p : '${p.substring(0, 15)}…';
}

/// Greedy grouping within ~9 km: Makkah, Mina, Hira and Thawr are one pin,
/// as are Madinah, Quba and Uhud; their events list under it.
// ponytail: O(n·places) over ~80 events; fine until the library is bigger
List<SeerahPlace> groupPlaces(List<SeerahEvent> events) {
  final out = <SeerahPlace>[];
  for (final e in events.where((e) => e.lat != null)) {
    final near = out.where((p) =>
        (p.lat - e.lat!).abs() < .08 && (p.lon - e.lon!).abs() < .08);
    if (near.isNotEmpty) {
      near.first.events.add(e);
    } else {
      out.add(SeerahPlace('', e.lat!, e.lon!, [e]));
    }
  }
  // name each pin after its most frequent short name, towns first
  return [
    for (final p in out)
      SeerahPlace(
          _towns.entries
                  .where((t) =>
                      (t.value.$2 - p.lat).abs() < .08 &&
                      (t.value.$1 - p.lon).abs() < .08)
                  .map((t) => t.key)
                  .firstOrNull ??
              _mostCommon(p.events.map(shortPlace)),
          p.lat,
          p.lon,
          p.events)
  ];
}

String _mostCommon(Iterable<String> xs) {
  final n = <String, int>{};
  for (final x in xs) {
    n[x] = (n[x] ?? 0) + 1;
  }
  return (n.entries.toList()..sort((a, b) => b.value - a.value)).first.key;
}

class _PlacesPainter extends CustomPainter {
  final List<SeerahPlace> places;
  final SeerahPlace? selected;
  /// Pinch zoom: pins and labels keep their size on screen.
  final double zoom;
  _PlacesPainter(this.places, this.selected, this.zoom);

  @override
  void paint(Canvas c, Size s) {
    final pr = _Proj(s);
    c.drawRect(Offset.zero & s, Paint()..color = SC.sea);
    c.drawPath(pr.poly(_africa), Paint()..color = SC.landFar);
    c.drawPath(pr.poly(_sinai), Paint()..color = SC.landFar);
    c.drawPath(pr.poly(_arabia), Paint()..color = SC.land);
    c.drawPath(
        pr.poly(_arabia),
        Paint()
          ..color = SC.sandLine
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5);
    // the Hijra road, Makkah -> Madinah
    final route = [(39.83, 21.42), (39.5, 22.2), (39.2, 23.0), (39.35, 23.9), (39.61, 24.47)];
    for (var i = 0; i < route.length - 1; i++) {
      final a = pr(route[i].$1, route[i].$2), b = pr(route[i + 1].$1, route[i + 1].$2);
      final n = ((b - a).distance / 8).floor();
      for (var j = 0; j < n; j += 2) {
        c.drawLine(Offset.lerp(a, b, j / n)!, Offset.lerp(a, b, (j + 1) / n)!,
            Paint()
              ..color = SC.teal.withOpacity(.4)
              ..strokeWidth = 2
              ..strokeCap = StrokeCap.round);
      }
    }
    // labels: selected first, then busiest places; one that would overlap
    // a drawn label is skipped (zoom in to see it)
    final taken = <Rect>[];
    final byWeight = [
      if (selected != null) selected!,
      ...places.where((p) => p != selected).toList()
        ..sort((a, b) => b.events.length - a.events.length),
    ];
    final labels = <SeerahPlace, Rect>{};
    for (final p in byWeight) {
      final o = pr(p.lon, p.lat);
      final r = _r(p) / zoom;
      final w = (p.name.length * 7.0 + 8) / zoom, h = 18 / zoom;
      final rect = Rect.fromCenter(center: o + Offset(0, r + 11 / zoom), width: w, height: h);
      if (taken.any((t) => t.overlaps(rect))) continue;
      taken.add(rect);
      labels[p] = rect;
    }
    // the selected pin last, so it sits on top
    for (final p in [...places.where((p) => p != selected), if (selected != null) selected!]) {
      final o = pr(p.lon, p.lat);
      final sel = p == selected;
      final r = _r(p) / zoom;
      c.drawCircle(o, r + 2 / zoom, Paint()..color = Colors.white);
      c.drawCircle(o, r, Paint()..color = sel ? SC.amber : SC.teal);
      final n = TextPainter(
          text: TextSpan(
              text: arDigits(p.events.length),
              style: TextStyle(
                  fontFamily: 'Nabi',
                  fontSize: (sel ? 14 : 11) / zoom,
                  fontWeight: FontWeight.bold,
                  color: sel ? SC.onAmber : Colors.white)),
          textDirection: TextDirection.rtl)
        ..layout();
      n.paint(c, o - Offset(n.width / 2, n.height / 2));
      if (labels.containsKey(p)) {
        _label(c, p.name, labels[p]!.center, bold: sel, size: (sel ? 15 : 12.5) / zoom);
      }
    }
  }

  double _r(SeerahPlace p) =>
      p == selected ? 17.0 : 10.0 + math.min(p.events.length, 12) * .6;

  void _label(Canvas c, String t, Offset at, {bool bold = false, double size = 13}) {
    final tp = TextPainter(
        text: TextSpan(
            text: t,
            style: TextStyle(
                fontFamily: 'Nabi',
                fontSize: size,
                fontWeight: bold ? FontWeight.bold : FontWeight.w600,
                color: SC.ink,
                shadows: [Shadow(color: SC.land, blurRadius: 4 / zoom), Shadow(color: SC.land, blurRadius: 8 / zoom)])),
        textDirection: TextDirection.rtl)
      ..layout();
    tp.paint(c, at - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(_PlacesPainter o) =>
      o.selected != selected || o.places != places || o.zoom != zoom;
}

/// «أماكن السيرة»: where things happened. The path is "when"; this is
/// "where": tap a place, its events list below.
class SeerahMapView extends StatefulWidget {
  final Seerah s;
  final SeerahEvent? initial;
  const SeerahMapView(this.s, {super.key, this.initial});
  @override
  State<SeerahMapView> createState() => _SeerahMapViewState();
}

class _SeerahMapViewState extends State<SeerahMapView> {
  final zoom = TransformationController();
  late final places = groupPlaces(widget.s.ordered);

  @override
  void initState() {
    super.initState();
    zoom.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    zoom.dispose();
    super.dispose();
  }

  late SeerahPlace? sel = places
          .where((p) => p.events.contains(widget.initial))
          .firstOrNull ??
      places.firstOrNull;

  @override
  Widget build(BuildContext context) {
    final cur = sel;
    return SeerahRtl(
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(title: const Text('أماكن السيرة')),
        body: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text('اضغط على أي مكان لترى ما حدث فيه، وكبّر بإصبعين',
                style: TextStyle(fontSize: 14, color: AppColors.subtle)),
          ),
          Expanded(
            flex: 5,
            child: LayoutBuilder(builder: (context, box) {
              final k = zoom.value.getMaxScaleOnAxis();
              return ClipRect(
                child: InteractiveViewer(
                  transformationController: zoom,
                  maxScale: 8,
                  child: GestureDetector(
                    // in the map's own coordinates, whatever the zoom
                    onTapUp: (d) {
                      final pr = _Proj(box.biggest);
                      SeerahPlace? best;
                      var bd = math.pow(40 / k, 2).toDouble(); // within 40 px
                      for (final p in places) {
                        final dd = (pr(p.lon, p.lat) - d.localPosition).distanceSquared;
                        if (dd < bd) (best, bd) = (p, dd);
                      }
                      if (best != null) setState(() => sel = best);
                    },
                    child: CustomPaint(
                        size: box.biggest, painter: _PlacesPainter(places, cur, k)),
                  ),
                ),
              );
            }),
          ),
          Expanded(
            flex: 4,
            child: Material(
              color: AppColors.surface,
              child: cur == null
                  ? const SizedBox()
                  : ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 24), children: [
                      Row(children: [
                        const Icon(Icons.place_rounded, color: SC.amber),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(cur.name,
                              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                        ),
                        Text('${arDigits(cur.events.length)} ${cur.events.length > 10 || cur.events.length < 3 ? 'حدث' : 'أحداث'}',
                            style: TextStyle(color: AppColors.subtle)),
                      ]),
                      const SizedBox(height: 8),
                      for (final e in cur.events)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(e.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text(
                              [if (e.when != null) e.when!, widget.s.stages[e.stageIndex].title].join(' • ')),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => openEvent(context, widget.s, e),
                        ),
                    ]),
            ),
          ),
        ]),
      ),
    );
  }
}
