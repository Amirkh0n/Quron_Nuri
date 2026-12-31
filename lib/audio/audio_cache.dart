import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Audio fayllarni telefonda saqlash.
class AudioCache {
  AudioCache._();
  static final instance = AudioCache._();

  static const _network = MethodChannel('quron_nuri/network');

  /// false bo'lsa ("faqat onlayn") o'z-o'zidan hech narsa saqlanmaydi.
  bool autoSave = true;

  /// true bo'lsa mobil internetda yuklanmaydi (onlayn tinglash ishlayveradi).
  bool wifiOnly = false;

  final _running = <String, Future<void>>{};

  static String fileName(String url) => Uri.parse(url).pathSegments.last;

  Future<Directory> _dir() async =>
      Directory(join(dirname(await getDatabasesPath()), 'audio'));

  Future<File> _file(String url) async =>
      File(join((await _dir()).path, fileName(url)));

  Future<File?> cached(String url) async {
    final file = await _file(url);
    return await file.exists() ? file : null;
  }

  /// Saqlangan fayllar: nomi -> hajmi (bayt).
  Future<Map<String, int>> files() async {
    final dir = await _dir();
    if (!await dir.exists()) return {};
    return {
      await for (final f in dir.list())
        if (f is File && f.path.endsWith('.mp3'))
          basename(f.path): await f.length(),
    };
  }

  Future<void> delete(Iterable<String> urls) async {
    for (final url in urls) {
      final file = await _file(url);
      if (await file.exists()) await file.delete();
    }
  }

  /// "Faqat Wi-Fi" sozlamasiga ko'ra hozir yuklash mumkinmi.
  Future<bool> networkAllowed() async =>
      !wifiOnly ||
      !(await _network.invokeMethod<bool>('isMetered') ?? true);

  /// Tinglanayotgan oyatni saqlab qo'yadi (rejim ruxsat bersa).
  Future<void> autoDownload(String url) async {
    if (autoSave && await networkAllowed()) await download(url);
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

  /// Yaqin kunlar audiosi; internet yo'q bo'lsa jim to'xtaydi.
  Future<void> prefetch(List<String> urls) async {
    try {
      for (final url in urls) {
        if (!autoSave) return;
        await autoDownload(url);
      }
    } catch (_) {
      // Keyingi safar qayta uriniladi.
    }
  }
}
