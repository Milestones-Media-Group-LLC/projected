import 'package:flutter/material.dart' show Theme;
import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../adapters/m3_adapter.dart';
import '../cache/m3_projection_matrix.dart';
import '../projectors/m3_switch_projectors.dart';

class M3Switch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const M3Switch({super.key, required this.value, this.onChanged});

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

    return ProjectedSwitch(
      value: value,
      onChanged: onChanged,
      minTapTargetSize: const Size.square(48),
      trackSize: const Size(52, 32),
      thumbSize: value ? const Size(24, 24) : const Size(16, 16),
      thumbLeft: value ? 24 : 4,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOutCubic,
      track: (state) => trackMatrix.project(tokens, state),
      thumb: (state) => thumbMatrix.project(tokens, state),
    );
  }
}
