import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Organic lavender shape tucked into the top-right corner of every screen.
class PastelHeaderBlob extends StatelessWidget {
  const PastelHeaderBlob({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Positioned(
      top: 0,
      right: 0,
      child: IgnorePointer(
        child: CustomPaint(
          size: const Size(230, 150),
          painter: _BlobPainter(dark ? AppColors.darkBlob : AppColors.lightBlob),
        ),
      ),
    );
  }
}

class _BlobPainter extends CustomPainter {
  _BlobPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final path = Path()
      ..moveTo(w * 0.30, 0)
      ..cubicTo(w * 0.28, h * 0.30, w * 0.52, h * 0.50, w * 0.72, h * 0.62)
      ..cubicTo(w * 0.86, h * 0.70, w * 0.96, h * 0.80, w, h * 0.78)
      ..lineTo(w, 0)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_BlobPainter old) => old.color != color;
}
