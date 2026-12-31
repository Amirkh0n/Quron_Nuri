import 'package:just_audio/just_audio.dart';

import 'audio_cache.dart';

/// Oyat audiosini ketma-ket bir necha marta chaladi.
class AyahPlayer {
  final AudioPlayer _player = AudioPlayer();
  int _request = 0;

  /// Yangi chaqiruv yoki [stop] avvalgisini to'xtatadi.
  Future<void> play(List<String> urls, {int times = 1}) async {
    final request = ++_request;
    await _player.stop();
    for (final url in urls) {
      if (request != _request) return;
      try {
        final file = await AudioCache.instance.cached(url);
        if (request != _request) return;
        if (file != null) {
          await _player.setFilePath(file.path);
        } else {
          await _player.setUrl(url);
          AudioCache.instance.autoDownload(url).ignore();
        }
        for (var i = 0; i < times; i++) {
          if (request != _request) return;
          await _player.seek(Duration.zero);
          await _player.play();
          await _player.pause();
        }
      } catch (_) {
        if (request != _request) return; // uzilgan yuklash xato emas
        rethrow;
      }
    }
  }

  Future<void> stop() async {
    _request++;
    await _player.stop();
  }

  Future<void> dispose() async {
    _request++;
    await _player.dispose();
  }
}
