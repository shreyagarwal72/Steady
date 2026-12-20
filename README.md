# Routine — Local Flutter Android Habit Tracker

A fully local, privacy-first Flutter Android habit tracker featuring a soft blush canvas (`#FDF3F0`), subtle lavender accent blob (`#DED7FA`), vibrant orange active accents (`#F97E41`), mint checkmarks (`#2AB391`), and a floating ink-black pill bottom navigation bar (`#121212`).

## Screens Included
- **Today** (`lib/features/today/today_screen.dart`): Greeting header, Daily Focus card, interactive 7-day pill calendar strip, time-of-day filter chips, and tappable habit cards with haptic feedback.
- **Stats** (`lib/features/stats/stats_screen.dart`): Weekly completion rate with tabular numerals, orange pill-shaped bar chart, per-habit progress bars, and current/best streak cards.
- **Explore** (`lib/features/explore/explore_screen.dart`): Search bar, 2-column category grid, and full-width **Create Your Own** button.
- **Settings** (`lib/features/settings/settings_screen.dart`): On-device storage badge, **Warm Dark Mode** toggle, **Privacy Lock** toggle, time-of-day windows, and local JSON backup export.

## Getting Started (with Flutter SDK)
```bash
flutter pub get
flutter run
```

## Notes
- All icons use `lucide_icons` (consistent monoline icons, no emoji clutter).
- Zero network calls, accounts, or paywalls.
- Drift (`drift`, `sqlite3_flutter_libs`) and `flutter_local_notifications` / `local_auth` are declared in `pubspec.yaml` ready for native persistence and scheduled reminders.
