import 'dart:ui' show SemanticsFlag;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

SurfaceProjection _checkboxProjection(InteractionPhase phase) =>
    SurfaceProjection(
      decoration: BoxDecoration(
        color: phase == InteractionPhase.disabled
            ? const Color(0xFFCCCCCC)
            : const Color(0xFF0055FF),
      ),
      contentColor: const Color(0xFFFFFFFF),
    );

Widget _wrap(Widget child) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: Center(child: child),
  );
}

void main() {
  group('ProjectedCheckboxPrimitive', () {
    testWidgets('toggles value on tap and exposes checked/enabled semantics', (
      WidgetTester tester,
    ) async {
      final semantics = tester.ensureSemantics();
      bool value = false;

      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (context, setState) => ProjectedCheckboxPrimitive(
              value: value,
              onChanged: (next) => setState(() => value = next),
              surface: _checkboxProjection,
              minTapTargetSize: const Size.square(48),
            ),
          ),
        ),
      );

      expect(
        tester.getSize(find.byType(ProjectedCheckboxPrimitive)),
        const Size(48, 48),
      );

      final uncheckedData = tester
          .getSemantics(find.byType(ProjectedCheckboxPrimitive))
          .getSemanticsData();
      // ignore: deprecated_member_use
      expect(uncheckedData.hasFlag(SemanticsFlag.hasCheckedState), isTrue);
      // ignore: deprecated_member_use
      expect(uncheckedData.hasFlag(SemanticsFlag.isChecked), isFalse);
      // ignore: deprecated_member_use
      expect(uncheckedData.hasFlag(SemanticsFlag.isEnabled), isTrue);

      await tester.tap(find.byType(ProjectedCheckboxPrimitive));
      await tester.pump();
      expect(value, isTrue);

      final checkedData = tester
          .getSemantics(find.byType(ProjectedCheckboxPrimitive))
          .getSemanticsData();
      // ignore: deprecated_member_use
      expect(checkedData.hasFlag(SemanticsFlag.isChecked), isTrue);
      expect(find.byType(CustomPaint), findsWidgets);

      semantics.dispose();
    });

    testWidgets('supports custom indicatorBuilder and minTapTargetSize', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          ProjectedCheckboxPrimitive(
            value: true,
            onChanged: (_) {},
            size: const Size.square(24),
            minTapTargetSize: const Size.square(44),
            surface: _checkboxProjection,
            indicatorBuilder: (context, projection) =>
                const Text('X', key: Key('custom-check')),
          ),
        ),
      );

      expect(
        tester.getSize(find.byType(ProjectedCheckboxPrimitive)),
        const Size(44, 44),
      );
      expect(find.byKey(const Key('custom-check')), findsOneWidget);
    });

    testWidgets(
      'resolves disabled phase and semantics when onChanged is null',
      (WidgetTester tester) async {
        final semantics = tester.ensureSemantics();
        InteractionPhase? latestPhase;

        await tester.pumpWidget(
          _wrap(
            ProjectedCheckboxPrimitive(
              value: false,
              onChanged: null,
              surface: (phase) {
                latestPhase = phase;
                return _checkboxProjection(phase);
              },
            ),
          ),
        );

        expect(latestPhase, InteractionPhase.disabled);

        final data = tester
            .getSemantics(find.byType(ProjectedCheckboxPrimitive))
            .getSemanticsData();
        // ignore: deprecated_member_use
        expect(data.hasFlag(SemanticsFlag.isEnabled), isFalse);

        semantics.dispose();
      },
    );

    test(
      'ProjectedCheckmarkPainter shouldRepaint compares paint properties',
      () {
        const a = ProjectedCheckmarkPainter(color: Color(0xFFFFFFFF));
        const b = ProjectedCheckmarkPainter(color: Color(0xFFFFFFFF));
        const c = ProjectedCheckmarkPainter(color: Color(0xFF000000));
        const d = ProjectedCheckmarkPainter(
          color: Color(0xFFFFFFFF),
          strokeWidth: 3.0,
        );

        expect(a.shouldRepaint(b), isFalse);
        expect(a.shouldRepaint(c), isTrue);
        expect(a.shouldRepaint(d), isTrue);
      },
    );
  });
}
