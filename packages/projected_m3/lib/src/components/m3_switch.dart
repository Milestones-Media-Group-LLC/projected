import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/m3_color_scheme.dart';
import '../projectors/m3_switch_projectors.dart';
import '../cache/m3_projection_matrix.dart';
import '../adapters/m3_adapter.dart';
import 'package:flutter/material.dart' show Theme;

class M3Switch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const M3Switch({super.key, required this.value, this.onChanged});

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();

    // We compute two matrices: one for the track, one for the thumb
    final trackProjector = value
        ? projectM3SwitchTrackSelected
        : projectM3SwitchTrackUnselected;
    final thumbProjector = value
        ? projectM3SwitchThumbSelected
        : projectM3SwitchThumbUnselected;

    final trackMatrix = M3ProjectionMatrix.compute(tokens, trackProjector);
    final thumbMatrix = M3ProjectionMatrix.compute(tokens, thumbProjector);

    SurfaceProjection cachedTrackProjector(
      M3ColorScheme t,
      InteractionPhase s,
    ) => trackMatrix.project(t, s);
    SurfaceProjection cachedThumbProjector(
      M3ColorScheme t,
      InteractionPhase s,
    ) => thumbMatrix.project(t, s);

    return Semantics(
      toggled: value,
      enabled: onChanged != null,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        minTapTargetSize: const Size.square(48),
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        onIntent: (intent) {
          if (intent is TapIntent) onChanged?.call(!value);
        },
        builder: (context, state, dispatch) {
          final trackProjection = cachedTrackProjector(tokens, state);
          final thumbProjection = cachedThumbProjector(tokens, state);

          return ProjectedSurface(
            projection: trackProjection,
            child: SizedBox(
              width: 52,
              height: 32,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeInOutCubic,
                    left: value ? 24 : 4,
                    width: value ? 24 : 16,
                    height: value ? 24 : 16,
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
