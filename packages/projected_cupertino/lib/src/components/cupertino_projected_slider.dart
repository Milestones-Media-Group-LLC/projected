import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';
import '../adapters/cupertino_adapter.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_slider_projectors.dart';

class CupertinoProjectedSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final String? semanticLabel;

  const CupertinoProjectedSlider({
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
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();
    final activeMatrix = CupertinoProjectionMatrix.compute(
      tokens,
      projectCupertinoSliderActiveTrack,
    );
    final inactiveMatrix = CupertinoProjectionMatrix.compute(
      tokens,
      projectCupertinoSliderInactiveTrack,
    );
    final thumbMatrix = CupertinoProjectionMatrix.compute(
      tokens,
      projectCupertinoSliderThumb,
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
          final activeProjection = activeMatrix.project(tokens, state);
          final inactiveProjection = inactiveMatrix.project(tokens, state);
          final thumbProjection = thumbMatrix.project(tokens, state);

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
              height: 44, // Cupertino standard touch target height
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
                        child: const SizedBox(width: 24, height: 24),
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
