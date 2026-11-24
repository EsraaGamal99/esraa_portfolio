import 'package:flutter/material.dart';

/// Thin line-art branch used as a decorative accent (hero & contact).
class LeafPainter extends CustomPainter {
  final Color color;
  final bool mirror;

  const LeafPainter({required this.color, this.mirror = false});

  @override
  void paint(Canvas canvas, Size size) {
    if (mirror) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    final stem = Path()
      ..moveTo(size.width * .55, size.height)
      ..quadraticBezierTo(size.width * .15, size.height * .55, size.width * .5, 0);
    canvas.drawPath(stem, paint);

    final metric = stem.computeMetrics().first;
    const leafCount = 9;
    for (var i = 1; i <= leafCount; i++) {
      final d = metric.length * i / (leafCount + 1);
      final t = metric.getTangentForOffset(d)!;
      final leafLen = 34.0 + (leafCount - i) * 3.0;
      for (final side in [-1, 1]) {
        canvas.save();
        canvas.translate(t.position.dx, t.position.dy);
        canvas.rotate(t.angle + side * 0.9);
        final leaf = Path()
          ..moveTo(0, 0)
          ..quadraticBezierTo(leafLen * .3, -leafLen * .32, leafLen, 0)
          ..quadraticBezierTo(leafLen * .3, leafLen * .32, 0, 0);
        canvas.drawPath(leaf, paint);
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(covariant LeafPainter old) =>
      old.color != color || old.mirror != mirror;
}
