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

class M3Button extends StatefulWidget {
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
  State<M3Button> createState() => _M3ButtonState();
}

class _M3ButtonState extends State<M3Button> {
  late M3ColorScheme _tokens;
  late M3ProjectionMatrix _matrix;
  ColorScheme? _lastColorScheme;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final colorScheme = Theme.of(context).colorScheme;
    if (_lastColorScheme != colorScheme) {
      _lastColorScheme = colorScheme;
      _tokens = colorScheme.toM3Tokens();
      _matrix = M3ProjectionMatrix.compute(_tokens, widget._baseProjector);
    }
  }

  @override
  void didUpdateWidget(M3Button oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Note: _baseProjector is typically a top-level function like `projectM3Filled`.
    // In Dart, tear-offs of top-level functions are constant and evaluate to true for equality.
    // However, to ensure correctness in case developers pass anonymous functions or instance methods,
    // we just use the equality operator. If they pass an anonymous function, it will correctly rebuild.
    if (oldWidget._baseProjector != widget._baseProjector) {
      _matrix = M3ProjectionMatrix.compute(_tokens, widget._baseProjector);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Create an O(1) projector using the matrix
    SurfaceProjection cachedProjector(M3ColorScheme t, InteractionPhase s) =>
        _matrix.project(t, s);

    return ProjectedButton<M3ColorScheme, InteractionPhase, StandardIntent>(
      tokens: _tokens,
      projector: cachedProjector,
      explicitState: widget.explicitState ??
          (widget.onPressed == null ? InteractionPhase.disabled : null),
      onTap: widget.onPressed,
      icon: widget.icon,
      child: widget.child,
    );
  }
}
