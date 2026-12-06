import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_cupertino/projected_cupertino.dart';

void main() {
  Widget wrap(Widget child) {
    return CupertinoApp(
      home: CupertinoPageScaffold(child: Center(child: child)),
    );
  }

  group('CupertinoProjectedButton', () {
    testWidgets('filled and tinted buttons invoke onPressed on tap', (
      WidgetTester tester,
    ) async {
      int count = 0;
      await tester.pumpWidget(
        wrap(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CupertinoProjectedButton.filled(
                onPressed: () => count++,
                child: const Text('Filled'),
              ),
              CupertinoProjectedButton.tinted(
                onPressed: () => count++,
                child: const Text('Tinted'),
              ),
            ],
          ),
        ),
      );

      await tester.tap(find.text('Filled'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Tinted'));
      await tester.pumpAndSettle();
      expect(count, 2);
    });
  });

  group('CupertinoProjectedSwitch', () {
    testWidgets('toggles on tap and scales thumb on tap down', (
      WidgetTester tester,
    ) async {
      bool value = false;
      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return CupertinoProjectedSwitch(
                value: value,
                onChanged: (bool next) => setState(() => value = next),
              );
            },
          ),
        ),
      );

      final TestGesture gesture = await tester.createGesture(pointer: 1);
      await gesture.down(
        tester.getCenter(find.byType(CupertinoProjectedSwitch)),
      );
      await tester.pump();

      final AnimatedScale thumbScale = tester.widget<AnimatedScale>(
        find.byType(AnimatedScale).last,
      );
      expect(thumbScale.scale, 0.8);

      await gesture.up();
      await tester.pumpAndSettle();
      expect(value, isTrue);
    });
  });

  group('CupertinoProjectedCheckbox', () {
    testWidgets('toggles on tap and centralizes disabled in stateResolver', (
      WidgetTester tester,
    ) async {
      bool value = false;
      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return CupertinoProjectedCheckbox(
                value: value,
                onChanged: (bool next) => setState(() => value = next),
              );
            },
          ),
        ),
      );

      await tester.tap(find.byType(CupertinoProjectedCheckbox));
      await tester.pumpAndSettle();
      expect(value, isTrue);

      await tester.pumpWidget(
        wrap(const CupertinoProjectedCheckbox(value: false, onChanged: null)),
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

  group('CupertinoProjectedRadio', () {
    testWidgets(
      'selects option on tap and resolves disabled via stateResolver',
      (WidgetTester tester) async {
        int groupValue = 1;
        await tester.pumpWidget(
          wrap(
            StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CupertinoProjectedRadio<int>(
                      value: 1,
                      groupValue: groupValue,
                      onChanged: (int? v) {
                        if (v != null) setState(() => groupValue = v);
                      },
                    ),
                    CupertinoProjectedRadio<int>(
                      value: 2,
                      groupValue: groupValue,
                      onChanged: (int? v) {
                        if (v != null) setState(() => groupValue = v);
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
            (Widget w) => w is CupertinoProjectedRadio<int> && w.value == 2,
          ),
        );
        await tester.pumpAndSettle();
        expect(groupValue, 2);

        await tester.pumpWidget(
          wrap(
            const CupertinoProjectedRadio<int>(
              value: 1,
              groupValue: 1,
              onChanged: null,
            ),
          ),
        );
        final InteractiveBoundary<InteractionPhase, StandardIntent> boundary =
            tester.widget(
              find.byType(
                InteractiveBoundary<InteractionPhase, StandardIntent>,
              ),
            );
        expect(boundary.explicitState, isNull);
        expect(
          boundary.stateResolver(<WidgetState>{}),
          InteractionPhase.disabled,
        );
      },
    );
  });

  group('CupertinoProjectedTextField', () {
    testWidgets('focuses on tap, accepts input, and handles disabled state', (
      WidgetTester tester,
    ) async {
      final controller = TextEditingController();
      final focusNode = FocusNode();
      addTearDown(controller.dispose);
      addTearDown(focusNode.dispose);

      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 240,
            child: CupertinoProjectedTextField(
              controller: controller,
              focusNode: focusNode,
              placeholder: 'Cupertino input',
            ),
          ),
        ),
      );

      expect(find.text('Cupertino input'), findsOneWidget);
      expect(focusNode.hasFocus, isFalse);

      await tester.tap(find.byType(CupertinoProjectedTextField));
      await tester.pumpAndSettle();
      expect(focusNode.hasFocus, isTrue);

      await tester.enterText(find.byType(EditableText), 'Hello iOS');
      await tester.pumpAndSettle();
      expect(controller.text, 'Hello iOS');
      expect(find.text('Cupertino input'), findsNothing);

      await tester.pumpWidget(
        wrap(
          const SizedBox(
            width: 240,
            child: CupertinoProjectedTextField(
              placeholder: 'Disabled',
              enabled: false,
            ),
          ),
        ),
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
