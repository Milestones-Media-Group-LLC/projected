import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../projectors/chronos_checkbox_projectors.dart';
import '../tokens/chronos_tokens.dart';

class ChronosCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final ChronosTokens tokens;

  const ChronosCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    required this.tokens,
  });

  @override
  Widget build(BuildContext context) {
    final projector = value
        ? projectChronosCheckboxSelected
        : projectChronosCheckboxUnselected;

    return ProjectedCheckbox(
      value: value,
      onChanged: onChanged,
      size: const Size.square(18),
      minTapTargetSize: const Size.square(48),
      fallbackIndicatorColor: const Color(0xFF000000),
      surface: (state) => projector(tokens, state),
    );
  }
}
