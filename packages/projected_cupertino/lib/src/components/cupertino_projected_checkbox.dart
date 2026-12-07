import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_checkbox_projectors.dart';
import '../adapters/cupertino_adapter.dart';

class CupertinoProjectedCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;

  const CupertinoProjectedCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    final projector = value
        ? projectCupertinoCheckboxSelected
        : projectCupertinoCheckboxUnselected;
    final matrix = CupertinoProjectionMatrix.compute(tokens, projector);

    return Semantics(
      container: true,
      checked: value,
      enabled: onChanged != null,
      label: semanticLabel,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        onIntent: (intent) {
          if (intent is TapIntent) onChanged?.call(!value);
        },
        builder: (context, state, dispatch) {
          final projection = matrix.project(tokens, state);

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
