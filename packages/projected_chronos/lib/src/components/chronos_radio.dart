import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../cache/chronos_projection_matrix.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';
import '../projectors/chronos_radio_projectors.dart';

class ChronosRadio<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final ChronosTokens? tokens;
  final String? semanticLabel;

  const ChronosRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.tokens,
    this.semanticLabel,
  });

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final bool disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    final projector = _selected
        ? projectChronosRadioSelected
        : projectChronosRadioUnselected;
    final matrix = ChronosProjectionMatrix.compute(effectiveTokens, projector);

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
          final projection = matrix.project(effectiveTokens, state);

          return ProjectedSurface(
            projection: projection,
            child: SizedBox(
              width: 24, // Chronos standard grid size
              height: 24,
              child: Center(
                child: AnimatedContainer(
                  duration: disableAnimations
                      ? Duration.zero
                      : const Duration(milliseconds: 150),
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
