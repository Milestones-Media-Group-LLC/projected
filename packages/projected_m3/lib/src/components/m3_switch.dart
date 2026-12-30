import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme;
import 'package:projected/projected.dart';

import '../adapters/m3_adapter.dart';
import '../cache/m3_projection_matrix.dart';
import '../projectors/m3_switch_projectors.dart';

/// Material 3 toggle switch built on [ProjectedSwitchPrimitive].
class M3Switch extends StatelessWidget {
  /// Whether the switch is turned on.
  final bool value;

  /// Callback invoked with the new state; `null` disables the switch.
  final ValueChanged<bool>? onChanged;

  /// Optional accessibility label describing the toggle.
  final String? semanticLabel;

  /// Creates a Material 3 projected switch.
  const M3Switch({
    super.key,
    required this.value,
    this.onChanged,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();

    final trackProjector = value
        ? projectM3SwitchTrackSelected
        : projectM3SwitchTrackUnselected;
    final thumbProjector = value
        ? projectM3SwitchThumbSelected
        : projectM3SwitchThumbUnselected;

    final trackMatrix = M3ProjectionMatrix.compute(tokens, trackProjector);
    final thumbMatrix = M3ProjectionMatrix.compute(tokens, thumbProjector);

    return ProjectedSwitchPrimitive(
      value: value,
      onChanged: onChanged,
      minTapTargetSize: const Size.square(48),
      trackSize: const Size(52, 32),
      thumbSize: value ? const Size(24, 24) : const Size(16, 16),
      thumbLeft: value ? 24 : 4,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOutCubic,
      semanticLabel: semanticLabel,
      track: (state) => trackMatrix.project(tokens, state),
      thumb: (state) => thumbMatrix.project(tokens, state),
    );
  }
}
