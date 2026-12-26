import 'package:flutter/widgets.dart';

@immutable
/// Immutable visual state snapshot describing decoration, padding, foreground color, text style, opacity, and transform.
class SurfaceProjection {
  final Decoration decoration;
  final TextStyle? textStyle;
  final Color? contentColor;
  final EdgeInsetsGeometry? padding;
  final double scale;
  final Duration duration;
  final Curve curve;

  const SurfaceProjection({
    this.decoration = const BoxDecoration(),
    this.textStyle,
    this.contentColor,
    this.padding,
    this.scale = 1.0,
    this.duration = const Duration(milliseconds: 200),
    this.curve = Curves.easeInOutCubic,
  });

  SurfaceProjection copyWith({
    Decoration? decoration,
    TextStyle? textStyle,
    Color? contentColor,
    EdgeInsetsGeometry? padding,
    double? scale,
    Duration? duration,
    Curve? curve,
  }) {
    return SurfaceProjection(
      decoration: decoration ?? this.decoration,
      textStyle: textStyle ?? this.textStyle,
      contentColor: contentColor ?? this.contentColor,
      padding: padding ?? this.padding,
      scale: scale ?? this.scale,
      duration: duration ?? this.duration,
      curve: curve ?? this.curve,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SurfaceProjection &&
        other.decoration == decoration &&
        other.textStyle == textStyle &&
        other.contentColor == contentColor &&
        other.padding == padding &&
        other.scale == scale &&
        other.duration == duration &&
        other.curve == curve;
  }

  @override
  int get hashCode => Object.hash(
    decoration,
    textStyle,
    contentColor,
    padding,
    scale,
    duration,
    curve,
  );
}
