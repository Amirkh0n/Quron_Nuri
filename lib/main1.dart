import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const QuranNuriApp());
}

class QuranNuriApp extends StatelessWidget {
  const QuranNuriApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Qur'on Nuri",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFFD4AF37),
          secondary: const Color(0xFF1A6B5A),
          surface: const Color(0xFF0D3B30),
        ),
        fontFamily: 'serif',
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const SurahListScreen(),
    const SurahReaderScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color(0xFF0A2E24), const Color(0xFF0D3B30)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          border: Border(
            top: BorderSide(color: const Color(0xFFD4AF37).withOpacity(0.3), width: 0.5),
          ),
        ),
        child: NavigationBar(
          backgroundColor: Colors.transparent,
          indicatorColor: const Color(0xFFD4AF37).withOpacity(0.2),
          selectedIndex: _currentIndex,
          onDestinationSelected: (i) => setState(() => _currentIndex = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined, color: Color(0xFF8BB8AF)), selectedIcon: Icon(Icons.home, color: Color(0xFFD4AF37)), label: 'Bosh'),
            NavigationDestination(icon: Icon(Icons.menu_book_outlined, color: Color(0xFF8BB8AF)), selectedIcon: Icon(Icons.menu_book, color: Color(0xFFD4AF37)), label: 'Suralar'),
            NavigationDestination(icon: Icon(Icons.chrome_reader_mode_outlined, color: Color(0xFF8BB8AF)), selectedIcon: Icon(Icons.chrome_reader_mode, color: Color(0xFFD4AF37)), label: "O'qish"),
            NavigationDestination(icon: Icon(Icons.settings_outlined, color: Color(0xFF8BB8AF)), selectedIcon: Icon(Icons.settings, color: Color(0xFFD4AF37)), label: 'Sozlamalar'),
          ],
        ),
      ),
    );
  }
}

// ─── SHARED WIDGETS ────────────────────────────────────────────────────────

class IslamicBackground extends StatelessWidget {
  final Widget child;
  const IslamicBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0, -0.5),
          radius: 1.4,
          colors: [Color(0xFF1A5C4A), Color(0xFF0D3B30), Color(0xFF071E18)],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: GeometricPatternPainter())),
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: CustomPaint(painter: MosqueSilhouettePainter(), size: const Size(double.infinity, 120)),
          ),
          child,
        ],
      ),
    );
  }
}

class GoldDivider extends StatelessWidget {
  const GoldDivider({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(child: Container(height: 0.5, color: const Color(0xFFD4AF37).withOpacity(0.4))),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Container(width: 4, height: 4, decoration: BoxDecoration(color: const Color(0xFFD4AF37), shape: BoxShape.circle, boxShadow: [BoxShadow(color: const Color(0xFFD4AF37).withOpacity(0.8), blurRadius: 4)])),
      ),
      Expanded(child: Container(height: 0.5, color: const Color(0xFFD4AF37).withOpacity(0.4))),
    ]);
  }
}

