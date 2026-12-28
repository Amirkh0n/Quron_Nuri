import 'package:flutter/material.dart';
import 'navigation/main_navigation.dart';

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
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD4AF37),
          secondary: Color(0xFF1A6B5A),
          surface: Color(0xFF0D3B30),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(decoration: TextDecoration.none),
        ),
        fontFamily: 'serif',
      ),
      home: const MainNavigation(),
    );
  }
}