import 'package:flutter/widgets.dart';

import '../projections/surface_projection.dart';

class ProjectedSurfacePainter extends CustomPainter {
  final SurfaceProjection projection;

  ProjectedSurfacePainter(this.projection);

  @override
  void paint(Canvas canvas, Size size) {
    final decoration = projection.decoration;
    final rect = Offset.zero & size;

    if (decoration is BoxDecoration) {
      final path = Path();
      final borderRadius = decoration.borderRadius;
      if (decoration.shape == BoxShape.circle) {
        path.addOval(rect);
      } else if (borderRadius != null && borderRadius is BorderRadius) {
        path.addRRect(borderRadius.toRRect(rect));
      } else {
        path.addRect(rect);
      }

      // Shadows
      final boxShadows = decoration.boxShadow;
      if (boxShadows != null) {
        for (final shadow in boxShadows) {
          final shadowRect = rect
              .shift(shadow.offset)
              .inflate(shadow.spreadRadius);
          final shadowPath = Path();
          if (decoration.shape == BoxShape.circle) {
            shadowPath.addOval(shadowRect);
          } else if (borderRadius != null && borderRadius is BorderRadius) {
            shadowPath.addRRect(borderRadius.toRRect(shadowRect));
          } else {
            shadowPath.addRect(shadowRect);
          }

          final paint = Paint()
            ..color = shadow.color
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, shadow.blurSigma);
          canvas.drawPath(shadowPath, paint);
        }
      }

      // Fill
      final color = decoration.color;
      if (color != null) {
        final paint = Paint()
          ..color = color
          ..style = PaintingStyle.fill;
        canvas.drawPath(path, paint);
      }

      // Border
      final border = decoration.border;
      if (border != null) {
        // Simplistic top border color/width for the entire path
        final paint = Paint()
          ..color = border.top.color
          ..strokeWidth = border.top.width
          ..style = PaintingStyle.stroke;
        canvas.drawPath(path, paint);
      }
    } else if (decoration is ShapeDecoration) {
      final path = decoration.shape.getOuterPath(rect);

      // Shadows
      final shadows = decoration.shadows;
      if (shadows != null) {
        for (final shadow in shadows) {
          final shadowRect = rect
              .shift(shadow.offset)
              .inflate(shadow.spreadRadius);
          final shadowPath = decoration.shape.getOuterPath(shadowRect);
          final paint = Paint()
            ..color = shadow.color
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, shadow.blurSigma);
          canvas.drawPath(shadowPath, paint);
        }
      }

      // Fill
      final color = decoration.color;
      if (color != null) {
        final paint = Paint()
          ..color = color
          ..style = PaintingStyle.fill;
        canvas.drawPath(path, paint);
      }

      // Border / Shape
      decoration.shape.paint(canvas, rect);
    }
  }

  @override
  bool shouldRepaint(covariant ProjectedSurfacePainter oldDelegate) {
    return oldDelegate.projection != projection;
  }
}
