import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_chronos/projected_chronos.dart';

void main() {
  group('chronosThemePack adapter', () {
    test('presets satisfy value equality and cache hits across rebuilds', () {
      final ProjectionMatrixCache cache = ProjectionMatrixCache();
      final TypedProjectedThemePack<ChronosTokens> a = chronosThemePackPreset(
        ChronosTheme.tokyoNight,
      );
      final TypedProjectedThemePack<ChronosTokens> b = chronosThemePackPreset(
        ChronosTheme.tokyoNight,
      );

      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));

      a.resolve<InteractionPhase>(ProjectedSlots.buttonPrimary, cache: cache);
      expect(cache.misses, 1);

      b.resolve<InteractionPhase>(ProjectedSlots.buttonPrimary, cache: cache);
      expect(cache.hits, 1);
      expect(cache.misses, 1);
    });

    testWidgets('drives all pack-agnostic Projected* widgets cleanly', (
      WidgetTester tester,
    ) async {
      bool sw = false;
      bool cb = false;
      String seg = 'a';
      String radio = 'x';
      int taps = 0;

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return ProjectedThemePackScope(
                pack: chronosThemePackPreset(ChronosTheme.lcars),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    ProjectedPanel(
                      title: const Text('TELEMETRY'),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          ProjectedButton(
                            onPressed: () => setState(() => taps++),
                            child: const Text('ENGAGE'),
                          ),
                          const ProjectedBadge(
                            tone: ProjectedTone.success,
                            child: Text('NOMINAL'),
                          ),
                          ProjectedSwitch(
                            value: sw,
                            onChanged: (bool v) => setState(() => sw = v),
                          ),
                          ProjectedCheckbox(
                            value: cb,
                            onChanged: (bool v) => setState(() => cb = v),
                          ),
                          ProjectedRadio<String>(
                            value: 'y',
                            groupValue: radio,
                            onChanged: (String? v) {
                              if (v != null) setState(() => radio = v);
                            },
                          ),
                          ProjectedSegmentedControl<String>(
                            selected: seg,
                            onChanged: (String v) => setState(() => seg = v),
                            segments: const <ProjectedSegment<String>>[
                              ProjectedSegment<String>(
                                value: 'a',
                                label: Text('A'),
                              ),
                              ProjectedSegment<String>(
                                value: 'b',
                                label: Text('B'),
                              ),
                            ],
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

      await tester.tap(find.text('ENGAGE'));
      await tester.tap(find.byType(ProjectedSwitch));
      await tester.tap(find.byType(ProjectedCheckbox));
      await tester.tap(find.byType(ProjectedRadio<String>));
      await tester.tap(find.text('B'));
      await tester.pumpAndSettle();

      expect(taps, 1);
      expect(sw, isTrue);
      expect(cb, isTrue);
      expect(radio, 'y');
      expect(seg, 'b');
    });
  });
}
