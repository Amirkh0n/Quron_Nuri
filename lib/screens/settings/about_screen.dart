import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ilova haqida')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text("Qur'on Nuri Qur'onni har kuni oz-ozdan yodlashga yordam beradi."),
          SizedBox(height: 16),
          Text('Audio', style: TextStyle(fontWeight: FontWeight.bold)),
          Text('Qori: Mishari Rashid al-Afasiy. Manba: cdn.islamic.network'),
          SizedBox(height: 16),
          Text('Maxfiylik', style: TextStyle(fontWeight: FontWeight.bold)),
          Text("Natijalar va sozlamalar ilovada, telefoningizda saqlanadi. "
              "Ilovada akkaunt, reklama va statistika yig'ish yo'q. Internet "
              "faqat audio yuklash uchun ishlatiladi; bunda audio serveri "
              "odatdagidek IP manzilingizni ko'radi."),
        ],
      ),
    );
  }
}
