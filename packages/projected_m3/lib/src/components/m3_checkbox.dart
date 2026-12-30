import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme;
import 'package:projected/projected.dart';

import '../adapters/m3_adapter.dart';
import '../cache/m3_projection_matrix.dart';
import '../projectors/m3_checkbox_projectors.dart';

/// Material 3 checkbox built on [ProjectedCheckboxPrimitive].
class M3Checkbox extends StatelessWidget {
  /// Whether the checkbox is currently selected.
  final bool value;

  /// Callback invoked with the toggled value; `null` disables the checkbox.
  final ValueChanged<bool>? onChanged;

  /// Optional accessibility label describing the checkbox option.
  final String? semanticLabel;

  /// Creates a Material 3 projected checkbox.
  const M3Checkbox({
    super.key,
    required this.value,
    this.onChanged,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();

    final projector = value
        ? projectM3CheckboxSelected
        : projectM3CheckboxUnselected;
    final matrix = M3ProjectionMatrix.compute(tokens, projector);

    return ProjectedCheckboxPrimitive(
      value: value,
      onChanged: onChanged,
      size: const Size.square(18),
      minTapTargetSize: const Size.square(48),
      fallbackIndicatorColor: const Color(0xFFFFFFFF),
      semanticLabel: semanticLabel,
      surface: (state) => matrix.project(tokens, state),
    );
  }
}
