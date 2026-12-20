import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/widgets/app_widgets.dart';
import '../../shared/widgets/pastel_header_blob.dart';
import 'create_habit_sheet.dart';

class ExploreScreen extends ConsumerWidget {
  const ExploreScreen({super.key});

  static const _categories = [
    ('Essential', Icons.star_rounded, AppColors.orange, true),
    ('Health', Icons.favorite_rounded, AppColors.mint, false),
    ('Exercise', Icons.directions_run_rounded, AppColors.orange, false),
    ('Mindfulness', Icons.self_improvement_rounded, AppColors.lavenderInk, false),
    ('Home', Icons.home_rounded, AppColors.skyInk, false),
    ('Work', Icons.work_rounded, AppColors.amberInk, false),
  ];

  void _create(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
      builder: (_) => const CreateHabitSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = isDarkOf(context);
    final t = Theme.of(context).textTheme;

    return Stack(
      children: [
        const PastelHeaderBlob(),
        SafeArea(
          child: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 190),
                children: [
                  Row(
                    children: [
                      RoundIconButton(icon: Icons.arrow_back_rounded, onTap: () {}),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          height: 44,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.search_rounded, size: 18, color: t.bodySmall?.color),
                              const SizedBox(width: 8),
                              Expanded(child: Text('Search...', style: t.bodySmall?.copyWith(fontSize: 13))),
                              Icon(Icons.mic_none_rounded, size: 18, color: t.bodySmall?.color),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      RoundIconButton(icon: Icons.tune_rounded, onTap: () {}),
                    ],
                  ),
                  const SizedBox(height: 26),
                  Text('Explore', style: t.headlineLarge),
                  const SizedBox(height: 16),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.98,
                    ),
                    itemCount: _categories.length,
                    itemBuilder: (context, i) {
                      final (name, icon, fg, featured) = _categories[i];
                      return AppCard(
                        radius: 30,
                        color: featured ? AppColors.orange : null,
                        onTap: () => _create(context),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: featured
                                    ? Colors.white.withOpacity(0.25)
                                    : fg.withOpacity(dark ? 0.2 : 0.12),
                              ),
                              child: Icon(icon, size: 26, color: featured ? Colors.white : fg),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              name,
                              style: t.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: featured ? Colors.white : null,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 100,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: PrimaryPillButton(label: 'Create Your Own', icon: Icons.add_rounded, onTap: () => _create(context)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
