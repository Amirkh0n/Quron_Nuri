import 'package:flutter/material.dart';

import '../../audio/audio_cache.dart';
import '../../logic/learning_controller.dart';
import '../../widgets/gold_divider.dart';
import '../../widgets/islamic_background.dart';
import '../learn/learn_widgets.dart';
import '../learn/memorize_screen.dart';
import '../learn/review_screen.dart';
import 'progress_map_screen.dart';
import '../games/games_screen.dart';

/// "Bugun" ekrani: takrorlash va yangi dars.
class HomeScreen extends StatefulWidget {
  final LearningController controller;

  const HomeScreen({super.key, required this.controller});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // Ilovaga ertasi kuni qaytilganda reja yangilanadi.
    _lifecycle = AppLifecycleListener(onResume: () => setState(() {}));
    widget.controller.addListener(_prefetch);
    _prefetch();
  }

  /// Yaqin kunlar audiosi internetsiz ham ishlashi uchun.
  void _prefetch() => AudioCache.instance.prefetch(
      [for (final a in widget.controller.upcoming()) a.audioUrl]);

  @override
  void dispose() {
    widget.controller.removeListener(_prefetch);
    _lifecycle.dispose();
    super.dispose();
  }

  void _open(Widget screen) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => screen));

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    return IslamicBackground(
      child: SafeArea(
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            final reviews = controller.reviews;
            final lesson = controller.newPortion;
            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text("Qur'on Nuri",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                const GoldDivider(),
                const SizedBox(height: 20),
                _card(
                  title: 'Ketma-ket kunlar',
                  text: '${controller.streakDays} kun'
                      '${controller.doneToday ? ' · bugun bajarildi' : ''}',
                ),
                _card(
                  title: '1. Takrorlash',
                  text: reviews.isEmpty
                      ? "Bugun takrorlanadigan narsa yo'q"
                      : '${reviews.length} ta',
                  onStart: reviews.isEmpty
                      ? null
                      : () => _open(ReviewScreen(
                          controller: controller, items: reviews)),
                ),
                _card(
                  title: '2. Yangi dars',
                  text: controller.learnedToday
                      ? 'Bugungi dars bajarildi'
                      : lesson.isEmpty
                          ? "Yangi oyat qolmadi"
                          : '${controller.surah(lesson.first.surahId).nameLatin}, '
                              '${lesson.first.number}-oyatdan, '
                              '${lesson.length} ta oyat',
                  onStart: lesson.isEmpty
                      ? null
                      : () => _open(MemorizeScreen(
                          controller: controller, lesson: lesson)),
                ),
                Text('Ilovada yodlangan: ${controller.learnedCount} ta oyat',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70)),
                TextButton.icon(
                  onPressed: () => _open(GamesScreen(controller: controller)),
                  icon: const Icon(Icons.extension_outlined),
                  label: const Text("O'yinlar"),
                ),
                TextButton.icon(
                  onPressed: () =>
                      _open(ProgressMapScreen(controller: controller)),
                  icon: const Icon(Icons.map_outlined),
                  label: const Text('Yodlash xaritasi'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _card(
      {required String title, required String text, VoidCallback? onStart}) {
    return Card(
      color: const Color(0xFF14503F),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: gold, fontSize: 14)),
            const SizedBox(height: 6),
            Text(text,
                style: const TextStyle(color: Colors.white, fontSize: 18)),
            if (onStart != null) ...[
              const SizedBox(height: 12),
              FilledButton(onPressed: onStart, child: const Text('Boshlash')),
            ],
          ],
        ),
      ),
    );
  }
}
