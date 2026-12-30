import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';

import '../adapters/cupertino_adapter.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_switch_projectors.dart';

/// Cupertino toggle switch built on [ProjectedSwitchPrimitive].
class CupertinoProjectedSwitch extends StatelessWidget {
  /// Whether the switch is turned on.
  final bool value;

  /// Callback invoked with the new state; `null` disables the switch.
  final ValueChanged<bool>? onChanged;

  /// Optional accessibility label describing the toggle.
  final String? semanticLabel;

  /// Creates a Cupertino projected switch.
  const CupertinoProjectedSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    final trackProjector = value
        ? projectCupertinoSwitchTrackSelected
        : projectCupertinoSwitchTrackUnselected;
    final trackMatrix = CupertinoProjectionMatrix.compute(
      tokens,
      trackProjector,
    );
    final thumbMatrix = CupertinoProjectionMatrix.compute(
      tokens,
      projectCupertinoSwitchThumb,
    );

    return ProjectedSwitchPrimitive(
      value: value,
      onChanged: onChanged,
      minTapTargetSize: const Size.square(44),
      trackSize: const Size(51, 31),
      thumbSize: const Size(27, 27),
      thumbLeft: value ? 22 : 2,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOutCubic,
      semanticLabel: semanticLabel,
      track: (state) => trackMatrix.project(tokens, state),
      thumb: (state) => thumbMatrix.project(tokens, state),
    );
  }
}
