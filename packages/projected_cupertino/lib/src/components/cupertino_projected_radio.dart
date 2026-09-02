import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';
import '../projectors/cupertino_radio_projectors.dart';
import '../adapters/cupertino_adapter.dart';

class CupertinoProjectedRadio<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;

  const CupertinoProjectedRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    final projector = _selected ? projectCupertinoRadioSelected : projectCupertinoRadioUnselected;

    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      explicitState: onChanged == null ? InteractionPhase.disabled : null,
      stateResolver: (states) => InteractionPhase.resolve(states),
      onIntent: (intent) {
        if (intent is TapIntent && !_selected) onChanged?.call(value);
      },
      builder: (context, state, dispatch) {
        final projection = projector(tokens, state);

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onChanged == null || _selected ? null : () => onChanged!(value),
          child: ProjectedSurface(
            projection: projection,
            child: SizedBox(
              width: 24, // Standard iOS radio/checkbox size
              height: 24,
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
