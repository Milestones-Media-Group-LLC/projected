import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';

import '../adapters/cupertino_adapter.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_slider_projectors.dart';

class CupertinoProjectedSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final String? semanticLabel;

  const CupertinoProjectedSlider({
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
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();
    final activeMatrix = CupertinoProjectionMatrix.compute(
      tokens,
      projectCupertinoSliderActiveTrack,
    );
    final inactiveMatrix = CupertinoProjectionMatrix.compute(
      tokens,
      projectCupertinoSliderInactiveTrack,
    );
    final thumbMatrix = CupertinoProjectionMatrix.compute(
      tokens,
      projectCupertinoSliderThumb,
    );

    return ProjectedSlider(
      value: value,
      min: min,
      max: max,
      onChanged: onChanged,
      height: 44, // Cupertino standard touch target height
      horizontalPadding: 20.0,
      trackHeight: 4.0,
      thumbSize: const Size(24, 24),
      semanticLabel: semanticLabel,
      activeTrack: (state) => activeMatrix.project(tokens, state),
      inactiveTrack: (state) => inactiveMatrix.project(tokens, state),
      thumb: (state) => thumbMatrix.project(tokens, state),
    );
  }
}
