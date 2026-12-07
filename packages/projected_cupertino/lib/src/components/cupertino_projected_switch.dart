import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_switch_projectors.dart';
import '../adapters/cupertino_adapter.dart';

class CupertinoProjectedSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;

  const CupertinoProjectedSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();
    final bool disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    final trackProjector = value
        ? projectCupertinoSwitchTrackSelected
        : projectCupertinoSwitchTrackUnselected;
    final trackMatrix = CupertinoProjectionMatrix.compute(
      tokens,
      trackProjector,
    );
    final thumbMatrix = CupertinoProjectionMatrix.compute(
      tokens,
      projectCupertinoSwitchThumb,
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
          final trackProjection = trackMatrix.project(tokens, state);
          final thumbProjection = thumbMatrix.project(tokens, state);

          return ProjectedSurface(
            projection: trackProjection,
            child: SizedBox(
              width: 51,
              height: 31,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedPositioned(
                    duration: disableAnimations
                        ? Duration.zero
                        : const Duration(milliseconds: 200),
                    curve: Curves.easeInOutCubic,
                    left: value ? 22 : 2,
                    width: 27,
                    height: 27,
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
