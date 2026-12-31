import 'package:flutter/material.dart';

import '../../logic/learning_controller.dart';
import '../../reminder.dart';
import '../../widgets/islamic_background.dart';
import '../learn/known_surahs_screen.dart';
import 'about_screen.dart';
import 'audio_screen.dart';

class SettingsScreen extends StatelessWidget {
  final LearningController controller;

  const SettingsScreen({super.key, required this.controller});

  Future<void> _pickReminder(BuildContext context) async {
    final saved = controller.reminderMinutes;
    final time = await showTimePicker(
      context: context,
      initialTime: saved < 0
          ? const TimeOfDay(hour: 20, minute: 0)
          : TimeOfDay(hour: saved ~/ 60, minute: saved % 60),
    );
    if (time == null) return;
    final allowed = await Reminder.set(time.hour, time.minute);
    await controller.setPref(
        'reminder', allowed ? time.hour * 60 + time.minute : -1);
    if (!allowed && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Bildirishnomaga ruxsat berilmadi.')));
    }
  }

  void _open(BuildContext context, WidgetBuilder builder) =>
      Navigator.push(context, MaterialPageRoute(builder: builder));

  @override
  Widget build(BuildContext context) {
    return IslamicBackground(
      child: SafeArea(
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            final reminder = controller.reminderMinutes;
            return Material(
              type: MaterialType.transparency,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const Text('Sozlamalar',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  ListTile(
                    leading: const Icon(Icons.checklist),
                    title: const Text('Biladigan suralarim'),
                    onTap: () => _open(
                      context,
                      (route) => KnownSurahsScreen(
                        controller: controller,
                        onSaved: () => Navigator.pop(route),
                      ),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.repeat),
                    title: const Text('Tinglash takrori'),
                    trailing: DropdownButton<int>(
                      value: controller.repeatCount,
                      items: [
                        for (final n in const [1, 3, 5, 7, 10])
                          DropdownMenuItem(value: n, child: Text('$n marta')),
                      ],
                      onChanged: (n) => controller.setPref('repeat', n!),
                    ),
                  ),
                  SwitchListTile(
                    secondary: const Icon(Icons.text_fields),
                    title: const Text('Arab yozuvi'),
                    value: controller.showArabic,
                    onChanged: (v) => controller.setPref('arabic', v ? 1 : 0),
                  ),
                  SwitchListTile(
                    secondary: const Icon(Icons.translate),
                    title: const Text('Tarjima'),
                    value: controller.showTranslation,
                    onChanged: (v) =>
                        controller.setPref('translation', v ? 1 : 0),
                  ),
                  ListTile(
                    leading: const Icon(Icons.format_size),
                    title: const Text("Yodlash matni o'lchami"),
                    subtitle: Slider(
                      min: 80,
                      max: 140,
                      divisions: 6,
                      label: '${controller.fontPercent}%',
                      value: controller.fontPercent.toDouble(),
                      onChanged: (v) => controller.setPref('font', v.round()),
                    ),
                  ),
                  SwitchListTile(
                    secondary: const Icon(Icons.notifications_outlined),
                    title: const Text('Kunlik eslatma'),
                    subtitle: Text(reminder < 0
                        ? "O'chiq"
                        : TimeOfDay(
                                hour: reminder ~/ 60, minute: reminder % 60)
                            .format(context)),
                    value: reminder >= 0,
                    onChanged: (on) async {
                      if (on) {
                        await _pickReminder(context);
                      } else {
                        await Reminder.cancel();
                        await controller.setPref('reminder', -1);
                      }
                    },
                  ),
                  if (reminder >= 0)
                    ListTile(
                      leading: const Icon(Icons.schedule),
                      title: const Text("Eslatma vaqtini o'zgartirish"),
                      onTap: () => _pickReminder(context),
                    ),
                  ListTile(
                    leading: const Icon(Icons.download_for_offline_outlined),
                    title: const Text('Audio va xotira'),
                    onTap: () => _open(
                        context, (_) => AudioScreen(controller: controller)),
                  ),
                  ListTile(
                    leading: const Icon(Icons.info_outline),
                    title: const Text('Ilova haqida va maxfiylik'),
                    onTap: () => _open(context, (_) => const AboutScreen()),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
