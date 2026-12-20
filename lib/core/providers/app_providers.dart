import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/habit.dart';
import '../theme/app_colors.dart';

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.light);

final privacyLockEnabledProvider = StateProvider<bool>((ref) => false);

final selectedDateProvider = StateProvider<DateTime>((ref) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
});

final selectedSlotProvider = StateProvider<TimeOfDaySlot>(
  (ref) => TimeOfDaySlot.allDay,
);

final userNameProvider = StateProvider<String>((ref) => 'Alex');

class HabitsNotifier extends StateNotifier<List<Habit>> {
  HabitsNotifier() : super(_seedHabits());

  void toggleHabitForDate(String habitId, DateTime date) {
    state = [
      for (final h in state)
        if (h.id == habitId) h.toggleDate(date) else h,
    ];
  }

  void addHabit(Habit habit) {
    state = [...state, habit];
  }

  void deleteHabit(String habitId) {
    state = state.where((h) => h.id != habitId).toList();
  }

  static List<Habit> _seedHabits() {
    final today = DateTime.now();
    String key(int daysAgo) {
      final d = today.subtract(Duration(days: daysAgo));
      return '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
    }

    return [
      Habit(
        id: 'water',
        title: 'Drink 8 Glasses of Water',
        category: 'Health',
        slot: TimeOfDaySlot.allDay,
        type: HabitType.count,
        targetValue: 8,
        unit: 'glasses',
        tintBg: AppColors.mintSoftLight,
        tintFg: AppColors.mint,
        iconKey: 'droplet',
        completedDates: {key(0), key(1), key(2), key(3), key(5)},
      ),
      Habit(
        id: 'read',
        title: 'Read Non-Fiction',
        category: 'Essential',
        slot: TimeOfDaySlot.evening,
        type: HabitType.duration,
        targetValue: 30,
        unit: 'min',
        tintBg: AppColors.orangeSoftLight,
        tintFg: AppColors.orange,
        iconKey: 'book',
        completedDates: {key(1), key(2), key(4)},
      ),
      Habit(
        id: 'breath',
        title: 'Mindful Breathing',
        category: 'Mindfulness',
        slot: TimeOfDaySlot.morning,
        type: HabitType.duration,
        targetValue: 10,
        unit: 'min',
        tintBg: AppColors.lavenderSoft,
        tintFg: AppColors.lavenderInk,
        iconKey: 'coffee',
        completedDates: {key(1), key(2), key(3)},
      ),
      Habit(
        id: 'walk',
        title: 'Evening Walk',
        category: 'Exercise',
        slot: TimeOfDaySlot.afternoon,
        type: HabitType.count,
        targetValue: 4500,
        unit: 'steps',
        tintBg: AppColors.skySoft,
        tintFg: AppColors.skyInk,
        iconKey: 'activity',
        completedDates: {key(1), key(3), key(6)},
      ),
    ];
  }
}

final habitsProvider = StateNotifierProvider<HabitsNotifier, List<Habit>>(
  (ref) => HabitsNotifier(),
);
