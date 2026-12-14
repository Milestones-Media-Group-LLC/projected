import 'package:flutter/widgets.dart';

import '../intents/standard_intents.dart';
import '../projections/surface_projection.dart';
import '../state/standard_interaction_phase.dart';
import 'interactive_boundary.dart';
import 'projected_surface.dart';

/// Resolves a [SurfaceProjection] for a radio control given the current
/// [InteractionPhase].
typedef ProjectedRadioSurfaceResolver = SurfaceProjection Function(
  InteractionPhase state,
);

/// Headless radio primitive managing mutually exclusive group semantics,
/// tap target sizing, unselected-only tap dispatch, and animated inner
/// indicator rendering.
class ProjectedRadio<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final ProjectedRadioSurfaceResolver surface;
  final Size outerSize;
  final double indicatorSize;
  final BoxShape indicatorShape;
  final BorderRadiusGeometry? indicatorBorderRadius;
  final Size minTapTargetSize;
  final Duration duration;
  final Curve curve;

  const ProjectedRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    required this.surface,
    this.outerSize = const Size.square(20),
    this.indicatorSize = 10,
    this.indicatorShape = BoxShape.circle,
    this.indicatorBorderRadius,
    this.minTapTargetSize = const Size.square(48),
    this.duration = const Duration(milliseconds: 200),
    this.curve = Curves.easeOut,
  }) : assert(
         indicatorShape != BoxShape.circle || indicatorBorderRadius == null,
         'indicatorBorderRadius cannot be set when indicatorShape is BoxShape.circle',
       );

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: _selected,
      inMutuallyExclusiveGroup: true,
      enabled: onChanged != null,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        minTapTargetSize: minTapTargetSize,
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        onIntent: (intent) {
          if (intent is TapIntent && !_selected) onChanged?.call(value);
        },
        builder: (context, state, dispatch) {
          final projection = surface(state);

          return ProjectedSurface(
            projection: projection,
            child: SizedBox(
              width: outerSize.width,
              height: outerSize.height,
              child: Center(
                child: AnimatedContainer(
                  duration: duration,
                  curve: curve,
                  width: _selected ? indicatorSize : 0,
                  height: _selected ? indicatorSize : 0,
                  decoration: BoxDecoration(
                    color: projection.contentColor,
                    shape: indicatorShape,
                    borderRadius: indicatorBorderRadius,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
