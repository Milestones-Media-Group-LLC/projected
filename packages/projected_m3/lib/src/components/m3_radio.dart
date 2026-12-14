import 'package:flutter/material.dart' show Theme;
import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../adapters/m3_adapter.dart';
import '../cache/m3_projection_matrix.dart';
import '../projectors/m3_radio_projectors.dart';

class M3Radio<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;

  const M3Radio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();

    final projector = _selected
        ? projectM3RadioSelected
        : projectM3RadioUnselected;
    final matrix = M3ProjectionMatrix.compute(tokens, projector);

    return ProjectedRadio<T>(
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      minTapTargetSize: const Size.square(48),
      outerSize: const Size.square(20),
      indicatorSize: 10,
      indicatorShape: BoxShape.circle,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      surface: (state) => matrix.project(tokens, state),
    );
  }
}
