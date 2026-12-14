import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../projectors/chronos_switch_projectors.dart';
import '../tokens/chronos_tokens.dart';

class ChronosSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final ChronosTokens tokens;

  const ChronosSwitch({
    super.key,
    required this.value,
    this.onChanged,
    required this.tokens,
  });

  @override
  Widget build(BuildContext context) {
    final trackProjector = value
        ? projectChronosSwitchTrackSelected
        : projectChronosSwitchTrackUnselected;

    final thumbProjector = value
        ? projectChronosSwitchThumbSelected
        : projectChronosSwitchThumbUnselected;

    return ProjectedSwitch(
      value: value,
      onChanged: onChanged,
      minTapTargetSize: const Size.square(48),
      trackSize: const Size(48, 24),
      thumbSize: const Size(18, 16),
      thumbLeft: value ? 26 : 4,
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOutCubic,
      track: (state) => trackProjector(tokens, state),
      thumb: (state) => thumbProjector(tokens, state),
    );
  }
}
