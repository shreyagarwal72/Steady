import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/providers/app_providers.dart';
import '../../core/services/backup_service.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/widgets/pastel_header_blob.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;
    final lockEnabled = ref.watch(privacyLockEnabledProvider);
    final userName = ref.watch(userNameProvider);

    return Stack(
      children: [
        const PastelHeaderBlob(),
        SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 104),
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: isDark ? AppColors.orangeSoftDark : AppColors.orangeSoftLight,
                    child: Text(
                      userName.isNotEmpty ? userName[0].toUpperCase() : 'A',
                      style: const TextStyle(color: AppColors.orange, fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Local Profile', style: Theme.of(context).textTheme.bodySmall),
                      Text(userName, style: Theme.of(context).textTheme.titleMedium),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text('Settings', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.mintSoftDark : AppColors.mintSoftLight,
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: const Icon(LucideIcons.shieldCheck, size: 18, color: AppColors.mint),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('100% On-Device Storage',
                                style: Theme.of(context).textTheme.bodyMedium),
                            Text('SQLite database · No cloud, no account',
                                style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 8),
                child: Text('Application', style: Theme.of(context).textTheme.bodySmall),
              ),
              Card(
                child: Column(
                  children: [
                    _SettingTile(
                      icon: LucideIcons.listChecks,
                      title: 'Manage Habits',
                      subtitle: 'Reorder, archive, edit',
                      onTap: () {},
                    ),
                    const Divider(height: 1),
                    _SettingTile(
                      icon: LucideIcons.moon,
                      title: 'Warm Dark Mode',
                      subtitle: 'Toggle appearance',
                      trailing: Switch(
                        value: isDark,
                        activeColor: AppColors.orange,
                        onChanged: (val) => ref.read(themeModeProvider.notifier).state =
                            val ? ThemeMode.dark : ThemeMode.light,
                      ),
                    ),
                    const Divider(height: 1),
                    _SettingTile(
                      icon: LucideIcons.lock,
                      title: 'Privacy Lock',
                      subtitle: 'PIN or biometric unlock',
                      trailing: Switch(
                        value: lockEnabled,
                        activeColor: AppColors.orange,
                        onChanged: (val) =>
                            ref.read(privacyLockEnabledProvider.notifier).state = val,
                      ),
                    ),
                    const Divider(height: 1),
                    _SettingTile(
                      icon: LucideIcons.clock,
                      title: 'Time of Day Windows',
                      subtitle: 'Morning, Mid-day, Evening',
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 8),
                child: Text('Data', style: Theme.of(context).textTheme.bodySmall),
              ),
              Card(
                child: _SettingTile(
                  icon: LucideIcons.download,
                  title: 'Export JSON Backup',
                  subtitle: 'Save habits locally',
                  onTap: () {
                    final json = BackupService.exportHabitsToJson(ref.read(habitsProvider));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Backup ready (${json.length} bytes)')),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingTile extends StatelessWidget {
  const _SettingTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkMuted : AppColors.lightMuted,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 16),
      ),
      title: Text(title, style: Theme.of(context).textTheme.bodyMedium),
      subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
      trailing: trailing ?? const Icon(LucideIcons.chevronRight, size: 16),
    );
  }
}
