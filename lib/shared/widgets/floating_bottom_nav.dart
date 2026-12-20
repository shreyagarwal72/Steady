import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';

class FloatingBottomNav extends StatelessWidget {
  const FloatingBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final navBg = isDark ? const Color(0xFF2C2725) : AppColors.lightInk;
    final activeBg = isDark ? AppColors.orangeDark : AppColors.orange;

    const items = [
      (Icons.calendar_today_rounded, 'Today'),
      (Icons.bar_chart_rounded, 'Stats'),
      (Icons.explore_rounded, 'Explore'),
      (Icons.settings_rounded, 'Settings'),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
      child: Container(
        height: 68,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: navBg,
          borderRadius: BorderRadius.circular(999),
          boxShadow: const [
            BoxShadow(color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 10)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(items.length, (i) {
            final isActive = i == currentIndex;
            final (icon, label) = items[i];
            return AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  HapticFeedback.lightImpact();
                  onTap(i);
                },
                child: Container(
                  height: 52,
                  width: isActive ? null : 52,
                  padding: EdgeInsets.symmetric(horizontal: isActive ? 20 : 0),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isActive ? activeBg : const Color(0x14FFFFFF),
                    border: isActive ? null : Border.all(color: const Color(0x1FFFFFFF)),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(icon, size: 20, color: isActive ? Colors.white : const Color(0xFFD8D2CF)),
                      if (isActive) ...[
                        const SizedBox(width: 8),
                        Text(label, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.white)),
                      ],
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
