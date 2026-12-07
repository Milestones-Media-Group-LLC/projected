import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_chronos/projected_chronos.dart';

Widget _wrapChronos(
  Widget child, {
  ChronosTheme? preset,
  PlatformTarget? platformTarget,
}) {
  Widget inner = Directionality(
    textDirection: TextDirection.ltr,
    child: Center(child: child),
  );
  if (preset != null) {
    inner = ChronosThemeScope.preset(theme: preset, child: inner);
  }
  if (platformTarget != null) {
    inner = ProjectedPlatformScope(target: platformTarget, child: inner);
  }
  return Shortcuts(shortcuts: WidgetsApp.defaultShortcuts, child: inner);
}

void main() {
  setUp(() {
    ChronosProjectionMatrix.clearCache();
    ChronosBadge.clearCache();
  });

  group('ChronosThemeScope', () {
    testWidgets(
      'provides ambient tokens to existing Chronos controls and LcarsScaffold and falls back to lcars',
      (WidgetTester tester) async {
        ChronosTokens? fallbackResolved;
        ChronosTokens? presetResolved;

        await tester.pumpWidget(
          _wrapChronos(
            Builder(
              builder: (BuildContext context) {
                fallbackResolved = ChronosThemeScope.of(context);
                return const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    ChronosSwitch(value: true, onChanged: null),
                    ChronosCheckbox(value: true, onChanged: null),
                    ChronosRadio<int>(value: 1, groupValue: 1, onChanged: null),
                    SizedBox(width: 180, child: ChronosSlider(value: 0.5)),
                    SizedBox(width: 180, child: ChronosTextField()),
                  ],
                );
              },
            ),
          ),
        );
        expect(fallbackResolved, equals(ChronosTokens.lcars));

        await tester.pumpWidget(
          _wrapChronos(
            preset: ChronosTheme.tokyoNight,
            Builder(
              builder: (BuildContext context) {
                presetResolved = ChronosThemeScope.of(context);
                return const SizedBox(
                  width: 360,
                  height: 240,
                  child: LcarsScaffold(
                    telemetryHeader: 'TOKYO LINK',
                    navigationRail: ChronosButton(child: Text('NAV')),
                    body: ChronosSwitch(value: true, onChanged: null),
                  ),
                );
              },
            ),
          ),
        );
        expect(presetResolved, equals(ChronosTokens.tokyoNight));
        expect(find.text('TOKYO LINK'), findsOneWidget);
      },
    );
  });

  group('ChronosButton', () {
    testWidgets(
      'supports variants, selected state, minSize, keyboard activation, Semantics, and ProjectedPlatformScope',
      (WidgetTester tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        try {
          int taps = 0;

          await tester.pumpWidget(
            _wrapChronos(
              preset: ChronosTheme.phosphor84,
              platformTarget: const AndroidTarget(
                input: InputModality.touch,
                windowClass: WindowClass.compact,
                textScaleFactor: 1.0,
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  ChronosButton(
                    key: const ValueKey<String>('tactile'),
                    minSize: const Size(48, 48),
                    selected: true,
                    semanticLabel: 'Lock feed',
                    onPressed: () => taps++,
                    child: const Text('LOCK'),
                  ),
                  ChronosButton.filled(
                    key: const ValueKey<String>('filled'),
                    onPressed: () => taps++,
                    child: const Text('FILL'),
                  ),
                  ChronosButton.outlined(
                    key: const ValueKey<String>('outlined'),
                    onPressed: () => taps++,
                    child: const Text('OUTLINE'),
                  ),
                  ChronosButton.ghost(
                    key: const ValueKey<String>('ghost'),
                    onPressed: () => taps++,
                    child: const Text('GHOST'),
                  ),
                  ChronosButton.danger(
                    key: const ValueKey<String>('danger'),
                    onPressed: () => taps++,
                    child: const Text('ABORT'),
                  ),
                  const ChronosButton(
                    key: ValueKey<String>('disabled'),
                    child: Text('OFFLINE'),
                  ),
                ],
              ),
            ),
          );

          final Size tactileSize = tester.getSize(
            find.byKey(const ValueKey<String>('tactile')),
          );
          expect(tactileSize.width, greaterThanOrEqualTo(48.0));
          expect(tactileSize.height, greaterThanOrEqualTo(48.0));

          expect(
            tester.getSemantics(find.byKey(const ValueKey<String>('tactile'))),
            isSemantics(
              isButton: true,
              hasSelectedState: true,
              isSelected: true,
              hasEnabledState: true,
              isEnabled: true,
              hasTapAction: true,
              label: 'Lock feed\nLOCK',
            ),
          );
          expect(
            tester.getSemantics(find.byKey(const ValueKey<String>('disabled'))),
            isSemantics(
              isButton: true,
              hasEnabledState: true,
              isEnabled: false,
              hasTapAction: false,
              label: 'OFFLINE',
            ),
          );

          await tester.tap(find.byKey(const ValueKey<String>('filled')));
          await tester.tap(find.byKey(const ValueKey<String>('danger')));
          await tester.tap(find.byKey(const ValueKey<String>('ghost')));
          await tester.pumpAndSettle();
          expect(taps, 3);

          // Disabled tap does not fire.
          await tester.tap(find.byKey(const ValueKey<String>('disabled')));
          await tester.pumpAndSettle();
          expect(taps, 3);

          // Keyboard Enter & Space activation.
          Focus.of(
            tester.element(
              find.descendant(
                of: find.byKey(const ValueKey<String>('tactile')),
                matching: find.byType(ProjectedSurface),
              ),
            ),
          ).requestFocus();
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.space);
          await tester.pump();
          expect(taps, 5);
        } finally {
          handle.dispose();
        }
      },
    );
  });

  group('ChronosIconButton', () {
    testWidgets(
      'supports tap, Space activation, minSize, selected, and danger',
      (WidgetTester tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        try {
          int taps = 0;

          await tester.pumpWidget(
            _wrapChronos(
              preset: ChronosTheme.tokyoNight,
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  ChronosIconButton(
                    key: const ValueKey<String>('icon_std'),
                    minSize: const Size(48, 48),
                    selected: true,
                    semanticLabel: 'Arm camera',
                    onPressed: () => taps++,
                    icon: const SizedBox(width: 14, height: 14),
                  ),
                  ChronosIconButton(
                    key: const ValueKey<String>('icon_danger'),
                    danger: true,
                    semanticLabel: 'Purge feed',
                    onPressed: () => taps++,
                    icon: const SizedBox(width: 14, height: 14),
                  ),
                ],
              ),
            ),
          );

          final Size iconSize = tester.getSize(
            find.byKey(const ValueKey<String>('icon_std')),
          );
          expect(iconSize, equals(const Size(48, 48)));
          expect(
            tester.getSemantics(find.byKey(const ValueKey<String>('icon_std'))),
            isSemantics(
              isButton: true,
              hasSelectedState: true,
              isSelected: true,
              hasEnabledState: true,
              isEnabled: true,
              hasTapAction: true,
              label: 'Arm camera',
            ),
          );

          await tester.tap(find.byKey(const ValueKey<String>('icon_danger')));
          await tester.pump();
          expect(taps, 1);

          Focus.of(
            tester.element(
              find.descendant(
                of: find.byKey(const ValueKey<String>('icon_std')),
                matching: find.byType(ProjectedSurface),
              ),
            ),
          ).requestFocus();
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.space);
          await tester.pump();
          expect(taps, 2);
        } finally {
          handle.dispose();
        }
      },
    );
  });

  group('ChronosPanel', () {
    testWidgets(
      'renders standard bracket panel and card variant with optional header and platform adaptation',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          _wrapChronos(
            preset: ChronosTheme.catppuccin,
            platformTarget: const LinuxTarget(
              input: InputModality.precisionMouse,
              windowClass: WindowClass.expanded,
              textScaleFactor: 1.0,
            ),
            const Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                ChronosPanel(child: Text('RAW READOUT')),
                SizedBox(height: 12),
                ChronosPanel.card(
                  header: Text('HEADER'),
                  child: Text('CARD BODY'),
                ),
              ],
            ),
          ),
        );

        expect(find.text('RAW READOUT'), findsOneWidget);
        expect(find.text('HEADER'), findsOneWidget);
        expect(find.text('CARD BODY'), findsOneWidget);

        final Iterable<AnimatedContainer> containers = tester
            .widgetList<AnimatedContainer>(find.byType(AnimatedContainer));
        expect(containers.length, 2);
      },
    );
  });

  group('ChronosBadge', () {
    testWidgets(
      'renders all 6 tones, exposes Semantics, and reuses generic CachedProjectionMatrix',
      (WidgetTester tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        try {
          await tester.pumpWidget(
            _wrapChronos(
              preset: ChronosTheme.solarized,
              const Wrap(
                spacing: 8,
                children: <Widget>[
                  ChronosBadge(label: 'NEUTRAL'),
                  ChronosBadge(label: 'ACCENT', tone: ChronosBadgeTone.accent),
                  ChronosBadge(label: 'INFO', tone: ChronosBadgeTone.info),
                  ChronosBadge(
                    label: 'LIVE',
                    tone: ChronosBadgeTone.success,
                    showIndicatorDot: true,
                    semanticLabel: 'Edge connection live',
                  ),
                  ChronosBadge(
                    label: 'WARNING',
                    tone: ChronosBadgeTone.warning,
                  ),
                  ChronosBadge(label: 'DANGER', tone: ChronosBadgeTone.danger),
                ],
              ),
            ),
          );

          expect(find.text('NEUTRAL'), findsOneWidget);
          expect(find.text('LIVE'), findsOneWidget);
          expect(ChronosBadge.cacheLength, 1);
          expect(ChronosBadge.cacheMisses, 1);
          expect(ChronosBadge.cacheHits, 5);

          expect(
            tester.getSemantics(find.bySemanticsLabel('Edge connection live')),
            isSemantics(label: 'Edge connection live'),
          );
        } finally {
          handle.dispose();
        }
      },
    );
  });

  group('ChronosSegmentedControl', () {
    testWidgets(
      'selects segments on tap/Space, exposes mutually exclusive Semantics, and disables cleanly',
      (WidgetTester tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        try {
          String current = 'offense';

          await tester.pumpWidget(
            _wrapChronos(
              preset: ChronosTheme.lcars,
              StatefulBuilder(
                builder: (BuildContext context, StateSetter setState) {
                  return ChronosSegmentedControl<String>(
                    semanticLabel: 'ODKR Phase',
                    selected: current,
                    onChanged: (String next) => setState(() => current = next),
                    segments: const <ChronosSegment<String>>[
                      ChronosSegment<String>(
                        value: 'offense',
                        label: Text('OFF'),
                        semanticLabel: 'Offense',
                      ),
                      ChronosSegment<String>(
                        value: 'defense',
                        label: Text('DEF'),
                        semanticLabel: 'Defense',
                      ),
                    ],
                  );
                },
              ),
            ),
          );

          expect(
            tester.getSemantics(find.bySemanticsLabel('Offense')),
            isSemantics(
              isButton: true,
              isInMutuallyExclusiveGroup: true,
              hasSelectedState: true,
              isSelected: true,
              hasEnabledState: true,
              isEnabled: true,
              hasTapAction: true,
              label: 'Offense',
            ),
          );
          expect(
            tester.getSemantics(find.bySemanticsLabel('Defense')),
            isSemantics(
              isButton: true,
              isInMutuallyExclusiveGroup: true,
              hasSelectedState: true,
              isSelected: false,
              hasEnabledState: true,
              isEnabled: true,
              hasTapAction: true,
              label: 'Defense',
            ),
          );

          await tester.tap(find.text('DEF'));
          await tester.pumpAndSettle();
          expect(current, 'defense');

          // Keyboard Space activates focused unselected segment.
          Focus.of(tester.element(find.text('OFF'))).requestFocus();
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.space);
          await tester.pumpAndSettle();
          expect(current, 'offense');

          // Disabled mode exposes disabled Semantics and ignores taps.
          await tester.pumpWidget(
            _wrapChronos(
              preset: ChronosTheme.lcars,
              ChronosSegmentedControl<String>(
                selected: current,
                onChanged: null,
                segments: const <ChronosSegment<String>>[
                  ChronosSegment<String>(value: 'offense', label: Text('OFF')),
                  ChronosSegment<String>(value: 'defense', label: Text('DEF')),
                ],
              ),
            ),
          );
          expect(
            tester.getSemantics(find.text('OFF')),
            isSemantics(
              isButton: true,
              isInMutuallyExclusiveGroup: true,
              hasSelectedState: true,
              isSelected: true,
              hasEnabledState: true,
              isEnabled: false,
              hasTapAction: false,
              label: 'OFF',
            ),
          );
          await tester.tap(find.text('DEF'));
          await tester.pumpAndSettle();
          expect(current, 'offense');
        } finally {
          handle.dispose();
        }
      },
    );
  });

  group('ChronosProgress', () {
    testWidgets(
      'renders determinate Semantics, advances indeterminate frame, and stops under disableAnimations',
      (WidgetTester tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        try {
          await tester.pumpWidget(
            _wrapChronos(
              const Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  SizedBox(
                    width: 160,
                    child: ChronosProgress.linear(
                      value: 0.65,
                      semanticLabel: 'Upload',
                    ),
                  ),
                  SizedBox(height: 12),
                  ChronosProgress.circular(value: 0.25, semanticLabel: 'Sync'),
                ],
              ),
            ),
          );

          expect(
            tester.getSemantics(find.bySemanticsLabel('Upload')),
            isSemantics(label: 'Upload', value: '65%'),
          );
          expect(
            tester.getSemantics(find.bySemanticsLabel('Sync')),
            isSemantics(label: 'Sync', value: '25%'),
          );

          // Indeterminate animation ticks without exceptions.
          await tester.pumpWidget(
            _wrapChronos(
              const SizedBox(
                width: 160,
                child: ChronosProgress.linear(semanticLabel: 'Busy'),
              ),
            ),
          );
          await tester.pump(const Duration(milliseconds: 300));
          expect(find.byType(ChronosProgress), findsOneWidget);

          // Reduced motion stops the repeat ticker so pumpAndSettle finishes cleanly.
          await tester.pumpWidget(
            MediaQuery(
              data: const MediaQueryData(disableAnimations: true),
              child: _wrapChronos(
                const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    SizedBox(width: 160, child: ChronosProgress.linear()),
                    ChronosProgress.circular(),
                  ],
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(find.byType(ChronosProgress), findsNWidgets(2));
        } finally {
          handle.dispose();
        }
      },
    );
  });
}
