import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';

import '../adapters/cupertino_adapter.dart';
import '../projectors/cupertino_radio_projectors.dart';

class CupertinoProjectedRadio<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;

  const CupertinoProjectedRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    final projector = _selected
        ? projectCupertinoRadioSelected
        : projectCupertinoRadioUnselected;

    return ProjectedRadio<T>(
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      minTapTargetSize: const Size.square(44),
      outerSize: const Size.square(24),
      indicatorSize: 10,
      indicatorShape: BoxShape.circle,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      surface: (state) => projector(tokens, state),
    );
  }
}
