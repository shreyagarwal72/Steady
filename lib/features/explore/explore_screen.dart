import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/widgets/pastel_header_blob.dart';
import 'create_habit_sheet.dart';

class ExploreScreen extends ConsumerWidget {
  const ExploreScreen({super.key});

  static const _categories = [
    ('Essential', '12 templates', Icons.star_rounded, AppColors.orange, Colors.white, true),
    ('Health', '9 templates', Icons.favorite_rounded, AppColors.mintSoftLight, AppColors.mint, false),
    ('Exercise', '8 templates', Icons.directions_run_rounded, AppColors.orangeSoftLight, AppColors.orange, false),
    ('Mindfulness', '6 templates', Icons.schedule_rounded, AppColors.lavenderSoft, AppColors.lavenderInk, false),
    ('Home', '7 templates', Icons.home_rounded, AppColors.skySoft, AppColors.skyInk, false),
    ('Work', '10 templates', Icons.work_rounded, AppColors.amberSoft, AppColors.amberInk, false),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        const PastelHeaderBlob(),
        SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 104),
            children: [
              Text('Library', style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 2),
              Text('Explore', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search_rounded,
                        size: 16, color: Theme.of(context).textTheme.bodySmall?.color),
                    const SizedBox(width: 8),
                    Text('Search habit templates...',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 13)),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.05,
                ),
                itemCount: _categories.length,
                itemBuilder: (context, i) {
                  final (name, count, icon, bg, fg, featured) = _categories[i];
                  return InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Theme.of(context).colorScheme.surface,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                        ),
                        builder: (_) => const CreateHabitSheet(),
                      );
                    },
                    child: Container(
                    decoration: BoxDecoration(
                      color: featured ? AppColors.orange : Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: featured
                            ? AppColors.orange
                            : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: featured ? Colors.white.withOpacity(0.22) : bg,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(icon, size: 22, color: fg),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          name,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: featured ? Colors.white : Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          count,
                          style: TextStyle(
                            fontSize: 11,
                            color: featured
                                ? Colors.white.withOpacity(0.85)
                                : Theme.of(context).textTheme.bodySmall?.color,
                          ),
                        ),
                      ],
                    ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Theme.of(context).colorScheme.surface,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                      ),
                      builder: (_) => const CreateHabitSheet(),
                    );
                  },
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Create Your Own'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orange,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: const StadiumBorder(),
                    textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
