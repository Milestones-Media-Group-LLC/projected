import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_projectors.dart';
import '../adapters/cupertino_adapter.dart';

class CupertinoProjectedSurface extends StatelessWidget {
  final Widget child;
  final InteractionPhase? explicitState;
  final Projector<CupertinoTokens, InteractionPhase> projector;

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
