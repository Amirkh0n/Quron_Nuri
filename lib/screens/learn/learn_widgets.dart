import 'package:flutter/material.dart';

import '../../audio/ayah_player.dart';
import '../../logic/hide_words.dart';
import '../../logic/learning_controller.dart';
import '../../models/ayah.dart';
import '../../widgets/islamic_background.dart';

const gold = Color(0xFFD4AF37);

/// Yodlash va takrorlash ekranlari uchun umumiy qolip.
class LearnScaffold extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final List<Widget> actions;

  const LearnScaffold({
    super.key,
    required this.title,
    required this.children,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: const Color(0xFF0A2E24)),
      body: IslamicBackground(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: children,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: actions,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AyahTextCard extends StatelessWidget {
  final Ayah ayah;
  final HideLevel level;
  final LearningController controller;

  const AyahTextCard({
    super.key,
    required this.ayah,
    required this.controller,
    this.level = HideLevel.none,
  });

  @override
  Widget build(BuildContext context) {
    final scale = controller.fontPercent / 100;
    return Card(
      color: const Color(0xFFF5F0E8),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (controller.showArabic) Text(
              hideWords(ayah.arabic, level),
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 28 * scale,
                  height: 2,
                  color: const Color(0xFF1A3B2E)),
            ),
            const SizedBox(height: 8),
            Text(
              hideWords(ayah.translit, level),
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 17 * scale,
                  height: 1.5,
                  color: const Color(0xFF2D6B52)),
            ),
            if (controller.showTranslation) ExpansionTile(
              shape: const Border(),
              iconColor: const Color(0xFF1A3B2E),
              collapsedIconColor: const Color(0xFF1A3B2E),
              title: const Text('Tarjima',
                  style: TextStyle(color: Color(0xFF1A3B2E), fontSize: 14)),
              children: [
                Text(ayah.uzbek,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Color(0xFF1A3B2E))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Audio chaladi va xato bo'lsa xabar beradi.
Future<void> playWithMessage(
  BuildContext context,
  AyahPlayer player,
  List<String> urls, {
  int times = 1,
}) async {
  try {
    await player.play(urls, times: times);
  } catch (e) {
    debugPrint('Audio yuklanmadi: $e');
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Audio yuklanmadi. Internetni tekshiring.')));
  }
}
