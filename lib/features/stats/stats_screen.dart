import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/streak_calculator.dart';
import '../../shared/widgets/app_widgets.dart';
import '../../shared/widgets/pastel_header_blob.dart';

class StatsScreen extends ConsumerWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(habitsProvider);
    final dark = isDarkOf(context);
    final t = Theme.of(context).textTheme;
    final avgRate = (StreakCalculator.weeklyCompletionRate(habits) * 100).round();
    final today = DateTime.now();
    final weekStart = today.subtract(Duration(days: today.weekday - 1));
    final weekEnd = weekStart.add(const Duration(days: 6));

    final bestOverall = habits.isEmpty ? 0 : habits.map(StreakCalculator.bestStreak).reduce((a, b) => a > b ? a : b);
    final currentOverall = habits.isEmpty ? 0 : habits.map(StreakCalculator.currentStreak).reduce((a, b) => a > b ? a : b);

    return Stack(
      children: [
        const PastelHeaderBlob(),
        SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 120),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RoundIconButton(icon: Icons.arrow_back_rounded, onTap: () {}),
                  RoundIconButton(icon: Icons.tune_rounded, onTap: () {}),
                ],
              ),
              const SizedBox(height: 22),
              Text('Statistics', style: t.bodySmall),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: Text('Progress\nOverview', style: t.headlineLarge)),
                  const _Dropdown(label: 'This Week'),
                ],
              ),
              const SizedBox(height: 18),
              Text('Average completion rate', style: t.bodySmall),
              const SizedBox(height: 2),
              Row(
                children: [
                  Expanded(
                    child: TweenAnimationBuilder<int>(
                      tween: IntTween(begin: 0, end: avgRate),
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOutCubic,
                      builder: (_, v, __) => Text('$v%',
                          style: t.headlineLarge?.copyWith(
                              fontSize: 44, fontFeatures: const [FontFeature.tabularFigures()])),
                    ),
                  ),
                  const Icon(Icons.chevron_left_rounded),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
              Text('${DateFormat('d MMM').format(weekStart)} – ${DateFormat('d MMM yyyy').format(weekEnd)}',
                  style: t.bodySmall),
              const SizedBox(height: 18),

              // Tall pill bars
              SizedBox(
                height: 250,
                child: Row(
                  children: List.generate(7, (i) {
                    final day = weekStart.add(Duration(days: i));
                    final done = habits.where((h) => h.isCompletedOn(day)).length;
                    final ratio = habits.isEmpty ? 0.0 : done / habits.length;
                    final hi = ratio >= 0.7;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Column(
                          children: [
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.surface.withOpacity(dark ? 1 : 0.85),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                alignment: Alignment.bottomCenter,
                                child: TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0, end: ratio.clamp(0.18, 1.0)),
                                  duration: Duration(milliseconds: 500 + i * 60),
                                  curve: Curves.easeOutCubic,
                                  builder: (_, v, child) =>
                                      FractionallySizedBox(heightFactor: v, widthFactor: 1, child: child),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: hi
                                          ? AppColors.orange
                                          : (dark ? AppColors.orangeSoftDark : const Color(0xFFFFB68F)),
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    alignment: Alignment.topCenter,
                                    padding: const EdgeInsets.only(top: 12),
                                    child: Text(
                                      '${(ratio * 100).round()}%',
                                      style: t.bodySmall?.copyWith(
                                          color: Colors.white, fontWeight: FontWeight.w800, fontSize: 10.5),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(DateFormat('E').format(day).substring(0, 1),
                                style: t.bodySmall?.copyWith(fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 26),

              const SectionTitle('Habit Analytics'),
              const SizedBox(height: 12),
              ...habits.map((h) {
                var doneDays = 0;
                for (var i = 0; i < 7; i++) {
                  if (h.isCompletedOn(today.subtract(Duration(days: i)))) doneDays++;
                }
                final pct = (doneDays / 7 * 100).round();
                final good = pct >= 70;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: AppCard(
                    radius: 26,
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text(h.title, style: t.bodyLarge?.copyWith(fontWeight: FontWeight.w800))),
                            Text('$pct%', style: t.bodyLarge?.copyWith(fontWeight: FontWeight.w800)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: doneDays / 7,
                            minHeight: 9,
                            backgroundColor: dark ? AppColors.darkMuted : AppColors.lightMuted,
                            valueColor: AlwaysStoppedAnimation(good ? AppColors.mint : AppColors.orange),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(child: _StreakCard(label: 'Current streak', days: currentOverall, hot: true)),
                  const SizedBox(width: 12),
                  Expanded(child: _StreakCard(label: 'Best streak', days: bestOverall, hot: false)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StreakCard extends StatelessWidget {
  const _StreakCard({required this.label, required this.days, required this.hot});
  final String label;
  final int days;
  final bool hot;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final fg = hot ? Colors.white : null;
    return AppCard(
      radius: 26,
      color: hot ? AppColors.orange : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(hot ? Icons.local_fire_department_rounded : Icons.emoji_events_rounded,
              size: 22, color: hot ? Colors.white : AppColors.orange),
          const SizedBox(height: 12),
          Text('$days', style: t.headlineLarge?.copyWith(color: fg)),
          Text('$label · days', style: t.bodySmall?.copyWith(color: hot ? Colors.white70 : null)),
        ],
      ),
    );
  }
}

class _Dropdown extends StatelessWidget {
  const _Dropdown({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 12.5)),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
        ],
      ),
    );
  }
}
