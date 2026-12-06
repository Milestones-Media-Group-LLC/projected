import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/chronos_tokens.dart';
import '../projectors/chronos_slider_projectors.dart';

class ChronosSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final ChronosTokens tokens;

  const ChronosSlider({
    super.key,
    required this.value,
    required this.tokens,
    this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
  }) : assert(min < max),
       assert(value >= min && value <= max);

  @override
  Widget build(BuildContext context) {
    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      stateResolver: (states) =>
          InteractionPhase.resolve(states, disabled: onChanged == null),
      builder: (context, state, dispatch) {
        final activeProjection = projectChronosSliderActiveTrack(tokens, state);
        final inactiveProjection = projectChronosSliderInactiveTrack(
          tokens,
          state,
        );
        final thumbProjection = projectChronosSliderThumb(tokens, state);

        final fraction = (value - min) / (max - min);

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragUpdate: onChanged == null
              ? null
              : (details) {
                  final RenderBox box = context.findRenderObject() as RenderBox;
                  final dx = details.localPosition.dx;
                  final double width = box.size.width - 24.0; // padding
                  if (width <= 0) return;

                  final double normalized =
                      (dx - 12.0).clamp(0.0, width) / width;
                  final newValue = min + (max - min) * normalized;
                  onChanged!(newValue);
                },
          onHorizontalDragStart: onChanged == null
              ? null
              : (details) {
                  final RenderBox box = context.findRenderObject() as RenderBox;
                  final dx = details.localPosition.dx;
                  final double width = box.size.width - 24.0; // padding
                  if (width <= 0) return;

                  final double normalized =
                      (dx - 12.0).clamp(0.0, width) / width;
                  final newValue = min + (max - min) * normalized;
                  onChanged!(newValue);
                },
          child: SizedBox(
            height: 32, // LCARS style touch target height
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Inactive track
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: ProjectedSurface(
                    projection: inactiveProjection,
                    child: const SizedBox(width: double.infinity, height: 8),
                  ),
                ),
                // Active track
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: fraction,
                      child: ProjectedSurface(
                        projection: activeProjection,
                        child: const SizedBox(height: 8),
                      ),
                    ),
                  ),
                ),
                // Thumb
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Align(
                    alignment: Alignment(
                      -1.0 + (fraction * 2.0), // -1 to 1 based on fraction
                      0.0,
                    ),
                    child: ProjectedSurface(
                      projection: thumbProjection,
                      child: const SizedBox(width: 16, height: 24),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
