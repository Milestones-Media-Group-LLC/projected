import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_cupertino/projected_cupertino.dart';

const CupertinoTokens _testCupertino = CupertinoTokens(
  primary: Color(0xFF007AFF),
  onPrimary: Color(0xFFFFFFFF),
  background: Color(0xFFFFFFFF),
  onBackground: Color(0xFF000000),
);

void main() {
  group('cupertinoThemePack adapter', () {
    test('equals equivalent packs and hits ProjectionMatrixCache', () {
      final ProjectionMatrixCache cache = ProjectionMatrixCache();
      final TypedProjectedThemePack<CupertinoTokens> a = cupertinoThemePack(
        _testCupertino,
      );
      final TypedProjectedThemePack<CupertinoTokens> b = cupertinoThemePack(
        _testCupertino,
      );

      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));

      a.resolve<InteractionPhase>(ProjectedSlots.buttonPrimary, cache: cache);
      b.resolve<InteractionPhase>(ProjectedSlots.buttonPrimary, cache: cache);

      expect(cache.misses, 1);
      expect(cache.hits, 1);
    });

    testWidgets(
      'renders pack-agnostic controls and iOS 51x31 switch part cleanly',
      (WidgetTester tester) async {
        bool toggled = false;
        String seg = 'first';

        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return ProjectedThemePackScope(
                  pack: cupertinoThemePack(_testCupertino),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      ProjectedPanel.card(
                        title: const Text('Cupertino Sheet'),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            const ProjectedBadge(
                              tone: ProjectedTone.info,
                              child: Text('HIG'),
                            ),
                            ProjectedSwitch(
                              value: toggled,
                              onChanged: (bool next) =>
                                  setState(() => toggled = next),
                            ),
                            ProjectedSegmentedControl<String>(
                              selected: seg,
                              onChanged: (String next) =>
                                  setState(() => seg = next),
                              segments: const <ProjectedSegment<String>>[
                                ProjectedSegment<String>(
                                  value: 'first',
                                  label: Text('First'),
                                ),
                                ProjectedSegment<String>(
                                  value: 'second',
                                  label: Text('Second'),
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

        final Size switchSize = tester.getSize(find.byType(ProjectedSwitch));
        expect(switchSize.width, 51);
        expect(switchSize.height, 31);

        await tester.tap(find.byType(ProjectedSwitch));
        await tester.tap(find.text('Second'));
        await tester.pumpAndSettle();

        expect(toggled, isTrue);
        expect(seg, 'second');
      },
    );
  });
}
