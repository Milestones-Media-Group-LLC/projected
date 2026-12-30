import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';

import '../adapters/cupertino_adapter.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_slider_projectors.dart';

/// Cupertino slider built on [ProjectedSlider] with 44pt touch height.
class CupertinoProjectedSlider extends StatelessWidget {
  /// Current value of the slider between [min] and [max].
  final double value;

  /// Callback invoked during dragging; `null` disables the slider.
  final ValueChanged<double>? onChanged;

  /// Minimum selectable slider value.
  final double min;

  /// Maximum selectable slider value.
  final double max;

  /// Optional accessibility label describing the slider control.
  final String? semanticLabel;

  /// Creates a Cupertino projected slider.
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
