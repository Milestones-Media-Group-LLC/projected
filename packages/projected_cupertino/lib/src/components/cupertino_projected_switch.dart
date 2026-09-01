import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';
import '../projectors/cupertino_switch_projectors.dart';
import '../adapters/cupertino_adapter.dart';

class CupertinoProjectedSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const CupertinoProjectedSwitch({
    super.key,
    required this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    final trackProjector = value
        ? projectCupertinoSwitchTrackSelected
        : projectCupertinoSwitchTrackUnselected;

    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      stateResolver: (states) => InteractionPhase.resolve(states, disabled: onChanged == null),
      onIntent: (intent) {
        if (intent is TapIntent) onChanged?.call(!value);
      },
      builder: (context, state, dispatch) {
        final trackProjection = trackProjector(tokens, state);
        final thumbProjection = projectCupertinoSwitchThumb(tokens, state);

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onChanged == null ? null : () => onChanged!(!value),
          child: ProjectedSurface(
            projection: trackProjection,
            child: SizedBox(
              width: 51,
              height: 31,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 200),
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
          ),
        );
      },
    );
  }
}
