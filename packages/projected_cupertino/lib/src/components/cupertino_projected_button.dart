import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_projectors.dart';
import '../adapters/cupertino_adapter.dart';

class CupertinoProjectedButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final InteractionPhase? explicitState;
  final Projector<CupertinoTokens, InteractionPhase> projector;
  final String? semanticLabel;

  const CupertinoProjectedButton._({
    super.key,
    required this.child,
    this.onPressed,
    this.explicitState,
    required this.projector,
    this.semanticLabel,
  });

  factory CupertinoProjectedButton.filled({
    Key? key,
    required Widget child,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
    String? semanticLabel,
  }) {
    return CupertinoProjectedButton._(
      key: key,
      onPressed: onPressed,
      explicitState: explicitState,
      projector: projectCupertinoButton,
      semanticLabel: semanticLabel,
      child: child,
    );
  }

  factory CupertinoProjectedButton.tinted({
    Key? key,
    required Widget child,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
    String? semanticLabel,
  }) {
    return CupertinoProjectedButton._(
      key: key,
      onPressed: onPressed,
      explicitState: explicitState,
      projector: projectCupertinoGlass, // As per requirements tinted/glass
      semanticLabel: semanticLabel,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();
    final matrix = CupertinoProjectionMatrix.compute(
      tokens,
      projector,
      platformTarget: ProjectedPlatformScope.maybeOf(context),
    );
    final bool isEnabled = explicitState != null
        ? explicitState!.isInteractive
        : onPressed != null;

    return Semantics(
      container: true,
      button: true,
      enabled: isEnabled,
      label: semanticLabel,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        explicitState: explicitState,
        minTapTargetSize: const Size.square(44),
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onPressed == null),
        onIntent: (intent) {
          if (intent is TapIntent) onPressed?.call();
        },
        builder: (context, state, dispatch) {
          final projection = matrix.project(tokens, state);

          return ProjectedSurface(
            projection: projection,
            child: DefaultTextStyle(
              style: projection.textStyle ?? const TextStyle(),
              child: child,
            ),
          );
        },
      ),
    );
  }
}
