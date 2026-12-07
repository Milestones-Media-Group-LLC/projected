import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

void main() {
  group('ProjectedSurface', () {
    const customDuration = Duration(milliseconds: 350);
    const projection = SurfaceProjection(
      decoration: BoxDecoration(color: Color(0xFF112233)),
      textStyle: TextStyle(color: Color(0xFFFFFFFF), fontSize: 16),
      contentColor: Color(0xFFAABBCC),
      padding: EdgeInsets.all(12),
      scale: 0.95,
      duration: customDuration,
    );

    testWidgets('uses projection.duration when animations are enabled', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MediaQuery(
          data: MediaQueryData(disableAnimations: false),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: ProjectedSurface(
              projection: projection,
              child: Text('Animated'),
            ),
          ),
        ),
      );

      final animatedContainer = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer),
      );
      final animatedScale = tester.widget<AnimatedScale>(
        find.byType(AnimatedScale),
      );
      final animatedTextStyle = tester.widget<AnimatedDefaultTextStyle>(
        find.byType(AnimatedDefaultTextStyle),
      );

      expect(animatedContainer.duration, customDuration);
      expect(animatedScale.duration, customDuration);
      expect(animatedTextStyle.duration, customDuration);
    });

    testWidgets(
      'collapses animation durations to Duration.zero when disableAnimations is true',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MediaQuery(
            data: MediaQueryData(disableAnimations: true),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: ProjectedSurface(
                projection: projection,
                child: Text('Reduced motion'),
              ),
            ),
          ),
        );

        final animatedContainer = tester.widget<AnimatedContainer>(
          find.byType(AnimatedContainer),
        );
        final animatedScale = tester.widget<AnimatedScale>(
          find.byType(AnimatedScale),
        );
        final animatedTextStyle = tester.widget<AnimatedDefaultTextStyle>(
          find.byType(AnimatedDefaultTextStyle),
        );

        expect(animatedContainer.duration, Duration.zero);
        expect(animatedScale.duration, Duration.zero);
        expect(animatedTextStyle.duration, Duration.zero);
      },
    );

    testWidgets('renders cleanly without a MediaQuery ancestor', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: ProjectedSurface(
            projection: projection,
            child: Text('Bare Directionality'),
          ),
        ),
      );

      expect(find.text('Bare Directionality'), findsOneWidget);
      expect(
        tester
            .widget<AnimatedContainer>(find.byType(AnimatedContainer))
            .duration,
        customDuration,
      );
    });

    testWidgets('ProjectedSurface.flat renders CustomPaint without animation', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: ProjectedSurface.flat(
            projection: projection,
            child: Text('Flat'),
          ),
        ),
      );

      expect(find.byType(AnimatedContainer), findsNothing);
      expect(find.byType(CustomPaint), findsWidgets);
      expect(find.text('Flat'), findsOneWidget);
    });

    testWidgets(
      'transitions cleanly between borderRadius rectangle, BoxShape.circle, and ShapeDecoration',
      (WidgetTester tester) async {
        const SurfaceProjection roundedRect = SurfaceProjection(
          decoration: BoxDecoration(
            color: Color(0xFF2563EB),
            borderRadius: BorderRadius.all(Radius.circular(4)),
          ),
        );
        const SurfaceProjection circle = SurfaceProjection(
          decoration: BoxDecoration(
            color: Color(0xFF10B981),
            shape: BoxShape.circle,
          ),
        );
        const SurfaceProjection shaped = SurfaceProjection(
          decoration: ShapeDecoration(
            color: Color(0xFFF59E0B),
            shape: BeveledRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
          ),
        );

        await tester.pumpWidget(
          const Directionality(
            textDirection: TextDirection.ltr,
            child: ProjectedSurface(
              projection: roundedRect,
              child: SizedBox(width: 24, height: 24),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.pumpWidget(
          const Directionality(
            textDirection: TextDirection.ltr,
            child: ProjectedSurface(
              projection: circle,
              child: SizedBox(width: 24, height: 24),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.pumpWidget(
          const Directionality(
            textDirection: TextDirection.ltr,
            child: ProjectedSurface(
              projection: shaped,
              child: SizedBox(width: 24, height: 24),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(AnimatedContainer), findsOneWidget);
      },
    );
  });
}
