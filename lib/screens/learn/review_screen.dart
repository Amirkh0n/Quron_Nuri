import 'package:flutter/material.dart';

import '../../audio/ayah_player.dart';
import '../../logic/learning_controller.dart';
import '../../logic/review_schedule.dart';
import 'learn_widgets.dart';

class ReviewScreen extends StatefulWidget {
  final LearningController controller;
  final List<ReviewItem> items;

  const ReviewScreen(
      {super.key, required this.controller, required this.items});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final _player = AyahPlayer();
  int _index = 0;
  bool _revealed = false;
  bool _saving = false;

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _rate(Rating rating) async {
    if (_saving) return;
    _saving = true;
    _player.stop();
    await widget.controller.rate(widget.items[_index], rating);
    if (!mounted) return;
    if (_index + 1 == widget.items.length) {
      Navigator.pop(context);
      return;
    }
    setState(() {
      _index++;
      _revealed = false;
      _saving = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.items[_index];
    final name = item.surah.nameLatin;
    return LearnScaffold(
      title: 'Takrorlash ${_index + 1}/${widget.items.length}',
      actions: _revealed
          ? [
              OutlinedButton.icon(
                onPressed: () => playWithMessage(context, _player,
                    [for (final a in item.ayahs) a.audioUrl]),
                icon: const Icon(Icons.volume_up),
                label: const Text('Tinglash'),
              ),
              FilledButton(
                  onPressed: () => _rate(Rating.easy),
                  child: const Text('Oson')),
              FilledButton.tonal(
                  onPressed: () => _rate(Rating.hard),
                  child: const Text('Qiynaldim')),
              OutlinedButton(
                  onPressed: () => _rate(Rating.forgot),
                  child: const Text('Eslolmadim')),
            ]
          : [
              FilledButton(
                onPressed: () => setState(() => _revealed = true),
                child: const Text('Ochish'),
              ),
            ],
      children: [
        Text(
          item.wholeSurah
              ? '$name surasini yoddan ayting'
              : '$name, ${item.ayahs.single.number}-oyatni yoddan ayting',
          textAlign: TextAlign.center,
          style: const TextStyle(color: gold, fontSize: 18),
        ),
        const SizedBox(height: 12),
        if (_revealed)
          for (final a in item.ayahs) AyahTextCard(
                key: ValueKey(a.id), ayah: a, controller: widget.controller),
      ],
    );
  }
}
