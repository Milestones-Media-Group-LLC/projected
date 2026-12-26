import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../cache/chronos_projection_matrix.dart';
import '../projectors/chronos_radio_projectors.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';

/// Single-choice radio control projected from [ChronosTokens].
class ChronosRadio<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final ChronosTokens? tokens;
  final String? semanticLabel;

  const ChronosRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.tokens,
    this.semanticLabel,
  });

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final projector = _selected
        ? projectChronosRadioSelected
        : projectChronosRadioUnselected;
    final matrix = ChronosProjectionMatrix.compute(effectiveTokens, projector);

    return ProjectedRadioPrimitive<T>(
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
      semanticLabel: semanticLabel,
      surface: (state) => matrix.project(effectiveTokens, state),
    );
  }
}
