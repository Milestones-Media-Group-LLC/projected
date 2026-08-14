import 'package:flutter/material.dart';
import '../../core/state/standard_interaction_phase.dart';
import '../../core/projections/surface_projection.dart';
import '../../core/projections/projector.dart';
import '../../m3/m3_color_scheme.dart';
import '../../m3/m3_button_projectors.dart';
import '../../components/projected_button.dart';
import '../../core/intents/standard_intents.dart';
import '../../core/contracts/projection_matrix.dart';

extension M3ColorSchemeExtension on ColorScheme {
  M3ColorScheme toM3Tokens() {
    return M3ColorScheme(
      primary: primary,
      onPrimary: onPrimary,
      secondaryContainer: secondaryContainer,
      onSecondaryContainer: onSecondaryContainer,
      surface: surface,
      onSurface: onSurface,
      outline: outline,
    );
  }
}

class M3ProjectionMatrix implements ProjectionMatrix<M3ColorScheme, InteractionPhase> {
  final Map<InteractionPhase, SurfaceProjection> _cache;

  M3ProjectionMatrix._(this._cache);

  factory M3ProjectionMatrix.compute(M3ColorScheme tokens,
      Projector<M3ColorScheme, InteractionPhase> baseProjector) {
    return M3ProjectionMatrix._({
      for (final phase in InteractionPhase.values)
        phase: baseProjector(tokens, phase),
    });
  }

  @override
  SurfaceProjection project(M3ColorScheme tokens, InteractionPhase state) {
    return _cache[state]!;
  }
}

class M3Button extends StatelessWidget {
  final Widget child;
  final Widget? icon;
  final VoidCallback? onPressed;
  final Projector<M3ColorScheme, InteractionPhase> _baseProjector;
  final InteractionPhase? explicitState;

  const M3Button._({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    required Projector<M3ColorScheme, InteractionPhase> baseProjector,
    this.explicitState,
  }) : _baseProjector = baseProjector;

  factory M3Button.filled({
    Key? key,
    required Widget child,
    Widget? icon,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
  }) {
    return M3Button._(
      key: key,
      icon: icon,
      onPressed: onPressed,
      baseProjector: projectM3Filled,
      explicitState: explicitState,
      child: child,
    );
  }

  factory M3Button.tonal({
    Key? key,
    required Widget child,
    Widget? icon,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
  }) {
    return M3Button._(
      key: key,
      icon: icon,
      onPressed: onPressed,
      baseProjector: projectM3Tonal,
      explicitState: explicitState,
      child: child,
    );
  }

  factory M3Button.outlined({
    Key? key,
    required Widget child,
    Widget? icon,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
  }) {
    return M3Button._(
      key: key,
      icon: icon,
      onPressed: onPressed,
      baseProjector: projectM3Outlined,
      explicitState: explicitState,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();
    final matrix = M3ProjectionMatrix.compute(tokens, _baseProjector);

    // Create an O(1) projector using the matrix
    SurfaceProjection cachedProjector(M3ColorScheme t, InteractionPhase s) =>
        matrix.project(t, s);

    return ProjectedButton<M3ColorScheme, InteractionPhase, StandardIntent>(
      tokens: tokens,
      projector: cachedProjector,
      explicitState: explicitState ??
          (onPressed == null ? InteractionPhase.disabled : null),
      onTap: onPressed,
      icon: icon,
      child: child,
    );
  }
}
