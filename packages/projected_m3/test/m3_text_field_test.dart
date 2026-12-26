import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_m3/projected_m3.dart';

void main() {
  testWidgets('M3TextField renders and responds to focus', (
    WidgetTester tester,
  ) async {
    final focusNode = FocusNode();
    final controller = TextEditingController();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: M3TextField.filled(
            controller: controller,
            focusNode: focusNode,
            placeholder: 'Enter text',
          ),
        ),
      ),
    );

    expect(find.byType(M3TextField), findsOneWidget);
    expect(find.text('Enter text'), findsOneWidget);

    // Initial state: not focused
    expect(focusNode.hasFocus, isFalse);

    // Tap to focus
    await tester.tap(find.byType(M3TextField));
    await tester.pumpAndSettle();

    expect(focusNode.hasFocus, isTrue);

    // Enter text
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pumpAndSettle();

    expect(controller.text, equals('Hello'));
    // Placeholder should be gone since there's text
    expect(find.text('Enter text'), findsNothing);
  });

  testWidgets('M3TextField keeps its input connection after the first '
      'character hides the placeholder', (WidgetTester tester) async {
    final changes = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: M3TextField.filled(
            placeholder: 'Enter text',
            onChanged: changes.add,
          ),
        ),
      ),
    );

    await tester.tap(find.byType(M3TextField));
    await tester.pump();

    // Type one character at a time through the live connection, as a
    // keyboard does, without re-tapping between keystrokes.
    tester.testTextInput.enterText('h');
    await tester.pump();
    tester.testTextInput.enterText('hi');
    await tester.pump();

    expect(changes, ['h', 'hi']);
    expect(find.text('Enter text'), findsNothing);
  });

  testWidgets('M3TextField outlined renders', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: M3TextField.outlined(placeholder: 'Outlined text'),
        ),
      ),
    );

    expect(find.byType(M3TextField), findsOneWidget);
    expect(find.text('Outlined text'), findsOneWidget);
  });

  testWidgets('M3TextField disabled state', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: M3TextField.filled(
            placeholder: 'Disabled text',
            enabled: false,
          ),
        ),
      ),
    );

    expect(find.byType(M3TextField), findsOneWidget);
    expect(find.text('Disabled text'), findsOneWidget);

    final editableText = tester.widget<EditableText>(find.byType(EditableText));
    expect(editableText.readOnly, isTrue);
  });

  testWidgets(
    'M3TextField exposes textField Semantics, text cursor, and skips boundary activation',
    (WidgetTester tester) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      final controller = TextEditingController();
      final focusNode = FocusNode();
      addTearDown(controller.dispose);
      addTearDown(focusNode.dispose);

      try {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: M3TextField.filled(
                controller: controller,
                focusNode: focusNode,
                placeholder: 'you@example.com',
                semanticLabel: 'Email',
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
            label: 'Email',
            hint: 'you@example.com',
          ),
        );

        await tester.tap(find.byType(M3TextField));
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(EditableText), 'hello world');
        await tester.sendKeyEvent(LogicalKeyboardKey.space);
        await tester.pumpAndSettle();
        expect(controller.text, 'hello world');

        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: M3TextField.filled(
                placeholder: 'Locked',
                semanticLabel: 'Email',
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
}
