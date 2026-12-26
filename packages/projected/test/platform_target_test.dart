import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

void main() {
  test('WindowClass.fromWidth categorization', () {
    expect(WindowClass.fromWidth(300), WindowClass.compact);
    expect(WindowClass.fromWidth(700), WindowClass.medium);
    expect(WindowClass.fromWidth(1000), WindowClass.expanded);
    expect(WindowClass.fromWidth(1300), WindowClass.large);
    expect(WindowClass.fromWidth(1700), WindowClass.extraLarge);
  });

  test('PlatformTarget sealed hierarchy exhaustiveness', () {
    const PlatformTarget target = WebTarget(
      input: InputModality.precisionMouse,
      windowClass: WindowClass.expanded,
      textScaleFactor: 1.0,
    );

    final String result = switch (target) {
      AppleTarget() => 'apple',
      AndroidTarget() => 'android',
      WindowsTarget() => 'windows',
      LinuxTarget() => 'linux',
      WebTarget() => 'web',
    };

    expect(result, 'web');
  });

  test('PlatformTarget value equality and hashCode across subclasses', () {
    const AppleTarget appleA = AppleTarget(
      input: InputModality.touch,
      windowClass: WindowClass.compact,
      textScaleFactor: 1.0,
    );
    // ignore: prefer_const_constructors
    final AppleTarget appleB = AppleTarget(
      input: InputModality.touch,
      windowClass: WindowClass.compact,
      textScaleFactor: 1.0,
    );
    const AndroidTarget androidSameFields = AndroidTarget(
      input: InputModality.touch,
      windowClass: WindowClass.compact,
      textScaleFactor: 1.0,
    );
    const WindowsTarget win = WindowsTarget(
      input: InputModality.precisionMouse,
      windowClass: WindowClass.expanded,
      textScaleFactor: 1.25,
    );
    const LinuxTarget linux = LinuxTarget(
      input: InputModality.precisionMouse,
      windowClass: WindowClass.expanded,
      textScaleFactor: 1.25,
    );
    const WebTarget web = WebTarget(
      input: InputModality.precisionMouse,
      windowClass: WindowClass.expanded,
      textScaleFactor: 1.25,
    );

    expect(identical(appleA, appleB), isFalse);
    expect(appleA, equals(appleB));
    expect(appleA.hashCode, equals(appleB.hashCode));
    expect(appleA, isNot(equals(androidSameFields)));
    expect(win, isNot(equals(linux)));
    expect(linux, isNot(equals(web)));
  });

  group('ProjectedPlatformScope', () {
    testWidgets(
      'resolves scoped target, rebuilds only on inequality, and falls back to context',
      (WidgetTester tester) async {
        PlatformTarget? resolvedOf;
        PlatformTarget? resolvedMaybeOf;
        int buildCount = 0;

        Widget buildProbe() {
          return Builder(
            builder: (BuildContext context) {
              buildCount++;
              resolvedOf = PlatformTarget.of(context);
              resolvedMaybeOf = PlatformTarget.maybeOf(context);
              return const SizedBox.shrink();
            },
          );
        }

        final Widget probeChild = buildProbe();

        // Bare Directionality without MediaQuery should fall back safely.
        await tester.pumpWidget(
          Directionality(textDirection: TextDirection.ltr, child: probeChild),
        );
        expect(resolvedMaybeOf, isNull);
        expect(resolvedOf, isA<PlatformTarget>());
        expect(resolvedOf!.windowClass, WindowClass.medium);
        expect(resolvedOf!.textScaleFactor, 1.0);
        expect(buildCount, 1);

        // MediaQuery without scope propagates windowClass and textScaleFactor.
        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(
              size: Size(400, 800),
              textScaler: TextScaler.linear(1.5),
            ),
            child: probeChild,
          ),
        );
        expect(resolvedMaybeOf, isNull);
        expect(resolvedOf!.windowClass, WindowClass.compact);
        expect(resolvedOf!.textScaleFactor, 1.5);

        // Explicit ProjectedPlatformScope override.
        const PlatformTarget touchTarget = AndroidTarget(
          input: InputModality.touch,
          windowClass: WindowClass.compact,
          textScaleFactor: 1.0,
        );
        buildCount = 0;
        await tester.pumpWidget(
          ProjectedPlatformScope(target: touchTarget, child: probeChild),
        );
        expect(resolvedMaybeOf, equals(touchTarget));
        expect(resolvedOf, equals(touchTarget));
        expect(buildCount, 1);

        // Re-pumping with equal non-identical instance should not notify dependent child.
        // ignore: prefer_const_constructors
        final PlatformTarget equalTouchTarget = AndroidTarget(
          input: InputModality.touch,
          windowClass: WindowClass.compact,
          textScaleFactor: 1.0,
        );
        await tester.pumpWidget(
          ProjectedPlatformScope(target: equalTouchTarget, child: probeChild),
        );
        expect(buildCount, 1);

        // Changing target triggers dependent rebuild.
        const PlatformTarget mouseTarget = LinuxTarget(
          input: InputModality.precisionMouse,
          windowClass: WindowClass.expanded,
          textScaleFactor: 1.0,
        );
        await tester.pumpWidget(
          ProjectedPlatformScope(target: mouseTarget, child: probeChild),
        );
        expect(buildCount, 2);
        expect(resolvedMaybeOf, equals(mouseTarget));
        expect(resolvedOf, equals(mouseTarget));
      },
    );
  });
}
