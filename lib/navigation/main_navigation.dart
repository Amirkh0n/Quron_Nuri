import 'package:flutter/material.dart';
import '../screens/home/home_screen.dart';
import '../screens/surah/surah_list_screen.dart';
import '../screens/surah/surah_reader_screen.dart';
import '../screens/settings/settings_screen.dart';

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
    //const SurahReaderScreen(1, "Al-Fatiha"),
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
            // NavigationDestination(icon: Icon(Icons.chrome_reader_mode_outlined, color: Color(0xFF8BB8AF)), selectedIcon: Icon(Icons.chrome_reader_mode, color: Color(0xFFD4AF37)), label: "O'qish"),
            NavigationDestination(icon: Icon(Icons.settings_outlined, color: Color(0xFF8BB8AF)), selectedIcon: Icon(Icons.settings, color: Color(0xFFD4AF37)), label: 'Sozlamalar'),
          ],
        ),
      ),
    );
  }
}