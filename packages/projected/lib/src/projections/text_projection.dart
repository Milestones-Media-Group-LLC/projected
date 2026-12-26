import 'package:flutter/widgets.dart';

@immutable
/// Immutable typographic projection describing [TextStyle], alignment, and overflow behavior.
class TextProjection {
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final Duration duration;
  final Curve curve;

  const TextProjection({
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.duration = const Duration(milliseconds: 200),
    this.curve = Curves.easeInOutCubic,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TextProjection &&
        other.style == style &&
        other.textAlign == textAlign &&
        other.maxLines == maxLines &&
        other.overflow == overflow &&
        other.duration == duration &&
        other.curve == curve;
  }

  @override
  int get hashCode =>
      Object.hash(style, textAlign, maxLines, overflow, duration, curve);
}