// ─── HOME SCREEN ───────────────────────────────────────────────────────────

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IslamicBackground(
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildLastReadCard(),
            const SizedBox(height: 20),
            _buildMenuGrid(context),
            const SizedBox(height: 20),
            _buildStatsCard(),
            const SizedBox(height: 80),
          ]),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Assalomu Alaykum', style: TextStyle(color: const Color(0xFFD4AF37).withOpacity(0.7), fontSize: 13, letterSpacing: 1)),
          const SizedBox(height: 2),
          const Text("Qur'on Nuri", style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
        ]),
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(colors: [const Color(0xFFD4AF37).withOpacity(0.2), Colors.transparent]),
                boxShadow: [BoxShadow(color: const Color(0xFFD4AF37).withOpacity(0.3), blurRadius: 12, spreadRadius: 2)],
              ),
            ),
            Text('🌙', style: TextStyle(fontSize: 28, shadows: [Shadow(color: const Color(0xFFD4AF37).withOpacity(0.6), blurRadius: 12)])),
          ],
        ),
      ],
    );
  }

  Widget _buildLastReadCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF1A6B5A), Color(0xFF0D4A3C)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3), width: 0.8),
        boxShadow: [BoxShadow(color: const Color(0xFF1A6B5A).withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text("Oxirgi O'qish", style: TextStyle(color: const Color(0xFFD4AF37).withOpacity(0.8), fontSize: 12, letterSpacing: 1.5, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            const Text("An-Naba'", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Text("Ayat 12", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13)),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFD4AF37), Color(0xFFB8860B)]),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [BoxShadow(color: const Color(0xFFD4AF37).withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: const Text('Davom Etish', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 13)),
            ),
          ]),
        ),
        const SizedBox(width: 12),
        Container(
          width: 70, height: 70,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFD4AF37).withOpacity(0.1),
            border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3)),
          ),
          child: const Center(child: Text('📖', style: TextStyle(fontSize: 36))),
        ),
      ]),
    );
  }

  Widget _buildMenuGrid(BuildContext context) {
    final items = [
      {'icon': '📚', 'title': 'Suralar', 'sub': '114 Sura'},
      {'icon': '❤️', 'title': 'Book', 'sub': '12 saqla'},
      {'icon': '🔍', 'title': 'Qidiruv', 'sub': 'Oyat qidirish'},
      {'icon': '🎧', 'title': 'Audio', 'sub': 'Tinglash'},
    ];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.6),
      itemCount: items.length,
      itemBuilder: (_, i) => _buildMenuCard(items[i]),
    );
  }

  Widget _buildMenuCard(Map<String, String> item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFF1A5C4A).withOpacity(0.9), const Color(0xFF0D3B30).withOpacity(0.95)],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.25), width: 0.8),
      ),
      child: Row(children: [
        Text(item['icon']!, style: const TextStyle(fontSize: 28)),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(item['title']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 2),
          Text(item['sub']!, style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 11)),
        ]),
      ]),
    );
  }

  Widget _buildStatsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0D3B30).withOpacity(0.8),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.2), width: 0.8),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text("O'qish Statistikasi", style: TextStyle(color: const Color(0xFFD4AF37).withOpacity(0.9), fontWeight: FontWeight.w600, fontSize: 14, letterSpacing: 0.5)),
        const SizedBox(height: 14),
        const GoldDivider(),
        const SizedBox(height: 14),
        Row(children: [
          _buildStatItem('104', "O'qilgan Oyatlar", '📖'),
          const SizedBox(width: 20),
          _buildStatItem('5', "O'qilgan Sura", '🕌'),
          const SizedBox(width: 20),
          _buildStatItem('12', 'Kunlik Seriya', '⭐'),
        ]),
      ]),
    );
  }

  Widget _buildStatItem(String value, String label, String icon) {
    return Expanded(
      child: Column(children: [
        Text(icon, style: const TextStyle(fontSize: 22)),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(color: Colors.white.withOpacity(0.55), fontSize: 10), textAlign: TextAlign.center),
      ]),
    );
  }
}

// ─── SURAH LIST SCREEN ─────────────────────────────────────────────────────

class SurahListScreen extends StatelessWidget {
  const SurahListScreen({super.key});

