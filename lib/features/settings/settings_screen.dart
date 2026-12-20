import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/app_providers.dart';
import '../../core/services/backup_service.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/widgets/app_widgets.dart';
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
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 120),
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.orange,
                    child: Text(
                      userName.isNotEmpty ? userName[0].toUpperCase() : 'A',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Welcome back', style: Theme.of(context).textTheme.bodySmall),
                        Text(userName, style: Theme.of(context).textTheme.titleMedium),
                      ],
                    ),
                  ),
                  RoundIconButton(icon: Icons.search_rounded, onTap: () {}),
                ],
              ),
              const SizedBox(height: 22),
              Text('Settings', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 16),
              AppCard(
                radius: 28,
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.mintSoftDark : AppColors.mintSoftLight,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.verified_user_rounded, size: 22, color: AppColors.mint),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('100% On-Device', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w800)),
                          const SizedBox(height: 2),
                          Text('No cloud, no account, no paywall', style: Theme.of(context).textTheme.bodySmall),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 8),
                child: Text('Application', style: Theme.of(context).textTheme.titleLarge),
              ),
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _SettingTile(
                      icon: Icons.checklist_rounded,
                      title: 'Manage Habits',
                      subtitle: 'Reorder, archive, edit',
                      onTap: () {
                        final habits = ref.read(habitsProvider);
                        showModalBottomSheet<void>(
                          context: context,
                          backgroundColor: Theme.of(context).colorScheme.surface,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                          ),
                          builder: (_) => ListView(
                            padding: const EdgeInsets.all(20),
                            shrinkWrap: true,
                            children: [
                              Text('Manage Habits (${habits.length})',
                                  style: Theme.of(context).textTheme.headlineMedium),
                              const SizedBox(height: 12),
                              ...habits.map((h) => ListTile(
                                    title: Text(h.title),
                                    subtitle: Text('${h.category} · ${h.slot.label}'),
                                    trailing: IconButton(
                                      icon: const Icon(Icons.delete_outline_rounded, size: 18, color: Colors.redAccent),
                                      onPressed: () {
                                        ref.read(habitsProvider.notifier).deleteHabit(h.id);
                                        Navigator.of(context).pop();
                                      },
                                    ),
                                  )),
                            ],
                          ),
                        );
                      },
                    ),
                    const Divider(height: 1, indent: 72, endIndent: 16, color: Color(0x14121212)),
                    _SettingTile(
                      icon: Icons.dark_mode_rounded,
                      title: 'Warm Dark Mode',
                      subtitle: 'Toggle appearance',
                      trailing: Switch(
                        value: isDark,
                        activeColor: AppColors.orange,
                        onChanged: (val) => ref.read(themeModeProvider.notifier).state =
                            val ? ThemeMode.dark : ThemeMode.light,
                      ),
                    ),
                    const Divider(height: 1, indent: 72, endIndent: 16, color: Color(0x14121212)),
                    _SettingTile(
                      icon: Icons.lock_rounded,
                      title: 'Privacy Lock',
                      subtitle: 'PIN or biometric unlock',
                      trailing: Switch(
                        value: lockEnabled,
                        activeColor: AppColors.orange,
                        onChanged: (val) =>
                            ref.read(privacyLockEnabledProvider.notifier).state = val,
                      ),
                    ),
                    const Divider(height: 1, indent: 72, endIndent: 16, color: Color(0x14121212)),
                    _SettingTile(
                      icon: Icons.schedule_rounded,
                      title: 'Time of Day Windows',
                      subtitle: 'Morning, Mid-day, Evening',
                      onTap: () {
                        showModalBottomSheet<void>(
                          context: context,
                          backgroundColor: Theme.of(context).colorScheme.surface,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                          ),
                          builder: (_) => const Padding(
                            padding: EdgeInsets.all(20),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Time of Day Windows',
                                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                                SizedBox(height: 12),
                                ListTile(title: Text('Morning'), trailing: Text('05:00 – 11:59')),
                                ListTile(title: Text('Mid-day'), trailing: Text('12:00 – 14:59')),
                                ListTile(title: Text('Afternoon'), trailing: Text('15:00 – 17:59')),
                                ListTile(title: Text('Evening'), trailing: Text('18:00 – 23:59')),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 8),
                child: Text('Data', style: Theme.of(context).textTheme.titleLarge),
              ),
              AppCard(
                padding: EdgeInsets.zero,
                child: _SettingTile(
                  icon: Icons.download_rounded,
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
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: isDark ? AppColors.orangeSoftDark : AppColors.orangeSoftLight,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20, color: AppColors.orange),
      ),
      title: Text(title, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w800)),
      subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
      trailing: trailing ?? const Icon(Icons.chevron_right_rounded, size: 22),
    );
  }
}
