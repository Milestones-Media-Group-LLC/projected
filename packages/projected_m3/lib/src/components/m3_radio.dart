import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme;
import 'package:projected/projected.dart';

import '../adapters/m3_adapter.dart';
import '../cache/m3_projection_matrix.dart';
import '../projectors/m3_radio_projectors.dart';

/// Material 3 radio button built on [ProjectedRadioPrimitive].
class M3Radio<T> extends StatelessWidget {
  /// Option value represented by this radio button.
  final T value;

  /// Currently selected value in the enclosing radio group.
  final T? groupValue;

  /// Callback invoked when selected; `null` disables the radio button.
  final ValueChanged<T?>? onChanged;

  /// Optional accessibility label describing this option.
  final String? semanticLabel;

  /// Creates a Material 3 projected radio button.
  const M3Radio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.semanticLabel,
  });

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();

    final projector = _selected
        ? projectM3RadioSelected
        : projectM3RadioUnselected;
    final matrix = M3ProjectionMatrix.compute(tokens, projector);

    return ProjectedRadioPrimitive<T>(
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      minTapTargetSize: const Size.square(48),
      outerSize: const Size.square(20),
      indicatorSize: 10,
      indicatorShape: BoxShape.circle,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      semanticLabel: semanticLabel,
      surface: (state) => matrix.project(tokens, state),
    );
  }
}
