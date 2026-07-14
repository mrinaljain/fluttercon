import 'dart:math' as math;

import 'package:flutter/material.dart';

class CaptainAmericaShield extends StatelessWidget {
  const CaptainAmericaShield({
    super.key,
    this.dimension = 300,
    this.showGloss = true,
  });

  final double dimension;
  final bool showGloss;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: dimension,
      child: CustomPaint(
        painter: CaptainAmericaShieldPainter(showGloss: showGloss),
      ),
    );
  }
}

class CaptainAmericaShieldPainter extends CustomPainter {
  const CaptainAmericaShieldPainter({
    this.showGloss = true,
  });

  final bool showGloss;

  // Logical SVG-like coordinate system.
  static const double _sourceSize = 512.0;
  static const Offset _center = Offset(256, 256);

  // Precise concentric-circle proportions.
  static const double _outerRadius = 256;
  static const double _whiteRadius = 200;
  static const double _innerRedRadius = 144;
  static const double _blueRadius = 88;

  // Base palette.
  static const Color _red = Color(0xFFF00000);
  static const Color _deepRed = Color(0xFFCC0000);
  static const Color _white = Color(0xFFFFFFFF);
  static const Color _softWhite = Color(0xFFF3F3F3);
  static const Color _steelGrey = Color(0xFFC9C9C9);
  static const Color _blue = Color(0xFF005B86);
  static const Color _deepBlue = Color(0xFF003E63);

  @override
  void paint(Canvas canvas, Size size) {
    final side = math.min(size.width, size.height);
    final dx = (size.width - side) / 2;
    final dy = (size.height - side) / 2;

    canvas.save();
    canvas.translate(dx, dy);
    canvas.scale(side / _sourceSize);

    _drawShield(canvas);

    canvas.restore();
  }

  void _drawShield(Canvas canvas) {
    final paint = Paint()
      ..isAntiAlias = true
      ..style = PaintingStyle.fill;

    final shieldClip = Path()
      ..addOval(Rect.fromCircle(center: _center, radius: _outerRadius));

    canvas.save();
    canvas.clipPath(shieldClip);

    _drawOuterRed(canvas, paint);
    _drawWhiteRing(canvas, paint);
    _drawInnerRed(canvas, paint);
    _drawBlueCenter(canvas, paint);

    if (showGloss) {
      _drawGloss(canvas, paint);
      _drawRimShadow(canvas, paint);
    }

    _drawStar(canvas, paint);

    canvas.restore();
  }

  void _drawOuterRed(Canvas canvas, Paint paint) {
    final rect = Rect.fromCircle(center: _center, radius: _outerRadius);

    paint.shader = const RadialGradient(
      center: Alignment(0.55, -0.62),
      radius: 1.15,
      colors: [
        Color(0xFFFF9BA3),
        _red,
        _red,
        _deepRed,
      ],
      stops: [0.0, 0.36, 0.72, 1.0],
    ).createShader(rect);

    canvas.drawCircle(_center, _outerRadius, paint);
    paint.shader = null;
  }

  void _drawWhiteRing(Canvas canvas, Paint paint) {
    final rect = Rect.fromCircle(center: _center, radius: _whiteRadius);

    paint.shader = const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [
        _white,
        _softWhite,
        _steelGrey,
        _white,
      ],
      stops: [0.0, 0.42, 0.76, 1.0],
    ).createShader(rect);

