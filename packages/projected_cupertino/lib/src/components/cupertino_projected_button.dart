import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';
import '../tokens/cupertino_tokens.dart';
import '../projectors/cupertino_projectors.dart';
import '../adapters/cupertino_adapter.dart';

class CupertinoProjectedButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final InteractionPhase? explicitState;
  final Projector<CupertinoTokens, InteractionPhase> projector;

  const CupertinoProjectedButton._({
    super.key,
    required this.child,
    this.onPressed,
    this.explicitState,
    required this.projector,
  });

  factory CupertinoProjectedButton.filled({
    Key? key,
    required Widget child,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
  }) {
    return CupertinoProjectedButton._(
      key: key,
      onPressed: onPressed,
      explicitState: explicitState,
      projector: projectCupertinoButton,
      child: child,
    );
  }

  factory CupertinoProjectedButton.tinted({
    Key? key,
    required Widget child,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
  }) {
    return CupertinoProjectedButton._(
      key: key,
      onPressed: onPressed,
      explicitState: explicitState,
      projector: projectCupertinoGlass, // As per requirements tinted/glass
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      explicitState: explicitState,
      stateResolver: (states) =>
          InteractionPhase.resolve(states, disabled: onPressed == null),
      onIntent: (intent) {
        if (intent is TapIntent) onPressed?.call();
      },
      builder: (context, state, dispatch) {
        final projection = projector(tokens, state);

        return ProjectedSurface(
          projection: projection,
          child: DefaultTextStyle(
            style: projection.textStyle ?? const TextStyle(),
            child: child,
          ),
        );
      },
    );
  }
}
