import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/chronos_tokens.dart';
import '../projectors/chronos_checkbox_projectors.dart';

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

    return Semantics(
      checked: value,
      enabled: onChanged != null,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        minTapTargetSize: const Size.square(48),
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        onIntent: (intent) {
          if (intent is TapIntent) onChanged?.call(!value);
        },
        builder: (context, state, dispatch) {
          final projection = projector(tokens, state);

          return ProjectedSurface(
            projection: projection,
            child: SizedBox(
              width: 18,
              height: 18,
              child: value
                  ? CustomPaint(
                      painter: _ChronosCheckPainter(
                        color:
                            projection.contentColor ?? const Color(0xFF000000),
                      ),
                    )
                  : null,
            ),
          );
        },
      ),
    );
  }
}

class _ChronosCheckPainter extends CustomPainter {
  final Color color;

  _ChronosCheckPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    final path = Path();
    path.moveTo(size.width * 0.2, size.height * 0.5);
    path.lineTo(size.width * 0.45, size.height * 0.75);
    path.lineTo(size.width * 0.8, size.height * 0.3);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ChronosCheckPainter oldDelegate) {
    return color != oldDelegate.color;
  }
}
