import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_chronos/projected_chronos.dart';

void main() {
  Widget wrap(Widget child) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Center(child: child),
    );
  }

  group('ChronosSwitch', () {
    testWidgets('toggles on tap and scales thumb on tap down', (
      WidgetTester tester,
    ) async {
      bool value = false;
      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return ChronosSwitch(
                tokens: ChronosTokens.lcars,
                value: value,
                onChanged: (bool next) => setState(() => value = next),
              );
            },
          ),
        ),
      );

      final TestGesture gesture = await tester.createGesture(pointer: 1);
      await gesture.down(tester.getCenter(find.byType(ChronosSwitch)));
      await tester.pump();

      final AnimatedScale thumbScale = tester.widget<AnimatedScale>(
        find.byType(AnimatedScale).last,
      );
      expect(thumbScale.scale, 0.9);

      await gesture.up();
      await tester.pumpAndSettle();
      expect(value, isTrue);
    });
  });

  group('ChronosCheckbox', () {
    testWidgets('toggles on tap and centralizes disabled in stateResolver', (
      WidgetTester tester,
    ) async {
      bool value = false;
      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return ChronosCheckbox(
                tokens: ChronosTokens.tokyoNight,
                value: value,
                onChanged: (bool next) => setState(() => value = next),
              );
            },
          ),
        ),
      );

      await tester.tap(find.byType(ChronosCheckbox));
      await tester.pumpAndSettle();
      expect(value, isTrue);

      await tester.pumpWidget(
        wrap(
          const ChronosCheckbox(
            tokens: ChronosTokens.tokyoNight,
            value: false,
            onChanged: null,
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

  group('ChronosRadio', () {
    testWidgets(
      'selects option on tap and centralizes disabled in stateResolver',
      (WidgetTester tester) async {
        String groupValue = 'alpha';
        await tester.pumpWidget(
          wrap(
            StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ChronosRadio<String>(
                      tokens: ChronosTokens.lcars,
                      value: 'alpha',
                      groupValue: groupValue,
                      onChanged: (String? v) {
                        if (v != null) setState(() => groupValue = v);
                      },
                    ),
                    ChronosRadio<String>(
                      tokens: ChronosTokens.lcars,
                      value: 'beta',
                      groupValue: groupValue,
                      onChanged: (String? v) {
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
            (Widget w) => w is ChronosRadio<String> && w.value == 'beta',
          ),
        );
        await tester.pumpAndSettle();
        expect(groupValue, 'beta');

        await tester.pumpWidget(
          wrap(
            const ChronosRadio<String>(
              tokens: ChronosTokens.lcars,
              value: 'alpha',
              groupValue: 'alpha',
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

  group('ChronosTextField', () {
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
            child: ChronosTextField(
              tokens: ChronosTokens.phosphor84,
              controller: controller,
              focusNode: focusNode,
              placeholder: 'COMMAND...',
            ),
          ),
        ),
      );

      expect(find.text('COMMAND...'), findsOneWidget);
      expect(focusNode.hasFocus, isFalse);

      await tester.tap(find.byType(ChronosTextField));
      await tester.pumpAndSettle();
      expect(focusNode.hasFocus, isTrue);

      await tester.enterText(find.byType(EditableText), 'ENGAGE');
      await tester.pumpAndSettle();
      expect(controller.text, 'ENGAGE');
      expect(find.text('COMMAND...'), findsNothing);

      await tester.pumpWidget(
        wrap(
          const SizedBox(
            width: 240,
            child: ChronosTextField(
              tokens: ChronosTokens.phosphor84,
              placeholder: 'OFFLINE',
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
