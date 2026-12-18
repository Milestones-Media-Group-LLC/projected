import 'dart:ui' show SemanticsAction;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

SurfaceProjection _solidProjection(Color color) =>
    SurfaceProjection(decoration: BoxDecoration(color: color));

Widget _wrapSlider(Widget child, {double width = 240}) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: Align(
      alignment: Alignment.topLeft,
      child: SizedBox(width: width, child: child),
    ),
  );
}

void main() {
  group('ProjectedSlider', () {
    test('enforces constructor assertions for min, max, and value', () {
      expect(
        () => ProjectedSlider(
          value: 0.5,
          min: 1.0,
          max: 1.0,
          height: 40,
          horizontalPadding: 20,
          trackHeight: 4,
          thumbSize: const Size(20, 20),
          activeTrack: (_) => _solidProjection(const Color(0xFF0000FF)),
          inactiveTrack: (_) => _solidProjection(const Color(0xFFCCCCCC)),
          thumb: (_) => _solidProjection(const Color(0xFF000000)),
        ),
        throwsAssertionError,
      );

      expect(
        () => ProjectedSlider(
          value: 1.5,
          min: 0.0,
          max: 1.0,
          height: 40,
          horizontalPadding: 20,
          trackHeight: 4,
          thumbSize: const Size(20, 20),
          activeTrack: (_) => _solidProjection(const Color(0xFF0000FF)),
          inactiveTrack: (_) => _solidProjection(const Color(0xFFCCCCCC)),
          thumb: (_) => _solidProjection(const Color(0xFF000000)),
        ),
        throwsAssertionError,
      );
    });

    testWidgets('updates value accurately on tap with horizontalPadding', (
      WidgetTester tester,
    ) async {
      final values = <double>[];

      // Total width 240 with horizontalPadding 20 => usable track width 200 [20..220].
      await tester.pumpWidget(
        _wrapSlider(
          ProjectedSlider(
            value: 50,
            min: 0,
            max: 200,
            height: 48,
            horizontalPadding: 20,
            trackHeight: 4,
            thumbSize: const Size(20, 20),
            onChanged: values.add,
            activeTrack: (_) => _solidProjection(const Color(0xFF0000FF)),
            inactiveTrack: (_) => _solidProjection(const Color(0xFFCCCCCC)),
            thumb: (_) => _solidProjection(const Color(0xFF000000)),
          ),
          width: 240,
        ),
      );

      final rect = tester.getRect(find.byType(ProjectedSlider));
      expect(rect.height, 48);

      // Tap at dx = 70 => (70 - 20) / 200 = 0.25 => value = 50.
      await tester.tapAt(Offset(rect.left + 70, rect.center.dy));
      // Tap at dx = 170 => (170 - 20) / 200 = 0.75 => value = 150.
      await tester.tapAt(Offset(rect.left + 170, rect.center.dy));
      // Tap inside left padding (dx = 5) => clamped to 0.0 => value = 0.
      await tester.tapAt(Offset(rect.left + 5, rect.center.dy));
      // Tap inside right padding (dx = 235) => clamped to 1.0 => value = 200.
      await tester.tapAt(Offset(rect.left + 235, rect.center.dy));

      expect(values, [
        closeTo(50.0, 1e-6),
        closeTo(150.0, 1e-6),
        closeTo(0.0, 1e-6),
        closeTo(200.0, 1e-6),
      ]);
    });

    testWidgets('normalizes horizontal drag across padded track', (
      WidgetTester tester,
    ) async {
      double currentValue = 0.5;

      // Total width 240 with horizontalPadding 20 => usable track width 200 [20..220].
      await tester.pumpWidget(
        _wrapSlider(
          ProjectedSlider(
            value: currentValue,
            height: 40,
            horizontalPadding: 20,
            trackHeight: 4,
            thumbSize: const Size(20, 20),
            onChanged: (v) => currentValue = v,
            activeTrack: (_) => _solidProjection(const Color(0xFF0000FF)),
            inactiveTrack: (_) => _solidProjection(const Color(0xFFCCCCCC)),
            thumb: (_) => _solidProjection(const Color(0xFF000000)),
          ),
          width: 240,
        ),
      );

      final rect = tester.getRect(find.byType(ProjectedSlider));

      // Drag from center (dx = 120 => 0.5) by +50px (dx = 170 => 0.75).
      final gesture = await tester.startGesture(rect.center);
      await tester.pump();
      expect(currentValue, closeTo(0.5, 1e-6));

      await gesture.moveTo(Offset(rect.left + 170, rect.center.dy));
      await tester.pump();
      expect(currentValue, closeTo(0.75, 1e-6));

      // Drag past the right edge => clamps to 1.0.
      await gesture.moveTo(Offset(rect.left + 300, rect.center.dy));
      await tester.pump();
      expect(currentValue, closeTo(1.0, 1e-6));

      await gesture.up();
      await tester.pump();
    });

    testWidgets('transitions pressed state on tap and horizontal drag', (
      WidgetTester tester,
    ) async {
      InteractionPhase? latestPhase;

      await tester.pumpWidget(
        _wrapSlider(
          ProjectedSlider(
            value: 0.5,
            height: 40,
            horizontalPadding: 20,
            trackHeight: 4,
            thumbSize: const Size(20, 20),
            onChanged: (_) {},
            activeTrack: (state) {
              latestPhase = state;
              return _solidProjection(const Color(0xFF0000FF));
            },
            inactiveTrack: (_) => _solidProjection(const Color(0xFFCCCCCC)),
            thumb: (_) => _solidProjection(const Color(0xFF000000)),
          ),
          width: 240,
        ),
      );

      expect(latestPhase, InteractionPhase.idle);

      final rect = tester.getRect(find.byType(ProjectedSlider));

      // Tap down -> pressed, tap up -> idle.
      final tapGesture = await tester.startGesture(rect.center);
      await tester.pump(const Duration(milliseconds: 150));
      expect(latestPhase, InteractionPhase.pressed);

      await tapGesture.up();
      await tester.pump();
      expect(latestPhase, InteractionPhase.idle);

      // Horizontal drag start -> pressed, drag end -> idle.
      final dragGesture = await tester.startGesture(rect.center);
      await tester.pump();
      await dragGesture.moveBy(const Offset(30, 0));
      await tester.pump();
      expect(latestPhase, InteractionPhase.pressed);

      await dragGesture.up();
      await tester.pump();
      expect(latestPhase, InteractionPhase.idle);
    });

    testWidgets(
      'ignores interactions and resolves disabled when onChanged is null',
      (WidgetTester tester) async {
        final semantics = tester.ensureSemantics();
        InteractionPhase? activePhase;
        InteractionPhase? inactivePhase;
        InteractionPhase? thumbPhase;

        await tester.pumpWidget(
          _wrapSlider(
            ProjectedSlider(
              value: 0.5,
              height: 40,
              horizontalPadding: 20,
              trackHeight: 4,
              thumbSize: const Size(20, 20),
              onChanged: null,
              activeTrack: (state) {
                activePhase = state;
                return _solidProjection(const Color(0xFF0000FF));
              },
              inactiveTrack: (state) {
                inactivePhase = state;
                return _solidProjection(const Color(0xFFCCCCCC));
              },
              thumb: (state) {
                thumbPhase = state;
                return _solidProjection(const Color(0xFF000000));
              },
            ),
            width: 240,
          ),
        );

        expect(activePhase, InteractionPhase.disabled);
        expect(inactivePhase, InteractionPhase.disabled);
        expect(thumbPhase, InteractionPhase.disabled);

        final rect = tester.getRect(find.byType(ProjectedSlider));
        await tester.tapAt(rect.center);
        await tester.dragFrom(rect.center, const Offset(40, 0));
        await tester.pump();

        expect(activePhase, InteractionPhase.disabled);

        final node = tester.getSemantics(find.byType(ProjectedSlider));
        final data = node.getSemanticsData();
        expect(data.hasAction(SemanticsAction.increase), isFalse);
        expect(data.hasAction(SemanticsAction.decrease), isFalse);

        semantics.dispose();
      },
    );

    testWidgets('guards against zero or negative usable track width', (
      WidgetTester tester,
    ) async {
      final values = <double>[];

      // Total width 30 with horizontalPadding 20 => usable track width = -10 <= 0.
      await tester.pumpWidget(
        _wrapSlider(
          ProjectedSlider(
            value: 0.5,
            height: 40,
            horizontalPadding: 20,
            trackHeight: 4,
            thumbSize: const Size(20, 20),
            onChanged: values.add,
            activeTrack: (_) => _solidProjection(const Color(0xFF0000FF)),
            inactiveTrack: (_) => _solidProjection(const Color(0xFFCCCCCC)),
            thumb: (_) => _solidProjection(const Color(0xFF000000)),
          ),
          width: 30,
        ),
      );

      final rect = tester.getRect(find.byType(ProjectedSlider));
      await tester.tapAt(rect.center);
      await tester.dragFrom(rect.center, const Offset(10, 0));
      await tester.pump();

      expect(values, isEmpty);
    });

    testWidgets(
      'exposes semantics with 10% clamped increase and decrease steps',
      (WidgetTester tester) async {
        final semantics = tester.ensureSemantics();
        final changes = <double>[];

        await tester.pumpWidget(
          _wrapSlider(
            ProjectedSlider(
              value: 50,
              min: 0,
              max: 200,
              height: 48,
              horizontalPadding: 20,
              trackHeight: 4,
              thumbSize: const Size(20, 20),
              onChanged: changes.add,
              activeTrack: (_) => _solidProjection(const Color(0xFF0000FF)),
              inactiveTrack: (_) => _solidProjection(const Color(0xFFCCCCCC)),
              thumb: (_) => _solidProjection(const Color(0xFF000000)),
            ),
          ),
        );

        final node = tester.getSemantics(find.byType(ProjectedSlider));
        expect(node.value, '25%');
        expect(node.increasedValue, '35%');
        expect(node.decreasedValue, '15%');

        final owner = tester
            .renderObject(find.byType(ProjectedSlider))
            .owner!
            .semanticsOwner!;
        owner.performAction(node.id, SemanticsAction.increase);
        owner.performAction(node.id, SemanticsAction.decrease);
        expect(changes, [70, 30]);

        // Verify clamping at upper and lower bounds.
        changes.clear();
        await tester.pumpWidget(
          _wrapSlider(
            ProjectedSlider(
              value: 195,
              min: 0,
              max: 200,
              height: 48,
              horizontalPadding: 20,
              trackHeight: 4,
              thumbSize: const Size(20, 20),
              onChanged: changes.add,
              activeTrack: (_) => _solidProjection(const Color(0xFF0000FF)),
              inactiveTrack: (_) => _solidProjection(const Color(0xFFCCCCCC)),
              thumb: (_) => _solidProjection(const Color(0xFF000000)),
            ),
          ),
        );

        final maxNode = tester.getSemantics(find.byType(ProjectedSlider));
        expect(maxNode.value, '98%');
        expect(maxNode.increasedValue, '100%');
        owner.performAction(maxNode.id, SemanticsAction.increase);
        expect(changes, [200]);

        changes.clear();
        await tester.pumpWidget(
          _wrapSlider(
            ProjectedSlider(
              value: 5,
              min: 0,
              max: 200,
              height: 48,
              horizontalPadding: 20,
              trackHeight: 4,
              thumbSize: const Size(20, 20),
              onChanged: changes.add,
              activeTrack: (_) => _solidProjection(const Color(0xFF0000FF)),
              inactiveTrack: (_) => _solidProjection(const Color(0xFFCCCCCC)),
              thumb: (_) => _solidProjection(const Color(0xFF000000)),
            ),
          ),
        );

        final minNode = tester.getSemantics(find.byType(ProjectedSlider));
        expect(minNode.value, '3%');
        expect(minNode.decreasedValue, '0%');
        owner.performAction(minNode.id, SemanticsAction.decrease);
        expect(changes, [0]);

        semantics.dispose();
      },
    );
  });
}
