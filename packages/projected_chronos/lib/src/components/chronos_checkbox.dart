import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../cache/chronos_projection_matrix.dart';
import '../projectors/chronos_checkbox_projectors.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';

/// High-contrast telemetry checkbox projected from [ChronosTokens].
class ChronosCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final ChronosTokens? tokens;
  final String? semanticLabel;

  const ChronosCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.tokens,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final projector = value
        ? projectChronosCheckboxSelected
        : projectChronosCheckboxUnselected;
    final matrix = ChronosProjectionMatrix.compute(effectiveTokens, projector);

    return ProjectedCheckboxPrimitive(
      value: value,
      onChanged: onChanged,
      size: const Size.square(18),
      minTapTargetSize: const Size.square(48),
      fallbackIndicatorColor: const Color(0xFF000000),
      semanticLabel: semanticLabel,
      surface: (state) => matrix.project(effectiveTokens, state),
    );
  }
}
