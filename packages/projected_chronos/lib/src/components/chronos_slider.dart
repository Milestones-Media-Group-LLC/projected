import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../cache/chronos_projection_matrix.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';
import '../projectors/chronos_slider_projectors.dart';

class ChronosSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final ChronosTokens? tokens;
  final String? semanticLabel;

  const ChronosSlider({
    super.key,
    required this.value,
    this.tokens,
    this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
    this.semanticLabel,
  }) : assert(min < max),
       assert(value >= min && value <= max);

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final activeMatrix = ChronosProjectionMatrix.compute(
      effectiveTokens,
      projectChronosSliderActiveTrack,
    );
    final inactiveMatrix = ChronosProjectionMatrix.compute(
      effectiveTokens,
      projectChronosSliderInactiveTrack,
    );
    final thumbMatrix = ChronosProjectionMatrix.compute(
      effectiveTokens,
      projectChronosSliderThumb,
    );
    final double fraction = (value - min) / (max - min);
    final double step = (max - min) * 0.1;
    final double increased = (value + step).clamp(min, max);
    final double decreased = (value - step).clamp(min, max);

    return Semantics(
      container: true,
      slider: true,
      enabled: onChanged != null,
      label: semanticLabel,
      value: '${(fraction * 100).round()}%',
      increasedValue: '${(((increased - min) / (max - min)) * 100).round()}%',
      decreasedValue: '${(((decreased - min) / (max - min)) * 100).round()}%',
      onIncrease: onChanged == null ? null : () => onChanged!(increased),
      onDecrease: onChanged == null ? null : () => onChanged!(decreased),
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        enableKeyboardActivation: false,
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        builder: (context, state, dispatch) {
          final activeProjection = activeMatrix.project(effectiveTokens, state);
          final inactiveProjection = inactiveMatrix.project(
            effectiveTokens,
            state,
          );
          final thumbProjection = thumbMatrix.project(effectiveTokens, state);

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onHorizontalDragUpdate: onChanged == null
                ? null
                : (details) {
                    final RenderBox box =
                        context.findRenderObject() as RenderBox;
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
                    final RenderBox box =
                        context.findRenderObject() as RenderBox;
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
      ),
    );
  }
}
