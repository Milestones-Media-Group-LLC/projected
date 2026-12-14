import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/chronos_tokens.dart';
import '../projectors/chronos_slider_projectors.dart';

class ChronosSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final ChronosTokens tokens;

  const ChronosSlider({
    super.key,
    required this.value,
    required this.tokens,
    this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
  }) : assert(min < max),
       assert(value >= min && value <= max);

  @override
  Widget build(BuildContext context) {
    return ProjectedSlider(
      value: value,
      min: min,
      max: max,
      onChanged: onChanged,
      height: 32, // LCARS style touch target height
      horizontalPadding: 12.0,
      trackHeight: 8.0,
      thumbSize: const Size(16, 24),
      activeTrack: (state) => projectChronosSliderActiveTrack(tokens, state),
      inactiveTrack: (state) =>
          projectChronosSliderInactiveTrack(tokens, state),
      thumb: (state) => projectChronosSliderThumb(tokens, state),
    );
  }
}