  static final List<Map<String, dynamic>> _surahs = [
    {'num': 1, 'name': 'Al-Fatiha', 'ayahs': 7, 'meaning': 'Ochuvchi'},
    {'num': 2, 'name': 'Al-Baqara', 'ayahs': 286, 'meaning': 'Sigir'},
    {'num': 3, 'name': 'Aal-Imran', 'ayahs': 200, 'meaning': 'Imron oilasi'},
    {'num': 4, "name": "An-Nisa'", 'ayahs': 176, 'meaning': 'Ayollar'},
    {'num': 5, 'name': 'Al-Maida', 'ayahs': 120, 'meaning': 'Dasturxon'},
    {'num': 6, "name": "Al-An'am", 'ayahs': 165, 'meaning': 'Chorva'},
    {'num': 7, "name": "Al-A'raf", 'ayahs': 206, 'meaning': 'Balandliklar'},
    {'num': 36, 'name': 'Ya-Sin', 'ayahs': 83, 'meaning': 'Ya-Sin'},
    {'num': 55, 'name': 'Ar-Rahman', 'ayahs': 78, 'meaning': 'Mehribon'},
    {'num': 78, "name": "An-Naba'", 'ayahs': 40, 'meaning': 'Xabar'},
    {'num': 112, 'name': 'Al-Ikhlas', 'ayahs': 4, 'meaning': 'Samimiylik'},
    {'num': 114, 'name': 'An-Nas', 'ayahs': 6, 'meaning': 'Odamlar'},
  ];

  @override
  Widget build(BuildContext context) {
    return IslamicBackground(
      child: SafeArea(
        child: Column(children: [
          _buildAppBar(),
          _buildSearchBar(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
              itemCount: _surahs.length,
              itemBuilder: (_, i) => _buildSurahCard(_surahs[i]),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(children: [
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3))),
          child: const Icon(Icons.arrow_back_ios_new, color: Color(0xFFD4AF37), size: 16),
        ),
        const Expanded(child: Center(child: Text('Suralar', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)))),
        const Text('🕌', style: TextStyle(fontSize: 24)),
      ]),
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
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Sura nomini qidiring...',
            hintStyle: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 14),
            prefixIcon: Icon(Icons.search, color: const Color(0xFFD4AF37).withOpacity(0.7)),
            suffixIcon: Icon(Icons.mic, color: const Color(0xFFD4AF37).withOpacity(0.7)),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }

  Widget _buildSurahCard(Map<String, dynamic> surah) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFF1A6251).withOpacity(0.6), const Color(0xFF0D3B30).withOpacity(0.9)],
          begin: Alignment.centerLeft, end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.2), width: 0.7),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(children: [
              Container(
                width: 42, height: 42,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(colors: [Color(0xFFD4AF37), Color(0xFFB8860B)]),
                  boxShadow: [BoxShadow(color: const Color(0xFFD4AF37).withOpacity(0.3), blurRadius: 8)],
                ),
                child: Center(child: Text('${surah['num']}', style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 13))),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(surah['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 2),
                  Row(children: [
                    Text('${surah['ayahs']} oyat', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
                    const SizedBox(width: 8),
                    Container(width: 3, height: 3, decoration: BoxDecoration(color: const Color(0xFFD4AF37).withOpacity(0.5), shape: BoxShape.circle)),
                    const SizedBox(width: 8),
                    Text(surah['meaning'], style: TextStyle(color: const Color(0xFFD4AF37).withOpacity(0.7), fontSize: 12)),
                  ]),
                ]),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFD4AF37).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.2)),
                ),
                child: Text(surah['num'] % 2 == 0 ? 'مكية' : 'مدنية', style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 12)),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

// ─── SURAH READER SCREEN ───────────────────────────────────────────────────

class SurahReaderScreen extends StatelessWidget {
  const SurahReaderScreen({super.key});

