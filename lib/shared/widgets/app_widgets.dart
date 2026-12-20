import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';

bool isDarkOf(BuildContext c) => Theme.of(c).brightness == Brightness.dark;

/// Large soft-cornered surface used for every card in the app.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.radius = 28,
    this.color,
    this.onTap,
    this.onLongPress,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color? color;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final dark = isDarkOf(context);
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius));
    return Material(
      color: color ?? Theme.of(context).colorScheme.surface,
      shape: shape,
      shadowColor: const Color(0xFFB4501E).withOpacity(dark ? 0 : 0.10),
      elevation: dark ? 0 : 3,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Round 44px icon button with a hairline border (header actions).
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({super.key, required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = isDarkOf(context);
    return Material(
      color: Theme.of(context).colorScheme.surface.withOpacity(dark ? 1 : 0.7),
      shape: CircleBorder(
        side: BorderSide(color: dark ? AppColors.darkBorder : const Color(0x1A121212)),
      ),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: SizedBox(width: 44, height: 44, child: Icon(icon, size: 20)),
      ),
    );
  }
}

/// Filter pill: ink-black when active, white when idle.
class PillChip extends StatelessWidget {
  const PillChip({super.key, required this.label, required this.active, required this.onTap});
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = isDarkOf(context);
    final activeBg = dark ? AppColors.orangeDark : AppColors.lightInk;
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: active ? activeBg : Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: active ? Colors.transparent : (dark ? AppColors.darkBorder : const Color(0x14121212)),
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: active ? Colors.white : Theme.of(context).colorScheme.onSurface,
              ),
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.trailing, this.onTrailingTap});
  final String title;
  final String? trailing;
  final VoidCallback? onTrailingTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: Text(title, style: Theme.of(context).textTheme.titleLarge)),
        if (trailing != null)
          GestureDetector(
            onTap: onTrailingTap,
            child: Text(trailing!, style: Theme.of(context).textTheme.bodySmall),
          ),
      ],
    );
  }
}

/// Dark pill button used for primary actions ("Create Your Own", "Go Premium").
class PrimaryPillButton extends StatelessWidget {
  const PrimaryPillButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.color = AppColors.orange,
    this.expand = true,
  });
  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final Color color;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final btn = Material(
      color: color,
      shape: const StadiumBorder(),
      shadowColor: color.withOpacity(0.45),
      elevation: 6,
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[Icon(icon, size: 18, color: Colors.white), const SizedBox(width: 8)],
              Text(label, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.white, fontSize: 14)),
            ],
          ),
        ),
      ),
    );
    return expand ? SizedBox(width: double.infinity, child: btn) : btn;
  }
}

/// Hand-drawn vector alarm clock for the hero card (no raster asset needed).
class AlarmIllustration extends StatelessWidget {
  const AlarmIllustration({super.key, this.size = 110});
  final double size;

  @override
  Widget build(BuildContext context) =>
      SizedBox(width: size, height: size, child: CustomPaint(painter: _AlarmPainter()));
}

class _AlarmPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final u = s.width / 100;
    Offset o(double x, double y) => Offset(x * u, y * u);
    final p = Paint()..isAntiAlias = true;

    canvas.save();
    canvas.translate(o(52, 56).dx, o(52, 56).dy);
    canvas.rotate(-0.16);
    canvas.translate(-o(52, 56).dx, -o(52, 56).dy);

    // legs
    p.color = const Color(0xFF7A3414);
    for (final dx in [-20.0, 20.0]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: o(52 + dx, 92), width: 9 * u, height: 14 * u), Radius.circular(4 * u)),
        p,
      );
    }
    // bells
    p.color = const Color(0xFFFFB347);
    canvas.drawCircle(o(28, 20), 11 * u, p);
    canvas.drawCircle(o(76, 20), 11 * u, p);
    p.color = const Color(0xFFE8731F);
    canvas.drawCircle(o(28, 20), 6 * u, p);
    canvas.drawCircle(o(76, 20), 6 * u, p);
    // body ring + face
    p.color = AppColors.orange;
    canvas.drawCircle(o(52, 56), 38 * u, p);
    p.color = const Color(0xFFD9611F);
    canvas.drawArc(Rect.fromCircle(center: o(52, 56), radius: 38 * u), 0.2, 2.6, false, p..style = PaintingStyle.stroke..strokeWidth = 5 * u);
    p.style = PaintingStyle.fill;
    p.color = const Color(0xFFFFF7EF);
    canvas.drawCircle(o(52, 56), 29 * u, p);
    // ticks
    p.color = const Color(0xFF7A3414);
    for (var i = 0; i < 12; i++) {
      final a = i * math.pi / 6;
      final major = i % 3 == 0;
      canvas.drawLine(
        o(52 + math.sin(a) * (major ? 21 : 24), 56 - math.cos(a) * (major ? 21 : 24)),
        o(52 + math.sin(a) * 27, 56 - math.cos(a) * 27),
        p..strokeWidth = (major ? 2.4 : 1.4) * u..strokeCap = StrokeCap.round,
      );
    }
    // hands
    p.color = const Color(0xFF2B1608);
    p.strokeWidth = 3.4 * u;
    canvas.drawLine(o(52, 56), o(52, 38), p);
    canvas.drawLine(o(52, 56), o(65, 62), p..strokeWidth = 3 * u);
    p.style = PaintingStyle.fill;
    canvas.drawCircle(o(52, 56), 3 * u, p..color = AppColors.orange);
    canvas.restore();

    // sparkles
    p.color = const Color(0xFFFFB347);
    for (final c in [o(92, 40), o(8, 52), o(88, 8)]) {
      final r = 4 * u;
      canvas.drawPath(
        Path()
          ..moveTo(c.dx, c.dy - r)
          ..quadraticBezierTo(c.dx, c.dy, c.dx + r, c.dy)
          ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy + r)
          ..quadraticBezierTo(c.dx, c.dy, c.dx - r, c.dy)
          ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy - r),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
