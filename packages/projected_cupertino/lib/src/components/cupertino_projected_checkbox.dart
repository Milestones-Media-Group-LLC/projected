import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';

import '../adapters/cupertino_adapter.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_checkbox_projectors.dart';

/// Cupertino checkbox built on [ProjectedCheckboxPrimitive].
class CupertinoProjectedCheckbox extends StatelessWidget {
  /// Whether the checkbox is currently selected.
  final bool value;

  /// Callback invoked with the toggled value; `null` disables the checkbox.
  final ValueChanged<bool>? onChanged;

  /// Optional accessibility label describing the checkbox option.
  final String? semanticLabel;

  /// Creates a Cupertino projected checkbox.
  const CupertinoProjectedCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    final projector = value
        ? projectCupertinoCheckboxSelected
        : projectCupertinoCheckboxUnselected;
    final matrix = CupertinoProjectionMatrix.compute(tokens, projector);

    return ProjectedCheckboxPrimitive(
      value: value,
      onChanged: onChanged,
      size: const Size.square(24),
      minTapTargetSize: const Size.square(44),
      semanticLabel: semanticLabel,
      surface: (state) => matrix.project(tokens, state),
      indicatorBuilder: (context, projection) => Icon(
        CupertinoIcons.checkmark,
        color: projection.contentColor,
        size: 16,
      ),
    );
  }
}
