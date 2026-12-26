import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../cache/chronos_projection_matrix.dart';
import '../projectors/chronos_button_projector.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';

/// Compact icon-only action button projected from [ChronosTokens].
class ChronosIconButton extends StatelessWidget {
  final Widget icon;
  final VoidCallback? onPressed;
  final bool selected;
  final bool danger;
  final ChronosTokens? tokens;
  final Size minSize;
  final InteractionPhase? explicitState;
  final String? semanticLabel;

  const ChronosIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.selected = false,
    this.danger = false,
    this.tokens,
    this.minSize = const Size(40, 40),
    this.explicitState,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final Projector<ChronosTokens, InteractionPhase> baseProjector = danger
        ? projectChronosIconButtonDanger
        : (selected
              ? projectChronosIconButtonSelected
              : projectChronosIconButton);

    final ChronosProjectionMatrix matrix = ChronosProjectionMatrix.compute(
      effectiveTokens,
      baseProjector,
      platformTarget: ProjectedPlatformScope.maybeOf(context),
    );
    final bool isEnabled = explicitState != null
        ? explicitState!.isInteractive
        : onPressed != null;

    return Semantics(
      container: true,
      button: true,
      selected: selected,
      enabled: isEnabled,
      label: semanticLabel,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        explicitState: explicitState,
        stateResolver: (Set<WidgetState> states) =>
            InteractionPhase.resolve(states, disabled: onPressed == null),
        onIntent: (StandardIntent intent) {
          if (intent is TapIntent) {
            onPressed?.call();
          }
        },
        builder:
            (
              BuildContext context,
              InteractionPhase state,
              IntentDispatcher<StandardIntent>? dispatch,
            ) {
              final SurfaceProjection projection = matrix.project(
                effectiveTokens,
                state,
              );

              return ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: minSize.width,
                  minHeight: minSize.height,
                ),
                child: ProjectedSurface(
                  projection: projection,
                  child: Center(
                    widthFactor: 1.0,
                    heightFactor: 1.0,
                    child: IconTheme(
                      data: IconThemeData(
                        color: projection.contentColor,
                        size: 18,
                      ),
                      child: icon,
                    ),
                  ),
                ),
              );
            },
      ),
    );
  }
}
