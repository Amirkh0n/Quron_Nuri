import 'package:flutter/material.dart';
import '../../widgets/islamic_background.dart';
import '../../widgets/gold_divider.dart';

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