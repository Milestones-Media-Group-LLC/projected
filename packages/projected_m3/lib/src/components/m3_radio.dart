import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/m3_color_scheme.dart';
import '../projectors/m3_radio_projectors.dart';
import '../cache/m3_projection_matrix.dart';
import '../adapters/m3_adapter.dart';
import 'package:flutter/material.dart' show Theme;

class M3Radio<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;

  const M3Radio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();

    final projector = _selected ? projectM3RadioSelected : projectM3RadioUnselected;
    final matrix = M3ProjectionMatrix.compute(tokens, projector);

    SurfaceProjection cachedProjector(M3ColorScheme t, InteractionPhase s) => matrix.project(t, s);

    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      explicitState: onChanged == null ? InteractionPhase.disabled : null,
      stateResolver: (states) => InteractionPhase.resolve(states),
      onIntent: (intent) {
        if (intent is TapIntent && !_selected) onChanged?.call(value);
      },
      builder: (context, state, dispatch) {
        final projection = cachedProjector(tokens, state);

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onChanged == null || _selected ? null : () => onChanged!(value),
          child: ProjectedSurface(
            projection: projection,
            child: SizedBox(
              width: 20, // Outer diameter
              height: 20,
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  width: _selected ? 10 : 0,
                  height: _selected ? 10 : 0,
                  decoration: BoxDecoration(
                    color: projection.contentColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
