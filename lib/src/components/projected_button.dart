import 'package:flutter/widgets.dart';
import '../m3/m3_color_scheme.dart';
import '../m3/m3_button_projectors.dart';
import '../primitives/interactive_boundary.dart';
import '../primitives/projected_surface.dart';
import '../projections/projector.dart';
import '../projections/surface_projection.dart';

enum ProjectedButtonStyle {
  filled,
  tonal,
  outlined,
}

class ProjectedButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final M3ColorScheme colorScheme;
  final ProjectedButtonStyle style;

  const ProjectedButton({
    super.key,
    required this.child,
    this.onPressed,
    required this.colorScheme,
    this.style = ProjectedButtonStyle.filled,
  });

  @override
  Widget build(BuildContext context) {
    return InteractiveBoundary(
      onPressed: onPressed,
      disabled: onPressed == null,
      builder: (context, phase) {
        final Projector<M3ColorScheme, SurfaceProjection> projector = switch (style) {
          ProjectedButtonStyle.filled => projectM3Filled,
          ProjectedButtonStyle.tonal => projectM3Tonal,
          ProjectedButtonStyle.outlined => projectM3Outlined,
        };

        final projection = projector(colorScheme, phase);

        return ProjectedSurface(
          projection: projection,
          child: child,
        );
      },
    );
  }
}
