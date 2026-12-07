import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/m3_color_scheme.dart';
import '../projectors/m3_button_projectors.dart';
import '../cache/m3_projection_matrix.dart';
import '../adapters/m3_adapter.dart';
import 'package:flutter/material.dart' show Theme;

class M3Button extends StatelessWidget {
  final Widget child;
  final Widget? icon;
  final VoidCallback? onPressed;
  final Projector<M3ColorScheme, InteractionPhase> _baseProjector;
  final InteractionPhase? explicitState;
  final String? semanticLabel;

  const M3Button._({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    required Projector<M3ColorScheme, InteractionPhase> baseProjector,
    this.explicitState,
    this.semanticLabel,
  }) : _baseProjector = baseProjector;

  factory M3Button.filled({
    Key? key,
    required Widget child,
    Widget? icon,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
    String? semanticLabel,
  }) {
    return M3Button._(
      key: key,
      icon: icon,
      onPressed: onPressed,
      baseProjector: projectM3Filled,
      explicitState: explicitState,
      semanticLabel: semanticLabel,
      child: child,
    );
  }

  factory M3Button.tonal({
    Key? key,
    required Widget child,
    Widget? icon,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
    String? semanticLabel,
  }) {
    return M3Button._(
      key: key,
      icon: icon,
      onPressed: onPressed,
      baseProjector: projectM3Tonal,
      explicitState: explicitState,
      semanticLabel: semanticLabel,
      child: child,
    );
  }

  factory M3Button.outlined({
    Key? key,
    required Widget child,
    Widget? icon,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
    String? semanticLabel,
  }) {
    return M3Button._(
      key: key,
      icon: icon,
      onPressed: onPressed,
      baseProjector: projectM3Outlined,
      explicitState: explicitState,
      semanticLabel: semanticLabel,
      child: child,
    );
  }

  factory M3Button.elevated({
    Key? key,
    required Widget child,
    Widget? icon,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
    String? semanticLabel,
  }) {
    return M3Button._(
      key: key,
      icon: icon,
      onPressed: onPressed,
      baseProjector: projectM3Elevated,
      explicitState: explicitState,
      semanticLabel: semanticLabel,
      child: child,
    );
  }

  factory M3Button.text({
    Key? key,
    required Widget child,
    Widget? icon,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
    String? semanticLabel,
  }) {
    return M3Button._(
      key: key,
      icon: icon,
      onPressed: onPressed,
      baseProjector: projectM3Text,
      explicitState: explicitState,
      semanticLabel: semanticLabel,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();
    final matrix = M3ProjectionMatrix.compute(tokens, _baseProjector);
    final bool isEnabled = explicitState != null
        ? explicitState!.isInteractive
        : onPressed != null;

    // Create an O(1) projector using the matrix
    SurfaceProjection cachedProjector(M3ColorScheme t, InteractionPhase s) =>
        matrix.project(t, s);

    return Semantics(
      container: true,
      button: true,
      enabled: isEnabled,
      label: semanticLabel,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        explicitState: explicitState,
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onPressed == null),
        onIntent: (intent) {
          if (intent is TapIntent) onPressed?.call();
        },
        builder: (context, state, dispatch) {
          final projection = cachedProjector(tokens, state);

          return ProjectedSurface(
            projection: projection,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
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
            ),
          );
        },
      ),
    );
  }
}
