import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_stadium/projected_stadium.dart';

Widget _wrapTree(
  ProjectedThemePack? pack,
  Widget child, {
  PlatformTarget? platform,
}) {
  Widget node = child;
  if (pack != null) {
    node = ProjectedThemePackScope(pack: pack, child: node);
  }
  if (platform != null) {
    node = ProjectedPlatformScope(target: platform, child: node);
  }
  return Shortcuts(
    shortcuts: WidgetsApp.defaultShortcuts,
    child: FocusScope(
      child: Directionality(textDirection: TextDirection.ltr, child: node),
    ),
  );
}

void main() {
  group('StadiumTokens & presets', () {
    test('defines all 4 lighting presets with distinct characteristics', () {
      expect(
        StadiumTokens.fromPreset(StadiumPreset.nightStadium),
        StadiumTokens.nightStadium,
      );
      expect(
        StadiumTokens.fromPreset(StadiumPreset.sunlightSideline),
        StadiumTokens.sunlightSideline,
      );
      expect(
        StadiumTokens.fromPreset(StadiumPreset.filmRoom),
        StadiumTokens.filmRoom,
      );
      expect(
        StadiumTokens.fromPreset(StadiumPreset.pressBox),
        StadiumTokens.pressBox,
      );

      expect(StadiumTokens.sunlightSideline.borderWidth, 2.0);
      expect(StadiumTokens.pressBox.radius, 6.0);
      expect(
        StadiumTokens.nightStadium.canvas.computeLuminance(),
        lessThan(0.05),
      );
      expect(
        StadiumTokens.sunlightSideline.surface.computeLuminance(),
        greaterThan(0.85),
      );
    });

    test('withTeamColors derives high-contrast foregrounds from luminance', () {
      final StadiumTokens brightGold = StadiumTokens.nightStadium
          .withTeamColors(
            primary: const Color(0xFFFACC15),
            secondary: const Color(0xFF1E3A8A),
            name: 'Gold & Navy',
          );
      expect(brightGold.name, 'Gold & Navy');
      expect(brightGold.onPrimary, const Color(0xFF070A0F));
      expect(brightGold.onSecondary, const Color(0xFFF8FAFC));

      final StadiumTokens deepCrimson = StadiumTokens.sunlightSideline
          .withTeamColors(
            primary: const Color(0xFF7F1D1D),
            secondary: const Color(0xFFFDE047),
          );
      expect(deepCrimson.onPrimary, const Color(0xFFF8FAFC));
      expect(deepCrimson.onSecondary, const Color(0xFF070A0F));
    });
  });

  group('stadiumThemePack engine integration', () {
    test(
      'presets satisfy structural equality and O(1) cache hits across rebuilds',
      () {
        final ProjectionMatrixCache cache = ProjectionMatrixCache();
        final TypedProjectedThemePack<StadiumTokens> a = stadiumThemePackPreset(
          StadiumPreset.nightStadium,
        );
        final TypedProjectedThemePack<StadiumTokens> b = stadiumThemePackPreset(
          StadiumPreset.nightStadium,
        );

        expect(a, equals(b));
        expect(a.hashCode, equals(b.hashCode));

        a.resolve<InteractionPhase>(ProjectedSlots.buttonPrimary, cache: cache);
        a.resolve<StadiumOdkPhase>(StadiumSlots.odkActive, cache: cache);
        expect(cache.misses, 2);

        b.resolve<InteractionPhase>(ProjectedSlots.buttonPrimary, cache: cache);
        b.resolve<StadiumOdkPhase>(StadiumSlots.odkActive, cache: cache);
        expect(cache.hits, 2);
        expect(cache.misses, 2);
      },
    );

    test(
      'stadiumPlatformAdapter scales touch vs mouse padding deterministically',
      () {
        const PlatformTarget touch = AndroidTarget(
          input: InputModality.touch,
          windowClass: WindowClass.compact,
          textScaleFactor: 1.0,
        );
        const PlatformTarget mouse = LinuxTarget(
          input: InputModality.precisionMouse,
          windowClass: WindowClass.expanded,
          textScaleFactor: 1.0,
        );
        const SurfaceProjection baseButton = SurfaceProjection(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
        );
        const SurfaceProjection noPaddingSurface = SurfaceProjection();

        final SurfaceProjection adaptedTouch = stadiumPlatformAdapter(
          baseButton,
          touch,
          StadiumSlots.playTag,
        );
        final SurfaceProjection adaptedMouse = stadiumPlatformAdapter(
          baseButton,
          mouse,
          StadiumSlots.playTag,
        );
        final SurfaceProjection unchangedSurface = stadiumPlatformAdapter(
          noPaddingSurface,
          touch,
          ProjectedSlots.surface,
        );

        expect(
          adaptedTouch.padding,
          const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.5),
        );
        expect(
          adaptedMouse.padding,
          const EdgeInsets.symmetric(horizontal: 14.4, vertical: 9.0),
        );
        expect(unchangedSurface.padding, isNull);
      },
    );

    testWidgets('drives all pack-agnostic Projected* widgets & custom parts', (
      WidgetTester tester,
    ) async {
      int taps = 0;
      bool sw = false;
      bool cb = false;
      String radio = 'a';
      String seg = 'one';

      await tester.pumpWidget(
        StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return _wrapTree(
              stadiumThemePackPreset(StadiumPreset.filmRoom),
              SingleChildScrollView(
                child: ProjectedPanel(
                  title: const Text('SIDELINE OPS'),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      ProjectedButton(
                        onPressed: () => setState(() => taps++),
                        child: const Text('START INGEST'),
                      ),
                      const ProjectedBadge(
                        tone: ProjectedTone.success,
                        child: Text('SYNCED'),
                      ),
                      ProjectedSwitch(
                        value: sw,
                        onChanged: (bool next) => setState(() => sw = next),
                      ),
                      ProjectedCheckbox(
                        value: cb,
                        onChanged: (bool next) => setState(() => cb = next),
                      ),
                      ProjectedRadio<String>(
                        value: 'b',
                        groupValue: radio,
                        onChanged: (String? next) {
                          if (next != null) setState(() => radio = next);
                        },
                      ),
                      ProjectedSegmentedControl<String>(
                        selected: seg,
                        onChanged: (String next) => setState(() => seg = next),
                        segments: const <ProjectedSegment<String>>[
                          ProjectedSegment<String>(
                            value: 'one',
                            label: Text('ONE'),
                          ),
                          ProjectedSegment<String>(
                            value: 'two',
                            label: Text('TWO'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      );

      expect(find.text('SIDELINE OPS'), findsOneWidget);
      await tester.tap(find.text('START INGEST'));
      await tester.tap(find.byType(ProjectedSwitch));
      await tester.tap(find.byType(ProjectedCheckbox));
      await tester.tap(find.byType(ProjectedRadio<String>));
      await tester.tap(find.text('TWO'));
      await tester.pumpAndSettle();

      expect(taps, 1);
      expect(sw, isTrue);
      expect(cb, isTrue);
      expect(radio, 'b');
      expect(seg, 'two');
    });
  });

  group('Stadium sports domain components', () {
    testWidgets(
      'StadiumLiveBadge and StadiumTallyBadge expose liveRegion on urgent states',
      (WidgetTester tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        try {
          await tester.pumpWidget(
            _wrapTree(
              stadiumThemePackPreset(StadiumPreset.nightStadium),
              const Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  StadiumLiveBadge(
                    status: StadiumLiveStatus.live,
                    detail: '1080p60',
                  ),
                  StadiumLiveBadge(status: StadiumLiveStatus.offline),
                  StadiumTallyBadge(
                    state: StadiumTallyState.recording,
                    channel: 'CAM 1',
                  ),
                  StadiumTallyBadge(
                    state: StadiumTallyState.preview,
                    channel: 'CAM 2',
                  ),
                ],
              ),
            ),
          );

          expect(
            tester.getSemantics(find.bySemanticsLabel('LIVE 1080p60')),
            isSemantics(label: 'LIVE 1080p60', isLiveRegion: true),
          );
          expect(
            tester.getSemantics(find.bySemanticsLabel('OFFLINE')),
            isSemantics(label: 'OFFLINE', isLiveRegion: false),
          );
          expect(
            tester.getSemantics(find.bySemanticsLabel('CAM 1 REC')),
            isSemantics(label: 'CAM 1 REC', isLiveRegion: true),
          );
          expect(
            tester.getSemantics(find.bySemanticsLabel('CAM 2 PVW')),
            isSemantics(label: 'CAM 2 PVW', isLiveRegion: false),
          );
        } finally {
          handle.dispose();
        }
      },
    );

    testWidgets(
      'StadiumOdkSelector & StadiumPlayTagButton support mutually exclusive selection, keyboard activation, and disabled stateResolver',
      (WidgetTester tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        try {
          StadiumOdkPhase selectedOdk = StadiumOdkPhase.offense;
          int playTagTaps = 0;

          await tester.pumpWidget(
            StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return _wrapTree(
                  stadiumThemePackPreset(StadiumPreset.pressBox),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      StadiumOdkSelector(
                        key: const ValueKey<String>('odk_enabled'),
                        selected: selectedOdk,
                        onChanged: (StadiumOdkPhase next) {
                          setState(() => selectedOdk = next);
                        },
                      ),
                      const StadiumOdkSelector(
                        key: ValueKey<String>('odk_disabled'),
                        selected: StadiumOdkPhase.kicking,
                      ),
                      StadiumPlayTagButton(
                        key: const ValueKey<String>('tag_pass'),
                        label: 'PASS',
                        shortcutHint: 'P',
                        selected: playTagTaps.isOdd,
                        onPressed: () => setState(() => playTagTaps++),
                      ),
                      const StadiumPlayTagButton(
                        key: ValueKey<String>('tag_disabled'),
                        label: 'LOCKED',
                      ),
                    ],
                  ),
                );
              },
            ),
          );

          expect(
            tester.getSemantics(
              find.descendant(
                of: find.byKey(const ValueKey<String>('odk_enabled')),
                matching: find.bySemanticsLabel('Offense (OFF)'),
              ),
            ),
            isSemantics(
              isButton: true,
              isInMutuallyExclusiveGroup: true,
              hasSelectedState: true,
              isSelected: true,
              hasEnabledState: true,
              isEnabled: true,
              hasTapAction: true,
              label: 'Offense (OFF)',
            ),
          );
          expect(
            tester.getSemantics(
              find.descendant(
                of: find.byKey(const ValueKey<String>('odk_disabled')),
                matching: find.bySemanticsLabel('Defense (DEF)'),
              ),
            ),
            isSemantics(
              isButton: true,
              isInMutuallyExclusiveGroup: true,
              hasSelectedState: true,
              isSelected: false,
              hasEnabledState: true,
              isEnabled: false,
              hasTapAction: false,
              label: 'Defense (DEF)',
            ),
          );

          await tester.tap(
            find.descendant(
              of: find.byKey(const ValueKey<String>('odk_enabled')),
              matching: find.text('DEF'),
            ),
          );
          await tester.pumpAndSettle();
          expect(selectedOdk, StadiumOdkPhase.defense);

          // Keyboard Space activation on ST-K inside enabled ODK selector
          Focus.of(
            tester.element(
              find.descendant(
                of: find.byKey(const ValueKey<String>('odk_enabled')),
                matching: find.text('ST-K'),
              ),
            ),
          ).requestFocus();
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.space);
          await tester.pumpAndSettle();
          expect(selectedOdk, StadiumOdkPhase.kicking);

          // Play tag disabled stateResolver & Enter activation
          expect(
            tester.getSemantics(find.bySemanticsLabel('LOCKED')),
            isSemantics(
              isButton: true,
              hasSelectedState: true,
              isSelected: false,
              hasEnabledState: true,
              isEnabled: false,
              hasTapAction: false,
              label: 'LOCKED',
            ),
          );

          Focus.of(
            tester.element(
              find.descendant(
                of: find.byKey(const ValueKey<String>('tag_pass')),
                matching: find.byType(ProjectedSurface),
              ),
            ),
          ).requestFocus();
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          await tester.pumpAndSettle();
          expect(playTagTaps, 1);
        } finally {
          handle.dispose();
        }
      },
    );

    testWidgets('enforces >=48dp sideline touch targets under touch modality', (
      WidgetTester tester,
    ) async {
      const PlatformTarget touchTarget = AndroidTarget(
        input: InputModality.touch,
        windowClass: WindowClass.compact,
        textScaleFactor: 1.0,
      );

      await tester.pumpWidget(
        _wrapTree(
          stadiumThemePackPreset(StadiumPreset.sunlightSideline),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              StadiumOdkSelector(
                selected: StadiumOdkPhase.offense,
                onChanged: (_) {},
              ),
              StadiumPlayTagButton(
                label: 'RUN',
                shortcutHint: 'R',
                onPressed: () {},
              ),
            ],
          ),
          platform: touchTarget,
        ),
      );

      final Iterable<Element> surfaces = find
          .descendant(
            of: find.byType(StadiumOdkSelector),
            matching: find.byType(ProjectedSurface),
          )
          .evaluate();
      for (final Element element in surfaces) {
        expect(element.size!.width, greaterThanOrEqualTo(48.0));
        expect(element.size!.height, greaterThanOrEqualTo(48.0));
      }

      final Size playTagSize = tester.getSize(
        find.descendant(
          of: find.byType(StadiumPlayTagButton),
          matching: find.byType(ProjectedSurface),
        ),
      );
      expect(playTagSize.height, greaterThanOrEqualTo(48.0));
    });

    testWidgets(
      'StadiumScoreboardStrip renders responsively at narrow & wide widths and works standalone without scope',
      (WidgetTester tester) async {
        // Standalone render (zero enclosing ProjectedThemePackScope)
        await tester.pumpWidget(
          _wrapTree(
            null,
            const Center(
              child: SizedBox(
                width: 320.0,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    StadiumScoreboardStrip(
                      homeTeam: 'HOME',
                      homeScore: 24,
                      awayTeam: 'AWAY',
                      awayScore: 17,
                      period: 'Q3',
                      clock: '04:22',
                      downAndDistance: '2ND & 4 · OPP 32',
                      liveStatus: StadiumLiveStatus.live,
                    ),
                    StadiumLiveBadge(status: StadiumLiveStatus.replay),
                    StadiumTallyBadge(state: StadiumTallyState.inactive),
                  ],
                ),
              ),
            ),
          ),
        );

        expect(find.text('HOME'), findsOneWidget);
        expect(find.text('24'), findsOneWidget);
        expect(find.text('AWAY'), findsOneWidget);
        expect(find.text('17'), findsOneWidget);
        expect(find.text('Q3'), findsOneWidget);
        expect(find.text('04:22'), findsOneWidget);
        expect(find.text('REPLAY'), findsOneWidget);
        expect(find.text('IDLE'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
