import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_chronos/projected_chronos.dart';

void main() {
  setUp(ChronosProjectionMatrix.clearCache);

  test('ChronosTokens value equality and hashCode', () {
    // ignore: prefer_const_constructors
    final ChronosTokens copyA = ChronosTokens(
      name: 'LCARS Federation',
      background: const Color(0xFF000000),
      surface: const Color(0xFF11111B),
      surfaceVariant: const Color(0xFF1E1E2E),
      borderMuted: const Color(0xFF313244),
      borderBright: const Color(0xFFFF9C00),
      accent: const Color(0xFFFF9C00),
      accentSecondary: const Color(0xFF9999FF),
      accentTertiary: const Color(0xFFFF6644),
      accentSuccess: const Color(0xFF44CC88),
      accentDanger: const Color(0xFFFF3344),
      foreground: const Color(0xFFFFFFFF),
      foregroundMuted: const Color(0xFFA6ADC8),
    );

    expect(identical(copyA, ChronosTokens.lcars), isFalse);
    expect(copyA, equals(ChronosTokens.lcars));
    expect(copyA.hashCode, equals(ChronosTokens.lcars.hashCode));
    expect(copyA, isNot(equals(ChronosTokens.tokyoNight)));
  });

  test(
    'ChronosProjectionMatrix memoizes across equal ChronosTokens and platform targets',
    () {
      // ignore: prefer_const_constructors
      final ChronosTokens tokensCopy = ChronosTokens(
        name: ChronosTokens.lcars.name,
        background: ChronosTokens.lcars.background,
        surface: ChronosTokens.lcars.surface,
        surfaceVariant: ChronosTokens.lcars.surfaceVariant,
        borderMuted: ChronosTokens.lcars.borderMuted,
        borderBright: ChronosTokens.lcars.borderBright,
        accent: ChronosTokens.lcars.accent,
        accentSecondary: ChronosTokens.lcars.accentSecondary,
        accentTertiary: ChronosTokens.lcars.accentTertiary,
        accentSuccess: ChronosTokens.lcars.accentSuccess,
        accentDanger: ChronosTokens.lcars.accentDanger,
        foreground: ChronosTokens.lcars.foreground,
        foregroundMuted: ChronosTokens.lcars.foregroundMuted,
      );

      int computeCount = 0;
      SurfaceProjection countingProjector(
        ChronosTokens t,
        InteractionPhase phase,
      ) {
        computeCount++;
        return projectChronosTextField(t, phase);
      }

      ChronosProjectionMatrix.compute(ChronosTokens.lcars, countingProjector);
      expect(computeCount, equals(5));
      expect(ChronosProjectionMatrix.cacheLength, equals(1));
      expect(ChronosProjectionMatrix.cacheMisses, equals(1));
      expect(ChronosProjectionMatrix.cacheHits, equals(0));

      final ChronosProjectionMatrix hit = ChronosProjectionMatrix.compute(
        tokensCopy,
        countingProjector,
      );
      expect(computeCount, equals(5));
      expect(ChronosProjectionMatrix.cacheMisses, equals(1));
      expect(ChronosProjectionMatrix.cacheHits, equals(1));
      expect(
        hit.project(tokensCopy, InteractionPhase.idle).contentColor,
        equals(tokensCopy.foreground),
      );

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

      final ChronosProjectionMatrix touchMatrix =
          ChronosProjectionMatrix.compute(
            ChronosTokens.lcars,
            countingProjector,
            platformTarget: touch,
          );
      final ChronosProjectionMatrix mouseMatrix =
          ChronosProjectionMatrix.compute(
            ChronosTokens.lcars,
            countingProjector,
            platformTarget: mouse,
          );
      expect(computeCount, equals(15));
      expect(
        touchMatrix.project(ChronosTokens.lcars, InteractionPhase.idle).padding,
        const EdgeInsets.fromLTRB(8.0, 15.0, 8.0, 15.0),
      );
      expect(
        mouseMatrix.project(ChronosTokens.lcars, InteractionPhase.idle).padding,
        isA<EdgeInsets>()
            .having((EdgeInsets e) => e.left, 'left', closeTo(6.8, 1e-6))
            .having((EdgeInsets e) => e.top, 'top', closeTo(9.6, 1e-6))
            .having((EdgeInsets e) => e.right, 'right', closeTo(6.8, 1e-6))
            .having((EdgeInsets e) => e.bottom, 'bottom', closeTo(9.6, 1e-6)),
      );
    },
  );

  testWidgets('ChronosTextField adapts padding inside ProjectedPlatformScope', (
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

    Widget wrap(PlatformTarget target, Widget child) {
      return Directionality(
        textDirection: TextDirection.ltr,
        child: ProjectedPlatformScope(
          target: target,
          child: Center(child: SizedBox(width: 240, child: child)),
        ),
      );
    }

    await tester.pumpWidget(
      wrap(touch, const ChronosTextField(tokens: ChronosTokens.phosphor84)),
    );
    final AnimatedContainer touchContainer = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer),
    );
    expect(
      touchContainer.padding,
      const EdgeInsets.fromLTRB(8.0, 15.0, 8.0, 15.0),
    );

    await tester.pumpWidget(
      wrap(mouse, const ChronosTextField(tokens: ChronosTokens.phosphor84)),
    );
    await tester.pumpAndSettle();
    final AnimatedContainer mouseContainer = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer),
    );
    expect(
      mouseContainer.padding,
      isA<EdgeInsets>()
          .having((EdgeInsets e) => e.left, 'left', closeTo(6.8, 1e-6))
          .having((EdgeInsets e) => e.top, 'top', closeTo(9.6, 1e-6))
          .having((EdgeInsets e) => e.right, 'right', closeTo(6.8, 1e-6))
          .having((EdgeInsets e) => e.bottom, 'bottom', closeTo(9.6, 1e-6)),
    );
  });
}
