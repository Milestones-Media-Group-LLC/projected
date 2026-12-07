import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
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

    testWidgets(
      'exposes button Semantics and supports keyboard Enter/Space activation',
      (WidgetTester tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        try {
          int taps = 0;
          await tester.pumpWidget(
            wrap(
              CupertinoProjectedButton.filled(
                semanticLabel: 'Confirm',
                onPressed: () => taps++,
                child: const Text('OK'),
              ),
            ),
          );

          expect(
            tester.getSemantics(find.byType(CupertinoProjectedButton)),
            isSemantics(
              isButton: true,
              hasEnabledState: true,
              isEnabled: true,
              hasTapAction: true,
              label: 'Confirm\nOK',
            ),
          );

          Focus.of(
            tester.element(find.byType(ProjectedSurface)),
          ).requestFocus();
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          await tester.pump();
          expect(taps, 1);

          await tester.sendKeyEvent(LogicalKeyboardKey.space);
          await tester.pump();
          expect(taps, 2);

          await tester.pumpWidget(
            wrap(
              CupertinoProjectedButton.filled(
                semanticLabel: 'Locked',
                onPressed: null,
                child: const Text('Wait'),
              ),
            ),
          );

          expect(
            tester.getSemantics(find.byType(CupertinoProjectedButton)),
            isSemantics(
              isButton: true,
              hasEnabledState: true,
              isEnabled: false,
              hasTapAction: false,
              label: 'Locked\nWait',
            ),
          );
        } finally {
          handle.dispose();
        }
      },
    );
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

    testWidgets(
      'exposes toggled Semantics, toggles via Space, and collapses duration on disableAnimations',
      (WidgetTester tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        try {
          bool value = false;
          await tester.pumpWidget(
            wrap(
              MediaQuery(
                data: const MediaQueryData(disableAnimations: true),
                child: StatefulBuilder(
                  builder: (BuildContext context, StateSetter setState) {
                    return CupertinoProjectedSwitch(
                      value: value,
                      semanticLabel: 'Notifications',
                      onChanged: (bool next) => setState(() => value = next),
                    );
                  },
                ),
              ),
            ),
          );

          expect(
            tester.getSemantics(find.byType(CupertinoProjectedSwitch)),
            isSemantics(
              hasToggledState: true,
              isToggled: false,
              hasEnabledState: true,
              isEnabled: true,
              hasTapAction: true,
              label: 'Notifications',
            ),
          );
          expect(
            tester
                .widget<AnimatedPositioned>(find.byType(AnimatedPositioned))
                .duration,
            Duration.zero,
          );

          Focus.of(
            tester.element(find.byType(ProjectedSurface).first),
          ).requestFocus();
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.space);
          await tester.pumpAndSettle();

          expect(value, isTrue);
          expect(
            tester.getSemantics(find.byType(CupertinoProjectedSwitch)),
            isSemantics(
              hasToggledState: true,
              isToggled: true,
              hasEnabledState: true,
              isEnabled: true,
              label: 'Notifications',
            ),
          );
        } finally {
          handle.dispose();
        }
      },
    );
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

    testWidgets('exposes checked Semantics and toggles via Space', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      try {
        bool value = false;
        await tester.pumpWidget(
          wrap(
            StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return CupertinoProjectedCheckbox(
                  value: value,
                  semanticLabel: 'Remember device',
                  onChanged: (bool next) => setState(() => value = next),
                );
              },
            ),
          ),
        );

        expect(
          tester.getSemantics(find.byType(CupertinoProjectedCheckbox)),
          isSemantics(
            hasCheckedState: true,
            isChecked: false,
            hasEnabledState: true,
            isEnabled: true,
            hasTapAction: true,
            label: 'Remember device',
          ),
        );

        Focus.of(tester.element(find.byType(ProjectedSurface))).requestFocus();
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.space);
        await tester.pumpAndSettle();

        expect(value, isTrue);
        expect(
          tester.getSemantics(find.byType(CupertinoProjectedCheckbox)),
          isSemantics(
            hasCheckedState: true,
            isChecked: true,
            hasEnabledState: true,
            isEnabled: true,
            label: 'Remember device',
          ),
        );
      } finally {
        handle.dispose();
      }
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

    testWidgets(
      'exposes mutually exclusive Semantics and collapses duration on disableAnimations',
      (WidgetTester tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        try {
          await tester.pumpWidget(
            wrap(
              MediaQuery(
                data: const MediaQueryData(disableAnimations: true),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CupertinoProjectedRadio<int>(
                      value: 1,
                      groupValue: 1,
                      semanticLabel: 'Choice 1',
                      onChanged: (_) {},
                    ),
                    CupertinoProjectedRadio<int>(
                      value: 2,
                      groupValue: 1,
                      semanticLabel: 'Choice 2',
                      onChanged: (_) {},
                    ),
                  ],
                ),
              ),
            ),
          );

          expect(
            tester.getSemantics(
              find.byWidgetPredicate(
                (Widget w) => w is CupertinoProjectedRadio<int> && w.value == 1,
              ),
            ),
            isSemantics(
              isInMutuallyExclusiveGroup: true,
              hasCheckedState: true,
              isChecked: true,
              hasEnabledState: true,
              isEnabled: true,
              label: 'Choice 1',
            ),
          );
          expect(
            tester.getSemantics(
              find.byWidgetPredicate(
                (Widget w) => w is CupertinoProjectedRadio<int> && w.value == 2,
              ),
            ),
            isSemantics(
              isInMutuallyExclusiveGroup: true,
              hasCheckedState: true,
              isChecked: false,
              hasEnabledState: true,
              isEnabled: true,
              label: 'Choice 2',
            ),
          );
          expect(
            tester
                .widget<AnimatedContainer>(find.byType(AnimatedContainer).last)
                .duration,
            Duration.zero,
          );
        } finally {
          handle.dispose();
        }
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

    testWidgets(
      'exposes textField Semantics, text cursor, and skips boundary activation',
      (WidgetTester tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        final controller = TextEditingController();
        final focusNode = FocusNode();
        addTearDown(controller.dispose);
        addTearDown(focusNode.dispose);

        try {
          await tester.pumpWidget(
            wrap(
              SizedBox(
                width: 240,
                child: CupertinoProjectedTextField(
                  controller: controller,
                  focusNode: focusNode,
                  placeholder: 'Search notes',
                  semanticLabel: 'Search',
                ),
              ),
            ),
          );

          final boundary = tester
              .widget<InteractiveBoundary<InteractionPhase, StandardIntent>>(
                find.byType(
                  InteractiveBoundary<InteractionPhase, StandardIntent>,
                ),
              );
          expect(boundary.enableKeyboardActivation, isFalse);
          expect(boundary.skipTraversal, isTrue);
          expect(boundary.includeSemantics, isFalse);
          expect(boundary.mouseCursor, SystemMouseCursors.text);

          expect(
            tester.getSemantics(find.byType(EditableText)),
            isSemantics(
              isTextField: true,
              hasEnabledState: true,
              isEnabled: true,
              label: 'Search',
              hint: 'Search notes',
            ),
          );

          await tester.tap(find.byType(CupertinoProjectedTextField));
          await tester.pumpAndSettle();
          await tester.enterText(find.byType(EditableText), 'hello iOS');
          await tester.sendKeyEvent(LogicalKeyboardKey.space);
          await tester.pumpAndSettle();
          expect(controller.text, 'hello iOS');

          await tester.pumpWidget(
            wrap(
              const SizedBox(
                width: 240,
                child: CupertinoProjectedTextField(
                  placeholder: 'Locked',
                  semanticLabel: 'Search',
                  enabled: false,
                ),
              ),
            ),
          );

          final disabledBoundary = tester
              .widget<InteractiveBoundary<InteractionPhase, StandardIntent>>(
                find.byType(
                  InteractiveBoundary<InteractionPhase, StandardIntent>,
                ),
              );
          expect(disabledBoundary.mouseCursor, SystemMouseCursors.basic);
          expect(
            tester.getSemantics(find.byType(EditableText)),
            isSemantics(
              isTextField: true,
              hasEnabledState: true,
              isEnabled: false,
            ),
          );
        } finally {
          handle.dispose();
        }
      },
    );
  });
}
