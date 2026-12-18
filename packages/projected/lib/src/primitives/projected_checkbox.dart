import 'package:flutter/widgets.dart';

import '../intents/standard_intents.dart';
import '../projections/surface_projection.dart';
import '../state/standard_interaction_phase.dart';
import 'interactive_boundary.dart';
import 'projected_surface.dart';

/// Resolves a [SurfaceProjection] for a checkbox given the current
/// [InteractionPhase].
typedef ProjectedCheckboxSurfaceResolver = SurfaceProjection Function(
  InteractionPhase state,
);

/// Builds a custom checked indicator widget for [ProjectedCheckboxPrimitive].
typedef ProjectedCheckboxIndicatorBuilder = Widget Function(
  BuildContext context,
  SurfaceProjection projection,
);

/// Headless checkbox primitive managing semantics, tap target sizing,
/// interaction states, and optional checked indicator rendering.
class ProjectedCheckboxPrimitive extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final ProjectedCheckboxSurfaceResolver surface;
  final Size size;
  final Size minTapTargetSize;
  final Color fallbackIndicatorColor;
  final ProjectedCheckboxIndicatorBuilder? indicatorBuilder;
  final String? semanticLabel;

  const ProjectedCheckboxPrimitive({
    super.key,
    required this.value,
    this.onChanged,
    required this.surface,
    this.size = const Size.square(18),
    this.minTapTargetSize = const Size.square(48),
    this.fallbackIndicatorColor = const Color(0xFFFFFFFF),
    this.indicatorBuilder,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      checked: value,
      enabled: onChanged != null,
      label: semanticLabel,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        minTapTargetSize: minTapTargetSize,
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        onIntent: (intent) {
          if (intent is TapIntent) onChanged?.call(!value);
        },
        builder: (context, state, dispatch) {
          final projection = surface(state);

          return ProjectedSurface(
            projection: projection,
            child: SizedBox(
              width: size.width,
              height: size.height,
              child: value
                  ? (indicatorBuilder != null
                        ? indicatorBuilder!(context, projection)
                        : CustomPaint(
                            painter: ProjectedCheckmarkPainter(
                              color:
                                  projection.contentColor ??
                                  fallbackIndicatorColor,
                            ),
                          ))
                  : null,
            ),
          );
        },
      ),
    );
  }
}

/// Shared pure-canvas checkmark painter used by [ProjectedCheckboxPrimitive] when no
/// custom [ProjectedCheckboxPrimitive.indicatorBuilder] is provided.
class ProjectedCheckmarkPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final StrokeCap strokeCap;

  const ProjectedCheckmarkPainter({
    required this.color,
    this.strokeWidth = 2.0,
    this.strokeCap = StrokeCap.square,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = strokeCap;

    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.5)
      ..lineTo(size.width * 0.45, size.height * 0.75)
      ..lineTo(size.width * 0.8, size.height * 0.3);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant ProjectedCheckmarkPainter oldDelegate) {
    return color != oldDelegate.color ||
        strokeWidth != oldDelegate.strokeWidth ||
        strokeCap != oldDelegate.strokeCap;
  }
}
