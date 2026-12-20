import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/streak_calculator.dart';
import '../../shared/widgets/pastel_header_blob.dart';

class StatsScreen extends ConsumerWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(habitsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final avgRate = (StreakCalculator.weeklyCompletionRate(habits) * 100).round();
    final today = DateTime.now();
    final weekStart = today.subtract(Duration(days: today.weekday - 1));

    final bestOverall = habits.isEmpty
        ? 0
        : habits.map(StreakCalculator.bestStreak).reduce((a, b) => a > b ? a : b);
    final currentOverall = habits.isEmpty
        ? 0
        : habits.map(StreakCalculator.currentStreak).reduce((a, b) => a > b ? a : b);

    return Stack(
      children: [
        const PastelHeaderBlob(),
        SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 104),
            children: [
              Text('Statistics', style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Progress\nOverview', style: Theme.of(context).textTheme.headlineLarge),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text('This Week', style: Theme.of(context).textTheme.bodySmall),
                        const SizedBox(width: 4),
                        const Icon(LucideIcons.chevronDown, size: 14),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text('Average completion rate', style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 4),
              TweenAnimationBuilder<int>(
                tween: IntTween(begin: 0, end: avgRate),
                duration: const Duration(milliseconds: 450),
                curve: Curves.easeOutCubic,
                builder: (_, val, __) => Text(
                  '$val%',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontSize: 38,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                ),
              ),
              Text(
                '${DateFormat('d MMM').format(weekStart)} – ${DateFormat('d MMM yyyy').format(today)}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 18),

              // Orange Pill Bar Chart
              Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 18, 14, 14),
                  child: SizedBox(
                    height: 180,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: List.generate(7, (i) {
                        final day = weekStart.add(Duration(days: i));
                        final done = habits.where((h) => h.isCompletedOn(day)).length;
                        final ratio = habits.isEmpty ? 0.0 : done / habits.length;
                        final pct = (ratio * 100).round();
                        final highlight = ratio >= 0.7;

                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Column(
                              children: [
                                Expanded(
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      color: isDark ? AppColors.darkMuted : AppColors.lightMuted,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    alignment: Alignment.bottomCenter,
                                    child: FractionallySizedBox(
                                      heightFactor: ratio.clamp(0.14, 1.0),
                                      widthFactor: 1,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: highlight
                                              ? AppColors.orange
                                              : (isDark
                                                  ? AppColors.orangeSoftDark
                                                  : AppColors.orangeSoftLight),
                                          borderRadius: BorderRadius.circular(999),
                                        ),
                                        alignment: Alignment.topCenter,
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Text(
                                          '$pct',
                                          style: TextStyle(
                                            fontSize: 9,
                                            fontWeight: FontWeight.w700,
                                            color: highlight ? Colors.white : AppColors.orange,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  DateFormat('E').format(day).substring(0, 1),
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Text('Habit Analytics', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 10),
              ...habits.map((h) {
                int doneDays = 0;
                for (int i = 0; i < 7; i++) {
                  if (h.isCompletedOn(today.subtract(Duration(days: i)))) {
                    doneDays++;
                  }
                }
                final pct = (doneDays / 7 * 100).round();
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(h.title, style: Theme.of(context).textTheme.bodyMedium),
                              Text('$pct%', style: Theme.of(context).textTheme.bodyMedium),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              value: doneDays / 7,
                              minHeight: 7,
                              backgroundColor: isDark ? AppColors.darkMuted : AppColors.lightMuted,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                pct >= 70 ? AppColors.mint : AppColors.orange,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 8),

              // Streak Summary
              Row(
                children: [
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Current Streak', style: Theme.of(context).textTheme.bodySmall),
                            const SizedBox(height: 4),
                            Text('$currentOverall days',
                                style: Theme.of(context).textTheme.headlineMedium),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Best Streak', style: Theme.of(context).textTheme.bodySmall),
                            const SizedBox(height: 4),
                            Text('$bestOverall days',
                                style: Theme.of(context).textTheme.headlineMedium),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
