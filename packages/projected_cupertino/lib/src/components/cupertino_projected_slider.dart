import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';

import '../adapters/cupertino_adapter.dart';
import '../projectors/cupertino_slider_projectors.dart';

class CupertinoProjectedSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;

  const CupertinoProjectedSlider({
    super.key,
    required this.value,
    this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
  }) : assert(min < max),
       assert(value >= min && value <= max);

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    return ProjectedSlider(
      value: value,
      min: min,
      max: max,
      onChanged: onChanged,
      height: 44, // Cupertino standard touch target height
      horizontalPadding: 20.0,
      trackHeight: 4.0,
      thumbSize: const Size(24, 24),
      activeTrack: (state) => projectCupertinoSliderActiveTrack(tokens, state),
      inactiveTrack: (state) =>
          projectCupertinoSliderInactiveTrack(tokens, state),
      thumb: (state) => projectCupertinoSliderThumb(tokens, state),
    );
  }
}
