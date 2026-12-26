import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../cache/chronos_projection_matrix.dart';
import '../projectors/chronos_switch_projectors.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';

/// Binary toggle switch projected from [ChronosTokens].
class ChronosSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final ChronosTokens? tokens;
  final String? semanticLabel;

  const ChronosSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.tokens,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final trackProjector = value
        ? projectChronosSwitchTrackSelected
        : projectChronosSwitchTrackUnselected;
    final thumbProjector = value
        ? projectChronosSwitchThumbSelected
        : projectChronosSwitchThumbUnselected;

    final trackMatrix = ChronosProjectionMatrix.compute(
      effectiveTokens,
      trackProjector,
    );
    final thumbMatrix = ChronosProjectionMatrix.compute(
      effectiveTokens,
      thumbProjector,
    );

    return ProjectedSwitchPrimitive(
      value: value,
      onChanged: onChanged,
      minTapTargetSize: const Size.square(48),
      trackSize: const Size(48, 24),
      thumbSize: const Size(18, 16),
      thumbLeft: value ? 26 : 4,
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOutCubic,
      semanticLabel: semanticLabel,
      track: (state) => trackMatrix.project(effectiveTokens, state),
      thumb: (state) => thumbMatrix.project(effectiveTokens, state),
    );
  }
}
