import 'package:flutter/widgets.dart';
import '../core/contracts/projected_state_interface.dart';
import '../core/contracts/projected_intent_interface.dart';
import '../core/intents/standard_intents.dart';
import '../core/projections/projector.dart';
import '../core/primitives/interactive_boundary.dart';
import '../core/primitives/projected_surface.dart';

import '../theme/chronos/chronos_tokens.dart';
import '../theme/chronos/chronos_button_projector.dart';
import '../core/state/standard_interaction_phase.dart';

final _iconThemeCache = <Color?, IconThemeData>{};

class ProjectedButton<TTokens, TState extends ProjectedStateInterface,
    TIntent extends ProjectedIntentInterface> extends StatelessWidget {
  final Widget child;
  final Widget? icon;
  final TTokens tokens;
  final Projector<TTokens, TState> projector;
  final TState? explicitState;
  final IntentDispatcher<TIntent>? onIntent;
  final VoidCallback? onTap;

  const ProjectedButton({
    super.key,
    required this.child,
    required this.tokens,
    required this.projector,
    this.icon,
    this.explicitState,
    this.onIntent,
    this.onTap,
  });

  static ProjectedButton<ChronosTokens, InteractionPhase, StandardIntent> chronos({
    Key? key,
    required Widget child,
    Widget? icon,
    ChronosTokens tokens = ChronosTokens.lcars,
    Projector<ChronosTokens, InteractionPhase> projector = projectChronosButton,
    InteractionPhase? explicitState,
    IntentDispatcher<StandardIntent>? onIntent,
    VoidCallback? onTap,
  }) {
    return ProjectedButton<ChronosTokens, InteractionPhase, StandardIntent>(
      key: key,
      icon: icon,
      tokens: tokens,
      projector: projector,
      explicitState: explicitState,
      onIntent: onIntent,
      onTap: onTap,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return InteractiveBoundary<TState, TIntent>(
      explicitState: explicitState,
      onIntent: (intent) {
        onIntent?.call(intent);
        if (intent is TapIntent) onTap?.call();
      },
      builder: (context, state, dispatch) {
        final projection = projector(tokens, state);

        return ProjectedSurface(
          projection: projection,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                IconTheme(
                  data: _iconThemeCache[projection.contentColor] ??=
                      IconThemeData(color: projection.contentColor, size: 18),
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
    );
  }
}
