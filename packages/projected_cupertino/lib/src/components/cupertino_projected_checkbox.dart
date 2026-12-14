import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';

import '../adapters/cupertino_adapter.dart';
import '../projectors/cupertino_checkbox_projectors.dart';

class CupertinoProjectedCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const CupertinoProjectedCheckbox({
    super.key,
    required this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    final projector = value
        ? projectCupertinoCheckboxSelected
        : projectCupertinoCheckboxUnselected;

    return ProjectedCheckbox(
      value: value,
      onChanged: onChanged,
      size: const Size.square(24),
      minTapTargetSize: const Size.square(44),
      surface: (state) => projector(tokens, state),
      indicatorBuilder: (context, projection) => Icon(
        CupertinoIcons.checkmark,
        color: projection.contentColor,
        size: 16,
      ),
    );
  }
}
