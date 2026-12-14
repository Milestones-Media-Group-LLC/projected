import 'package:flutter/material.dart' show Theme;
import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../adapters/m3_adapter.dart';
import '../cache/m3_projection_matrix.dart';
import '../projectors/m3_checkbox_projectors.dart';

class M3Checkbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const M3Checkbox({super.key, required this.value, this.onChanged});

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();

    final projector = value
        ? projectM3CheckboxSelected
        : projectM3CheckboxUnselected;
    final matrix = M3ProjectionMatrix.compute(tokens, projector);

    return ProjectedCheckbox(
      value: value,
      onChanged: onChanged,
      size: const Size.square(18),
      minTapTargetSize: const Size.square(48),
      fallbackIndicatorColor: const Color(0xFFFFFFFF),
      surface: (state) => matrix.project(tokens, state),
    );
  }
}
