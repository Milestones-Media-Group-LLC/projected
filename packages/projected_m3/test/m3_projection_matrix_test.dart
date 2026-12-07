import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_m3/projected_m3.dart';

void main() {
  setUp(M3ProjectionMatrix.clearCache);

  M3ColorScheme buildScheme() {
    return const M3ColorScheme(
      primary: Color(0xFF000000),
      onPrimary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFF111111),
      onSecondaryContainer: Color(0xFF222222),
      surface: Color(0xFF333333),
      onSurface: Color(0xFF444444),
      outline: Color(0xFF555555),
    );
  }

  test('M3ProjectionMatrix precomputes and caches projections', () {
    final M3ColorScheme tokens = buildScheme();

    int computeCount = 0;

    SurfaceProjection customProjector(M3ColorScheme t, InteractionPhase phase) {
      computeCount++;
      return SurfaceProjection(
        decoration: BoxDecoration(color: t.primary),
        contentColor: t.onPrimary,
        padding: EdgeInsets.zero,
        textStyle: const TextStyle(),
      );
    }

    final M3ProjectionMatrix matrix = M3ProjectionMatrix.compute(
      tokens,
      customProjector,
    );

    // Should have computed 5 times (one for each phase)
    expect(computeCount, equals(5));

    // Accessing shouldn't compute again
    final SurfaceProjection proj = matrix.project(
      tokens,
      InteractionPhase.idle,
    );
    expect(proj.contentColor, equals(const Color(0xFFFFFFFF)));
    expect(computeCount, equals(5));
  });

  test(
    'M3ProjectionMatrix memoizes across rebuilds with equal M3ColorScheme instances and platform targets',
    () {
      // ignore: prefer_const_constructors
      final M3ColorScheme tokensA = M3ColorScheme(
        primary: const Color(0xFF6750A4),
        onPrimary: const Color(0xFFFFFFFF),
        secondaryContainer: const Color(0xFFE8DEF8),
        onSecondaryContainer: const Color(0xFF1D192B),
        surface: const Color(0xFFFFFBFE),
        onSurface: const Color(0xFF1C1B1F),
        outline: const Color(0xFF79747E),
      );
      // ignore: prefer_const_constructors
      final M3ColorScheme tokensB = M3ColorScheme(
        primary: const Color(0xFF6750A4),
        onPrimary: const Color(0xFFFFFFFF),
        secondaryContainer: const Color(0xFFE8DEF8),
        onSecondaryContainer: const Color(0xFF1D192B),
        surface: const Color(0xFFFFFBFE),
        onSurface: const Color(0xFF1C1B1F),
        outline: const Color(0xFF79747E),
      );

      int computeCount = 0;
      SurfaceProjection countingProjector(
        M3ColorScheme t,
        InteractionPhase phase,
      ) {
        computeCount++;
        return projectM3Filled(t, phase);
      }

      M3ProjectionMatrix.compute(tokensA, countingProjector);
      expect(computeCount, equals(5));
      expect(M3ProjectionMatrix.cacheLength, equals(1));
      expect(M3ProjectionMatrix.cacheMisses, equals(1));
      expect(M3ProjectionMatrix.cacheHits, equals(0));

      M3ProjectionMatrix.compute(tokensB, countingProjector);
      expect(computeCount, equals(5));
      expect(M3ProjectionMatrix.cacheMisses, equals(1));
      expect(M3ProjectionMatrix.cacheHits, equals(1));

      const PlatformTarget touch = AndroidTarget(
        input: InputModality.touch,
        windowClass: WindowClass.compact,
        textScaleFactor: 1.0,
      );
      const PlatformTarget mouse = LinuxTarget(
        input: InputModality.precisionMouse,
        windowClass: WindowClass.expanded,
        textScaleFactor: 1.0,
      );

      final M3ProjectionMatrix touchMatrix = M3ProjectionMatrix.compute(
        tokensA,
        countingProjector,
        platformTarget: touch,
      );
      final M3ProjectionMatrix mouseMatrix = M3ProjectionMatrix.compute(
        tokensA,
        countingProjector,
        platformTarget: mouse,
      );
      expect(computeCount, equals(15));
      expect(
        touchMatrix.project(tokensA, InteractionPhase.idle).padding,
        const EdgeInsets.fromLTRB(24.0, 12.5, 24.0, 12.5),
      );
      expect(
        mouseMatrix.project(tokensA, InteractionPhase.idle).padding,
        const EdgeInsets.fromLTRB(20.4, 8.0, 20.4, 8.0),
      );
    },
  );

  testWidgets('M3Button adapts padding inside ProjectedPlatformScope', (
    WidgetTester tester,
  ) async {
    const PlatformTarget touch = AndroidTarget(
      input: InputModality.touch,
      windowClass: WindowClass.compact,
      textScaleFactor: 1.0,
    );
    const PlatformTarget mouse = LinuxTarget(
      input: InputModality.precisionMouse,
      windowClass: WindowClass.expanded,
      textScaleFactor: 1.0,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProjectedPlatformScope(
            target: touch,
            child: M3Button.filled(
              onPressed: () {},
              child: const Text('Action'),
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
      const EdgeInsets.fromLTRB(24.0, 12.5, 24.0, 12.5),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProjectedPlatformScope(
            target: mouse,
            child: M3Button.filled(
              onPressed: () {},
              child: const Text('Action'),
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
      const EdgeInsets.fromLTRB(20.4, 8.0, 20.4, 8.0),
    );
  });
}
