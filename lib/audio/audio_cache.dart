import 'dart:io';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Eshitilgan va yaqin kunlarda kerak bo'ladigan audio telefonda saqlanadi.
class AudioCache {
  AudioCache._();
  static final instance = AudioCache._();

  final _running = <String, Future<void>>{};

  Future<File> _file(String url) async {
    final dir = join(dirname(await getDatabasesPath()), 'audio');
    return File(join(dir, Uri.parse(url).pathSegments.last));
  }

  Future<File?> cached(String url) async {
    final file = await _file(url);
    return await file.exists() ? file : null;
  }

  Future<void> download(String url) => _running[url] ??=
      _download(url).whenComplete(() => _running.remove(url));

  Future<void> _download(String url) async {
    final file = await _file(url);
    if (await file.exists()) return;
    await file.parent.create(recursive: true);
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 15);
    final part = File('${file.path}.part');
    try {
      final response = await (await client.getUrl(Uri.parse(url))).close();
      if (response.statusCode != HttpStatus.ok) {
        throw HttpException('${response.statusCode}', uri: Uri.parse(url));
      }
      await response.pipe(part.openWrite());
      await part.rename(file.path);
    } finally {
      client.close();
    }
  }

  /// Birma-bir yuklaydi; internet yo'q bo'lsa jim to'xtaydi.
  Future<void> prefetch(List<String> urls) async {
    try {
      for (final url in urls) {
        await download(url);
      }
    } catch (_) {
      // Keyingi safar qayta uriniladi.
    }
  }
}
