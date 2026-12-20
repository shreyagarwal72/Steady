import '../models/habit.dart';

class StreakCalculator {
  StreakCalculator._();

  static int currentStreak(Habit habit, {DateTime? now}) {
    final today = _dateOnly(now ?? DateTime.now());
    int streak = 0;
    DateTime cursor = habit.isCompletedOn(today)
        ? today
        : today.subtract(const Duration(days: 1));

    while (habit.isCompletedOn(cursor)) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  static int bestStreak(Habit habit) {
    if (habit.completedDates.isEmpty) return 0;
    final dates = habit.completedDates
        .map(DateTime.parse)
        .toList()
      ..sort();
    int best = 1;
    int run = 1;
    for (int i = 1; i < dates.length; i++) {
      final diff = dates[i].difference(dates[i - 1]).inDays;
      if (diff == 1) {
        run++;
        if (run > best) best = run;
      } else if (diff > 1) {
        run = 1;
      }
    }
    return best;
  }

  static double weeklyCompletionRate(List<Habit> habits, {DateTime? now}) {
    if (habits.isEmpty) return 0;
    final today = _dateOnly(now ?? DateTime.now());
    int totalSlots = habits.length * 7;
    int completed = 0;
    for (final h in habits) {
      for (int i = 0; i < 7; i++) {
        if (h.isCompletedOn(today.subtract(Duration(days: i)))) {
          completed++;
        }
      }
    }
    return totalSlots == 0 ? 0 : completed / totalSlots;
  }

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
}
