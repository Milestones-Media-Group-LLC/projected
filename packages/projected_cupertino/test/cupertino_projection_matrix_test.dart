import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_cupertino/projected_cupertino.dart';

void main() {
  setUp(CupertinoProjectionMatrix.clearCache);

  test(
    'CupertinoProjectionMatrix memoizes across equal CupertinoTokens and platform targets',
    () {
      // ignore: prefer_const_constructors
      final CupertinoTokens tokensA = CupertinoTokens(
        primary: const Color(0xFF007AFF),
        onPrimary: const Color(0xFFFFFFFF),
        background: const Color(0xFFFFFFFF),
        onBackground: const Color(0xFF000000),
      );
      // ignore: prefer_const_constructors
      final CupertinoTokens tokensB = CupertinoTokens(
        primary: const Color(0xFF007AFF),
        onPrimary: const Color(0xFFFFFFFF),
        background: const Color(0xFFFFFFFF),
        onBackground: const Color(0xFF000000),
      );

      int computeCount = 0;
      SurfaceProjection countingProjector(
        CupertinoTokens t,
        InteractionPhase phase,
      ) {
        computeCount++;
        return projectCupertinoButton(t, phase);
      }

      CupertinoProjectionMatrix.compute(tokensA, countingProjector);
      expect(computeCount, equals(5));
      expect(CupertinoProjectionMatrix.cacheLength, equals(1));
      expect(CupertinoProjectionMatrix.cacheMisses, equals(1));
      expect(CupertinoProjectionMatrix.cacheHits, equals(0));

      final CupertinoProjectionMatrix cached =
          CupertinoProjectionMatrix.compute(tokensB, countingProjector);
      expect(computeCount, equals(5));
      expect(CupertinoProjectionMatrix.cacheMisses, equals(1));
      expect(CupertinoProjectionMatrix.cacheHits, equals(1));
      expect(
        cached.project(tokensB, InteractionPhase.idle).contentColor,
        equals(tokensB.onPrimary),
      );

      const PlatformTarget touch = AppleTarget(
        input: InputModality.touch,
        windowClass: WindowClass.compact,
        textScaleFactor: 1.0,
      );
      const PlatformTarget mouse = AppleTarget(
        input: InputModality.precisionMouse,
        windowClass: WindowClass.expanded,
        textScaleFactor: 1.0,
      );

      final CupertinoProjectionMatrix touchMatrix =
          CupertinoProjectionMatrix.compute(
            tokensA,
            countingProjector,
            platformTarget: touch,
          );
      final CupertinoProjectionMatrix mouseMatrix =
          CupertinoProjectionMatrix.compute(
            tokensA,
            countingProjector,
            platformTarget: mouse,
          );
      expect(computeCount, equals(15));
      expect(
        touchMatrix.project(tokensA, InteractionPhase.idle).padding,
        const EdgeInsets.fromLTRB(20.0, 17.5, 20.0, 17.5),
      );
      expect(
        mouseMatrix.project(tokensA, InteractionPhase.idle).padding,
        isA<EdgeInsets>()
            .having((EdgeInsets e) => e.left, 'left', closeTo(17.0, 1e-6))
            .having((EdgeInsets e) => e.top, 'top', closeTo(11.2, 1e-6))
            .having((EdgeInsets e) => e.right, 'right', closeTo(17.0, 1e-6))
            .having((EdgeInsets e) => e.bottom, 'bottom', closeTo(11.2, 1e-6)),
      );
    },
  );

  testWidgets(
    'CupertinoProjectedButton adapts padding inside ProjectedPlatformScope',
    (WidgetTester tester) async {
      const PlatformTarget touch = AppleTarget(
        input: InputModality.touch,
        windowClass: WindowClass.compact,
        textScaleFactor: 1.0,
      );
      const PlatformTarget mouse = AppleTarget(
        input: InputModality.precisionMouse,
        windowClass: WindowClass.expanded,
        textScaleFactor: 1.0,
      );

      await tester.pumpWidget(
        CupertinoApp(
          home: CupertinoPageScaffold(
            child: ProjectedPlatformScope(
              target: touch,
              child: CupertinoProjectedButton.filled(
                onPressed: () {},
                child: const Text('Tap'),
              ),
            ),
          ),
        ),
      );
      final AnimatedContainer touchContainer = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer),
      );
      expect(
        touchContainer.padding,
        const EdgeInsets.fromLTRB(20.0, 17.5, 20.0, 17.5),
      );

      await tester.pumpWidget(
        CupertinoApp(
          home: CupertinoPageScaffold(
            child: ProjectedPlatformScope(
              target: mouse,
              child: CupertinoProjectedButton.filled(
                onPressed: () {},
                child: const Text('Tap'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final AnimatedContainer mouseContainer = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer),
      );
      expect(
        mouseContainer.padding,
        isA<EdgeInsets>()
            .having((EdgeInsets e) => e.left, 'left', closeTo(17.0, 1e-6))
            .having((EdgeInsets e) => e.top, 'top', closeTo(11.2, 1e-6))
            .having((EdgeInsets e) => e.right, 'right', closeTo(17.0, 1e-6))
            .having((EdgeInsets e) => e.bottom, 'bottom', closeTo(11.2, 1e-6)),
      );
    },
  );
}
