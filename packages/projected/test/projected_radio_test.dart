import 'dart:ui' show SemanticsFlag;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

SurfaceProjection _radioProjection(InteractionPhase phase) => SurfaceProjection(
  decoration: BoxDecoration(
    color: const Color(0x00000000),
    border: Border.all(
      color: phase == InteractionPhase.disabled
          ? const Color(0xFFAAAAAA)
          : const Color(0xFF0055FF),
      width: 2,
    ),
  ),
  contentColor: const Color(0xFF0055FF),
);

Widget _wrap(Widget child) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: Center(child: child),
  );
}

void main() {
  group('ProjectedRadioPrimitive', () {
    testWidgets(
      'selects unselected option, guards already-selected taps, and exposes semantics',
      (WidgetTester tester) async {
        final semantics = tester.ensureSemantics();
        String? selected = 'a';
        final calls = <String?>[];

        await tester.pumpWidget(
          _wrap(
            StatefulBuilder(
              builder: (context, setState) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ProjectedRadioPrimitive<String>(
                    key: const Key('radio-a'),
                    value: 'a',
                    groupValue: selected,
                    minTapTargetSize: const Size.square(48),
                    surface: _radioProjection,
                    onChanged: (v) {
                      calls.add(v);
                      setState(() => selected = v);
                    },
                  ),
                  ProjectedRadioPrimitive<String>(
                    key: const Key('radio-b'),
                    value: 'b',
                    groupValue: selected,
                    minTapTargetSize: const Size.square(44),
                    indicatorShape: BoxShape.rectangle,
                    indicatorBorderRadius: BorderRadius.circular(2),
                    indicatorSize: 12,
                    surface: _radioProjection,
                    onChanged: (v) {
                      calls.add(v);
                      setState(() => selected = v);
                    },
                  ),
                ],
              ),
            ),
          ),
        );

        expect(
          tester.getSize(find.byKey(const Key('radio-a'))),
          const Size(48, 48),
        );
        expect(
          tester.getSize(find.byKey(const Key('radio-b'))),
          const Size(44, 44),
        );

        final dataA = tester
            .getSemantics(find.byKey(const Key('radio-a')))
            .getSemanticsData();
        // ignore: deprecated_member_use
        expect(dataA.hasFlag(SemanticsFlag.isInMutuallyExclusiveGroup), isTrue);
        // ignore: deprecated_member_use
        expect(dataA.hasFlag(SemanticsFlag.isChecked), isTrue);
        // ignore: deprecated_member_use
        expect(dataA.hasFlag(SemanticsFlag.isEnabled), isTrue);

        // Tapping already-selected radio does not fire onChanged.
        await tester.tap(find.byKey(const Key('radio-a')));
        await tester.pump();
        expect(calls, isEmpty);

        // Tapping unselected radio selects it.
        await tester.tap(find.byKey(const Key('radio-b')));
        await tester.pumpAndSettle();
        expect(calls, ['b']);
        expect(selected, 'b');

        final dataB = tester
            .getSemantics(find.byKey(const Key('radio-b')))
            .getSemanticsData();
        // ignore: deprecated_member_use
        expect(dataB.hasFlag(SemanticsFlag.isChecked), isTrue);

        semantics.dispose();
      },
    );

    testWidgets(
      'resolves disabled phase and semantics when onChanged is null',
      (WidgetTester tester) async {
        final semantics = tester.ensureSemantics();
        InteractionPhase? latestPhase;

        await tester.pumpWidget(
          _wrap(
            ProjectedRadioPrimitive<int>(
              value: 1,
              groupValue: 0,
              onChanged: null,
              surface: (phase) {
                latestPhase = phase;
                return _radioProjection(phase);
              },
            ),
          ),
        );

        expect(latestPhase, InteractionPhase.disabled);

        final data = tester
            .getSemantics(find.byType(ProjectedRadioPrimitive<int>))
            .getSemanticsData();
        // ignore: deprecated_member_use
        expect(data.hasFlag(SemanticsFlag.isInMutuallyExclusiveGroup), isTrue);
        // ignore: deprecated_member_use
        expect(data.hasFlag(SemanticsFlag.isEnabled), isFalse);

        semantics.dispose();
      },
    );
  });
}
