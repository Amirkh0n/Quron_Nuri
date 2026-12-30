import 'package:flutter/services.dart';

/// Kunlik eslatma (Android tomoni: Reminder.kt).
class Reminder {
  static const _channel = MethodChannel('quron_nuri/reminder');

  /// Bildirishnomaga ruxsat berilmasa false.
  static Future<bool> set(int hour, int minute) async =>
      await _channel.invokeMethod<bool>(
          'set', {'hour': hour, 'minute': minute}) ??
      false;

  static Future<void> cancel() => _channel.invokeMethod('cancel');
}