  static final List<Map<String, String>> _ayahs = [
    {
      'arabic': 'عَمَّ يَتَسَاءَلُونَ',
      'latin': "Amma yatasaa-aluun",
      'uzbek': "Ular nima haqida so'rashar?"
    },
    {
      'arabic': 'عَنِ النَّبَإِ الْعَظِيمِ',
      'latin': "Anin-naba-il azwiim",
      'uzbek': "Buyuk xabar haqida."
    },
    {
      'arabic': 'الَّذِي هُمْ فِيهِ مُخْتَلِفُونَ',
      'latin': "Allazii hum fiihi mukhtalifuun",
      'uzbek': "Ular haqida ixtilof qilishmoqda."
    },
    {
      'arabic': 'كَلَّا سَيَعْلَمُونَ',
      'latin': "Kallaa sayya'lamuun",
      'uzbek': "Yo'q, albatta bilib olajaqlar!"
    },
    {
      'arabic': 'وَجَعَلْنَا نَوْمَكُمْ سُبَاتًا',
      'latin': "Wa ja'alnaa nawmakum subaataa",
      'uzbek': 'Biz uyqungizni dam olish vaqti qilib qo\'ydik.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return IslamicBackground(
      child: SafeArea(
        child: Column(children: [
          _buildHeader(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
              itemCount: _ayahs.length,
              itemBuilder: (_, i) => _buildAyahCard(_ayahs[i], i + 1),
            ),
          ),
          //_buildBottomControls(),
        ]),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [const Color(0xFF1A6B5A).withOpacity(0.8), Colors.transparent], begin: Alignment.topCenter, end: Alignment.bottomCenter),
      ),
      child: Column(children: [
        Row(children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3))),
            child: const Icon(Icons.arrow_back_ios_new, color: Color(0xFFD4AF37), size: 16),
          ),
          const Spacer(),
          Column(children: [
            const Text("An-Naba'", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            Text('Surah 78', style: TextStyle(color: const Color(0xFFD4AF37).withOpacity(0.7), fontSize: 12)),
          ]),
          const Spacer(),
          const Text('🔔', style: TextStyle(fontSize: 22)),
        ]),
        const SizedBox(height: 12),
        const GoldDivider(),
      ]),
    );
  }

  Widget _buildAyahCard(Map<String, String> ayah, int number) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF5F0E8), Color(0xFFEDE5D0)],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.25), blurRadius: 12, offset: const Offset(0, 4))],
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.5), width: 0.8),
      ),
      child: Stack(children: [
        Positioned.fill(child: CustomPaint(painter: ParchmentTexturePainter())),
        Padding(
          padding: const EdgeInsets.all(18),
          child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Container(
                width: 32, height: 32,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: [Color(0xFFD4AF37), Color(0xFFB8860B)]),
                ),
                child: Center(child: Text('$number', style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12))),
              ),
              const Icon(Icons.bookmark_border, color: Color(0xFFB8860B), size: 20),
            ]),
            const SizedBox(height: 12),
            Text(
              ayah['arabic']!,
              style: const TextStyle(fontSize: 28, color: Color(0xFF1A3B2E), height: 2.0, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 12),
            Container(height: 0.5, color: const Color(0xFFD4AF37).withOpacity(0.5)),
            const SizedBox(height: 10),
            Text(
              ayah['latin']!,
              style: const TextStyle(fontSize: 13, color: Color(0xFF2D6B52), fontStyle: FontStyle.italic, height: 1.4),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              ayah['uzbek']!,
              style: const TextStyle(fontSize: 15, color: Color(0xFF1A3B2E), height: 1.5),
              textAlign: TextAlign.center,
            ),
          ]),
        ),
      ]),
    );
  }

  Widget _buildBottomControls() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.transparent, const Color(0xFF071E18).withOpacity(0.95)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
      ),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        Container(
          width: 44, height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.5)),
            color: const Color(0xFF1A5C4A).withOpacity(0.5),
          ),
          child: const Icon(Icons.arrow_back_ios, color: Color(0xFFD4AF37), size: 18),
        ),
        Container(
          width: 56, height: 56,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: [Color(0xFFD4AF37), Color(0xFFB8860B)]),
            boxShadow: [BoxShadow(color: Color(0xFFD4AF37), blurRadius: 16, spreadRadius: 1)],
          ),
          child: const Center(child: Text('☪', style: TextStyle(color: Colors.black, fontSize: 24))),
        ),
        Container(
          width: 44, height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.5)),
            color: const Color(0xFF1A5C4A).withOpacity(0.5),
          ),
          child: const Icon(Icons.arrow_forward_ios, color: Color(0xFFD4AF37), size: 18),
        ),
      ]),
    );
  }
}

