import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/chronos_tokens.dart';
import '../projectors/chronos_panel_projector.dart';

class ChronosPanel extends StatelessWidget {
  final Widget child;
  final ChronosTokens tokens;
  final InteractionPhase explicitState;

  const ChronosPanel({
    super.key,
    required this.child,
    required this.tokens,
    this.explicitState = InteractionPhase.idle,
  });

  @override
  Widget build(BuildContext context) {
    final projection = projectChronosPanel(tokens, explicitState);

    return ProjectedSurface(projection: projection, child: child);
  }
}
