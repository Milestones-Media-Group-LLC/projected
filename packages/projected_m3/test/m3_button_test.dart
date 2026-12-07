import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_m3/projected_m3.dart';

void main() {
  Widget buildTestableWidget(Widget child) {
    return MaterialApp(
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('M3Button Tests', () {
    testWidgets('M3Button.filled invokes onPressed when tapped', (
      WidgetTester tester,
    ) async {
      bool pressed = false;
      await tester.pumpWidget(
        buildTestableWidget(
          M3Button.filled(
            onPressed: () {
              pressed = true;
            },
            child: const Text('Filled Button'),
          ),
        ),
      );

      expect(find.text('Filled Button'), findsOneWidget);

      await tester.tap(find.byType(M3Button));
      await tester.pumpAndSettle();
      expect(pressed, isTrue);
    });

    testWidgets('M3Button variants render expected labels and icons', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(
          Column(
            children: [
              M3Button.tonal(onPressed: () {}, child: const Text('Tonal')),
              M3Button.outlined(
                onPressed: () {},
                child: const Text('Outlined'),
              ),
              M3Button.elevated(
                onPressed: () {},
                child: const Text('Elevated'),
              ),
              M3Button.text(
                onPressed: () {},
                icon: const Icon(Icons.add),
                child: const Text('Text'),
              ),
            ],
          ),
        ),
      );

      expect(find.text('Tonal'), findsOneWidget);
      expect(find.text('Outlined'), findsOneWidget);
      expect(find.text('Elevated'), findsOneWidget);
      expect(find.text('Text'), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets(
      'M3Button resolves disabled phase in stateResolver when onPressed is null',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          buildTestableWidget(
            M3Button.filled(
              onPressed: null,
              child: const Text('Disabled Button'),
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

        final AnimatedContainer container = tester.widget(
          find.byType(AnimatedContainer),
        );
        final BoxDecoration decoration = container.decoration! as BoxDecoration;
        final ThemeData theme = Theme.of(tester.element(find.byType(M3Button)));
        expect(
          decoration.color,
          theme.colorScheme.onSurface.withAlpha((255 * 0.12).round()),
        );
      },
    );

    testWidgets('M3Button respects explicitState override', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(
          M3Button.filled(
            onPressed: () {},
            explicitState: InteractionPhase.hovered,
            child: const Text('Hovered Button'),
          ),
        ),
      );

      final M3Button button = tester.widget(find.byType(M3Button));
      expect(button.explicitState, InteractionPhase.hovered);

      final AnimatedContainer container = tester.widget(
        find.byType(AnimatedContainer),
      );
      final BoxDecoration decoration = container.decoration! as BoxDecoration;
      expect(decoration.boxShadow, isNotEmpty);
    });

    testWidgets(
      'M3Button exposes Semantics and supports keyboard Enter/Space activation',
      (WidgetTester tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        try {
          int taps = 0;
          await tester.pumpWidget(
            buildTestableWidget(
              M3Button.filled(
                semanticLabel: 'Submit',
                onPressed: () => taps++,
                child: const Text('Go'),
              ),
            ),
          );

          expect(
            tester.getSemantics(find.byType(M3Button)),
            isSemantics(
              isButton: true,
              hasEnabledState: true,
              isEnabled: true,
              hasTapAction: true,
              label: 'Submit\nGo',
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
            buildTestableWidget(
              M3Button.filled(
                semanticLabel: 'Locked',
                onPressed: null,
                child: const Text('Disabled'),
              ),
            ),
          );

          expect(
            tester.getSemantics(find.byType(M3Button)),
            isSemantics(
              isButton: true,
              hasEnabledState: true,
              isEnabled: false,
              hasTapAction: false,
              label: 'Locked\nDisabled',
            ),
          );
        } finally {
          handle.dispose();
        }
      },
    );
  });
}
