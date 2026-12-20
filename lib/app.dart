import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/providers/app_providers.dart';
import 'core/theme/app_theme.dart';
import 'features/explore/explore_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/stats/stats_screen.dart';
import 'features/today/today_screen.dart';
import 'shared/widgets/floating_bottom_nav.dart';

class RoutineApp extends ConsumerStatefulWidget {
  const RoutineApp({super.key});

  @override
  ConsumerState<RoutineApp> createState() => _RoutineAppState();
}

class _RoutineAppState extends ConsumerState<RoutineApp> {
  int _tabIndex = 0;

  static const _screens = [
    TodayScreen(),
    StatsScreen(),
    ExploreScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'Steady',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      home: Scaffold(
        extendBody: true,
        body: IndexedStack(
          index: _tabIndex,
          children: _screens,
        ),
        bottomNavigationBar: FloatingBottomNav(
          currentIndex: _tabIndex,
          onTap: (index) => setState(() => _tabIndex = index),
        ),
      ),
    );
  }
}
