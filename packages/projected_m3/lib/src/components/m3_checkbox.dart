import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/m3_color_scheme.dart';
import '../projectors/m3_checkbox_projectors.dart';
import '../cache/m3_projection_matrix.dart';
import '../adapters/m3_adapter.dart';
import 'package:flutter/material.dart' show Theme;

class M3Checkbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;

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

    SurfaceProjection cachedProjector(M3ColorScheme t, InteractionPhase s) =>
        matrix.project(t, s);

    return Semantics(
      container: true,
      checked: value,
      enabled: onChanged != null,
      label: semanticLabel,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        onIntent: (intent) {
          if (intent is TapIntent) onChanged?.call(!value);
        },
        builder: (context, state, dispatch) {
          final projection = cachedProjector(tokens, state);

          return ProjectedSurface(
            projection: projection,
            child: SizedBox(
              width: 18,
              height: 18,
              child: value
                  ? IconTheme(
                      data: IconThemeData(
                        color: projection.contentColor,
                        size: 14,
                      ),
                      child: const _CheckIcon(),
                    )
                  : null,
            ),
          );
        },
      ),
    );
  }
}

// A simple stateless check icon
class _CheckIcon extends StatelessWidget {
  const _CheckIcon();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _CheckPainter(
        color: IconTheme.of(context).color ?? const Color(0xFFFFFFFF),
      ),
    );
  }
}

class _CheckPainter extends CustomPainter {
  final Color color;

  _CheckPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    final path = Path();
    // Start slightly from left middle
    path.moveTo(size.width * 0.2, size.height * 0.5);
    // Go down to bottom middle
    path.lineTo(size.width * 0.45, size.height * 0.75);
    // Go up to right top
    path.lineTo(size.width * 0.8, size.height * 0.3);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _CheckPainter oldDelegate) {
    return color != oldDelegate.color;
  }
}
