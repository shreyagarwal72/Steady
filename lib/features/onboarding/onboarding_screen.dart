import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onFinish});
  final ValueChanged<List<String>> onFinish;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _starters = [
    ('Drink 8 Glasses of Water', LucideIcons.droplet),
    ('Read 20 Minutes', LucideIcons.bookOpen),
    ('Morning Walk', LucideIcons.footprints),
    ('Mindful Breathing', LucideIcons.wind),
    ('Evening Journal', LucideIcons.penTool),
  ];

  final Set<String> _selected = {
    'Drink 8 Glasses of Water',
    'Read 20 Minutes',
    'Morning Walk',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome to Steady', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 8),
              Text(
                'Pick a few calm starter habits. Everything stays 100% on your device.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 13),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.separated(
                  itemCount: _starters.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, i) {
                    final (title, icon) = _starters[i];
                    final active = _selected.contains(title);
                    return Card(
                      child: ListTile(
                        onTap: () => setState(() {
                          if (active) {
                            _selected.remove(title);
                          } else {
                            _selected.add(title);
                          }
                        }),
                        leading: Icon(icon, color: active ? AppColors.orange : null),
                        title: Text(title, style: Theme.of(context).textTheme.bodyMedium),
                        trailing: Icon(
                          active ? LucideIcons.checkCircle2 : LucideIcons.circle,
                          color: active ? AppColors.mint : AppColors.lightInkTertiary,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => widget.onFinish(_selected.toList()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orange,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: const StadiumBorder(),
                    textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  child: const Text('Get Started'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
