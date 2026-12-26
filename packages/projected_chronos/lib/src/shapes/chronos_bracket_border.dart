import 'package:flutter/widgets.dart';

/// Sharp or asymmetric chamfered [OutlinedBorder] used across Chronos surfaces.
class ChronosBracketBorder extends OutlinedBorder {
  final bool asymmetric;

  const ChronosBracketBorder({
    super.side = BorderSide.none,
    this.asymmetric = false,
  });

  @override
  OutlinedBorder copyWith({BorderSide? side, bool? asymmetric}) {
    return ChronosBracketBorder(
      side: side ?? this.side,
      asymmetric: asymmetric ?? this.asymmetric,
    );
  }

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return Path()..addRect(rect.deflate(side.width));
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    return Path()..addRect(rect);
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none) return;

    final paint = Paint()
      ..color = side.color
      ..strokeWidth = side.width
      ..style = asymmetric ? PaintingStyle.fill : PaintingStyle.stroke;

    final path = Path();
    if (asymmetric) {
      // Top-left thick rail bracket
      path.moveTo(rect.left, rect.bottom);
      path.lineTo(rect.left, rect.top);
      path.lineTo(rect.right, rect.top);
      path.lineTo(rect.right, rect.top + 8);
      path.lineTo(rect.left + 8, rect.top + 8);
      path.lineTo(rect.left + 8, rect.bottom);
      path.close();
    } else {
      // 4-corner telemetry ticks
      const tickLength = 8.0;

      // Top left
      path.moveTo(rect.left, rect.top + tickLength);
      path.lineTo(rect.left, rect.top);
      path.lineTo(rect.left + tickLength, rect.top);

      // Top right
      path.moveTo(rect.right - tickLength, rect.top);
      path.lineTo(rect.right, rect.top);
      path.lineTo(rect.right, rect.top + tickLength);

      // Bottom right
      path.moveTo(rect.right, rect.bottom - tickLength);
      path.lineTo(rect.right, rect.bottom);
      path.lineTo(rect.right - tickLength, rect.bottom);

      // Bottom left
      path.moveTo(rect.left + tickLength, rect.bottom);
      path.lineTo(rect.left, rect.bottom);
      path.lineTo(rect.left, rect.bottom - tickLength);
    }

    canvas.drawPath(path, paint);
  }

  @override
  ShapeBorder scale(double t) {
    return ChronosBracketBorder(side: side.scale(t), asymmetric: asymmetric);
  }
}
