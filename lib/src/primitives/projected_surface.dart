import 'package:flutter/widgets.dart';
import '../projections/surface_projection.dart';

class ProjectedSurface extends StatelessWidget {
  final SurfaceProjection projection;
  final Widget child;

  const ProjectedSurface({
    super.key,
    required this.projection,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    Widget content = child;

    if (projection.textStyle != null) {
      content = AnimatedDefaultTextStyle(
        style: projection.textStyle!,
        duration: projection.duration,
        curve: projection.curve,
        child: content,
      );
    }

    if (projection.contentColor != null) {
      content = IconTheme(
        data: IconThemeData(color: projection.contentColor),
        child: content,
      );
    }

    final Widget animatedContainer = AnimatedContainer(
      duration: projection.duration,
      curve: projection.curve,
      padding: projection.padding,
      decoration: projection.decoration,
      child: content,
    );

    return AnimatedScale(
      scale: projection.scale,
      duration: projection.duration,
      curve: projection.curve,
      child: animatedContainer,
    );
  }
}
