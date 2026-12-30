import 'dart:math';

import 'package:flutter/material.dart';

import '../../logic/games.dart';
import '../../logic/learning_controller.dart';
import '../../models/ayah.dart';
import '../learn/learn_widgets.dart';

/// Faqat yodlangan oyatlar ustida mashqlar. Natijaga ta'sir qilmaydi.
class GamesScreen extends StatelessWidget {
  final LearningController controller;

  const GamesScreen({super.key, required this.controller});

  void _open(BuildContext context, Widget screen) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => screen));

  @override
  Widget build(BuildContext context) {
    final memorized =
        controller.allAyahs.where(controller.isMemorized).toList();
    return Scaffold(
      appBar: AppBar(title: const Text("O'yinlar")),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.swap_vert),
            title: const Text('Oyatlarni tartiblash'),
            onTap: () => _open(context,
                _OrderGame(controller: controller, memorized: memorized)),
          ),
          ListTile(
            leading: const Icon(Icons.short_text),
            title: const Text("Tushib qolgan so'z"),
            onTap: () => _open(context,
                _MissingWordGame(controller: controller, memorized: memorized)),
          ),
        ],
      ),
    );
  }
}

Widget _notEnough(String title) => LearnScaffold(
      title: title,
      actions: const [],
      children: const [
        Text("Bu o'yin uchun hali yetarli oyat yodlanmagan.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white)),
      ],
    );

class _OrderGame extends StatefulWidget {
  final LearningController controller;
  final List<Ayah> memorized;

  const _OrderGame({required this.controller, required this.memorized});

  @override
  State<_OrderGame> createState() => _OrderGameState();
}

class _OrderGameState extends State<_OrderGame> {
  final _random = Random();
  List<Ayah>? _round;
  List<Ayah> _shuffled = [];
  int _placed = 0;
  String? _message;

  @override
  void initState() {
    super.initState();
    _next();
  }

  void _next() {
    _round = orderRound(widget.memorized, _random);
    _shuffled = [...?_round]..shuffle(_random);
    _placed = 0;
    _message = null;
  }

  void _pick(Ayah a) {
    setState(() {
      // Takrorlanadigan oyatlarda matni bir xil bo'lsa ham to'g'ri.
      if (a.translit == _round![_placed].translit) {
        _shuffled.remove(a);
        _placed++;
        _message = null;
      } else {
        _message = "Bu keyingisi emas, yana urinib ko'ring";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final round = _round;
    if (round == null) return _notEnough('Oyatlarni tartiblash');
    final done = _placed == round.length;
    final name = widget.controller.surah(round.first.surahId).nameLatin;
    return LearnScaffold(
      title: '$name surasi',
      actions: [
        if (done)
          FilledButton(
              onPressed: () => setState(_next), child: const Text('Keyingisi')),
      ],
      children: [
        Text(done ? "To'g'ri!" : _message ?? 'Oyatlarni tartib bilan bosing',
            textAlign: TextAlign.center,
            style: const TextStyle(color: gold, fontSize: 16)),
        for (final a in round.take(_placed))
          Card(
            color: const Color(0xFF14503F),
            child: ListTile(title: Text('${a.number}. ${a.translit}')),
          ),
        const Divider(),
        for (final a in _shuffled)
          Card(
            child: ListTile(title: Text(a.translit), onTap: () => _pick(a)),
          ),
      ],
    );
  }
}

class _MissingWordGame extends StatefulWidget {
  final LearningController controller;
  final List<Ayah> memorized;

  const _MissingWordGame({required this.controller, required this.memorized});

  @override
  State<_MissingWordGame> createState() => _MissingWordGameState();
}

class _MissingWordGameState extends State<_MissingWordGame> {
  final _random = Random();
  MissingWordRound? _round;
  String? _picked;

  @override
  void initState() {
    super.initState();
    _next();
  }

  void _next() {
    _round = missingWordRound(widget.memorized, _random);
    _picked = null;
  }

  @override
  Widget build(BuildContext context) {
    final round = _round;
    if (round == null) return _notEnough("Tushib qolgan so'z");
    final correct = _picked == round.answer;
    final name = widget.controller.surah(round.ayah.surahId).nameLatin;
    return LearnScaffold(
      title: '$name, ${round.ayah.number}-oyat',
      actions: [
        if (correct)
          FilledButton(
              onPressed: () => setState(_next), child: const Text('Keyingisi'))
        else
          for (final option in round.options)
            OutlinedButton(
              onPressed: () => setState(() => _picked = option),
              child: Text(option),
            ),
      ],
      children: [
        Text(
          _picked == null
              ? "Tushib qolgan so'zni tanlang"
              : correct
                  ? "To'g'ri!"
                  : "Noto'g'ri, yana urinib ko'ring",
          textAlign: TextAlign.center,
          style: const TextStyle(color: gold, fontSize: 16),
        ),
        const SizedBox(height: 20),
        Text(
          correct ? round.ayah.translit : round.text,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white, fontSize: 20, height: 1.6),
        ),
      ],
    );
  }
}
