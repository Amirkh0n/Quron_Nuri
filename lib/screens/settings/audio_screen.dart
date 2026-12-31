import 'package:flutter/material.dart';

import '../../audio/audio_cache.dart';
import '../../logic/audio_size.dart';
import '../../logic/learning_controller.dart';
import '../../models/ayah.dart';

/// "Audio va xotira": saqlash rejimi, yuklab olish va o'chirish.
class AudioScreen extends StatefulWidget {
  final LearningController controller;

  const AudioScreen({super.key, required this.controller});

  @override
  State<AudioScreen> createState() => _AudioScreenState();
}

class _AudioScreenState extends State<AudioScreen> {
  final _cache = AudioCache.instance;
  final _surahs = <int, List<Ayah>>{};
  final _juz = <int, List<Ayah>>{};
  Map<String, int> _files = {};

  /// Yuklanayotgan guruh nomi va jarayoni; yo'q bo'lsa null.
  String? _loading;
  double _progress = 0;
  bool _cancel = false;

  @override
  void initState() {
    super.initState();
    for (final a in widget.controller.allAyahs) {
      (_surahs[a.surahId] ??= []).add(a);
      (_juz[a.juz] ??= []).add(a);
    }
    _refresh();
  }

  @override
  void dispose() {
    _cancel = true;
    super.dispose();
  }

  Future<void> _refresh() async {
    final files = await _cache.files();
    if (mounted) setState(() => _files = files);
  }

  bool _saved(Ayah a) => _files.containsKey(AudioCache.fileName(a.audioUrl));

  void _message(String text) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(text)));

  Future<bool> _confirm(String title, String text, String action) async =>
      await showDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
          title: Text(title),
          content: Text(text),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(dialog, false),
                child: const Text('Bekor qilish')),
            FilledButton(
                onPressed: () => Navigator.pop(dialog, true),
                child: Text(action)),
          ],
        ),
      ) ??
      false;

  Future<void> _download(String name, List<Ayah> ayahs) async {
    var knownBytes = 0, knownWords = 0;
    for (final a in widget.controller.allAyahs.where(_saved)) {
      knownBytes += _files[AudioCache.fileName(a.audioUrl)]!;
      knownWords += a.wordCount;
    }
    final missing = ayahs.where((a) => !_saved(a)).toList();
    final size = estimateBytes(
      missing.fold(0, (sum, a) => sum + a.wordCount),
      knownBytes: knownBytes,
      knownWords: knownWords,
    );
    final ok = await _confirm(
        name, 'Taxminan ${formatBytes(size)} yuklanadi.', 'Yuklash');
    if (!ok || !mounted) return;

    setState(() {
      _loading = name;
      _progress = 0;
      _cancel = false;
    });
    try {
      for (var i = 0; i < missing.length && !_cancel; i++) {
        if (!await _cache.networkAllowed()) {
          if (mounted) _message("Wi-Fi yo'q, yuklash to'xtatildi.");
          break;
        }
        await _cache.download(missing[i].audioUrl);
        if (mounted) setState(() => _progress = (i + 1) / missing.length);
      }
    } catch (e) {
      debugPrint('Yuklab olinmadi: $e');
      if (mounted) _message("Yuklab bo'lmadi. Internet va bo'sh joyni tekshiring.");
    }
    if (!mounted) return;
    setState(() => _loading = null);
    await _refresh();
  }

  Future<void> _delete(String name, List<Ayah> ayahs) async {
    if (!await _confirm(name, "Saqlangan audio o'chirilsinmi?", "O'chirish")) {
      return;
    }
    await _cache.delete([for (final a in ayahs) a.audioUrl]);
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final total = _files.values.fold(0, (sum, size) => sum + size);
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Audio va xotira'),
          bottom: const TabBar(tabs: [
            Tab(text: 'Sozlash'),
            Tab(text: 'Suralar'),
            Tab(text: 'Poralar'),
          ]),
        ),
        bottomNavigationBar: _loading == null
            ? null
            : SafeArea(
                child: ListTile(
                  title: Text('Yuklanmoqda: $_loading'),
                  subtitle: LinearProgressIndicator(value: _progress),
                  trailing: TextButton(
                      onPressed: () => _cancel = true,
                      child: const Text("To'xtatish")),
                ),
              ),
        body: ListenableBuilder(
          listenable: controller,
          builder: (context, _) => TabBarView(children: [
            ListView(children: [
              RadioListTile<bool>(
                value: false,
                groupValue: controller.onlineOnly,
                title: const Text('Avtomatik'),
                subtitle: const Text(
                    'Tinglangan va yaqin 3 kunlik darslar audiosi saqlanadi'),
                onChanged: (_) => controller.setPref('online_only', 0),
              ),
              RadioListTile<bool>(
                value: true,
                groupValue: controller.onlineOnly,
                title: const Text('Faqat onlayn'),
                subtitle: const Text('Yangi audio saqlanmaydi'),
                onChanged: (_) => controller.setPref('online_only', 1),
              ),
              SwitchListTile(
                title: const Text('Faqat Wi-Fi orqali yuklash'),
                value: controller.wifiOnly,
                onChanged: (v) => controller.setPref('wifi_only', v ? 1 : 0),
              ),
              ListTile(
                title: const Text('Band joy'),
                subtitle: Text('${formatBytes(total)}, ${_files.length} oyat'),
                trailing: TextButton(
                  onPressed: _files.isEmpty || _loading != null
                      ? null
                      : () => _delete(
                          'Barcha audio', controller.allAyahs.toList()),
                  child: const Text("Hammasini o'chirish"),
                ),
              ),
            ]),
            _groups(_surahs,
                (n) => '$n. ${controller.surah(n).nameLatin}', controller),
            _groups(_juz, (n) => '$n-pora', controller),
          ]),
        ),
      ),
    );
  }

  Widget _groups(Map<int, List<Ayah>> groups, String Function(int) name,
      LearningController controller) {
    final keys = groups.keys.toList()..sort();
    return ListView.builder(
      itemCount: keys.length,
      itemBuilder: (_, i) {
        final ayahs = groups[keys[i]]!;
        final saved = ayahs.where(_saved).toList();
        final bytes = saved.fold(
            0, (sum, a) => sum + _files[AudioCache.fileName(a.audioUrl)]!);
        final title = name(keys[i]);
        return ListTile(
          title: Text(title),
          subtitle: Text(saved.isEmpty
              ? '${ayahs.length} oyat'
              : '${saved.length}/${ayahs.length} oyat · ${formatBytes(bytes)}'),
          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
            if (saved.length < ayahs.length)
              IconButton(
                icon: const Icon(Icons.download),
                tooltip: 'Yuklab olish',
                onPressed: controller.onlineOnly || _loading != null
                    ? null
                    : () => _download(title, ayahs),
              ),
            if (saved.isNotEmpty)
              IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: "O'chirish",
                onPressed:
                    _loading != null ? null : () => _delete(title, ayahs),
              ),
          ]),
        );
      },
    );
  }
}
