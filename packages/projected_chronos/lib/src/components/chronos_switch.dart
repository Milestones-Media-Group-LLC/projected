import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../cache/chronos_projection_matrix.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';
import '../projectors/chronos_switch_projectors.dart';

class ChronosSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final ChronosTokens? tokens;
  final String? semanticLabel;

  const ChronosSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.tokens,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final bool disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    final trackProjector = value
        ? projectChronosSwitchTrackSelected
        : projectChronosSwitchTrackUnselected;

    final thumbProjector = value
        ? projectChronosSwitchThumbSelected
        : projectChronosSwitchThumbUnselected;

    final trackMatrix = ChronosProjectionMatrix.compute(
      effectiveTokens,
      trackProjector,
    );
    final thumbMatrix = ChronosProjectionMatrix.compute(
      effectiveTokens,
      thumbProjector,
    );

    return Semantics(
      container: true,
      toggled: value,
      enabled: onChanged != null,
      label: semanticLabel,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        onIntent: (intent) {
          if (intent is TapIntent) onChanged?.call(!value);
        },
        builder: (context, state, dispatch) {
          final trackProjection = trackMatrix.project(effectiveTokens, state);
          final thumbProjection = thumbMatrix.project(effectiveTokens, state);

          return ProjectedSurface(
            projection: trackProjection,
            child: SizedBox(
              width: 48,
              height: 24,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedPositioned(
                    duration: disableAnimations
                        ? Duration.zero
                        : const Duration(milliseconds: 150),
                    curve: Curves.easeOutCubic,
                    left: value ? 26 : 4,
                    width: 18,
                    height: 16,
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
