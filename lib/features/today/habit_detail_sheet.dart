import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/models/habit.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/streak_calculator.dart';

class HabitDetailSheet extends ConsumerWidget {
  const HabitDetailSheet({
    super.key,
    required this.habit,
    required this.selectedDate,
  });

  final Habit habit;
  final DateTime selectedDate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final current = StreakCalculator.currentStreak(habit);
    final best = StreakCalculator.bestStreak(habit);
    final completed = habit.isCompletedOn(selectedDate);
    final today = DateTime.now();

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkInkTertiary : AppColors.lightInkTertiary,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(habit.category, style: Theme.of(context).textTheme.bodySmall),
                    const SizedBox(height: 2),
                    Text(habit.title, style: Theme.of(context).textTheme.headlineMedium),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  ref.read(habitsProvider.notifier).deleteHabit(habit.id);
                  Navigator.of(context).pop();
                },
                icon: const Icon(LucideIcons.trash2, size: 18, color: Colors.redAccent),
                tooltip: 'Delete habit',
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _StatPill(label: 'Current Streak', value: '$current days'),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatPill(label: 'Best Streak', value: '$best days'),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text('Last 12 Weeks', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          // 12-week minimal orange contribution grid
          Wrap(
            spacing: 5,
            runSpacing: 5,
            children: List.generate(84, (idx) {
              final day = today.subtract(Duration(days: 83 - idx));
              final done = habit.isCompletedOn(day);
              return Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: done
                      ? AppColors.orange
                      : (isDark ? AppColors.darkMuted : AppColors.lightMuted),
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                HapticFeedback.lightImpact();
                ref.read(habitsProvider.notifier).toggleHabitForDate(habit.id, selectedDate);
                Navigator.of(context).pop();
              },
              icon: Icon(completed ? LucideIcons.rotateCcw : LucideIcons.check, size: 18),
              label: Text(completed ? 'Mark Incomplete' : 'Mark Complete'),
              style: ElevatedButton.styleFrom(
                backgroundColor: completed ? AppColors.lightInk : AppColors.orange,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: const StadiumBorder(),
                textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkMuted : AppColors.lightMuted,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 2),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
          ),
        ],
      ),
    );
  }
}
