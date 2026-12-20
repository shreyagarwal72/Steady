import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/models/habit.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/widgets/pastel_header_blob.dart';
import 'habit_detail_sheet.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final habits = ref.watch(habitsProvider);
    final selectedDate = ref.watch(selectedDateProvider);
    final selectedSlot = ref.watch(selectedSlotProvider);
    final userName = ref.watch(userNameProvider);

    final filtered = selectedSlot == TimeOfDaySlot.allDay
        ? habits
        : habits.where((h) => h.slot == selectedSlot || h.slot == TimeOfDaySlot.allDay).toList();

    final doneCount = filtered.where((h) => h.isCompletedOn(selectedDate)).length;
    final today = DateTime.now();
    final weekStart = today.subtract(Duration(days: today.weekday - 1));

    return Stack(
      children: [
        const PastelHeaderBlob(),
        SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 104),
            children: [
              // Header
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: isDark ? AppColors.orangeSoftDark : AppColors.orangeSoftLight,
                    child: Text(
                      userName.isNotEmpty ? userName[0].toUpperCase() : 'A',
                      style: const TextStyle(
                        color: AppColors.orange,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Hello, $userName', style: Theme.of(context).textTheme.titleMedium),
                        Text(
                          DateFormat('EEE, d MMM').format(selectedDate),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  _CircleIconButton(
                    icon: LucideIcons.search,
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Daily Focus Hero Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: isDark ? AppColors.orangeSoftDark : AppColors.orangeSoftLight,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: const Text(
                                'DAILY FOCUS',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.6,
                                  color: AppColors.orange,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text('Morning Reset', style: Theme.of(context).textTheme.headlineMedium),
                            const SizedBox(height: 6),
                            Text(
                              'Complete your core routine before 09:00 AM.',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 78,
                        height: 78,
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.orangeSoftDark : AppColors.orangeSoftLight,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          LucideIcons.alarmClock,
                          size: 38,
                          color: AppColors.orange,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // 7-Day Pill Calendar Strip
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(7, (i) {
                  final day = weekStart.add(Duration(days: i));
                  final isSelected = _sameDay(day, selectedDate);
                  final allDone = habits.isNotEmpty && habits.every((h) => h.isCompletedOn(day));
                  final anyDone = habits.any((h) => h.isCompletedOn(day));

                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        ref.read(selectedDateProvider.notifier).state = day;
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        curve: Curves.easeOutCubic,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.orange : Colors.transparent,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Column(
                          children: [
                            Text(
                              DateFormat('E').format(day).substring(0, 3),
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? Colors.white
                                    : Theme.of(context).textTheme.bodySmall?.color,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              width: 30,
                              height: 30,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isSelected
                                    ? Colors.white
                                    : anyDone
                                        ? (isDark ? AppColors.mintSoftDark : AppColors.mintSoftLight)
                                        : Theme.of(context).colorScheme.surface,
                              ),
                              child: allDone && !isSelected
                                  ? const Icon(LucideIcons.check, size: 14, color: AppColors.mint)
                                  : Text(
                                      '${day.day}',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: isSelected
                                            ? AppColors.orange
                                            : anyDone
                                                ? AppColors.mint
                                                : Theme.of(context).colorScheme.onSurface,
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 18),

              // Time of Day Chips
              Text('Time of Day', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 10),
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: TimeOfDaySlot.values.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, i) {
                    final slot = TimeOfDaySlot.values[i];
                    final active = slot == selectedSlot;
                    return GestureDetector(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        ref.read(selectedSlotProvider.notifier).state = slot;
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: active
                              ? (isDark ? AppColors.orangeDark : AppColors.lightInk)
                              : Theme.of(context).colorScheme.surface,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: active
                                ? Colors.transparent
                                : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                          ),
                        ),
                        child: Text(
                          slot.label,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: active
                                ? Colors.white
                                : Theme.of(context).textTheme.bodySmall?.color,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 18),

              // Habits List Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Today's Habits (${filtered.length})",
                      style: Theme.of(context).textTheme.titleMedium),
                  Text(
                    '$doneCount / ${filtered.length} done',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Habit Cards or calm empty state
              if (filtered.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
                    child: Column(
                      children: [
                        Icon(
                          LucideIcons.sparkles,
                          size: 28,
                          color: Theme.of(context).textTheme.bodySmall?.color,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'No habits scheduled for this slot.',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...filtered.map((habit) {
                final completed = habit.isCompletedOn(selectedDate);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _HabitCard(
                    habit: habit,
                    completed: completed,
                    onToggle: () {
                      HapticFeedback.lightImpact();
                      ref.read(habitsProvider.notifier).toggleHabitForDate(habit.id, selectedDate);
                    },
                    onLongPress: () {
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Theme.of(context).colorScheme.surface,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                        ),
                        builder: (_) => HabitDetailSheet(
                          habit: habit,
                          selectedDate: selectedDate,
                        ),
                      );
                    },
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

class _HabitCard extends StatelessWidget {
  const _HabitCard({
    required this.habit,
    required this.completed,
    required this.onToggle,
    required this.onLongPress,
  });

  final Habit habit;
  final bool completed;
  final VoidCallback onToggle;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      child: InkWell(
        onTap: onToggle,
        onLongPress: onLongPress,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: isDark ? habit.tintFg.withOpacity(0.18) : habit.tintBg,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(_resolveIcon(habit.iconKey), size: 20, color: habit.tintFg),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      habit.title,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            decoration: completed ? TextDecoration.lineThrough : null,
                            color: completed
                                ? Theme.of(context).textTheme.bodySmall?.color
                                : null,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${habit.targetValue} ${habit.unit} · ${habit.slot.label}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: completed ? AppColors.mint : Colors.transparent,
                  border: Border.all(
                    color: completed ? AppColors.mint : AppColors.lightInkTertiary,
                    width: 2,
                  ),
                ),
                child: completed
                    ? const Icon(LucideIcons.check, size: 14, color: Colors.white)
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _resolveIcon(String key) {
    switch (key) {
      case 'droplet':
        return LucideIcons.droplet;
      case 'book':
        return LucideIcons.bookOpen;
      case 'coffee':
        return LucideIcons.wind;
      case 'activity':
        return LucideIcons.footprints;
      default:
        return LucideIcons.checkCircle2;
    }
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Theme.of(context).colorScheme.surface,
          border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        child: Icon(icon, size: 18),
      ),
    );
  }
}
