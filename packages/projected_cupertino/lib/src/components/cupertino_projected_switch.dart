import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';

import '../adapters/cupertino_adapter.dart';
import '../projectors/cupertino_switch_projectors.dart';

class CupertinoProjectedSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const CupertinoProjectedSwitch({
    super.key,
    required this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    final trackProjector = value
        ? projectCupertinoSwitchTrackSelected
        : projectCupertinoSwitchTrackUnselected;

    return ProjectedSwitch(
      value: value,
      onChanged: onChanged,
      minTapTargetSize: const Size.square(44),
      trackSize: const Size(51, 31),
      thumbSize: const Size(27, 27),
      thumbLeft: value ? 22 : 2,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOutCubic,
      track: (state) => trackProjector(tokens, state),
      thumb: (state) => projectCupertinoSwitchThumb(tokens, state),
    );
  }
}
