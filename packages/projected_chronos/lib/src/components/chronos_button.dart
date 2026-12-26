import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../cache/chronos_projection_matrix.dart';
import '../projectors/chronos_button_projector.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';

/// Tactical telemetry action button with bracketed geometry and filled, outlined, ghost, and danger variants.
class ChronosButton extends StatelessWidget {
  final Widget child;
  final Widget? icon;
  final VoidCallback? onPressed;
  final ChronosTokens? tokens;
  final bool selected;
  final Size? minSize;
  final InteractionPhase? explicitState;
  final String? semanticLabel;
  final Projector<ChronosTokens, InteractionPhase>? _projector;

  const ChronosButton({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.tokens,
    this.selected = false,
    this.minSize,
    this.explicitState,
    this.semanticLabel,
  }) : _projector = null;

  const ChronosButton.filled({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.tokens,
    this.selected = false,
    this.minSize,
    this.explicitState,
    this.semanticLabel,
  }) : _projector = projectChronosFilledButton;

  const ChronosButton.outlined({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.tokens,
    this.selected = false,
    this.minSize,
    this.explicitState,
    this.semanticLabel,
  }) : _projector = null;

  const ChronosButton.ghost({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.tokens,
    this.selected = false,
    this.minSize,
    this.explicitState,
    this.semanticLabel,
  }) : _projector = projectChronosGhostButton;

  const ChronosButton.danger({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.tokens,
    this.selected = false,
    this.minSize,
    this.explicitState,
    this.semanticLabel,
  }) : _projector = projectChronosDangerButton;

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final Projector<ChronosTokens, InteractionPhase> baseProjector =
        _projector ??
        (selected ? projectChronosSelectedButton : projectChronosButton);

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
        minTapTargetSize: const Size.square(48),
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

              final Widget labelRow = Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  if (icon != null) ...<Widget>[
                    IconTheme(
                      data: IconThemeData(
                        color: projection.contentColor,
                        size: 18,
                      ),
                      child: icon!,
                    ),
                    const SizedBox(width: 8),
                  ],
                  DefaultTextStyle(
                    style: projection.textStyle ?? const TextStyle(),
                    child: child,
                  ),
                ],
              );

              final Widget surface = ProjectedSurface(
                projection: projection,
                child: minSize == null
                    ? labelRow
                    : Center(
                        widthFactor: 1.0,
                        heightFactor: 1.0,
                        child: labelRow,
                      ),
              );

              if (minSize == null) {
                return surface;
              }
              return ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: minSize!.width,
                  minHeight: minSize!.height,
                ),
                child: surface,
              );
            },
      ),
    );
  }
}