// ─── SETTINGS SCREEN ───────────────────────────────────────────────────────

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkTheme = true;
  bool _translation = true;
  bool _transliteration = false;
  bool _rememberPosition = true;
  double _fontSize = 0.6;

  @override
  Widget build(BuildContext context) {
    return IslamicBackground(
      child: SafeArea(
        child: Column(children: [
          _buildHeader(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
              children: [
                _buildSectionTitle('Ko\'rinish'),
                _buildToggleTile('Mavzu', 'Yorug\' / To\'q', Icons.brightness_6_outlined, _darkTheme, (v) => setState(() => _darkTheme = v)),
                const SizedBox(height: 8),
                _buildSliderTile(),
                const SizedBox(height: 16),
                _buildSectionTitle('O\'qish'),
                _buildToggleTile('Tarjima', 'O\'zbek tarjimasi', Icons.translate, _translation, (v) => setState(() => _translation = v)),
                const SizedBox(height: 8),
                _buildToggleTile('Transliteratsiya', 'Lotin yozuvi', Icons.text_fields, _transliteration, (v) => setState(() => _transliteration = v)),
                const SizedBox(height: 8),
                _buildToggleTile("Oxirgi Joyni Eslab Qolish", 'Auto-saqlash', Icons.bookmark_outline, _rememberPosition, (v) => setState(() => _rememberPosition = v)),
                const SizedBox(height: 16),
                _buildSectionTitle('Ilova'),
                _buildNavTile('Ilova Haqida', Icons.info_outline),
                const SizedBox(height: 8),
                _buildNavTile('Maxfiylik Siyosati', Icons.privacy_tip_outlined),
                const SizedBox(height: 8),
                _buildNavTile('Baholash', Icons.star_outline),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Column(children: [
        Row(children: [
          const Text('Sozlamalar', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          const Spacer(),
          const Text('⚙️', style: TextStyle(fontSize: 24)),
        ]),
        const SizedBox(height: 12),
        const GoldDivider(),
      ]),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(title, style: TextStyle(color: const Color(0xFFD4AF37).withOpacity(0.8), fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1.5)),
    );
  }

  Widget _buildToggleTile(String title, String sub, IconData icon, bool value, ValueChanged<bool> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A5C4A).withOpacity(0.3),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.15), width: 0.7),
      ),
      child: Row(children: [
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(color: const Color(0xFFD4AF37).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: const Color(0xFFD4AF37), size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
          Text(sub, style: TextStyle(color: Colors.white.withOpacity(0.45), fontSize: 12)),
        ])),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: const Color(0xFFD4AF37),
          activeTrackColor: const Color(0xFFD4AF37).withOpacity(0.3),
          inactiveThumbColor: Colors.white.withOpacity(0.5),
          inactiveTrackColor: Colors.white.withOpacity(0.1),
        ),
      ]),
    );
  }

  Widget _buildSliderTile() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A5C4A).withOpacity(0.3),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.15), width: 0.7),
      ),
      child: Column(children: [
        Row(children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(color: const Color(0xFFD4AF37).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.format_size, color: Color(0xFFD4AF37), size: 18),
          ),
          const SizedBox(width: 12),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text("Matn O'lchami", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
            Text('Shrift hajmi', style: TextStyle(color: Color(0x73FFFFFF), fontSize: 12)),
          ])),
          Container(
            width: 28, height: 28,
            decoration: const BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(colors: [Color(0xFFD4AF37), Color(0xFFB8860B)])),
            child: Center(child: Text('A', style: TextStyle(color: Colors.black, fontSize: 8 + _fontSize * 8, fontWeight: FontWeight.bold))),
          ),
        ]),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: const Color(0xFFD4AF37),
            inactiveTrackColor: const Color(0xFFD4AF37).withOpacity(0.2),
            thumbColor: const Color(0xFFD4AF37),
            overlayColor: const Color(0xFFD4AF37).withOpacity(0.2),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
          ),
          child: Slider(value: _fontSize, onChanged: (v) => setState(() => _fontSize = v)),
        ),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('A', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
          Text('A', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 20, fontWeight: FontWeight.bold)),
        ]),
      ]),
    );
  }

  Widget _buildNavTile(String title, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A5C4A).withOpacity(0.3),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.15), width: 0.7),
      ),
      child: Row(children: [
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(color: const Color(0xFFD4AF37).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: const Color(0xFFD4AF37), size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15))),
        Icon(Icons.arrow_forward_ios, color: const Color(0xFFD4AF37).withOpacity(0.6), size: 16),
      ]),
    );
  }
}

