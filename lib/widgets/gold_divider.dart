import 'package:flutter/material.dart';

class GoldDivider extends StatelessWidget {
  const GoldDivider({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(child: Container(height: 0.5, color: const Color(0xFFD4AF37).withOpacity(0.4))),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Container(width: 4, height: 4, decoration: BoxDecoration(color: const Color(0xFFD4AF37), shape: BoxShape.circle, boxShadow: [BoxShadow(color: const Color(0xFFD4AF37).withOpacity(0.8), blurRadius: 4)])),
      ),
      Expanded(child: Container(height: 0.5, color: const Color(0xFFD4AF37).withOpacity(0.4))),
    ]);
  }
}