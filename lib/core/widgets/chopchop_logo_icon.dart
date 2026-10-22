import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ChopChopLogoIcon extends StatelessWidget {
  final double size;
  final bool withBackground;
  final Color? backgroundColor;

  const ChopChopLogoIcon({
    super.key,
    this.size = 56,
    this.withBackground = false,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    Widget icon = Image.asset(
      'assets/logo_icon.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return CustomPaint(
          size: Size(size, size),
          painter: _KnifeAndFlashPainter(),
        );
      },
    );

    if (withBackground) {
      return Container(
        width: size * 1.35,
        height: size * 1.35,
        padding: EdgeInsets.all(size * 0.18),
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(child: icon),
      );
    }

    return icon;
  }
}

class _KnifeAndFlashPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cy = h / 2;

    // 1. Draw Lightning Flash (Golden Amber)
    final flashPaint = Paint()
      ..color = const Color(0xFFFFB800)
      ..style = PaintingStyle.fill;

    final flashPath = Path()
      ..moveTo(cx + w * 0.18, cy - h * 0.38)
      ..lineTo(cx - w * 0.04, cy - h * 0.03)
      ..lineTo(cx + w * 0.09, cy - h * 0.03)
      ..lineTo(cx - w * 0.16, cy + h * 0.38)
      ..lineTo(cx + w * 0.03, cy + h * 0.05)
      ..lineTo(cx - w * 0.09, cy + h * 0.05)
      ..close();

    canvas.drawPath(flashPath, flashPaint);

    // 2. Draw Chef Knife (Coral Red Blade + Metallic Handle)
    final bladePaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.fill;

    canvas.save();
    canvas.translate(cx, cy);
    canvas.rotate(-0.65); // ~ -37 degrees

    final bladePath = Path()
      ..moveTo(-w * 0.36, -h * 0.02) // Sharp Tip
      ..lineTo(-w * 0.30, -h * 0.06) // Spine slope
      ..lineTo(w * 0.03, -h * 0.06)  // Spine straight
      ..lineTo(w * 0.04, h * 0.06)   // Heel
      ..lineTo(-w * 0.04, h * 0.06)  // Flat edge
      ..lineTo(-w * 0.18, h * 0.04)  // Belly
      ..lineTo(-w * 0.30, 0)         // Curve to tip
      ..close();

    canvas.drawPath(bladePath, bladePaint);

    // Silver cutting bevel
    final bevelPaint = Paint()
      ..color = Colors.white.withOpacity(0.9)
      ..style = PaintingStyle.fill;

    final bevelPath = Path()
      ..moveTo(-w * 0.36, -h * 0.02)
      ..lineTo(-w * 0.18, h * 0.04)
      ..lineTo(w * 0.04, h * 0.06)
      ..lineTo(w * 0.03, h * 0.045)
      ..lineTo(-w * 0.18, h * 0.025)
      ..close();
    canvas.drawPath(bevelPath, bevelPaint);

    // Handle
    final handlePaint = Paint()
      ..color = const Color(0xFF2C3E50)
      ..style = PaintingStyle.fill;

    final handlePath = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.05, -h * 0.05, w * 0.30, h * 0.10),
        const Radius.circular(4),
      ));
    canvas.drawPath(handlePath, handlePaint);

    // Handle rivets
    final rivetPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.12, 0), w * 0.015, rivetPaint);
    canvas.drawCircle(Offset(w * 0.20, 0), w * 0.015, rivetPaint);
    canvas.drawCircle(Offset(w * 0.28, 0), w * 0.015, rivetPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
