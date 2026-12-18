import 'dart:ui' show SemanticsFlag;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

SurfaceProjection _solid(Color color) =>
    SurfaceProjection(decoration: BoxDecoration(color: color));

Widget _wrap(Widget child) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: Center(child: child),
  );
}

void main() {
  group('ProjectedSwitchPrimitive', () {
    testWidgets(
      'toggles value, animates thumb geometry, and exposes toggled semantics',
      (WidgetTester tester) async {
        final semantics = tester.ensureSemantics();
        bool value = false;

        await tester.pumpWidget(
          _wrap(
            StatefulBuilder(
              builder: (context, setState) => ProjectedSwitchPrimitive(
                value: value,
                onChanged: (next) => setState(() => value = next),
                track: (_) => _solid(const Color(0xFFCCCCCC)),
                thumb: (_) => _solid(const Color(0xFFFFFFFF)),
                trackSize: const Size(52, 32),
                thumbSize: value ? const Size(24, 24) : const Size(16, 16),
                thumbLeft: value ? 24 : 4,
                minTapTargetSize: const Size.square(48),
              ),
            ),
          ),
        );

        expect(
          tester.getSize(find.byType(ProjectedSwitchPrimitive)),
          const Size(52, 48),
        );

        final initialPositioned = tester.widget<AnimatedPositioned>(
          find.byType(AnimatedPositioned),
        );
        expect(initialPositioned.left, 4);
        expect(initialPositioned.width, 16);
        expect(initialPositioned.height, 16);

        final offData = tester
            .getSemantics(find.byType(ProjectedSwitchPrimitive))
            .getSemanticsData();
        // ignore: deprecated_member_use
        expect(offData.hasFlag(SemanticsFlag.hasToggledState), isTrue);
        // ignore: deprecated_member_use
        expect(offData.hasFlag(SemanticsFlag.isToggled), isFalse);
        // ignore: deprecated_member_use
        expect(offData.hasFlag(SemanticsFlag.isEnabled), isTrue);

        await tester.tap(find.byType(ProjectedSwitchPrimitive));
        await tester.pumpAndSettle();
        expect(value, isTrue);

        final toggledPositioned = tester.widget<AnimatedPositioned>(
          find.byType(AnimatedPositioned),
        );
        expect(toggledPositioned.left, 24);
        expect(toggledPositioned.width, 24);
        expect(toggledPositioned.height, 24);

        final onData = tester
            .getSemantics(find.byType(ProjectedSwitchPrimitive))
            .getSemanticsData();
        // ignore: deprecated_member_use
        expect(onData.hasFlag(SemanticsFlag.isToggled), isTrue);

        semantics.dispose();
      },
    );

    testWidgets(
      'resolves disabled state for track and thumb when onChanged is null',
      (WidgetTester tester) async {
        final semantics = tester.ensureSemantics();
        InteractionPhase? trackPhase;
        InteractionPhase? thumbPhase;

        await tester.pumpWidget(
          _wrap(
            ProjectedSwitchPrimitive(
              value: true,
              onChanged: null,
              minTapTargetSize: const Size.square(44),
              trackSize: const Size(51, 31),
              thumbSize: const Size(27, 27),
              thumbLeft: 22,
              track: (phase) {
                trackPhase = phase;
                return _solid(const Color(0xFFCCCCCC));
              },
              thumb: (phase) {
                thumbPhase = phase;
                return _solid(const Color(0xFFFFFFFF));
              },
            ),
          ),
        );

        expect(trackPhase, InteractionPhase.disabled);
        expect(thumbPhase, InteractionPhase.disabled);
        expect(
          tester.getSize(find.byType(ProjectedSwitchPrimitive)),
          const Size(51, 44),
        );

        final data = tester
            .getSemantics(find.byType(ProjectedSwitchPrimitive))
            .getSemanticsData();
        // ignore: deprecated_member_use
        expect(data.hasFlag(SemanticsFlag.isEnabled), isFalse);

        semantics.dispose();
      },
    );
  });
}
