import 'package:flutter/widgets.dart';

/// Low-level [CustomPainter] for Chronos chamfered frames and corner reticles.
class ChronosPainter extends CustomPainter {
  final Color backgroundColor;
  final Color borderColor;
  final double strokeWidth;
  final bool asymmetric;
  final Color? reticleColor;

  ChronosPainter({
    required this.backgroundColor,
    required this.borderColor,
    this.strokeWidth = 1.0,
    this.asymmetric = false,
    this.reticleColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    // 1. Paint background
    if (backgroundColor.a > 0) {
      final bgPaint = Paint()
        ..color = backgroundColor
        ..style = PaintingStyle.fill;
      canvas.drawRect(rect, bgPaint);
    }

    // 2. Paint bracket borders
    final borderPaint = Paint()
      ..color = borderColor
      ..strokeWidth = strokeWidth
      ..style = asymmetric ? PaintingStyle.fill : PaintingStyle.stroke;

    final borderPath = Path();
    if (asymmetric) {
      // Top-left thick rail bracket
      borderPath.moveTo(rect.left, rect.bottom);
      borderPath.lineTo(rect.left, rect.top);
      borderPath.lineTo(rect.right, rect.top);
      borderPath.lineTo(rect.right, rect.top + 8);
      borderPath.lineTo(rect.left + 8, rect.top + 8);
      borderPath.lineTo(rect.left + 8, rect.bottom);
      borderPath.close();
    } else {
      // 4-corner telemetry ticks
      const tickLength = 8.0;

      // Top left
      borderPath.moveTo(rect.left, rect.top + tickLength);
      borderPath.lineTo(rect.left, rect.top);
      borderPath.lineTo(rect.left + tickLength, rect.top);

      // Top right
      borderPath.moveTo(rect.right - tickLength, rect.top);
      borderPath.lineTo(rect.right, rect.top);
      borderPath.lineTo(rect.right, rect.top + tickLength);

      // Bottom right
      borderPath.moveTo(rect.right, rect.bottom - tickLength);
      borderPath.lineTo(rect.right, rect.bottom);
      borderPath.lineTo(rect.right - tickLength, rect.bottom);

      // Bottom left
      borderPath.moveTo(rect.left + tickLength, rect.bottom);
      borderPath.lineTo(rect.left, rect.bottom);
      borderPath.lineTo(rect.left, rect.bottom - tickLength);
    }

    canvas.drawPath(borderPath, borderPaint);

    // 3. Paint reticle focus highlight if applicable
    if (reticleColor != null) {
      final reticlePaint = Paint()
        ..color = reticleColor!
        ..strokeWidth = 2.0
        ..style = PaintingStyle.stroke;

      final reticleRect = rect.inflate(2.0);
      canvas.drawRect(reticleRect, reticlePaint);
    }
  }

  @override
  bool shouldRepaint(covariant ChronosPainter oldDelegate) {
    return oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.borderColor != borderColor ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.asymmetric != asymmetric ||
        oldDelegate.reticleColor != reticleColor;
  }
}
