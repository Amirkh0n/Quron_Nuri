import 'package:flutter/material.dart';
import '../../widgets/islamic_background.dart';
import '../../repository/quran_repository.dart';
import '../../models/surah.dart';
import '../../logic/surah_search.dart';
import './surah_reader_screen.dart';

class SurahListScreen extends StatefulWidget {
  const SurahListScreen({super.key});

  @override
  State<SurahListScreen> createState() => _SurahListScreenState();
}

class _SurahListScreenState extends State<SurahListScreen> {

  final QuranRepository repository = QuranRepository();
  late Future<List<Surah>> surahs;
  String _query = '';

  @override
  void initState() {
    super.initState();
    surahs = repository.getSurahs();
  }

  @override
  Widget build(BuildContext context) {
    return IslamicBackground(
      child: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            _buildSearchBar(),
            Expanded(
              child: FutureBuilder<List<Surah>>(
                future: surahs,
                builder: (context, snapshot) {

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData) {
                    debugPrint('Suralar yuklanmadi: ${snapshot.error}');
                    return const Center(child: Text("Ma'lumot topilmadi"));
                  }

                  final data = snapshot.data!
                      .where((surah) => matchesSurah(surah, _query))
                      .toList();

                  if (data.isEmpty) {
                    return const Center(child: Text('Bunday sura topilmadi'));
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    itemCount: data.length,
                    itemBuilder: (_, i) => _buildSurahCard(data[i]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: [
          const SizedBox(width: 36),
          const Expanded(
            child: Center(
              child: Text(
                'Suralar',
                style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const Text('🕌', style: TextStyle(fontSize: 24)),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A5C4A).withOpacity(0.5),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.2)),
        ),
        child: TextField(
          onChanged: (value) => setState(() => _query = value),
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Sura nomini qidiring...',
            hintStyle: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 14),
            prefixIcon: Icon(Icons.search, color: const Color(0xFFD4AF37).withOpacity(0.7)),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }

  Widget _buildSurahCard(Surah surah) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF1A6251).withOpacity(0.6),
            const Color(0xFF0D3B30).withOpacity(0.9),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.2), width: 0.7),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
            onTap: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SurahReaderScreen(
                    surahId: surah.id,
                    surahName: surah.nameLatin,
                  ),
                ),
              );

            },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [

                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFFD4AF37), Color(0xFFB8860B)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFD4AF37).withOpacity(0.3),
                        blurRadius: 8,
                      )
                    ],
                  ),
                  child: Center(
                    child: Text(
                      '${surah.id}',
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        surah.nameLatin,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 2),

                      Text(
                        '${surah.ayahCount} oyat',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD4AF37).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.2)),
                  ),
                  child: Text(
                    surah.isMedinan ? 'مدنية' : 'مكية',
                    style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}