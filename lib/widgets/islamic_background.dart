import 'package:flutter/material.dart';
import '../painters/geometric_pattern_painter.dart';
import '../painters/mosque_silhouette_painter.dart';

class IslamicBackground extends StatelessWidget {
  final Widget child;
  const IslamicBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0, -0.5),
          radius: 1.4,
          colors: [Color(0xFF1A5C4A), Color(0xFF0D3B30), Color(0xFF071E18)],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: GeometricPatternPainter())),
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: CustomPaint(painter: MosqueSilhouettePainter(), size: const Size(double.infinity, 120)),
          ),
          child,
        ],
      ),
    );
  }
}