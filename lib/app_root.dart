import 'package:flutter/material.dart';

import 'audio/audio_cache.dart';
import 'data/progress_store.dart';
import 'logic/learning_controller.dart';
import 'navigation/main_navigation.dart';
import 'repository/quran_repository.dart';
import 'screens/learn/known_surahs_screen.dart';

/// Ma'lumotlarni yuklaydi: birinchi marta tanishuv, keyin asosiy ekran.
class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  final _repository = QuranRepository();
  late final _controller = LearningController(
    store: SqfliteProgressStore(),
    loadSurahs: _repository.getSurahs,
    loadAyahs: _repository.getAllAyahs,
  );
  late Future<void> _loading = _controller.load();

  @override
  void initState() {
    super.initState();
    // Bosh ekran audio yuklashni boshlashidan oldin sozlama qo'llanadi.
    _controller.addListener(() {
      AudioCache.instance
        ..autoSave = !_controller.onlineOnly
        ..wifiOnly = _controller.wifiOnly;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _loading,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }
        if (snapshot.hasError) {
          debugPrint('Yuklashda xato: ${snapshot.error}');
          return Scaffold(
            body: Center(
              child: FilledButton(
                onPressed: () =>
                    setState(() => _loading = _controller.load()),
                child: const Text('Qayta urinish'),
              ),
            ),
          );
        }
        return ListenableBuilder(
          listenable: _controller,
          builder: (context, _) => _controller.onboarded
              ? MainNavigation(controller: _controller)
              : KnownSurahsScreen(controller: _controller),
        );
      },
    );
  }
}
