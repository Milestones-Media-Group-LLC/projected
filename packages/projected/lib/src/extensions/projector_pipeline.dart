import 'package:flutter/widgets.dart';

import '../contracts/projected_state_interface.dart';
import '../projections/projector.dart';
import '../projections/surface_projection.dart';

extension ProjectorFluentPipeline<
  TTokens,
  TState extends ProjectedStateInterface
>
    on Projector<TTokens, TState> {
  Projector<TTokens, TState> asDense({
    EdgeInsetsGeometry? padding,
    double? fontSize,
  }) {
    return (TTokens tokens, TState state) {
      final base = this(tokens, state);
      return SurfaceProjection(
        decoration: base.decoration,
        textStyle:
            base.textStyle?.copyWith(
              fontSize:
                  fontSize ??
                  (base.textStyle?.fontSize != null
                      ? base.textStyle!.fontSize! - 2
                      : null),
            ) ??
            (fontSize != null ? TextStyle(fontSize: fontSize) : null),
        contentColor: base.contentColor,
        padding:
            padding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        scale: base.scale,
        duration: base.duration,
        curve: base.curve,
      );
    };
  }

  Projector<TTokens, TState> asDanger({Color? customDangerColor}) {
    return (TTokens tokens, TState state) {
      final base = this(tokens, state);
      // Determine danger color (try to infer from common palette structures, fallback to standard red if needed,
      // but since we don't know TTokens, we rely on the override parameter or modify the hue).
      // Without token knowledge, we apply the custom color or fallback to a standard error color.
      final dangerColor =
          customDangerColor ?? const Color(0xFFBA1A1A); // M3 error fallback

      Decoration newDecoration = base.decoration;
      if (newDecoration is BoxDecoration) {
        if (newDecoration.color != null && newDecoration.color!.a > 0) {
          // It's a filled button, change the fill color
          // A simple approach: replace base color with danger color.
          // Wait, better to just let customDangerColor override it.
          // Let's just override background and content color.
          newDecoration = newDecoration.copyWith(
            color: newDecoration.color!.a > 0.1
                ? dangerColor
                : newDecoration.color,
            border: newDecoration.border != null
                ? Border.all(color: dangerColor)
                : null,
          );
        } else if (newDecoration.border != null) {
          // Outlined button
          newDecoration = newDecoration.copyWith(
            border: Border.all(color: dangerColor),
          );
        }
      }

      Color? newContentColor = base.contentColor;
      if (newDecoration is BoxDecoration &&
          newDecoration.color != null &&
          newDecoration.color!.a > 0.5) {
        newContentColor = const Color(0xFFFFFFFF); // On error
      } else {
        newContentColor = dangerColor;
      }

      return SurfaceProjection(
        decoration: newDecoration,
        textStyle:
            base.textStyle?.copyWith(color: newContentColor) ??
            TextStyle(color: newContentColor),
        contentColor: newContentColor,
        padding: base.padding,
        scale: base.scale,
        duration: base.duration,
        curve: base.curve,
      );
    };
  }

  Projector<TTokens, TState> withRadius(double radius) {
    return (TTokens tokens, TState state) {
      final base = this(tokens, state);
      Decoration newDecoration = base.decoration;
      if (newDecoration is BoxDecoration) {
        newDecoration = newDecoration.copyWith(
          borderRadius: BorderRadius.circular(radius),
        );
      }
      return SurfaceProjection(
        decoration: newDecoration,
        textStyle: base.textStyle,
        contentColor: base.contentColor,
        padding: base.padding,
        scale: base.scale,
        duration: base.duration,
        curve: base.curve,
      );
    };
  }

  Projector<TTokens, TState> withScale(double pressedScale) {
    return (TTokens tokens, TState state) {
      final base = this(tokens, state);
      return SurfaceProjection(
        decoration: base.decoration,
        textStyle: base.textStyle,
        contentColor: base.contentColor,
        padding: base.padding,
        scale: state.stateName == 'pressed' ? pressedScale : base.scale,
        duration: base.duration,
        curve: base.curve,
      );
    };
  }
}
