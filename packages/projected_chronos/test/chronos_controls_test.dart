import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_chronos/projected_chronos.dart';

void main() {
  Widget wrap(Widget child) {
    return Shortcuts(
      shortcuts: WidgetsApp.defaultShortcuts,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Center(child: child),
      ),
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
                    return ChronosSwitch(
                      tokens: ChronosTokens.lcars,
                      value: value,
                      semanticLabel: 'Shields',
                      onChanged: (bool next) => setState(() => value = next),
                    );
                  },
                ),
              ),
            ),
          );

          expect(
            tester.getSemantics(find.byType(ChronosSwitch)),
            isSemantics(
              hasToggledState: true,
              isToggled: false,
              hasEnabledState: true,
              isEnabled: true,
              hasTapAction: true,
              label: 'Shields',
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
            tester.getSemantics(find.byType(ChronosSwitch)),
            isSemantics(
              hasToggledState: true,
              isToggled: true,
              hasEnabledState: true,
              isEnabled: true,
              label: 'Shields',
            ),
          );
        } finally {
          handle.dispose();
        }
      },
    );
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
                return ChronosCheckbox(
                  tokens: ChronosTokens.tokyoNight,
                  value: value,
                  semanticLabel: 'Telemetry lock',
                  onChanged: (bool next) => setState(() => value = next),
                );
              },
            ),
          ),
        );

        expect(
          tester.getSemantics(find.byType(ChronosCheckbox)),
          isSemantics(
            hasCheckedState: true,
            isChecked: false,
            hasEnabledState: true,
            isEnabled: true,
            hasTapAction: true,
            label: 'Telemetry lock',
          ),
        );

        Focus.of(tester.element(find.byType(ProjectedSurface))).requestFocus();
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.space);
        await tester.pumpAndSettle();

        expect(value, isTrue);
        expect(
          tester.getSemantics(find.byType(ChronosCheckbox)),
          isSemantics(
            hasCheckedState: true,
            isChecked: true,
            hasEnabledState: true,
            isEnabled: true,
            label: 'Telemetry lock',
          ),
        );
      } finally {
        handle.dispose();
      }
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
                    ChronosRadio<String>(
                      tokens: ChronosTokens.lcars,
                      value: 'alpha',
                      groupValue: 'alpha',
                      semanticLabel: 'Alpha channel',
                      onChanged: (_) {},
                    ),
                    ChronosRadio<String>(
                      tokens: ChronosTokens.lcars,
                      value: 'beta',
                      groupValue: 'alpha',
                      semanticLabel: 'Beta channel',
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
                (Widget w) => w is ChronosRadio<String> && w.value == 'alpha',
              ),
            ),
            isSemantics(
              isInMutuallyExclusiveGroup: true,
              hasCheckedState: true,
              isChecked: true,
              hasEnabledState: true,
              isEnabled: true,
              label: 'Alpha channel',
            ),
          );
          expect(
            tester.getSemantics(
              find.byWidgetPredicate(
                (Widget w) => w is ChronosRadio<String> && w.value == 'beta',
              ),
            ),
            isSemantics(
              isInMutuallyExclusiveGroup: true,
              hasCheckedState: true,
              isChecked: false,
              hasEnabledState: true,
              isEnabled: true,
              label: 'Beta channel',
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
                child: ChronosTextField(
                  tokens: ChronosTokens.phosphor84,
                  controller: controller,
                  focusNode: focusNode,
                  placeholder: 'COMMAND...',
                  semanticLabel: 'Helm command',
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
              label: 'Helm command',
              hint: 'COMMAND...',
            ),
          );

          await tester.tap(find.byType(ChronosTextField));
          await tester.pumpAndSettle();
          await tester.enterText(find.byType(EditableText), 'WARP 9');
          await tester.sendKeyEvent(LogicalKeyboardKey.space);
          await tester.pumpAndSettle();
          expect(controller.text, 'WARP 9');

          await tester.pumpWidget(
            wrap(
              const SizedBox(
                width: 240,
                child: ChronosTextField(
                  tokens: ChronosTokens.phosphor84,
                  placeholder: 'OFFLINE',
                  semanticLabel: 'Helm command',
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
