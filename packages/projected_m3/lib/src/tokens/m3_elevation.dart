import 'package:flutter/widgets.dart';

/// Converts a Material [elevation] level into layered [BoxShadow] values tinted
/// with [shadowColor].
///
/// Returns an empty list when [elevation] is less than or equal to zero.
List<BoxShadow> toBoxShadows(double elevation, Color shadowColor) {
  if (elevation <= 0) return const [];

  return [
    BoxShadow(
      color: shadowColor.withAlpha((255 * 0.2).round()),
      offset: Offset(0, elevation),
      blurRadius: elevation * 2,
      spreadRadius: 0,
    ),
    BoxShadow(
      color: shadowColor.withAlpha((255 * 0.12).round()),
      offset: Offset(0, elevation * 0.5),
      blurRadius: elevation,
      spreadRadius: 0,
    ),
    BoxShadow(
      color: shadowColor.withAlpha((255 * 0.14).round()),
      offset: Offset(0, elevation * 1.5),
      blurRadius: elevation * 1.5,
      spreadRadius: 0,
    ),
  ];
}
