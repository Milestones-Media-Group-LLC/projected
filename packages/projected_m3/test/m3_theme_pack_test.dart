import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_m3/projected_m3.dart';

const M3ColorScheme _testScheme = M3ColorScheme(
  primary: Color(0xFF6750A4),
  onPrimary: Color(0xFFFFFFFF),
  secondaryContainer: Color(0xFFE8DEF8),
  onSecondaryContainer: Color(0xFF1D192B),
  outline: Color(0xFF79747E),
  surface: Color(0xFFFEF7FF),
  onSurface: Color(0xFF1D1B20),
);

void main() {
  group('m3ThemePack adapter', () {
    test('equals equivalent packs and hits ProjectionMatrixCache', () {
      final ProjectionMatrixCache cache = ProjectionMatrixCache();
      final TypedProjectedThemePack<M3ColorScheme> a = m3ThemePack(_testScheme);
      final TypedProjectedThemePack<M3ColorScheme> b = m3ThemePack(_testScheme);

      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));

      a.resolve<InteractionPhase>(ProjectedSlots.buttonPrimary, cache: cache);
      b.resolve<InteractionPhase>(ProjectedSlots.buttonPrimary, cache: cache);

      expect(cache.misses, 1);
      expect(cache.hits, 1);
    });

    testWidgets('renders pack-agnostic controls and M3 switch part cleanly', (
      WidgetTester tester,
    ) async {
      bool toggled = false;
      int taps = 0;

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return ProjectedThemePackScope(
                pack: m3ThemePack(_testScheme),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    ProjectedPanel.card(
                      title: const Text('M3 Card'),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          ProjectedButton(
                            onPressed: () => setState(() => taps++),
                            child: const Text('CONFIRM'),
                          ),
                          ProjectedButton.danger(
                            onPressed: () => setState(() => taps++),
                            child: const Text('DELETE'),
                          ),
                          const ProjectedBadge(
                            tone: ProjectedTone.accent,
                            child: Text('M3'),
                          ),
                          ProjectedSwitch(
                            value: toggled,
                            onChanged: (bool next) =>
                                setState(() => toggled = next),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );

      final Size unselectedSwitchSize = tester.getSize(
        find.byType(ProjectedSwitch),
      );
      expect(unselectedSwitchSize.width, 56);
      expect(unselectedSwitchSize.height, 36);

      await tester.tap(find.text('CONFIRM'));
      await tester.tap(find.text('DELETE'));
      await tester.tap(find.byType(ProjectedSwitch));
      await tester.pumpAndSettle();

      final Size selectedSwitchSize = tester.getSize(
        find.byType(ProjectedSwitch),
      );
      expect(selectedSwitchSize.width, 56);
      expect(selectedSwitchSize.height, 36);
      expect(taps, 2);
      expect(toggled, isTrue);
    });
  });
}
