import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../projectors/chronos_radio_projectors.dart';
import '../tokens/chronos_tokens.dart';

class ChronosRadio<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final ChronosTokens tokens;

  const ChronosRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    required this.tokens,
  });

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final projector = _selected
        ? projectChronosRadioSelected
        : projectChronosRadioUnselected;

    return ProjectedRadio<T>(
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      minTapTargetSize: const Size.square(48),
      outerSize: const Size.square(24),
      indicatorSize: 12,
      indicatorShape: BoxShape.rectangle,
      indicatorBorderRadius: BorderRadius.circular(2.0),
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOutCubic,
      surface: (state) => projector(tokens, state),
    );
  }
}