    canvas.drawCircle(_center, _whiteRadius, paint);
    paint.shader = null;
  }

  void _drawInnerRed(Canvas canvas, Paint paint) {
    final rect = Rect.fromCircle(center: _center, radius: _innerRedRadius);

    paint.shader = const RadialGradient(
      center: Alignment(-0.45, -0.55),
      radius: 1.05,
      colors: [
        Color(0xFFFFA0A7),
        Color(0xFFFF2020),
        _red,
        _deepRed,
      ],
      stops: [0.0, 0.30, 0.70, 1.0],
    ).createShader(rect);

    canvas.drawCircle(_center, _innerRedRadius, paint);
    paint.shader = null;
  }

  void _drawBlueCenter(Canvas canvas, Paint paint) {
    final rect = Rect.fromCircle(center: _center, radius: _blueRadius);

    paint.shader = const RadialGradient(
      center: Alignment(-0.38, -0.48),
      radius: 0.95,
      colors: [
        Color(0xFF75B7CE),
        _blue,
        _deepBlue,
      ],
      stops: [0.0, 0.55, 1.0],
    ).createShader(rect);

    canvas.drawCircle(_center, _blueRadius, paint);
    paint.shader = null;

    // Subtle dark circular edge, like the SVG preview.
    paint.shader = const RadialGradient(
      center: Alignment.center,
      radius: 1.0,
      colors: [
        Color(0x00000000),
        Color(0x00000000),
        Color(0x55000000),
      ],
      stops: [0.0, 0.72, 1.0],
    ).createShader(rect);

    canvas.drawCircle(_center, _blueRadius, paint);
    paint.shader = null;
  }

  void _drawGloss(Canvas canvas, Paint paint) {
    // Broad diagonal reflection across left-lower area.
    canvas.save();
    canvas.translate(120, 322);
    canvas.rotate(-0.55);

    final leftGloss = Rect.fromCenter(
      center: Offset.zero,
      width: 440,
      height: 82,
    );

    paint.shader = const RadialGradient(
      center: Alignment.center,
      radius: 0.72,
      colors: [
        Color(0xA8FFFFFF),
        Color(0x55FFFFFF),
        Color(0x00FFFFFF),
      ],
      stops: [0.0, 0.42, 1.0],
    ).createShader(leftGloss);

    canvas.drawOval(leftGloss, paint);
    canvas.restore();
    paint.shader = null;

    // Soft upper-right glass shine.
    final rect = Rect.fromLTWH(0, 0, _sourceSize, _sourceSize);

    paint.shader = const LinearGradient(
      begin: Alignment.topRight,
      end: Alignment.bottomLeft,
      colors: [
        Color(0x65FFFFFF),
        Color(0x18FFFFFF),
        Color(0x00FFFFFF),
      ],
      stops: [0.0, 0.38, 0.78],
    ).createShader(rect);

    canvas.drawCircle(_center, _outerRadius, paint);
    paint.shader = null;

    // Small reflection near the red/blue area.
    canvas.save();
    canvas.translate(225, 204);
    canvas.rotate(-0.28);

    final innerGloss = Rect.fromCenter(
      center: Offset.zero,
      width: 230,
      height: 58,
    );

    paint.shader = const RadialGradient(
      colors: [
        Color(0x78FFFFFF),
        Color(0x00FFFFFF),
      ],
      stops: [0.0, 1.0],
    ).createShader(innerGloss);

    canvas.drawOval(innerGloss, paint);
    canvas.restore();
    paint.shader = null;
  }

  void _drawRimShadow(Canvas canvas, Paint paint) {
    final rect = Rect.fromCircle(center: _center, radius: _outerRadius);

    paint.shader = const RadialGradient(
      center: Alignment.center,
      radius: 1.0,
      colors: [
        Color(0x00000000),
        Color(0x00000000),
        Color(0x30000000),
      ],
      stops: [0.0, 0.82, 1.0],
    ).createShader(rect);

    canvas.drawCircle(_center, _outerRadius, paint);
    paint.shader = null;
  }

  void _drawStar(Canvas canvas, Paint paint) {
    paint
      ..shader = null
      ..color = _white
      ..style = PaintingStyle.fill;

    final starPath = _createStarPath(
      center: _center,
      outerRadius: _blueRadius,
      innerRadius: _blueRadius * 0.38196601125,
    );

    canvas.drawPath(starPath, paint);
  }

  Path _createStarPath({
    required Offset center,
    required double outerRadius,
    required double innerRadius,
  }) {
    final path = Path();

    // Starts from top point, then alternates outer/inner points.
    const startAngle = -math.pi / 2;
    const step = math.pi / 5;

    for (int i = 0; i < 10; i++) {
      final radius = i.isEven ? outerRadius : innerRadius;
      final angle = startAngle + step * i;

      final point = Offset(
        center.dx + math.cos(angle) * radius,
        center.dy + math.sin(angle) * radius,
      );

      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }

    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant CaptainAmericaShieldPainter oldDelegate) {
    return oldDelegate.showGloss != showGloss;
  }
}

