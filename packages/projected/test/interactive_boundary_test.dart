import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

void main() {
  Widget buildTestableBoundary({
    required Widget Function(
      BuildContext,
      InteractionPhase,
      IntentDispatcher<StandardIntent>?,
    )
    builder,
    VoidCallback? onPressed,
    bool disabled = false,
  }) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        stateResolver: (states) =>
            InteractionPhase.resolve(states, disabled: disabled),
        onIntent: disabled
            ? null
            : (intent) {
                if (intent is TapIntent) {
                  onPressed?.call();
                }
              },
        builder: builder,
      ),
    );
  }

  testWidgets('InteractiveBoundary starts in idle phase', (
    WidgetTester tester,
  ) async {
    ProjectedStateInterface? currentPhase;

    await tester.pumpWidget(
      buildTestableBoundary(
        onPressed: () {},
        builder: (context, phase, dispatch) {
          currentPhase = phase;
          return const SizedBox(width: 100, height: 100);
        },
      ),
    );

    expect(currentPhase, InteractionPhase.idle);
  });

  testWidgets('InteractiveBoundary is disabled when onIntent is null', (
    WidgetTester tester,
  ) async {
    ProjectedStateInterface? currentPhase;

    await tester.pumpWidget(
      buildTestableBoundary(
        onPressed: () {},
        disabled: true,
        builder: (context, phase, dispatch) {
          currentPhase = phase;
          return const SizedBox(width: 100, height: 100);
        },
      ),
    );

    expect(currentPhase, InteractionPhase.disabled);
  });

  testWidgets('InteractiveBoundary transitions to pressed on tap down', (
    WidgetTester tester,
  ) async {
    ProjectedStateInterface? currentPhase;

    await tester.pumpWidget(
      buildTestableBoundary(
        onPressed: () {},
        builder: (context, phase, dispatch) {
          currentPhase = phase;
          return const SizedBox(width: 100, height: 100);
        },
      ),
    );

    expect(currentPhase, InteractionPhase.idle);

    final gesture = await tester.createGesture(pointer: 1);
    await gesture.down(tester.getCenter(find.byType(SizedBox)));
    await tester.pump();

    expect(currentPhase, InteractionPhase.pressed);

    await gesture.up();
    await tester.pump();

    expect(currentPhase, InteractionPhase.idle);
  });

  testWidgets(
    'InteractiveBoundary dispatches TapIntent on Enter and Space when focused',
    (WidgetTester tester) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);
      int tapCount = 0;

      await tester.pumpWidget(
        Shortcuts(
          shortcuts: WidgetsApp.defaultShortcuts,
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: InteractiveBoundary<InteractionPhase, StandardIntent>(
              focusNode: focusNode,
              stateResolver: (states) => InteractionPhase.resolve(states),
              onIntent: (intent) {
                if (intent is TapIntent) tapCount++;
              },
              builder: (context, state, dispatch) {
                return const SizedBox(width: 100, height: 48);
              },
            ),
          ),
        ),
      );

      focusNode.requestFocus();
      await tester.pump();
      expect(focusNode.hasFocus, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(tapCount, 1);

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();
      expect(tapCount, 2);
    },
  );

  testWidgets(
    'InteractiveBoundary suppresses keyboard activation when disabled or enableKeyboardActivation is false',
    (WidgetTester tester) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);
      int tapCount = 0;

      Widget buildBoundary({
        required bool disabled,
        required bool enableKeyboardActivation,
      }) {
        return Shortcuts(
          shortcuts: WidgetsApp.defaultShortcuts,
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: InteractiveBoundary<InteractionPhase, StandardIntent>(
              focusNode: focusNode,
              enableKeyboardActivation: enableKeyboardActivation,
              stateResolver: (states) =>
                  InteractionPhase.resolve(states, disabled: disabled),
              onIntent: (intent) {
                if (intent is TapIntent) tapCount++;
              },
              builder: (context, state, dispatch) {
                return const SizedBox(width: 100, height: 48);
              },
            ),
          ),
        );
      }

      await tester.pumpWidget(
        buildBoundary(disabled: false, enableKeyboardActivation: false),
      );
      focusNode.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();
      expect(tapCount, 0);

      await tester.pumpWidget(
        buildBoundary(disabled: true, enableKeyboardActivation: true),
      );
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();
      expect(tapCount, 0);
    },
  );

  testWidgets(
    'InteractiveBoundary dispatches HoverIntent on mouse enter/exit',
    (WidgetTester tester) async {
      FocusManager.instance.highlightStrategy =
          FocusHighlightStrategy.alwaysTraditional;
      addTearDown(() {
        FocusManager.instance.highlightStrategy =
            FocusHighlightStrategy.automatic;
      });

      final hoverEvents = <bool>[];
      InteractionPhase? currentPhase;

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: InteractiveBoundary<InteractionPhase, StandardIntent>(
              stateResolver: (states) => InteractionPhase.resolve(states),
              onIntent: (intent) {
                if (intent is HoverIntent) {
                  hoverEvents.add(intent.isHovered);
                }
              },
              builder: (context, state, dispatch) {
                currentPhase = state;
                return const SizedBox(width: 100, height: 48);
              },
            ),
          ),
        ),
      );
      await tester.pump();

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);
      await tester.pump();

      await gesture.moveTo(tester.getCenter(find.byType(SizedBox)));
      await tester.pump();
      expect(currentPhase, InteractionPhase.hovered);
      expect(hoverEvents, [true]);

      await gesture.moveTo(const Offset(5, 5));
      await tester.pump();
      expect(currentPhase, InteractionPhase.idle);
      expect(hoverEvents, [true, false]);
    },
  );

  testWidgets('InteractiveBoundary dispatches FocusIntent on focus gain/loss', (
    WidgetTester tester,
  ) async {
    final boundaryFocus = FocusNode();
    final otherFocus = FocusNode();
    addTearDown(boundaryFocus.dispose);
    addTearDown(otherFocus.dispose);

    final focusEvents = <bool>[];

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Column(
          children: [
            InteractiveBoundary<InteractionPhase, StandardIntent>(
              focusNode: boundaryFocus,
              stateResolver: (states) => InteractionPhase.resolve(states),
              onIntent: (intent) {
                if (intent is FocusIntent) {
                  focusEvents.add(intent.isFocused);
                }
              },
              builder: (context, state, dispatch) {
                return const SizedBox(width: 100, height: 48);
              },
            ),
            Focus(focusNode: otherFocus, child: const SizedBox(width: 20)),
          ],
        ),
      ),
    );

    boundaryFocus.requestFocus();
    await tester.pump();
    expect(focusEvents, [true]);

    otherFocus.requestFocus();
    await tester.pump();
    expect(focusEvents, [true, false]);
  });

  testWidgets(
    'disabled InteractiveBoundary does not claim the tap gesture arena',
    (WidgetTester tester) async {
      bool outerTapped = false;
      bool innerTapped = false;

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => outerTapped = true,
              child: InteractiveBoundary<InteractionPhase, StandardIntent>(
                stateResolver: (states) =>
                    InteractionPhase.resolve(states, disabled: true),
                onIntent: (intent) {
                  if (intent is TapIntent) innerTapped = true;
                },
                builder: (context, state, dispatch) {
                  return const SizedBox(width: 100, height: 48);
                },
              ),
            ),
          ),
        ),
      );

      await tester.tap(
        find.byType(InteractiveBoundary<InteractionPhase, StandardIntent>),
      );
      await tester.pump();

      expect(innerTapped, isFalse);
      expect(outerTapped, isTrue);
    },
  );

  testWidgets('InteractiveBoundary configures MouseRegion cursor properly', (
    WidgetTester tester,
  ) async {
    Widget buildCursorBoundary({
      required bool disabled,
      MouseCursor? mouseCursor,
    }) {
      return Directionality(
        textDirection: TextDirection.ltr,
        child: InteractiveBoundary<InteractionPhase, StandardIntent>(
          mouseCursor: mouseCursor,
          stateResolver: (states) =>
              InteractionPhase.resolve(states, disabled: disabled),
          builder: (context, state, dispatch) {
            return const SizedBox(width: 100, height: 48);
          },
        ),
      );
    }

    await tester.pumpWidget(buildCursorBoundary(disabled: false));
    expect(
      tester
          .widget<MouseRegion>(
            find.descendant(
              of: find.byType(
                InteractiveBoundary<InteractionPhase, StandardIntent>,
              ),
              matching: find.byType(MouseRegion),
            ),
          )
          .cursor,
      SystemMouseCursors.click,
    );

    await tester.pumpWidget(buildCursorBoundary(disabled: true));
    expect(
      tester
          .widget<MouseRegion>(
            find.descendant(
              of: find.byType(
                InteractiveBoundary<InteractionPhase, StandardIntent>,
              ),
              matching: find.byType(MouseRegion),
            ),
          )
          .cursor,
      SystemMouseCursors.basic,
    );

    await tester.pumpWidget(
      buildCursorBoundary(
        disabled: false,
        mouseCursor: SystemMouseCursors.text,
      ),
    );
    expect(
      tester
          .widget<MouseRegion>(
            find.descendant(
              of: find.byType(
                InteractiveBoundary<InteractionPhase, StandardIntent>,
              ),
              matching: find.byType(MouseRegion),
            ),
          )
          .cursor,
      SystemMouseCursors.text,
    );
  });

  testWidgets(
    'minTapTargetSize grows the hit area without resizing the child',
    (WidgetTester tester) async {
      var taps = 0;
      const childKey = Key('child');

      Widget boundary({required Widget child}) =>
          InteractiveBoundary<InteractionPhase, StandardIntent>(
            minTapTargetSize: const Size.square(48),
            stateResolver: (states) => InteractionPhase.resolve(states),
            onIntent: (intent) => taps++,
            builder: (context, phase, dispatch) => child,
          );

      // A small child keeps its size, centered inside a 48x48 hit area.
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: boundary(
              child: const SizedBox(key: childKey, width: 18, height: 18),
            ),
          ),
        ),
      );

      final center = tester.getCenter(find.byKey(childKey));
      expect(tester.getSize(find.byKey(childKey)), const Size(18, 18));

      await tester.tapAt(center + const Offset(20, 0));
      expect(taps, 1, reason: 'inside the 48px target, outside the 18px child');

      await tester.tapAt(center + const Offset(0, -30));
      expect(taps, 1, reason: 'outside the 48px target');

      // A tight width still stretches the child; only the height grows.
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 200,
              child: boundary(child: const SizedBox(key: childKey, height: 10)),
            ),
          ),
        ),
      );

      expect(tester.getSize(find.byKey(childKey)), const Size(200, 10));
      expect(
        tester.getSize(
          find.byType(InteractiveBoundary<InteractionPhase, StandardIntent>),
        ),
        const Size(200, 48),
      );
    },
  );
}
