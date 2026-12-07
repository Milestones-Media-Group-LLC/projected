import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/m3_color_scheme.dart';
import '../projectors/m3_slider_projectors.dart';
import '../cache/m3_projection_matrix.dart';
import '../adapters/m3_adapter.dart';
import 'package:flutter/material.dart' show Theme;

class M3Slider extends StatelessWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final String? semanticLabel;

  const M3Slider({
    super.key,
    required this.value,
    this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
    this.semanticLabel,
  }) : assert(min < max),
       assert(value >= min && value <= max);

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();

    final activeMatrix = M3ProjectionMatrix.compute(
      tokens,
      projectM3SliderActiveTrack,
    );
    final inactiveMatrix = M3ProjectionMatrix.compute(
      tokens,
      projectM3SliderInactiveTrack,
    );
    final thumbMatrix = M3ProjectionMatrix.compute(
      tokens,
      projectM3SliderThumb,
    );

    SurfaceProjection cachedActive(M3ColorScheme t, InteractionPhase s) =>
        activeMatrix.project(t, s);
    SurfaceProjection cachedInactive(M3ColorScheme t, InteractionPhase s) =>
        inactiveMatrix.project(t, s);
    SurfaceProjection cachedThumb(M3ColorScheme t, InteractionPhase s) =>
        thumbMatrix.project(t, s);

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
          final activeProjection = cachedActive(tokens, state);
          final inactiveProjection = cachedInactive(tokens, state);
          final thumbProjection = cachedThumb(tokens, state);

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onHorizontalDragUpdate: onChanged == null
                ? null
                : (details) {
                    final RenderBox box =
                        context.findRenderObject() as RenderBox;
                    final dx = details.localPosition.dx;
                    final double width = box.size.width - 40.0; // padding
                    if (width <= 0) return;

                    final double normalized =
                        (dx - 20.0).clamp(0.0, width) / width;
                    final newValue = min + (max - min) * normalized;
                    onChanged!(newValue);
                  },
            onHorizontalDragStart: onChanged == null
                ? null
                : (details) {
                    final RenderBox box =
                        context.findRenderObject() as RenderBox;
                    final dx = details.localPosition.dx;
                    final double width = box.size.width - 40.0; // padding
                    if (width <= 0) return;

                    final double normalized =
                        (dx - 20.0).clamp(0.0, width) / width;
                    final newValue = min + (max - min) * normalized;
                    onChanged!(newValue);
                  },
            child: SizedBox(
              height: 48, // Touch target height
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Inactive track
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: ProjectedSurface(
                      projection: inactiveProjection,
                      child: const SizedBox(width: double.infinity, height: 4),
                    ),
                  ),
                  // Active track
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: fraction,
                        child: ProjectedSurface(
                          projection: activeProjection,
                          child: const SizedBox(height: 4),
                        ),
                      ),
                    ),
                  ),
                  // Thumb
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Align(
                      alignment: Alignment(
                        -1.0 + (fraction * 2.0), // -1 to 1 based on fraction
                        0.0,
                      ),
                      child: ProjectedSurface(
                        projection: thumbProjection,
                        child: const SizedBox(width: 20, height: 20),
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
