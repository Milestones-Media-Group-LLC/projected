import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../cache/chronos_projection_matrix.dart';
import '../projectors/chronos_slider_projectors.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';

/// Continuous value slider projected from [ChronosTokens].
class ChronosSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final ChronosTokens? tokens;
  final String? semanticLabel;

  const ChronosSlider({
    super.key,
    required this.value,
    this.tokens,
    this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
    this.semanticLabel,
  }) : assert(min < max),
       assert(value >= min && value <= max);

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final activeMatrix = ChronosProjectionMatrix.compute(
      effectiveTokens,
      projectChronosSliderActiveTrack,
    );
    final inactiveMatrix = ChronosProjectionMatrix.compute(
      effectiveTokens,
      projectChronosSliderInactiveTrack,
    );
    final thumbMatrix = ChronosProjectionMatrix.compute(
      effectiveTokens,
      projectChronosSliderThumb,
    );

    return ProjectedSlider(
      value: value,
      min: min,
      max: max,
      onChanged: onChanged,
      height: 32, // LCARS style touch target height
      horizontalPadding: 12.0,
      trackHeight: 8.0,
      thumbSize: const Size(16, 24),
      semanticLabel: semanticLabel,
      activeTrack: (state) => activeMatrix.project(effectiveTokens, state),
      inactiveTrack: (state) => inactiveMatrix.project(effectiveTokens, state),
      thumb: (state) => thumbMatrix.project(effectiveTokens, state),
    );
  }
}
