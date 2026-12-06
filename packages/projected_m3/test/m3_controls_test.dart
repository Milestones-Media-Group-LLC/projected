import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_m3/projected_m3.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('M3Switch', () {
    testWidgets('toggles on tap and enters pressed state on tap down', (
      WidgetTester tester,
    ) async {
      bool value = false;
      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return M3Switch(
                value: value,
                onChanged: (bool next) => setState(() => value = next),
              );
            },
          ),
        ),
      );

      final ThemeData theme = Theme.of(tester.element(find.byType(M3Switch)));
      final M3ColorScheme tokens = theme.colorScheme.toM3Tokens();
      final Color idleColor =
          (projectM3SwitchThumbUnselected(
                    tokens,
                    InteractionPhase.idle,
                  ).decoration
                  as BoxDecoration)
              .color!;
      final Color pressedColor =
          (projectM3SwitchThumbUnselected(
                    tokens,
                    InteractionPhase.pressed,
                  ).decoration
                  as BoxDecoration)
              .color!;
      expect(pressedColor, isNot(equals(idleColor)));

      final TestGesture gesture = await tester.createGesture(pointer: 1);
      await gesture.down(tester.getCenter(find.byType(M3Switch)));
      await tester.pump();

      final AnimatedContainer thumbContainer = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer).last,
      );
      final BoxDecoration thumbDecoration =
          thumbContainer.decoration! as BoxDecoration;
      expect(thumbDecoration.color, equals(pressedColor));

      await gesture.up();
      await tester.pumpAndSettle();

      expect(value, isTrue);
    });

    testWidgets('disabled state prevents changes and resolves disabled phase', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        wrap(const M3Switch(value: false, onChanged: null)),
      );

      final InteractiveBoundary<InteractionPhase, StandardIntent> boundary =
          tester.widget(
            find.byType(InteractiveBoundary<InteractionPhase, StandardIntent>),
          );
      expect(
        boundary.stateResolver(<WidgetState>{}),
        InteractionPhase.disabled,
      );
    });
  });

  group('M3Checkbox', () {
    testWidgets('toggles value on tap', (WidgetTester tester) async {
      bool value = false;
      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return M3Checkbox(
                value: value,
                onChanged: (bool next) => setState(() => value = next),
              );
            },
          ),
        ),
      );

      await tester.tap(find.byType(M3Checkbox));
      await tester.pumpAndSettle();
      expect(value, isTrue);

      await tester.tap(find.byType(M3Checkbox));
      await tester.pumpAndSettle();
      expect(value, isFalse);
    });

    testWidgets('disabled checkbox resolves disabled phase', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        wrap(const M3Checkbox(value: true, onChanged: null)),
      );

      final InteractiveBoundary<InteractionPhase, StandardIntent> boundary =
          tester.widget(
            find.byType(InteractiveBoundary<InteractionPhase, StandardIntent>),
          );
      expect(
        boundary.stateResolver(<WidgetState>{}),
        InteractionPhase.disabled,
      );
    });
  });

  group('M3Radio', () {
    testWidgets(
      'selects unselected option and ignores tap on already selected',
      (WidgetTester tester) async {
        String groupValue = 'a';
        int calls = 0;

        await tester.pumpWidget(
          wrap(
            StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    M3Radio<String>(
                      value: 'a',
                      groupValue: groupValue,
                      onChanged: (String? next) {
                        calls++;
                        if (next != null) setState(() => groupValue = next);
                      },
                    ),
                    M3Radio<String>(
                      value: 'b',
                      groupValue: groupValue,
                      onChanged: (String? next) {
                        calls++;
                        if (next != null) setState(() => groupValue = next);
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        );

        await tester.tap(
          find.byWidgetPredicate(
            (Widget w) => w is M3Radio<String> && w.value == 'a',
          ),
        );
        await tester.pumpAndSettle();
        expect(calls, 0);
        expect(groupValue, 'a');

        await tester.tap(
          find.byWidgetPredicate(
            (Widget w) => w is M3Radio<String> && w.value == 'b',
          ),
        );
        await tester.pumpAndSettle();
        expect(calls, 1);
        expect(groupValue, 'b');
      },
    );

    testWidgets('disabled radio centralizes disabled state in stateResolver', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        wrap(const M3Radio<int>(value: 1, groupValue: 0, onChanged: null)),
      );

      final InteractiveBoundary<InteractionPhase, StandardIntent> boundary =
          tester.widget(
            find.byType(InteractiveBoundary<InteractionPhase, StandardIntent>),
          );
      expect(boundary.explicitState, isNull);
      expect(
        boundary.stateResolver(<WidgetState>{}),
        InteractionPhase.disabled,
      );
    });
  });
}
