import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';

import '../adapters/cupertino_adapter.dart';
import '../cache/cupertino_projection_matrix.dart';
import '../projectors/cupertino_radio_projectors.dart';

class CupertinoProjectedRadio<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final String? semanticLabel;

  const CupertinoProjectedRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.semanticLabel,
  });

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    final projector = _selected
        ? projectCupertinoRadioSelected
        : projectCupertinoRadioUnselected;
    final matrix = CupertinoProjectionMatrix.compute(tokens, projector);

    return ProjectedRadioPrimitive<T>(
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      minTapTargetSize: const Size.square(44),
      outerSize: const Size.square(24),
      indicatorSize: 10,
      indicatorShape: BoxShape.circle,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      semanticLabel: semanticLabel,
      surface: (state) => matrix.project(tokens, state),
    );
  }
}
