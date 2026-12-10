import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/chronos_tokens.dart';
import '../projectors/chronos_switch_projectors.dart';

class ChronosSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final ChronosTokens tokens;

  const ChronosSwitch({
    super.key,
    required this.value,
    this.onChanged,
    required this.tokens,
  });

  @override
  Widget build(BuildContext context) {
    final trackProjector = value
        ? projectChronosSwitchTrackSelected
        : projectChronosSwitchTrackUnselected;

    final thumbProjector = value
        ? projectChronosSwitchThumbSelected
        : projectChronosSwitchThumbUnselected;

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
          final trackProjection = trackProjector(tokens, state);
          final thumbProjection = thumbProjector(tokens, state);

          return ProjectedSurface(
            projection: trackProjection,
            child: SizedBox(
              width: 48,
              height: 24,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 150),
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
