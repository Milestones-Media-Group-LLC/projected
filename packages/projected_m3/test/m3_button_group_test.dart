import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projected/projected.dart';
import 'package:projected_m3/projected_m3.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      home: Scaffold(body: Center(child: child)),
    );
  }

  testWidgets('M3ButtonGroup switches single selection on tap', (tester) async {
    Set<String> selected = {'day'};

    await tester.pumpWidget(
      wrap(
        StatefulBuilder(
          builder: (context, setState) {
            return M3ButtonGroup<String>(
              selected: selected,
              onSelectionChanged: (next) => setState(() => selected = next),
              items: const [
                M3ButtonGroupItem(value: 'day', label: Text('Day')),
                M3ButtonGroupItem(value: 'week', label: Text('Week')),
                M3ButtonGroupItem(value: 'month', label: Text('Month')),
              ],
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Week'));
    await tester.pumpAndSettle();
    expect(selected, {'week'});

    // Tapping already-selected item keeps it when emptySelectionAllowed is false
    await tester.tap(find.text('Week'));
    await tester.pumpAndSettle();
    expect(selected, {'week'});
  });

  testWidgets('M3ButtonGroup supports multiSelectionEnabled', (tester) async {
    Set<String> selected = {'bold'};

    await tester.pumpWidget(
      wrap(
        StatefulBuilder(
          builder: (context, setState) {
            return M3ButtonGroup<String>(
              selected: selected,
              multiSelectionEnabled: true,
              emptySelectionAllowed: true,
              onSelectionChanged: (next) => setState(() => selected = next),
              items: const [
                M3ButtonGroupItem(value: 'bold', label: Text('B')),
                M3ButtonGroupItem(value: 'italic', label: Text('I')),
              ],
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('I'));
    await tester.pumpAndSettle();
    expect(selected, {'bold', 'italic'});

    await tester.tap(find.text('B'));
    await tester.pumpAndSettle();
    expect(selected, {'italic'});
  });

  testWidgets('M3ButtonGroup resolves disabled state in stateResolver', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const M3ButtonGroup<String>(
          selected: {'a'},
          onSelectionChanged: null,
          items: [
            M3ButtonGroupItem(value: 'a', label: Text('A')),
            M3ButtonGroupItem(value: 'b', label: Text('B')),
          ],
        ),
      ),
    );

    final boundary = tester
        .widgetList<InteractiveBoundary<InteractionPhase, StandardIntent>>(
          find.byType(InteractiveBoundary<InteractionPhase, StandardIntent>),
        )
        .first;
    expect(boundary.stateResolver(<WidgetState>{}), InteractionPhase.disabled);
  });
}
