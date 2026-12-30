import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme;
import 'package:projected/projected.dart';

import '../tokens/m3_color_scheme.dart';
import '../projectors/m3_button_projectors.dart';
import '../cache/m3_projection_matrix.dart';
import '../adapters/m3_adapter.dart';

/// Material 3 button driven by a projected [SurfaceProjection].
class M3Button extends StatelessWidget {
  /// Primary label widget displayed inside the button.
  final Widget child;

  /// Optional leading icon widget displayed before [child].
  final Widget? icon;

  /// Callback invoked when the button is tapped; `null` disables it.
  final VoidCallback? onPressed;

  final Projector<M3ColorScheme, InteractionPhase> _baseProjector;

  /// Optional override forcing a specific [InteractionPhase].
  final InteractionPhase? explicitState;

  /// Optional accessibility label announcing the button action.
  final String? semanticLabel;

  /// Creates a filled Material 3 button using [projectM3Filled].
  const M3Button.filled({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.explicitState,
    this.semanticLabel,
  }) : _baseProjector = projectM3Filled;

  /// Creates a tonal Material 3 button using [projectM3Tonal].
  const M3Button.tonal({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.explicitState,
    this.semanticLabel,
  }) : _baseProjector = projectM3Tonal;

  /// Creates an outlined Material 3 button using [projectM3Outlined].
  const M3Button.outlined({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.explicitState,
    this.semanticLabel,
  }) : _baseProjector = projectM3Outlined;

  /// Creates an elevated Material 3 button using [projectM3Elevated].
  const M3Button.elevated({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.explicitState,
    this.semanticLabel,
  }) : _baseProjector = projectM3Elevated;

  /// Creates a text Material 3 button using [projectM3Text].
  const M3Button.text({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    this.explicitState,
    this.semanticLabel,
  }) : _baseProjector = projectM3Text;

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();
    final matrix = M3ProjectionMatrix.compute(
      tokens,
      _baseProjector,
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
        minTapTargetSize: const Size.square(48),
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onPressed == null),
        onIntent: (intent) {
          if (intent is TapIntent) onPressed?.call();
        },
        builder: (context, state, dispatch) {
          final projection = matrix.project(tokens, state);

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
