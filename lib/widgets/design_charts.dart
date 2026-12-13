import 'dart:math' as math;

import 'package:flutter/material.dart';

class LineChartPainter extends CustomPainter {
  LineChartPainter(this.color, {this.fill});
  final Color color;
  final Color? fill;
  @override
  void paint(Canvas canvas, Size size) {
    final pts = [
      Offset(0, size.height * .75),
      Offset(size.width * .12, size.height * .55),
      Offset(size.width * .21, size.height * .66),
      Offset(size.width * .32, size.height * .44),
      Offset(size.width * .42, size.height * .5),
      Offset(size.width * .52, size.height * .28),
      Offset(size.width * .63, size.height * .4),
      Offset(size.width * .75, size.height * .15),
      Offset(size.width * .85, size.height * .23),
      Offset(size.width, size.height * .04),
    ];
    final path = Path()..moveTo(pts[0].dx, pts[0].dy);
    for (final p in pts.skip(1)) path.lineTo(p.dx, p.dy);
    if (fill != null) {
      final area = Path.from(path)
        ..lineTo(size.width, size.height)
        ..lineTo(0, size.height)
        ..close();
      canvas.drawPath(area, Paint()..color = color.withValues(alpha: .13));
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    for (final p in pts.skip(1).take(8)) {
      canvas.drawCircle(p, 2, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(covariant LineChartPainter old) =>
      old.color != color || old.fill != fill;
}

class DialPainter extends CustomPainter {
  DialPainter(this.color);
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2 - 6;
    final p = Paint()
      ..color = color.withValues(alpha: .55)
      ..strokeWidth = 2;
    canvas.drawCircle(c, r, p..style = PaintingStyle.stroke);
    p.strokeWidth = 1;
    for (var i = 0; i < 48; i++) {
      final a = i * 3.14159 / 24;
      final inner = r - (i % 4 == 0 ? 10 : 5);
      canvas.drawLine(
        Offset(c.dx + inner * math.cos(a), c.dy + inner * math.sin(a)),
        Offset(c.dx + r * math.cos(a), c.dy + r * math.sin(a)),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(covariant DialPainter old) => old.color != color;
}
