import 'package:flutter/widgets.dart';
import 'package:flutter/foundation.dart';

import 'platform_capabilities.dart';

sealed class PlatformTarget {
  final InputModality input;
  final WindowClass windowClass;
  final double textScaleFactor;

  const PlatformTarget({
    required this.input,
    required this.windowClass,
    required this.textScaleFactor,
  });

  factory PlatformTarget.fromContext(BuildContext context) {
    final mq = MediaQuery.of(context);
    final width = mq.size.width;
    final windowClass = WindowClass.fromWidth(width);
    final textScaleFactor = mq.textScaler.scale(1.0);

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
}

final class AppleTarget extends PlatformTarget {
  const AppleTarget({
    required super.input,
    required super.windowClass,
    required super.textScaleFactor,
  });
}

final class AndroidTarget extends PlatformTarget {
  const AndroidTarget({
    required super.input,
    required super.windowClass,
    required super.textScaleFactor,
  });
}

final class WindowsTarget extends PlatformTarget {
  const WindowsTarget({
    required super.input,
    required super.windowClass,
    required super.textScaleFactor,
  });
}

final class LinuxTarget extends PlatformTarget {
  const LinuxTarget({
    required super.input,
    required super.windowClass,
    required super.textScaleFactor,
  });
}

final class WebTarget extends PlatformTarget {
  const WebTarget({
    required super.input,
    required super.windowClass,
    required super.textScaleFactor,
  });
}
