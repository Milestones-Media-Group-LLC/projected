import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/chronos_tokens.dart';
import '../projectors/chronos_radio_projectors.dart';

class ChronosRadio<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final ChronosTokens tokens;

  const ChronosRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    required this.tokens,
  });

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final projector = _selected
        ? projectChronosRadioSelected
        : projectChronosRadioUnselected;

    return Semantics(
      checked: _selected,
      inMutuallyExclusiveGroup: true,
      enabled: onChanged != null,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        minTapTargetSize: const Size.square(48),
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        onIntent: (intent) {
          if (intent is TapIntent && !_selected) onChanged?.call(value);
        },
        builder: (context, state, dispatch) {
          final projection = projector(tokens, state);

          return ProjectedSurface(
            projection: projection,
            child: SizedBox(
              width: 24, // Chronos standard grid size
              height: 24,
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  curve: Curves.easeOutCubic,
                  width: _selected ? 12 : 0,
                  height: _selected ? 12 : 0,
                  decoration: BoxDecoration(
                    color: projection.contentColor,
                    // Following the track's design, inner fill is also a sharp rectangle
                    borderRadius: BorderRadius.circular(2.0),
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
