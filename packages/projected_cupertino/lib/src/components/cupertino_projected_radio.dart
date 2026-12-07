import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_radio_projectors.dart';
import '../adapters/cupertino_adapter.dart';

class CupertinoProjectedRadio<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final String? semanticLabel;

  const CupertinoProjectedRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.semanticLabel,
  });

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();
    final bool disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    final projector = _selected
        ? projectCupertinoRadioSelected
        : projectCupertinoRadioUnselected;
    final matrix = CupertinoProjectionMatrix.compute(tokens, projector);

    return Semantics(
      container: true,
      inMutuallyExclusiveGroup: true,
      checked: _selected,
      enabled: onChanged != null,
      label: semanticLabel,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        onIntent: (intent) {
          if (intent is TapIntent && !_selected) onChanged?.call(value);
        },
        builder: (context, state, dispatch) {
          final projection = matrix.project(tokens, state);

          return ProjectedSurface(
            projection: projection,
            child: SizedBox(
              width: 24, // Standard iOS radio/checkbox size
              height: 24,
              child: Center(
                child: AnimatedContainer(
                  duration: disableAnimations
                      ? Duration.zero
                      : const Duration(milliseconds: 200),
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
          );
        },
      ),
    );
  }
}
