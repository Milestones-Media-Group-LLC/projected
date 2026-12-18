import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme;
import 'package:projected/projected.dart';

import '../adapters/m3_adapter.dart';
import '../cache/m3_projection_matrix.dart';
import '../projectors/m3_slider_projectors.dart';

class M3Slider extends StatelessWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final String? semanticLabel;

  const M3Slider({
    super.key,
    required this.value,
    this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
    this.semanticLabel,
  }) : assert(min < max),
       assert(value >= min && value <= max);

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();

    final activeMatrix = M3ProjectionMatrix.compute(
      tokens,
      projectM3SliderActiveTrack,
    );
    final inactiveMatrix = M3ProjectionMatrix.compute(
      tokens,
      projectM3SliderInactiveTrack,
    );
    final thumbMatrix = M3ProjectionMatrix.compute(
      tokens,
      projectM3SliderThumb,
    );

    return ProjectedSlider(
      value: value,
      min: min,
      max: max,
      onChanged: onChanged,
      height: 48, // Touch target height
      horizontalPadding: 20.0,
      trackHeight: 4.0,
      thumbSize: const Size(20, 20),
      semanticLabel: semanticLabel,
      activeTrack: (state) => activeMatrix.project(tokens, state),
      inactiveTrack: (state) => inactiveMatrix.project(tokens, state),
      thumb: (state) => thumbMatrix.project(tokens, state),
    );
  }
}
