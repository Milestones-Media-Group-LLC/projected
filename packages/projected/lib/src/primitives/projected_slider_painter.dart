import 'package:flutter/widgets.dart';
import '../projections/surface_projection.dart';
import 'projected_surface_painter.dart';

/// Paints a projected slider's inactive track, active track, and thumb
/// in a single [CustomPaint] pass, avoiding nested animated widget subtrees.
class ProjectedSliderPainter extends CustomPainter {
  final double fraction;
  final SurfaceProjection inactiveTrack;
  final SurfaceProjection activeTrack;
  final SurfaceProjection thumb;
  final double horizontalPadding;
  final double trackHeight;
  final Size thumbSize;

  const ProjectedSliderPainter({
    required this.fraction,
    required this.inactiveTrack,
    required this.activeTrack,
    required this.thumb,
    required this.horizontalPadding,
    required this.trackHeight,
    required this.thumbSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final trackWidth = (size.width - (horizontalPadding * 2)).clamp(
      0.0,
      double.infinity,
    );
    final centerY = size.height / 2;
    final trackTop = centerY - (trackHeight / 2);

    // 1. Inactive track
    canvas.save();
    canvas.translate(horizontalPadding, trackTop);
    ProjectedSurfacePainter(
      inactiveTrack,
    ).paint(canvas, Size(trackWidth, trackHeight));
    canvas.restore();

    // 2. Active track
    final activeWidth = trackWidth * fraction.clamp(0.0, 1.0);
    if (activeWidth > 0) {
      canvas.save();
      canvas.translate(horizontalPadding, trackTop);
      ProjectedSurfacePainter(
        activeTrack,
      ).paint(canvas, Size(activeWidth, trackHeight));
      canvas.restore();
    }

    // 3. Thumb (centered on track position, honoring thumb.scale)
    final thumbCenterX = horizontalPadding + activeWidth;
    final scaledW = thumbSize.width * thumb.scale;
    final scaledH = thumbSize.height * thumb.scale;
    canvas.save();
    canvas.translate(thumbCenterX - (scaledW / 2), centerY - (scaledH / 2));
    ProjectedSurfacePainter(thumb).paint(canvas, Size(scaledW, scaledH));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant ProjectedSliderPainter oldDelegate) {
    return oldDelegate.fraction != fraction ||
        oldDelegate.inactiveTrack != inactiveTrack ||
        oldDelegate.activeTrack != activeTrack ||
        oldDelegate.thumb != thumb ||
        oldDelegate.horizontalPadding != horizontalPadding ||
        oldDelegate.trackHeight != trackHeight ||
        oldDelegate.thumbSize != thumbSize;
  }
}
