import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Subtle organic lavender accent tucked behind the top-right header area.
class PastelHeaderBlob extends StatelessWidget {
  const PastelHeaderBlob({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Positioned(
      top: -54,
      right: -46,
      child: IgnorePointer(
        child: Container(
          width: 210,
          height: 165,
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkBlob : AppColors.lightBlob,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(110),
              topRight: Radius.circular(85),
              bottomLeft: Radius.circular(120),
              bottomRight: Radius.circular(75),
            ),
          ),
        ),
      ),
    );
  }
}
