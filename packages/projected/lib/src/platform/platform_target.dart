import 'package:flutter/widgets.dart';
import 'package:flutter/foundation.dart';

import 'platform_capabilities.dart';
import 'projected_platform_scope.dart';

@immutable
/// Sealed descriptor of platform family, input modality, and [WindowClass] ergonomics.
sealed class PlatformTarget {
  final InputModality input;
  final WindowClass windowClass;
  final double textScaleFactor;

  const PlatformTarget({
    required this.input,
    required this.windowClass,
    required this.textScaleFactor,
  });

  static PlatformTarget? maybeOf(BuildContext context) =>
      ProjectedPlatformScope.maybeOf(context);

  static PlatformTarget of(BuildContext context) =>
      ProjectedPlatformScope.of(context);

  factory PlatformTarget.fromContext(BuildContext context) {
    final Size size = MediaQuery.maybeSizeOf(context) ?? const Size(800, 600);
    final double width = size.width;
    final WindowClass windowClass = WindowClass.fromWidth(width);
    final TextScaler textScaler =
        MediaQuery.maybeTextScalerOf(context) ?? TextScaler.noScaling;
    final double textScaleFactor = textScaler.scale(1.0);

    if (kIsWeb) {
      return WebTarget(
        input: InputModality
            .precisionMouse, // Assumption for web default, could be refined
        windowClass: windowClass,
        textScaleFactor: textScaleFactor,
      );
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return AndroidTarget(
          input: InputModality.touch,
          windowClass: windowClass,
          textScaleFactor: textScaleFactor,
        );
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return AppleTarget(
          input: defaultTargetPlatform == TargetPlatform.iOS
              ? InputModality.touch
              : InputModality.precisionMouse,
          windowClass: windowClass,
          textScaleFactor: textScaleFactor,
        );
      case TargetPlatform.windows:
        return WindowsTarget(
          input: InputModality.precisionMouse,
          windowClass: windowClass,
          textScaleFactor: textScaleFactor,
        );
      case TargetPlatform.linux:
        return LinuxTarget(
          input: InputModality.precisionMouse,
          windowClass: windowClass,
          textScaleFactor: textScaleFactor,
        );
      case TargetPlatform.fuchsia:
        return AndroidTarget(
          input: InputModality.touch,
          windowClass: windowClass,
          textScaleFactor: textScaleFactor,
        ); // Fallback
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other.runtimeType == runtimeType &&
        other is PlatformTarget &&
        other.input == input &&
        other.windowClass == windowClass &&
        other.textScaleFactor == textScaleFactor;
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, input, windowClass, textScaleFactor);

  @override
  String toString() =>
      '$runtimeType(input: $input, windowClass: $windowClass, textScaleFactor: $textScaleFactor)';
}

/// [PlatformTarget] representing iOS, iPadOS, or macOS.
final class AppleTarget extends PlatformTarget {
  const AppleTarget({
    required super.input,
    required super.windowClass,
    required super.textScaleFactor,
  });
}

/// [PlatformTarget] representing Android handsets, tablets, and desktops.
final class AndroidTarget extends PlatformTarget {
  const AndroidTarget({
    required super.input,
    required super.windowClass,
    required super.textScaleFactor,
  });
}

/// [PlatformTarget] representing Windows desktop and touch devices.
final class WindowsTarget extends PlatformTarget {
  const WindowsTarget({
    required super.input,
    required super.windowClass,
    required super.textScaleFactor,
  });
}

/// [PlatformTarget] representing Linux desktop environments.
final class LinuxTarget extends PlatformTarget {
  const LinuxTarget({
    required super.input,
    required super.windowClass,
    required super.textScaleFactor,
  });
}

/// [PlatformTarget] representing Flutter Web runtimes.
final class WebTarget extends PlatformTarget {
  const WebTarget({
    required super.input,
    required super.windowClass,
    required super.textScaleFactor,
  });
}
