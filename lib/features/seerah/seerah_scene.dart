import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/seerah/seerah_data.dart';
import 'package:untitled/features/seerah/seerah_ui.dart';

/// What an event's illustration shows. Places and things only: never a
/// prophet, a companion, or any person.
enum Scene { desert, kaaba, cave, sea, madinah, night, camp }

Scene sceneOf(SeerahEvent e) {
  final t = '${e.title} ${e.place ?? ''}';
  bool has(List<String> ws) => ws.any(t.contains);
  if (has(['غار', 'حراء', 'الوحي'])) return Scene.cave;
  if (has(['الحبشة', 'النجاشي', 'جعفر', 'السفينة'])) return Scene.sea;
  if (has(['الإسراء', 'القمر', 'الجن', 'العقبة', 'مكر'])) return Scene.night;
  if (e.kind != EventKind.event) return Scene.camp;
  if (has(['المسجد', 'قباء', 'الأذان', 'القبلة', 'المدينة', 'المؤاخاة', 'الأنصار'])) {
    return Scene.madinah;
  }
  if (has(['الكعبة', 'مكة', 'الصفا', 'قريش', 'المولد', 'أسلم', 'إسلام'])) return Scene.kaaba;
  return Scene.desert;
}

/// A flat illustration whose sky moves from dawn to dusk as the story
/// goes on ([t] 0..1); night scenes keep their stars.
class ScenePainter extends CustomPainter {
  final Scene scene;
  final double t;
  ScenePainter(this.scene, this.t);

  static const _dawn = [Color(0xFFFFE3B3), Color(0xFFFFF4DC)];
  static const _noon = [Color(0xFFBFE3EC), Color(0xFFFBF5E8)];
  static const _dusk = [Color(0xFFF6B48B), Color(0xFFFCE3C4)];
  static const _night = [Color(0xFF14243A), Color(0xFF2B3A55)];
  static const _trunk = Color(0xFF6B5136);
  static const _leaf = Color(0xFF2F6B52);

