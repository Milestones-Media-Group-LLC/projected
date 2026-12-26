import 'dart:ui' show SemanticsFlag;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

SurfaceProjection _textFieldProjection(InteractionPhase phase) =>
    SurfaceProjection(
      decoration: BoxDecoration(
        color: phase == InteractionPhase.disabled
            ? const Color(0xFFEEEEEE)
            : const Color(0xFFFFFFFF),
      ),
      textStyle: const TextStyle(color: Color(0xFF111111), fontSize: 16),
      padding: const EdgeInsets.all(12),
    );

Widget _wrapTextField(Widget child) {
  return WidgetsApp(
    color: const Color(0xFF000000),
    pageRouteBuilder: <T>(RouteSettings settings, WidgetBuilder builder) =>
        PageRouteBuilder<T>(
          settings: settings,
          pageBuilder: (context, _, _) => builder(context),
        ),
    home: Center(child: SizedBox(width: 240, child: child)),
  );
}

void main() {
  group('ProjectedTextField', () {
    testWidgets(
      'keeps EditableTextState stable while toggling placeholder visibility',
      (WidgetTester tester) async {
        String? latestValue;
        String? submittedValue;

        await tester.pumpWidget(
          _wrapTextField(
            ProjectedTextField(
              placeholder: 'Enter email',
              surface: _textFieldProjection,
              cursorColor: const Color(0xFF0000FF),
              backgroundCursorColor: const Color(0xFFFFFFFF),
              placeholderStyle: const TextStyle(color: Color(0xFF888888)),
              onChanged: (v) => latestValue = v,
              onSubmitted: (v) => submittedValue = v,
            ),
          ),
        );

        final initialState = tester.state<EditableTextState>(
          find.byType(EditableText),
        );
        expect(
          tester.widget<Visibility>(find.byType(Visibility)).visible,
          isTrue,
        );

        await tester.tap(find.byType(ProjectedTextField));
        await tester.pump();
        await tester.enterText(find.byType(EditableText), 'hello');
        await tester.pump();

        final afterTypingState = tester.state<EditableTextState>(
          find.byType(EditableText),
        );
        expect(identical(initialState, afterTypingState), isTrue);
        expect(latestValue, 'hello');
        expect(
          tester.widget<Visibility>(find.byType(Visibility)).visible,
          isFalse,
        );

        await tester.testTextInput.receiveAction(TextInputAction.done);
        await tester.pump();
        expect(submittedValue, 'hello');

        await tester.enterText(find.byType(EditableText), '');
        await tester.pump();
        expect(
          tester.widget<Visibility>(find.byType(Visibility)).visible,
          isTrue,
        );
      },
    );

    testWidgets(
      'handles internal and external controller and focusNode swaps cleanly',
      (WidgetTester tester) async {
        InteractionPhase? latestPhase;
        final controllerA = TextEditingController(text: 'alpha');
        final controllerB = TextEditingController();
        final focusA = FocusNode();
        final focusB = FocusNode();

        addTearDown(() {
          controllerA.dispose();
          controllerB.dispose();
          focusA.dispose();
          focusB.dispose();
        });

        Widget buildField({
          TextEditingController? controller,
          FocusNode? focusNode,
        }) {
          return _wrapTextField(
            ProjectedTextField(
              controller: controller,
              focusNode: focusNode,
              placeholder: 'Hint',
              surface: (phase) {
                latestPhase = phase;
                return _textFieldProjection(phase);
              },
              cursorColor: const Color(0xFF0000FF),
              backgroundCursorColor: const Color(0xFFFFFFFF),
            ),
          );
        }

        // Start with internal controller and internal focus node.
        await tester.pumpWidget(buildField());
        expect(
          tester.widget<Visibility>(find.byType(Visibility)).visible,
          isTrue,
        );

        // Swap to external controllerA (non-empty) and external focusA.
        await tester.pumpWidget(
          buildField(controller: controllerA, focusNode: focusA),
        );
        expect(
          tester.widget<Visibility>(find.byType(Visibility)).visible,
          isFalse,
        );

        focusA.requestFocus();
        await tester.pump();
        await tester.pump();
        expect(focusA.hasFocus, isTrue);
        expect(latestPhase, InteractionPhase.focused);

        // Swap to external controllerB (empty) and unfocused external focusB.
        await tester.pumpWidget(
          buildField(controller: controllerB, focusNode: focusB),
        );
        await tester.pump();
        expect(
          tester.widget<Visibility>(find.byType(Visibility)).visible,
          isTrue,
        );
        expect(latestPhase, InteractionPhase.idle);

        focusB.requestFocus();
        await tester.pump();
        await tester.pump();
        expect(focusB.hasFocus, isTrue);
        expect(latestPhase, InteractionPhase.focused);

        controllerB.text = 'beta';
        await tester.pump();
        expect(
          tester.widget<Visibility>(find.byType(Visibility)).visible,
          isFalse,
        );

        // Swap back to internal controller and internal focus node.
        await tester.pumpWidget(buildField());
        await tester.pump();
        expect(
          tester.widget<Visibility>(find.byType(Visibility)).visible,
          isTrue,
        );
        expect(latestPhase, InteractionPhase.idle);
      },
    );

    testWidgets(
      'resolves disabled state, sets readOnly, and exposes semantics',
      (WidgetTester tester) async {
        final semantics = tester.ensureSemantics();
        InteractionPhase? latestPhase;
        final focusNode = FocusNode();
        addTearDown(focusNode.dispose);

        await tester.pumpWidget(
          _wrapTextField(
            ProjectedTextField(
              focusNode: focusNode,
              enabled: false,
              placeholder: 'Disabled',
              surface: (phase) {
                latestPhase = phase;
                return _textFieldProjection(phase);
              },
              cursorColor: const Color(0xFF0000FF),
              backgroundCursorColor: const Color(0xFFFFFFFF),
            ),
          ),
        );

        expect(latestPhase, InteractionPhase.disabled);
        expect(
          tester.widget<EditableText>(find.byType(EditableText)).readOnly,
          isTrue,
        );

        final node = tester.getSemantics(find.byType(EditableText));
        final data = node.getSemanticsData();
        // ignore: deprecated_member_use
        expect(data.hasFlag(SemanticsFlag.hasEnabledState), isTrue);
        // ignore: deprecated_member_use
        expect(data.hasFlag(SemanticsFlag.isEnabled), isFalse);

        semantics.dispose();
      },
    );

    testWidgets(
      'supports readOnly, multiline, label, errorText, prefix, and suffix',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          _wrapTextField(
            const ProjectedTextField(
              readOnly: true,
              maxLines: 3,
              minLines: 2,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              label: Text('Call Sign'),
              errorText: 'Required field',
              prefix: Text('@'),
              suffix: Text('OK'),
              placeholder: 'Enter handle',
              surface: _textFieldProjection,
              cursorColor: Color(0xFF0000FF),
              backgroundCursorColor: Color(0xFFFFFFFF),
            ),
          ),
        );

        expect(find.text('Call Sign'), findsOneWidget);
        expect(find.text('Required field'), findsOneWidget);
        expect(find.text('@'), findsOneWidget);
        expect(find.text('OK'), findsOneWidget);

        final EditableText editable = tester.widget<EditableText>(
          find.byType(EditableText),
        );
        expect(editable.readOnly, isTrue);
        expect(editable.maxLines, 3);
        expect(editable.minLines, 2);
        expect(editable.keyboardType, TextInputType.multiline);
        expect(editable.textInputAction, TextInputAction.newline);
      },
    );
  });
}
