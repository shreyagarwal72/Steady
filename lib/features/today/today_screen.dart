import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../core/models/habit.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/widgets/app_widgets.dart';
import '../../shared/widgets/pastel_header_blob.dart';
import 'habit_detail_sheet.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = isDarkOf(context);
    final t = Theme.of(context).textTheme;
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
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 120),
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: dark ? AppColors.orangeSoftDark : AppColors.orange,
                    child: Text(
                      userName.isNotEmpty ? userName[0].toUpperCase() : 'A',
                      style: t.titleMedium?.copyWith(color: Colors.white),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text('Hello, $userName', style: t.titleMedium),
                        Text('Today ${DateFormat('dd MMM').format(selectedDate)}', style: t.bodySmall),
                      ],
                    ),
                  ),
                  RoundIconButton(icon: Icons.search_rounded, onTap: () {}),
                ],
              ),
              const SizedBox(height: 22),

              // Hero card
              AppCard(
                padding: const EdgeInsets.fromLTRB(22, 22, 12, 20),
                radius: 32,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Daily\nFocus', style: t.headlineLarge),
                          const SizedBox(height: 8),
                          Text('Finish your core routine before 09:00 AM', style: t.bodySmall),
                          const SizedBox(height: 14),
                          _ProgressDots(done: doneCount, total: filtered.length),
                        ],
                      ),
                    ),
                    const AlarmIllustration(size: 120),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Week strip: tall pills
              SizedBox(
                height: 108,
                child: Row(
                  children: List.generate(7, (i) {
                    final day = weekStart.add(Duration(days: i));
                    final selected = _sameDay(day, selectedDate);
                    final done = habits.isNotEmpty && habits.every((h) => h.isCompletedOn(day));
                    final future = day.isAfter(DateTime(today.year, today.month, today.day));
                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          ref.read(selectedDateProvider.notifier).state = day;
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 240),
                          curve: Curves.easeOutCubic,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.orange
                                : Theme.of(context).colorScheme.surface.withOpacity(dark ? 1 : 0.85),
                            borderRadius: BorderRadius.circular(999),
                            boxShadow: selected
                                ? [BoxShadow(color: AppColors.orange.withOpacity(0.35), blurRadius: 14, offset: const Offset(0, 6))]
                                : null,
                          ),
                          child: Column(
                            children: [
                              Text(
                                DateFormat('E').format(day),
                                style: t.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: selected ? Colors.white : null,
                                ),
                              ),
                              const Spacer(),
                              Container(
                                width: 30,
                                height: 30,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: selected
                                      ? Colors.white
                                      : done
                                          ? (dark ? AppColors.mintSoftDark : AppColors.mintSoftLight)
                                          : Colors.transparent,
                                  border: (!selected && !done)
                                      ? Border.all(color: future ? Colors.transparent : const Color(0x22121212))
                                      : null,
                                ),
                                child: done && !selected
                                    ? const Icon(Icons.check_rounded, size: 16, color: AppColors.mint)
                                    : Text(
                                        '${day.day}',
                                        style: t.bodySmall?.copyWith(
                                          fontWeight: FontWeight.w800,
                                          color: selected ? AppColors.orange : null,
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
              ),
              const SizedBox(height: 26),

              Text('Available hours', style: t.titleLarge),
              const SizedBox(height: 12),
              SizedBox(
                height: 46,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: TimeOfDaySlot.values.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, i) {
                    final slot = TimeOfDaySlot.values[i];
                    return PillChip(
                      label: slot.label,
                      active: slot == selectedSlot,
                      onTap: () => ref.read(selectedSlotProvider.notifier).state = slot,
                    );
                  },
                ),
              ),
              const SizedBox(height: 26),

              SectionTitle(
                '${selectedSlot.label} (${filtered.length})',
                trailing: '$doneCount of ${filtered.length} done',
              ),
              const SizedBox(height: 12),

              if (filtered.isEmpty)
                AppCard(
                  padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                  child: Center(
                    child: Column(
                      children: [
                        const Icon(Icons.wb_twilight_rounded, size: 30, color: AppColors.orange),
                        const SizedBox(height: 10),
                        Text('Nothing scheduled for this slot', style: t.bodySmall),
                      ],
                    ),
                  ),
                )
              else
                ...filtered.map((habit) {
                  final completed = habit.isCompletedOn(selectedDate);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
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
                            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                          ),
                          builder: (_) => HabitDetailSheet(habit: habit, selectedDate: selectedDate),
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

class _ProgressDots extends StatelessWidget {
  const _ProgressDots({required this.done, required this.total});
  final int done, total;

  @override
  Widget build(BuildContext context) {
    final n = total.clamp(0, 5);
    return Row(
      children: [
        for (var i = 0; i < n; i++)
          Container(
            width: 22,
            height: 8,
            margin: const EdgeInsets.only(right: 4),
            decoration: BoxDecoration(
              color: i < done ? AppColors.mint : const Color(0x1F121212),
              borderRadius: BorderRadius.circular(99),
            ),
          ),
        if (total > 0) ...[
          const SizedBox(width: 6),
          Text('$done/$total', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800)),
        ],
      ],
    );
  }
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
    final dark = isDarkOf(context);
    final t = Theme.of(context).textTheme;
    return AppCard(
      radius: 26,
      padding: const EdgeInsets.fromLTRB(14, 14, 16, 14),
      onTap: onToggle,
      onLongPress: onLongPress,
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: dark ? habit.tintFg.withOpacity(0.18) : habit.tintBg,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(_resolveIcon(habit.iconKey), size: 24, color: habit.tintFg),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  habit.title,
                  style: t.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    decoration: completed ? TextDecoration.lineThrough : null,
                    color: completed ? t.bodySmall?.color : null,
                  ),
                ),
                const SizedBox(height: 3),
                Text('${habit.targetValue} ${habit.unit} · ${habit.slot.label}', style: t.bodySmall),
              ],
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutBack,
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: completed ? AppColors.mint : Colors.transparent,
              border: Border.all(color: completed ? AppColors.mint : const Color(0x33121212), width: 2),
            ),
            child: completed ? const Icon(Icons.check_rounded, size: 17, color: Colors.white) : null,
          ),
        ],
      ),
    );
  }

  IconData _resolveIcon(String key) {
    switch (key) {
      case 'droplet':
        return Icons.water_drop_rounded;
      case 'book':
        return Icons.menu_book_rounded;
      case 'coffee':
        return Icons.air_rounded;
      case 'activity':
        return Icons.directions_walk_rounded;
      default:
        return Icons.check_circle_rounded;
    }
  }
}

