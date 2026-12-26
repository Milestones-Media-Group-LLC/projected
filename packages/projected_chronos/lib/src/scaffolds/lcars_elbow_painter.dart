import 'package:flutter/widgets.dart';

import '../tokens/chronos_tokens.dart';

/// Custom painter rendering the sweeping LCARS elbow joint connecting header and navigation rail.
class LcarsElbowPainter extends CustomPainter {
  final ChronosTokens tokens;
  final double railWidth;
  final double railHeight;
  final double cornerRadius;

  const LcarsElbowPainter({
    required this.tokens,
    this.railWidth = 140.0,
    this.railHeight = 44.0,
    this.cornerRadius = 24.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = tokens
          .accent // Okuda Amber
      ..style = PaintingStyle.fill;

    final path = Path();

    // Draw the iconic sweeping curved outer elbow & upper horizontal rail
    path.moveTo(0, size.height);
    path.lineTo(0, cornerRadius);
    path.quadraticBezierTo(0, 0, cornerRadius, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, railHeight);
    path.lineTo(railWidth + cornerRadius, railHeight);
    path.quadraticBezierTo(
      railWidth,
      railHeight,
      railWidth,
      railHeight + cornerRadius,
    );
    path.lineTo(railWidth, size.height);
    path.close();

    canvas.drawPath(path, paint);

    // Draw the inner content rail separator line
    final strokePaint = Paint()
      ..color = tokens.borderMuted
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(railWidth + 12, railHeight + 12),
      Offset(size.width, railHeight + 12),
      strokePaint,
    );
  }

  @override
  bool shouldRepaint(covariant LcarsElbowPainter oldDelegate) =>
      oldDelegate.tokens != tokens ||
      oldDelegate.railWidth != railWidth ||
      oldDelegate.railHeight != railHeight;
}
