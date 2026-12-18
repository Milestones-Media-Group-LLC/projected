import 'package:flutter/widgets.dart';

import '../intents/standard_intents.dart';
import '../projections/surface_projection.dart';
import '../state/standard_interaction_phase.dart';
import 'interactive_boundary.dart';
import 'projected_surface.dart';

/// Resolves a [SurfaceProjection] for a switch part given the current
/// [InteractionPhase].
typedef ProjectedSwitchPartResolver = SurfaceProjection Function(
  InteractionPhase state,
);

/// Headless switch primitive managing toggle semantics, tap target sizing,
/// track/thumb projection resolution, and animated thumb positioning.
class ProjectedSwitchPrimitive extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final ProjectedSwitchPartResolver track;
  final ProjectedSwitchPartResolver thumb;
  final Size trackSize;
  final Size thumbSize;
  final double thumbLeft;
  final Size minTapTargetSize;
  final Duration duration;
  final Curve curve;
  final String? semanticLabel;

  const ProjectedSwitchPrimitive({
    super.key,
    required this.value,
    this.onChanged,
    required this.track,
    required this.thumb,
    required this.trackSize,
    required this.thumbSize,
    required this.thumbLeft,
    this.minTapTargetSize = const Size.square(48),
    this.duration = const Duration(milliseconds: 200),
    this.curve = Curves.easeInOutCubic,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveDuration =
        (MediaQuery.maybeDisableAnimationsOf(context) ?? false)
        ? Duration.zero
        : duration;

    return Semantics(
      container: true,
      toggled: value,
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
          final trackProjection = track(state);
          final thumbProjection = thumb(state);

          return ProjectedSurface(
            projection: trackProjection,
            child: SizedBox(
              width: trackSize.width,
              height: trackSize.height,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedPositioned(
                    duration: effectiveDuration,
                    curve: curve,
                    left: thumbLeft,
                    width: thumbSize.width,
                    height: thumbSize.height,
                    child: ProjectedSurface(
                      projection: thumbProjection,
                      child: const SizedBox.expand(),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
