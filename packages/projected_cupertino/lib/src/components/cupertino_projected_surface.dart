import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_projectors.dart';
import '../adapters/cupertino_adapter.dart';

/// Generic Cupertino surface container driven by [projector].
class CupertinoProjectedSurface extends StatelessWidget {
  /// Content displayed inside the projected surface.
  final Widget child;

  /// Optional override forcing a specific [InteractionPhase].
  final InteractionPhase? explicitState;

  /// Projector used to derive the surface decoration and text style.
  final Projector<CupertinoTokens, InteractionPhase> projector;

  /// Creates a Cupertino projected surface.
  const CupertinoProjectedSurface({
    super.key,
    required this.child,
    this.explicitState,
    this.projector = projectCupertinoGlass,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();
    final matrix = CupertinoProjectionMatrix.compute(
      tokens,
      projector,
      platformTarget: ProjectedPlatformScope.maybeOf(context),
    );

    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      explicitState: explicitState ?? InteractionPhase.idle,
      stateResolver: (states) => InteractionPhase.resolve(states),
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
    );
  }
}
