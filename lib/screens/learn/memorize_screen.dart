import 'package:flutter/material.dart';

import '../../audio/ayah_player.dart';
import '../../logic/hide_words.dart';
import '../../logic/learning_controller.dart';
import '../../models/ayah.dart';
import 'learn_widgets.dart';

enum _Step {
  listen("Tinglang", HideLevel.none),
  repeat("Audio ortidan takrorlang", HideLevel.none),
  some("Yashirilgan so'zlarni ham ayting", HideLevel.some),
  firstLetters("Bosh harflarga qarab ayting", HideLevel.firstLetters),
  recite("Yoddan ayting, keyin ochib tekshiring", HideLevel.all);

  final String hint;
  final HideLevel level;
  const _Step(this.hint, this.level);
}

class MemorizeScreen extends StatefulWidget {
  final LearningController controller;
  final List<Ayah> lesson;

  const MemorizeScreen(
      {super.key, required this.controller, required this.lesson});

  @override
  State<MemorizeScreen> createState() => _MemorizeScreenState();
}

class _MemorizeScreenState extends State<MemorizeScreen> {
  final _player = AyahPlayer();
  int _index = 0;
  _Step _step = _Step.listen;
  bool _revealed = false;
  bool _chain = false; // oxirida hammasini ulab aytish
  bool _saving = false;

  Ayah get _ayah => widget.lesson[_index];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _listen(widget.controller.repeatCount));
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  void _listen([int times = 1]) {
    if (!mounted) return;
    playWithMessage(context, _player, [_ayah.audioUrl], times: times);
  }

  void _goTo(_Step step) {
    _player.stop();
    setState(() {
      _step = step;
      _revealed = false;
    });
    if (step == _Step.listen) _listen(widget.controller.repeatCount);
  }

  void _nextAyah() {
    if (_index + 1 < widget.lesson.length) {
      _index++;
      _goTo(_Step.listen);
    } else if (widget.lesson.length > 1) {
      _player.stop();
      setState(() {
        _chain = true;
        _revealed = false;
      });
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    if (_saving) return;
    _saving = true;
    await widget.controller.finishLesson(widget.lesson);
    if (mounted) Navigator.pop(context);
  }

  String _label(Ayah a) =>
      '${widget.controller.surah(a.surahId).nameLatin}, ${a.number}-oyat';

  @override
  Widget build(BuildContext context) {
    if (_chain) return _buildChain();
    final canReveal = _step == _Step.recite && !_revealed;
    return LearnScaffold(
      title: '${_index + 1}/${widget.lesson.length} · ${_label(_ayah)}',
      actions: [
        OutlinedButton.icon(
          onPressed: _listen,
          icon: const Icon(Icons.volume_up),
          label: const Text('Tinglash'),
        ),
        if (_step != _Step.listen)
          OutlinedButton(
            onPressed: () => _goTo(_Step.values[_step.index - 1]),
            child: const Text('Orqaga'),
          ),
        FilledButton(
          onPressed: canReveal
              ? () => setState(() => _revealed = true)
              : _step == _Step.recite
                  ? _nextAyah
                  : () => _goTo(_Step.values[_step.index + 1]),
          child: Text(canReveal ? 'Ochish' : 'Davom etish'),
        ),
      ],
      children: [
        Text(_step.hint,
            textAlign: TextAlign.center,
            style: const TextStyle(color: gold, fontSize: 16)),
        const SizedBox(height: 12),
        AyahTextCard(
          key: ValueKey(_ayah.id),
          ayah: _ayah,
          controller: widget.controller,
          level: _revealed ? HideLevel.none : _step.level,
        ),
      ],
    );
  }

  Widget _buildChain() {
    return LearnScaffold(
      title: 'Ulab aytish',
      actions: [
        if (!_revealed)
          FilledButton(
            onPressed: () => setState(() => _revealed = true),
            child: const Text('Ochish'),
          )
        else ...[
          OutlinedButton.icon(
            onPressed: () => playWithMessage(context, _player,
                [for (final a in widget.lesson) a.audioUrl]),
            icon: const Icon(Icons.volume_up),
            label: const Text('Tinglash'),
          ),
          FilledButton(onPressed: _finish, child: const Text('Tugatish')),
        ],
      ],
      children: [
        const Text('Bugungi oyatlarni ketma-ket yoddan ayting',
            textAlign: TextAlign.center,
            style: TextStyle(color: gold, fontSize: 16)),
        const SizedBox(height: 12),
        for (final a in widget.lesson)
          AyahTextCard(
              ayah: a,
              controller: widget.controller,
              level: _revealed ? HideLevel.none : HideLevel.all),
      ],
    );
  }
}
