import 'package:flutter/material.dart';

import '../../logic/learning_controller.dart';
import '../../models/ayah.dart';

/// Poralar va suralar bo'yicha yodlanganlar.
class ProgressMapScreen extends StatelessWidget {
  final LearningController controller;

  const ProgressMapScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final juz = <int, List<Ayah>>{};
    final surahs = <int, List<Ayah>>{};
    for (final a in controller.allAyahs) {
      (juz[a.juz] ??= []).add(a);
      (surahs[a.surahId] ??= []).add(a);
    }
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Yodlash xaritasi'),
          bottom: const TabBar(tabs: [Tab(text: 'Poralar'), Tab(text: 'Suralar')]),
        ),
        body: TabBarView(children: [
          _list(juz, (n) => '$n-pora'),
          _list(surahs, (n) => '$n. ${controller.surah(n).nameLatin}'),
        ]),
      ),
    );
  }

  Widget _list(Map<int, List<Ayah>> groups, String Function(int) title) {
    final keys = groups.keys.toList()..sort();
    return ListView.builder(
      itemCount: keys.length,
      itemBuilder: (_, i) {
        final ayahs = groups[keys[i]]!;
        final done = ayahs.where(controller.isMemorized).length;
        return ListTile(
          title: Text(title(keys[i])),
          subtitle: LinearProgressIndicator(value: done / ayahs.length),
          trailing: Text('$done/${ayahs.length}'),
        );
      },
    );
  }
}
