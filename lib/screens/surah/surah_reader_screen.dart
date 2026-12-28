import 'package:flutter/material.dart';
import '../../widgets/islamic_background.dart';
import '../../widgets/gold_divider.dart';
import '../../painters/parchment_texture_painter.dart';
import '../../repository/quran_repository.dart';
import 'package:just_audio/just_audio.dart';


class SurahReaderScreen extends StatefulWidget {

  final int surahId;
  final String surahName;

  const SurahReaderScreen({
    super.key,
    required this.surahId,
    required this.surahName,
  });

  @override
  State<SurahReaderScreen> createState() => _SurahReaderScreenState();
}

class _SurahReaderScreenState extends State<SurahReaderScreen> {

  final QuranRepository repository = QuranRepository();
  final AudioPlayer player = AudioPlayer();
  late Future<List<Map<String, dynamic>>> ayahs;

  Future<void> playAyah(String url) async {
    try {

      await player.setUrl(url);

      player.play();

    } catch (e) {

      // internet bo'lmasa yoki url ishlamasa
      debugPrint("Audio yuklanmadi");

    }
  }

  @override
  void initState() {
    super.initState();
    ayahs = repository.getAyahsBySurah(widget.surahId);
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTextStyle.merge(
      style: const TextStyle(
        decoration: TextDecoration.none,
      ),
      child: IslamicBackground(
      child: SafeArea(
        child: Column(
          children: [

            _buildHeader(),

            Expanded(
              child: FutureBuilder<List<Map<String, dynamic>>>(
                future: ayahs,
                builder: (context, snapshot) {

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text("Oyatlar topilmadi"));
                  }

                  final data = snapshot.data!;

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                    itemCount: data.length,
                    itemBuilder: (_, i) => _buildAyahCard(data[i]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF1A6B5A).withOpacity(0.8),
            Colors.transparent
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [

          Row(
            children: [

              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: const Color(0xFFD4AF37).withOpacity(0.3),
                    ),
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Color(0xFFD4AF37),
                    size: 16,
                  ),
                ),
              ),

              const Spacer(),

              Column(
                children: [

                  Text(
                    widget.surahName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    'Surah ${widget.surahId}',
                    style: TextStyle(
                      color: const Color(0xFFD4AF37).withOpacity(0.7),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              const Text('🔔', style: TextStyle(fontSize: 22)),
            ],
          ),

          const SizedBox(height: 12),

          const GoldDivider(),
        ],
      ),
    );
  }

  Widget _buildAyahCard(Map<String, dynamic> ayah) {

    final number = ayah['number_in_surah'];

    return GestureDetector(
      onTap: () {

        final audioUrl = ayah['audio'];

        if (audioUrl != null && audioUrl.isNotEmpty) {
          playAyah(audioUrl);
        }

      },
      child: Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF5F0E8), Color(0xFFEDE5D0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          )
        ],
        border: Border.all(
          color: const Color(0xFFD4AF37).withOpacity(0.5),
          width: 0.8,
        ),
      ),
      child: Stack(
        children: [

          Positioned.fill(
            child: CustomPaint(
              painter: ParchmentTexturePainter(),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFFD4AF37),
                            Color(0xFFB8860B)
                          ],
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '$number',
                          style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),

                    const Icon(
                      Icons.bookmark_border,
                      color: Color(0xFFB8860B),
                      size: 20,
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Text(
                  ayah['arabic'],
                  style: const TextStyle(
                    fontSize: 28,
                    color: Color(0xFF1A3B2E),
                    height: 2.0,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.none,
                  ),
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                ),

                const SizedBox(height: 12),

                Container(
                  height: 0.5,
                  color: const Color(0xFFD4AF37).withOpacity(0.5),
                ),

                const SizedBox(height: 10),

                Text(
                  ayah['translit'],
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF2D6B52),
                    fontStyle: FontStyle.italic,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 8),

                Text(
                  ayah['uzbek'],
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFF1A3B2E),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }
}