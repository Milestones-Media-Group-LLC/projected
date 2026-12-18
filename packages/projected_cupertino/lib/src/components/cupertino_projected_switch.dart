import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';

import '../adapters/cupertino_adapter.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_switch_projectors.dart';

class CupertinoProjectedSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;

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
