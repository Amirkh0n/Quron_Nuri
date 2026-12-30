import 'package:flutter/material.dart';

import '../../logic/learning_controller.dart';
import '../../logic/surah_search.dart';

class KnownSurahsScreen extends StatefulWidget {
  final LearningController controller;

  /// Saqlangandan keyin (sozlamalardan ochilganda ekranni yopish uchun).
  final VoidCallback? onSaved;

  const KnownSurahsScreen({super.key, required this.controller, this.onSaved});

  @override
  State<KnownSurahsScreen> createState() => _KnownSurahsScreenState();
}

class _KnownSurahsScreenState extends State<KnownSurahsScreen> {
  late final Set<int> _selected = widget.controller.knownSurahIds;
  String _query = '';

  Future<void> _save() async {
    await widget.controller.setKnownSurahs(_selected);
    if (mounted) widget.onSaved?.call();
  }

  @override
  Widget build(BuildContext context) {
    final surahs = widget.controller.surahs
        .where((s) => matchesSurah(s, _query))
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Biladigan suralarim')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text("To'liq yoddan biladigan suralaringizni belgilang."),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                hintText: 'Sura nomi yoki raqami',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: surahs.length,
              itemBuilder: (_, i) {
                final s = surahs[i];
                return CheckboxListTile(
                  title: Text('${s.id}. ${s.nameLatin}'),
                  subtitle: Text('${s.ayahCount} oyat'),
                  value: _selected.contains(s.id),
                  onChanged: (v) => setState(() =>
                      v! ? _selected.add(s.id) : _selected.remove(s.id)),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: FilledButton(
                onPressed: _save,
                child: Text('Saqlash (${_selected.length} ta)'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
