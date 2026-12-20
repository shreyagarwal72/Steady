import 'dart:convert';
import '../models/habit.dart';

class BackupService {
  BackupService._();

  static String exportHabitsToJson(List<Habit> habits) {
    final payload = {
      'version': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'habits': habits.map((h) => h.toJson()).toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }
}
