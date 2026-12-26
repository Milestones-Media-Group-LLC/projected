import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';

/// Segmented linear telemetry progress bar rendered with [ChronosTokens].
class ChronosProgress extends StatefulWidget {
  final double? value;
  final ChronosTokens? tokens;
  final double height;
  final double size;
  final double strokeWidth;
  final String? semanticLabel;
  final bool _isLinear;

  const ChronosProgress.linear({
    super.key,
    this.value,
    this.tokens,
    this.height = 6.0,
    this.semanticLabel,
  }) : _isLinear = true,
       size = 0.0,
       strokeWidth = 0.0;

  const ChronosProgress.circular({
    super.key,
    this.value,
    this.tokens,
    this.size = 24.0,
    this.strokeWidth = 2.5,
    this.semanticLabel,
  }) : _isLinear = false,
       height = 0.0;

  @override
  State<ChronosProgress> createState() => _ChronosProgressState();
}

class _ChronosProgressState extends State<ChronosProgress>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimation();
  }

  @override
  void didUpdateWidget(ChronosProgress oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncAnimation();
  }

  void _syncAnimation() {
    final bool disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final bool shouldAnimate = widget.value == null && !disableAnimations;
    if (shouldAnimate) {
      if (!_controller.isAnimating) {
        _controller.repeat();
      }
    } else {
      if (_controller.isAnimating) {
        _controller.stop();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        widget.tokens ?? ChronosThemeScope.of(context);
    final double? clampedValue = widget.value?.clamp(0.0, 1.0);
    final String? semanticValue = clampedValue != null
        ? '${(clampedValue * 100).round()}%'
        : null;

    Widget buildGraphic(double animationValue) {
      if (widget._isLinear) {
        return SizedBox(
          height: widget.height,
          width: double.infinity,
          child: CustomPaint(
            painter: _ChronosLinearProgressPainter(
              value: clampedValue,
              animationValue: animationValue,
              trackColor: effectiveTokens.surfaceVariant,
              borderColor: effectiveTokens.borderMuted,
              indicatorColor: effectiveTokens.accent,
            ),
          ),
        );
      }
      return SizedBox(
        width: widget.size,
        height: widget.size,
        child: CustomPaint(
          painter: _ChronosCircularProgressPainter(
            value: clampedValue,
            animationValue: animationValue,
            strokeWidth: widget.strokeWidth,
            trackColor: effectiveTokens.borderMuted,
            indicatorColor: effectiveTokens.accent,
          ),
        ),
      );
    }

    final Widget body = clampedValue == null
        ? AnimatedBuilder(
            animation: _controller,
            builder: (BuildContext context, Widget? child) {
              return buildGraphic(_controller.value);
            },
          )
        : buildGraphic(0.0);

    return Semantics(
      container: true,
      label: widget.semanticLabel,
      value: semanticValue,
      child: body,
    );
  }
}

class _ChronosLinearProgressPainter extends CustomPainter {
  final double? value;
  final double animationValue;
  final Color trackColor;
  final Color borderColor;
  final Color indicatorColor;

  const _ChronosLinearProgressPainter({
    required this.value,
    required this.animationValue,
    required this.trackColor,
    required this.borderColor,
    required this.indicatorColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Rect trackRect = Offset.zero & size;
    final RRect roundedTrack = RRect.fromRectAndRadius(
      trackRect,
      const Radius.circular(2.0),
    );

    canvas.drawRRect(roundedTrack, Paint()..color = trackColor);
    canvas.drawRRect(
      roundedTrack,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );

    final double startFraction;
    final double endFraction;
    if (value != null) {
      startFraction = 0.0;
      endFraction = value!;
    } else {
      startFraction =
          (math.sin(animationValue * math.pi * 2) * 0.5 + 0.5) * 0.65;
      endFraction = startFraction + 0.35;
    }

    if (endFraction > startFraction) {
      final Rect barRect = Rect.fromLTWH(
        size.width * startFraction,
        0.0,
        size.width * (endFraction - startFraction),
        size.height,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(barRect, const Radius.circular(2.0)),
        Paint()..color = indicatorColor,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ChronosLinearProgressPainter oldDelegate) {
    return value != oldDelegate.value ||
        animationValue != oldDelegate.animationValue ||
        trackColor != oldDelegate.trackColor ||
        borderColor != oldDelegate.borderColor ||
        indicatorColor != oldDelegate.indicatorColor;
  }
}

class _ChronosCircularProgressPainter extends CustomPainter {
  final double? value;
  final double animationValue;
  final double strokeWidth;
  final Color trackColor;
  final Color indicatorColor;

  const _ChronosCircularProgressPainter({
    required this.value,
    required this.animationValue,
    required this.strokeWidth,
    required this.trackColor,
    required this.indicatorColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = size.center(Offset.zero);
    final double radius = math.max(
      1.0,
      (math.min(size.width, size.height) - strokeWidth) / 2.0,
    );
    final Rect arcRect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    final double startAngle = value != null
        ? -math.pi / 2.0
        : -math.pi / 2.0 + animationValue * math.pi * 2.0;
    final double sweepAngle = value != null
        ? value! * math.pi * 2.0
        : math.pi * 0.75;

    if (sweepAngle > 0.0) {
      canvas.drawArc(
        arcRect,
        startAngle,
        sweepAngle,
        false,
        Paint()
          ..color = indicatorColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.square,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ChronosCircularProgressPainter oldDelegate) {
    return value != oldDelegate.value ||
        animationValue != oldDelegate.animationValue ||
        strokeWidth != oldDelegate.strokeWidth ||
        trackColor != oldDelegate.trackColor ||
        indicatorColor != oldDelegate.indicatorColor;
  }
}