// ─── CUSTOM PAINTERS ───────────────────────────────────────────────────────

class GeometricPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD4AF37).withOpacity(0.04)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    const spacing = 60.0;
    for (double x = 0; x < size.width + spacing; x += spacing) {
      for (double y = 0; y < size.height + spacing; y += spacing) {
        _drawStar(canvas, Offset(x, y), 20, paint);
      }
    }
  }

  void _drawStar(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    for (int i = 0; i < 8; i++) {
      final angle = (i * math.pi / 4) - math.pi / 2;
      final r = i % 2 == 0 ? radius : radius * 0.5;
      final x = center.dx + r * math.cos(angle);
      final y = center.dy + r * math.sin(angle);
      if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}

class MosqueSilhouettePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0A2E24).withOpacity(0.7)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height);

    double x = 0;
    final w = size.width;

    path.lineTo(x, size.height * 0.65);
    path.lineTo(x + w * 0.04, size.height * 0.65);
    path.lineTo(x + w * 0.04, size.height * 0.5);
    path.lineTo(x + w * 0.06, size.height * 0.5);
    path.lineTo(x + w * 0.06, size.height * 0.35);
    _addMinaret(path, x + w * 0.07, size.height * 0.35, size.height * 0.15);
    path.lineTo(x + w * 0.1, size.height * 0.5);
    path.lineTo(x + w * 0.12, size.height * 0.5);
    _addDome(path, x + w * 0.2, size.height * 0.55, w * 0.14, size.height * 0.2);
    path.lineTo(x + w * 0.34, size.height * 0.65);
    _addDome(path, x + w * 0.5, size.height * 0.45, w * 0.2, size.height * 0.3);
    path.lineTo(x + w * 0.7, size.height * 0.65);
    _addDome(path, x + w * 0.8, size.height * 0.55, w * 0.12, size.height * 0.2);
    path.lineTo(x + w * 0.92, size.height * 0.65);
    path.lineTo(x + w * 0.93, size.height * 0.5);
    _addMinaret(path, x + w * 0.94, size.height * 0.5, size.height * 0.12);
    path.lineTo(x + w * 0.96, size.height * 0.65);
    path.lineTo(w, size.height * 0.65);
    path.lineTo(w, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  void _addDome(Path path, double cx, double baseY, double width, double height) {
    path.lineTo(cx - width / 2, baseY);
    path.quadraticBezierTo(cx, baseY - height, cx + width / 2, baseY);
  }

  void _addMinaret(Path path, double x, double baseY, double height) {
    path.lineTo(x, baseY);
    path.lineTo(x, baseY - height);
    path.lineTo(x + 2, baseY - height - 6);
    path.lineTo(x + 4, baseY - height);
    path.lineTo(x + 4, baseY);
  }

  @override
  bool shouldRepaint(_) => false;
}

class ParchmentTexturePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD4AF37).withOpacity(0.03)
      ..strokeWidth = 0.4
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < 8; i++) {
      final y = size.height * (i + 1) / 9;
      canvas.drawLine(Offset(10, y), Offset(size.width - 10, y), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
