import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_projectors.dart';
import '../adapters/cupertino_adapter.dart';

/// Cupertino button driven by a projected [SurfaceProjection].
class CupertinoProjectedButton extends StatelessWidget {
  /// Primary content displayed inside the button.
  final Widget child;

  /// Callback invoked when the button is tapped; `null` disables it.
  final VoidCallback? onPressed;

  /// Optional override forcing a specific [InteractionPhase].
  final InteractionPhase? explicitState;

  /// Projector used to compute button appearance for each phase.
  final Projector<CupertinoTokens, InteractionPhase> projector;

  /// Optional accessibility label announcing the button action.
  final String? semanticLabel;

  const CupertinoProjectedButton._({
    super.key,
    required this.child,
    this.onPressed,
    this.explicitState,
    required this.projector,
    this.semanticLabel,
  });

  /// Creates a filled primary Cupertino button using [projectCupertinoButton].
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

  /// Creates a tinted translucent Cupertino button using [projectCupertinoGlass].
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
