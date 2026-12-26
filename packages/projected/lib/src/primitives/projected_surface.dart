import 'package:flutter/widgets.dart';

import '../projections/surface_projection.dart';
import 'projected_surface_painter.dart';

/// Renders a [SurfaceProjection] with optional implicit animation, padding, transform, and foreground styling.
class ProjectedSurface extends StatelessWidget {
  final SurfaceProjection projection;
  final Widget child;
  final bool _isFlat;

  const ProjectedSurface({
    super.key,
    required this.projection,
    required this.child,
  }) : _isFlat = false;

  const ProjectedSurface.flat({
    super.key,
    required this.projection,
    required this.child,
  }) : _isFlat = true;

  @override
  Widget build(BuildContext context) {
    if (_isFlat) {
      Widget flatContent = child;

      if (projection.textStyle != null) {
        flatContent = DefaultTextStyle(
          style: projection.textStyle!,
          child: flatContent,
        );
      }

      if (projection.contentColor != null) {
        flatContent = IconTheme(
          data: IconThemeData(color: projection.contentColor!),
          child: flatContent,
        );
      }

      if (projection.padding != null) {
        flatContent = Padding(padding: projection.padding!, child: flatContent);
      }

      return CustomPaint(
        painter: ProjectedSurfacePainter(projection),
        child: Transform.scale(scale: projection.scale, child: flatContent),
      );
    }

    final bool disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final Duration effectiveDuration = disableAnimations
        ? Duration.zero
        : projection.duration;

    Widget content = child;

    if (projection.textStyle != null) {
      content = AnimatedDefaultTextStyle(
        style: projection.textStyle!,
        duration: effectiveDuration,
        curve: projection.curve,
        child: content,
      );
    }

    if (projection.contentColor != null) {
      content = IconTheme(
        data: IconThemeData(color: projection.contentColor!),
        child: content,
      );
    }

    final Widget animatedContainer = AnimatedContainer(
      key: ValueKey<Object>(_decorationTransitionFamily(projection.decoration)),
      duration: effectiveDuration,
      curve: projection.curve,
      padding: projection.padding,
      decoration: projection.decoration,
      child: content,
    );

    return AnimatedScale(
      scale: projection.scale,
      duration: effectiveDuration,
      curve: projection.curve,
      child: animatedContainer,
    );
  }
}

Object _decorationTransitionFamily(Decoration decoration) {
  if (decoration is BoxDecoration) {
    return decoration.shape;
  }
  return decoration.runtimeType;
}
