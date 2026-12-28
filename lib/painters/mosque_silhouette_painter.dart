import 'package:flutter/material.dart';

class MosqueSilhouettePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0A2E24).withOpacity(0.7)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height);

    double x = 0;
    final w = size.width;

    path.lineTo(x, size.height * 0.65);
    path.lineTo(x + w * 0.04, size.height * 0.65);
    path.lineTo(x + w * 0.04, size.height * 0.5);
    path.lineTo(x + w * 0.06, size.height * 0.5);
    path.lineTo(x + w * 0.06, size.height * 0.35);
    _addMinaret(path, x + w * 0.07, size.height * 0.35, size.height * 0.15);
    path.lineTo(x + w * 0.1, size.height * 0.5);
    path.lineTo(x + w * 0.12, size.height * 0.5);
    _addDome(path, x + w * 0.2, size.height * 0.55, w * 0.14, size.height * 0.2);
    path.lineTo(x + w * 0.34, size.height * 0.65);
    _addDome(path, x + w * 0.5, size.height * 0.45, w * 0.2, size.height * 0.3);
    path.lineTo(x + w * 0.7, size.height * 0.65);
    _addDome(path, x + w * 0.8, size.height * 0.55, w * 0.12, size.height * 0.2);
    path.lineTo(x + w * 0.92, size.height * 0.65);
    path.lineTo(x + w * 0.93, size.height * 0.5);
    _addMinaret(path, x + w * 0.94, size.height * 0.5, size.height * 0.12);
    path.lineTo(x + w * 0.96, size.height * 0.65);
    path.lineTo(w, size.height * 0.65);
    path.lineTo(w, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  void _addDome(Path path, double cx, double baseY, double width, double height) {
    path.lineTo(cx - width / 2, baseY);
    path.quadraticBezierTo(cx, baseY - height, cx + width / 2, baseY);
  }

  void _addMinaret(Path path, double x, double baseY, double height) {
    path.lineTo(x, baseY);
    path.lineTo(x, baseY - height);
    path.lineTo(x + 2, baseY - height - 6);
    path.lineTo(x + 4, baseY - height);
    path.lineTo(x + 4, baseY);
  }

  @override
  bool shouldRepaint(_) => false;
}
