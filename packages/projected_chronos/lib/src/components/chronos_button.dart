import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/chronos_tokens.dart';
import '../projectors/chronos_button_projector.dart';

class ChronosButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final ChronosTokens tokens;
  final InteractionPhase? explicitState;
  final bool selected;

  const ChronosButton({
    super.key,
    required this.child,
    required this.tokens,
    this.onPressed,
    this.explicitState,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      enabled: onPressed != null,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        minTapTargetSize: const Size.square(48),
        explicitState: explicitState,
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onPressed == null),
        onIntent: (intent) {
          if (intent is TapIntent) onPressed?.call();
        },
        builder: (context, state, dispatch) {
          final effectiveState = selected && state == InteractionPhase.idle
              ? InteractionPhase.focused
              : state;
          final projection = projectChronosButton(tokens, effectiveState);

          return ProjectedSurface(projection: projection, child: child);
        },
      ),
    );
  }
}
