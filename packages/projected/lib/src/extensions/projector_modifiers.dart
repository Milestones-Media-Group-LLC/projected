part of 'projector_pipeline.dart';

/// Value-equatable [ProjectorModifier] that compacts surface [padding] and
/// [fontSize].
@immutable
class DenseModifier extends ProjectorModifier {
  final EdgeInsetsGeometry? padding;
  final double? fontSize;

  const DenseModifier({this.padding, this.fontSize});

  @override
  SurfaceProjection apply(
    SurfaceProjection base,
    ProjectedStateInterface state,
  ) {
    final double? nextFontSize =
        fontSize ??
        (base.textStyle?.fontSize != null
            ? base.textStyle!.fontSize! - 2
            : null);
    final TextStyle? nextStyle =
        base.textStyle?.copyWith(fontSize: nextFontSize) ??
        (nextFontSize != null ? TextStyle(fontSize: nextFontSize) : null);
    return base.copyWith(
      textStyle: nextStyle,
      padding:
          padding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DenseModifier &&
          other.padding == padding &&
          other.fontSize == fontSize);

  @override
  int get hashCode => Object.hash(padding, fontSize);
}

@immutable
/// Value-equatable [ProjectorModifier] that applies destructive accent tinting.
class DangerModifier extends ProjectorModifier {
  final Color customDangerColor;
  final Color onDangerColor;

  const DangerModifier({
    this.customDangerColor = const Color(0xFFBA1A1A),
    this.onDangerColor = const Color(0xFFFFFFFF),
  });

  @override
  SurfaceProjection apply(
    SurfaceProjection base,
    ProjectedStateInterface state,
  ) {
    final (Decoration decoration, bool filled) = _recolorDecoration(
      base.decoration,
      customDangerColor,
    );
    final Color content = filled ? onDangerColor : customDangerColor;
    return base.copyWith(
      decoration: decoration,
      contentColor: content,
      textStyle:
          base.textStyle?.copyWith(color: content) ?? TextStyle(color: content),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DangerModifier &&
          other.customDangerColor == customDangerColor &&
          other.onDangerColor == onDangerColor);

  @override
  int get hashCode => Object.hash(customDangerColor, onDangerColor);
}

@immutable
/// Value-equatable [ProjectorModifier] that overrides decoration corner radius.
class RadiusModifier extends ProjectorModifier {
  final double radius;

  const RadiusModifier(this.radius);

  @override
  SurfaceProjection apply(
    SurfaceProjection base,
    ProjectedStateInterface state,
  ) {
    final Decoration decoration = base.decoration;
    if (decoration is BoxDecoration) {
      return base.copyWith(
        decoration: decoration.copyWith(
          borderRadius: BorderRadius.circular(radius),
        ),
      );
    }
    if (decoration is ShapeDecoration &&
        decoration.shape is RoundedRectangleBorder) {
      final RoundedRectangleBorder shape =
          decoration.shape as RoundedRectangleBorder;
      return base.copyWith(
        decoration: ShapeDecoration(
          color: decoration.color,
          gradient: decoration.gradient,
          image: decoration.image,
          shadows: decoration.shadows,
          shape: shape.copyWith(borderRadius: BorderRadius.circular(radius)),
        ),
      );
    }
    return base;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RadiusModifier && other.radius == radius);

  @override
  int get hashCode => radius.hashCode;
}

@immutable
/// Value-equatable [ProjectorModifier] that scales a surface while pressed.
class PressedScaleModifier extends ProjectorModifier {
  final double pressedScale;

  const PressedScaleModifier(this.pressedScale);

  @override
  SurfaceProjection apply(
    SurfaceProjection base,
    ProjectedStateInterface state,
  ) {
    return state.stateName == 'pressed'
        ? base.copyWith(scale: pressedScale)
        : base;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PressedScaleModifier && other.pressedScale == pressedScale);

  @override
  int get hashCode => pressedScale.hashCode;
}

/// Typed padding overrides and multipliers for [PlatformTarget] adaptation.
@immutable
class PlatformPaddingConfig {
  final EdgeInsetsGeometry? touchPadding;
  final EdgeInsetsGeometry? mousePadding;
  final EdgeInsetsGeometry? gamepadPadding;
  final double? touchPaddingScale;
  final double? mousePaddingScale;
  final double? gamepadPaddingScale;

  const PlatformPaddingConfig({
    this.touchPadding,
    this.mousePadding,
    this.gamepadPadding,
    this.touchPaddingScale,
    this.mousePaddingScale,
    this.gamepadPaddingScale,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlatformPaddingConfig &&
          other.touchPadding == touchPadding &&
          other.mousePadding == mousePadding &&
          other.gamepadPadding == gamepadPadding &&
          other.touchPaddingScale == touchPaddingScale &&
          other.mousePaddingScale == mousePaddingScale &&
          other.gamepadPaddingScale == gamepadPaddingScale);

  @override
  int get hashCode => Object.hash(
    touchPadding,
    mousePadding,
    gamepadPadding,
    touchPaddingScale,
    mousePaddingScale,
    gamepadPaddingScale,
  );
}

@immutable
/// Value-equatable [ProjectorModifier] that adapts padding for a [PlatformTarget].
class PlatformModifier extends ProjectorModifier {
  final PlatformTarget target;
  final PlatformPaddingConfig config;

  const PlatformModifier(
    this.target, {
    this.config = const PlatformPaddingConfig(),
  });

  @override
  SurfaceProjection apply(
    SurfaceProjection base,
    ProjectedStateInterface state,
  ) {
    return base.copyWith(
      padding: scalePaddingForPlatform(base.padding, target, config: config),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlatformModifier &&
          other.target == target &&
          other.config == config);

  @override
  int get hashCode => Object.hash(target, config);
}

(Decoration, bool) _recolorDecoration(Decoration decoration, Color danger) {
  if (decoration is BoxDecoration) {
    final Color? fill = decoration.color;
    final bool hasFill = fill != null && fill.a > 0;
    final BoxDecoration next = hasFill
        ? decoration.copyWith(
            color: fill.a > 0.1 ? danger : fill,
            border: decoration.border != null
                ? Border.all(color: danger)
                : null,
          )
        : (decoration.border != null
              ? decoration.copyWith(border: Border.all(color: danger))
              : decoration);
    return (next, next.color != null && next.color!.a > 0.5);
  }
  if (decoration is ShapeDecoration) {
    final Color? fill = decoration.color;
    final Color? nextFill = fill != null && fill.a > 0.1 ? danger : fill;
    final ShapeBorder nextShape = decoration.shape is OutlinedBorder
        ? (decoration.shape as OutlinedBorder).copyWith(
            side: BorderSide(color: danger),
          )
        : decoration.shape;
    return (
      ShapeDecoration(
        color: nextFill,
        gradient: decoration.gradient,
        image: decoration.image,
        shadows: decoration.shadows,
        shape: nextShape,
      ),
      nextFill != null && nextFill.a > 0.5,
    );
  }
  return (decoration, false);
}
