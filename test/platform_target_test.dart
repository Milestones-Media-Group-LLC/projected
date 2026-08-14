import 'package:flutter_test/flutter_test.dart';
import 'package:projected/src/core/platform/platform_capabilities.dart';
import 'package:projected/src/core/platform/platform_target.dart';

void main() {
  test('WindowClass.fromWidth categorization', () {
    expect(WindowClass.fromWidth(300), WindowClass.compact);
    expect(WindowClass.fromWidth(700), WindowClass.medium);
    expect(WindowClass.fromWidth(1000), WindowClass.expanded);
  });

  test('PlatformTarget sealed hierarchy exhaustiveness', () {
    // This is basically a compile-time check that switch is exhaustive
    const PlatformTarget target = WebTarget(
      input: InputModality.precisionMouse,
      windowClass: WindowClass.expanded,
      textScaleFactor: 1.0,
    );

    final result = switch (target) {
      AppleTarget() => 'apple',
      AndroidTarget() => 'android',
      WindowsTarget() => 'windows',
      LinuxTarget() => 'linux',
      WebTarget() => 'web',
    };

    expect(result, 'web');
  });
}
