import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';
import '../projectors/cupertino_checkbox_projectors.dart';
import '../adapters/cupertino_adapter.dart';

class CupertinoProjectedCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const CupertinoProjectedCheckbox({
    super.key,
    required this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    final projector = value
        ? projectCupertinoCheckboxSelected
        : projectCupertinoCheckboxUnselected;

    return Semantics(
      checked: value,
      enabled: onChanged != null,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        minTapTargetSize: const Size.square(44),
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        onIntent: (intent) {
          if (intent is TapIntent) onChanged?.call(!value);
        },
        builder: (context, state, dispatch) {
          final projection = projector(tokens, state);

          return ProjectedSurface(
            projection: projection,
            child: SizedBox(
              width: 24,
              height: 24,
              child: value
                  ? Icon(
                      CupertinoIcons.checkmark,
                      color: projection.contentColor,
                      size: 16,
                    )
                  : null,
            ),
          );
        },
      ),
    );
  }
}