  @override
  void paint(Canvas c, Size s) {
    final dark = AppSettings.instance.isDark || scene == Scene.night;
    final sky = dark
        ? _night
        : [
            for (var i = 0; i < 2; i++)
              t < .5
                  ? Color.lerp(_dawn[i], _noon[i], t * 2)!
                  : Color.lerp(_noon[i], _dusk[i], (t - .5) * 2)!,
          ];
    final r = Offset.zero & s;
    c.drawRect(
        r,
        Paint()
          ..shader = LinearGradient(
                  begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: sky)
              .createShader(r));

    // sun arcs across the sky; at night a crescent and stars
    if (dark) {
      final star = Paint()..color = Colors.white.withOpacity(.8);
      final rnd = math.Random(scene.index + 7);
      for (var i = 0; i < 28; i++) {
        c.drawCircle(Offset(rnd.nextDouble() * s.width, rnd.nextDouble() * s.height * .55),
            rnd.nextDouble() * 1.4 + .4, star);
      }
      final m = Offset(s.width * .22, s.height * .28);
      c.saveLayer(r, Paint());
      c.drawCircle(m, 20, Paint()..color = const Color(0xFFFFE9A8));
      c.drawCircle(m + const Offset(9, -5), 18, Paint()..blendMode = BlendMode.clear);
      c.restore();
    } else {
      final sx = s.width * (.85 - .7 * t);
      final sy = s.height * (.42 - math.sin(t * math.pi) * .22);
      c.drawCircle(Offset(sx, sy), 34, Paint()..color = SC.amber.withOpacity(.18));
      c.drawCircle(Offset(sx, sy), 22, Paint()..color = SC.amber.withOpacity(.9));
    }

    final far = dark ? const Color(0xFF2E3440) : const Color(0xFFEAD3A8);
    final near = dark ? const Color(0xFF3A3528) : const Color(0xFFDDBF8A);
    c.drawPath(_hill(s, s.height * .66, 12, 1), Paint()..color = far);

    switch (scene) {
      case Scene.cave:
        final m = Path()
          ..moveTo(s.width * .30, s.height * .8)
          ..lineTo(s.width * .52, s.height * .22)
          ..lineTo(s.width * .60, s.height * .30)
          ..lineTo(s.width * .82, s.height * .8)
          ..close();
        c.drawPath(m, Paint()..color = dark ? const Color(0xFF4A4232) : const Color(0xFFB08D5E));
        c.drawPath(
            Path()
              ..addArc(Rect.fromCenter(center: Offset(s.width * .55, s.height * .52), width: 26, height: 30),
                  math.pi, math.pi)
              ..lineTo(s.width * .55 + 13, s.height * .58)
              ..lineTo(s.width * .55 - 13, s.height * .58)
              ..close(),
            Paint()..color = const Color(0xFF2A2018));
        // a little light from the cave
        c.drawCircle(Offset(s.width * .55, s.height * .53), 4, Paint()..color = SC.amber.withOpacity(.7));
      case Scene.sea:
        final sea = Paint()..color = dark ? const Color(0xFF1F3A4D) : const Color(0xFF7FB8C9);
        c.drawRect(Rect.fromLTWH(0, s.height * .62, s.width, s.height), sea);
        final wave = Paint()
          ..color = Colors.white.withOpacity(.6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2;
        for (var y = s.height * .70; y < s.height; y += 14) {
          c.drawPath(_hill(s, y, 3, y), wave);
        }
        final bx = s.width * (.35 + .3 * t), by = s.height * .66;
        c.drawPath(
            Path()
              ..moveTo(bx - 34, by)
              ..lineTo(bx + 34, by)
              ..lineTo(bx + 24, by + 14)
              ..lineTo(bx - 24, by + 14)
              ..close(),
            Paint()..color = _trunk);
        c.drawLine(Offset(bx, by), Offset(bx, by - 46), Paint()..color = _trunk..strokeWidth = 3);
        c.drawPath(
            Path()
              ..moveTo(bx + 2, by - 44)
              ..lineTo(bx + 30, by - 8)
              ..lineTo(bx + 2, by - 8)
              ..close(),
            Paint()..color = const Color(0xFFFBF5E8));
      case Scene.kaaba:
        final k = Rect.fromCenter(center: Offset(s.width * .5, s.height * .66), width: 74, height: 70);
        c.drawRect(k, Paint()..color = const Color(0xFF1E1E1E));
        c.drawRect(Rect.fromLTWH(k.left, k.top + 14, k.width, 8), Paint()..color = const Color(0xFFD4A537));
        c.drawRect(Rect.fromLTWH(k.left + 14, k.bottom - 34, 14, 26), Paint()..color = const Color(0xFFD4A537));
        _palm(c, s.width * .14, s.height * .82, 1.1);
        _palm(c, s.width * .86, s.height * .84, .9);
      case Scene.madinah:
        // a low house of mud and palm trunks among the palms
        final h = Rect.fromCenter(center: Offset(s.width * .5, s.height * .7), width: 120, height: 44);
        c.drawRect(h, Paint()..color = dark ? const Color(0xFF6B5A41) : const Color(0xFFCFA874));
        c.drawRect(Rect.fromLTWH(h.left - 6, h.top - 6, h.width + 12, 8), Paint()..color = _trunk);
        for (var i = 0; i < 4; i++) {
          c.drawRRect(
              RRect.fromRectAndCorners(Rect.fromLTWH(h.left + 12 + i * 27, h.top + 12, 16, 32),
                  topLeft: const Radius.circular(8), topRight: const Radius.circular(8)),
              Paint()..color = const Color(0xFF5B4630));
        }
        _palm(c, s.width * .12, s.height * .82, 1.2);
        _palm(c, s.width * .22, s.height * .86, .9);
        _palm(c, s.width * .86, s.height * .82, 1.1);
      case Scene.camp:
        final tent = Paint()..color = dark ? const Color(0xFFCDBB95) : const Color(0xFFF7EEDB);
        final edge = Paint()
          ..color = _trunk
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2;
        for (final (x, k) in [(.30, 1.0), (.50, 1.25), (.70, .9)]) {
          final p = Path()
            ..moveTo(s.width * x - 34 * k, s.height * .8)
            ..lineTo(s.width * x, s.height * .8 - 50 * k)
            ..lineTo(s.width * x + 34 * k, s.height * .8)
            ..close();
          c.drawPath(p, tent);
          c.drawPath(p, edge);
        }
        // a banner on its pole
        final px = s.width * .5, top = s.height * .8 - 92;
        c.drawLine(Offset(px, top), Offset(px, s.height * .8 - 62), Paint()..color = _trunk..strokeWidth = 3);
        c.drawRect(Rect.fromLTWH(px, top, 26, 16), Paint()..color = SC.teal);
        _palm(c, s.width * .9, s.height * .84, .9);
      case Scene.night:
        _palm(c, s.width * .78, s.height * .84, 1.1);
        _palm(c, s.width * .88, s.height * .86, .8);
      case Scene.desert:
        _palm(c, s.width * .2, s.height * .82, 1.2);
        _palm(c, s.width * .3, s.height * .86, .9);
        _palm(c, s.width * .78, s.height * .84, 1);
    }

    if (scene != Scene.sea) {
      c.drawPath(_hill(s, s.height * .84, 8, 3), Paint()..color = near);
    }
  }

  Path _hill(Size s, double y0, double amp, double ph) {
    final p = Path()..moveTo(0, s.height);
    for (var x = 0.0; x <= s.width; x += 8) {
      p.lineTo(x, y0 + math.sin(x / s.width * math.pi * 2 + ph) * amp);
    }
    return p
      ..lineTo(s.width, s.height)
      ..close();
  }

  void _palm(Canvas c, double x, double y, double k) {
    c.drawPath(
        Path()
          ..moveTo(x, y)
          ..quadraticBezierTo(x + 3 * k, y - 22 * k, x - 2 * k, y - 42 * k),
        Paint()
          ..color = _trunk
          ..strokeWidth = 4 * k
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke);
    for (final a in [-2.6, -2.0, -1.2, -0.5, 0.1]) {
      final tip = Offset(x - 2 * k + math.cos(a) * 26 * k, y - 42 * k + math.sin(a) * 14 * k + 8 * k);
      c.drawPath(
          Path()
            ..moveTo(x - 2 * k, y - 42 * k)
            ..quadraticBezierTo((x + tip.dx) / 2, y - 54 * k, tip.dx, tip.dy)
            ..quadraticBezierTo((x + tip.dx) / 2, y - 44 * k, x - 2 * k, y - 42 * k),
          Paint()..color = _leaf);
    }
  }

  @override
  bool shouldRepaint(ScenePainter o) => o.scene != scene || o.t != t;
}
