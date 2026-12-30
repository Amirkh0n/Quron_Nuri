import 'package:flutter/material.dart';
import '../../widgets/islamic_background.dart';
import '../../widgets/gold_divider.dart';
import '../../logic/learning_controller.dart';
import '../learn/known_surahs_screen.dart';


class SettingsScreen extends StatefulWidget {
  final LearningController controller;

  const SettingsScreen({super.key, required this.controller});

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
                _buildSectionTitle('Yodlash'),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (routeContext) => KnownSurahsScreen(
                        controller: widget.controller,
                        onSaved: () => Navigator.pop(routeContext),
                      ),
                    ),
                  ),
                  child: _buildNavTile('Biladigan suralarim', Icons.checklist),
                ),
                const SizedBox(height: 16),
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