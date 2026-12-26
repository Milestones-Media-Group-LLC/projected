import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../cache/chronos_projection_matrix.dart';
import '../projectors/chronos_panel_projector.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';

/// Bracketed telemetry container surface for grouping controls and readouts.
class ChronosPanel extends StatelessWidget {
  final Widget child;
  final Widget? header;
  final ChronosTokens? tokens;
  final InteractionPhase explicitState;
  final Projector<ChronosTokens, InteractionPhase> _projector;

  const ChronosPanel({
    super.key,
    required this.child,
    this.header,
    this.tokens,
    this.explicitState = InteractionPhase.idle,
  }) : _projector = projectChronosPanel;

  const ChronosPanel.card({
    super.key,
    required this.child,
    this.header,
    this.tokens,
    this.explicitState = InteractionPhase.idle,
  }) : _projector = projectChronosCard;

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final ChronosProjectionMatrix matrix = ChronosProjectionMatrix.compute(
      effectiveTokens,
      _projector,
      platformTarget: ProjectedPlatformScope.maybeOf(context),
    );
    final SurfaceProjection projection = matrix.project(
      effectiveTokens,
      explicitState,
    );

    final Widget body = header == null
        ? child
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              header!,
              const SizedBox(height: 8),
              Container(height: 1, color: effectiveTokens.borderMuted),
              const SizedBox(height: 12),
              child,
            ],
          );

    return ProjectedSurface(
      projection: projection,
      child: DefaultTextStyle(
        style: projection.textStyle ?? const TextStyle(),
        child: body,
      ),
    );
  }
}
