import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

enum _AlertState implements ProjectedStateInterface {
  nominal('nominal'),
  elevated('elevated'),
  critical('critical');

  @override
  final String stateName;

  @override
  bool get isInteractive => false;

  const _AlertState(this.stateName);
}

const ProjectedSlot<_AlertState> _alertSlot = ProjectedSlot<_AlertState>(
  'custom.alert',
  defaultStates: _AlertState.values,
);

const ProjectedSlot<InteractionPhase> _onlyBaseSlot =
    ProjectedSlot<InteractionPhase>(
      'custom.base_only',
      defaultStates: InteractionPhase.values,
    );

@immutable
class _PackATokens {
  final Color primary;
  final Color surface;
  final Color foreground;
  final double radius;

  const _PackATokens({
    required this.primary,
    required this.surface,
    required this.foreground,
    this.radius = 6.0,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is _PackATokens &&
        other.primary == primary &&
        other.surface == surface &&
        other.foreground == foreground &&
        other.radius == radius;
  }

  @override
  int get hashCode => Object.hash(primary, surface, foreground, radius);
}

@immutable
class _PackBTokens {
  final Color accent;
  final Color ink;

  const _PackBTokens({required this.accent, required this.ink});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is _PackBTokens && other.accent == accent && other.ink == ink;
  }

  @override
  int get hashCode => Object.hash(accent, ink);
}

@immutable
class _DensityExt extends ProjectedPackExtension {
  final String mode;

  const _DensityExt(this.mode);

  @override
  bool operator ==(Object other) => other is _DensityExt && other.mode == mode;

  @override
  int get hashCode => mode.hashCode;
}

@immutable
class _OtherExt extends ProjectedPackExtension {
  final int columns;

  const _OtherExt(this.columns);

  @override
  bool operator ==(Object other) =>
      other is _OtherExt && other.columns == columns;

  @override
  int get hashCode => columns.hashCode;
}

SurfaceProjection _projectAButton(_PackATokens tokens, InteractionPhase phase) {
  final Color bg = phase == InteractionPhase.pressed
      ? tokens.foreground
      : tokens.primary;
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(tokens.radius),
    ),
    contentColor: tokens.surface,
    textStyle: TextStyle(color: tokens.surface, fontWeight: FontWeight.w700),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
  );
}

SurfaceProjection _projectAButtonSecondary(
  _PackATokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.primary),
    ),
    contentColor: tokens.primary,
    textStyle: TextStyle(color: tokens.primary, fontWeight: FontWeight.w600),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
  );
}

SurfaceProjection _projectAButtonDanger(
  _PackATokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: const Color(0xFFD92D20),
      borderRadius: BorderRadius.circular(tokens.radius),
    ),
    contentColor: const Color(0xFFFFFFFF),
    textStyle: const TextStyle(color: Color(0xFFFFFFFF)),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
  );
}

SurfaceProjection _projectASurface(
  _PackATokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface,
      borderRadius: BorderRadius.circular(tokens.radius),
      border: Border.all(color: tokens.foreground),
    ),
    contentColor: tokens.foreground,
    textStyle: TextStyle(color: tokens.foreground),
    padding: const EdgeInsets.all(12),
  );
}

SurfaceProjection _projectABadge(_PackATokens tokens, ProjectedTone tone) {
  final Color color = tone == ProjectedTone.danger
      ? const Color(0xFFD92D20)
      : tokens.primary;
  return SurfaceProjection(
    decoration: BoxDecoration(color: color),
    contentColor: tokens.surface,
    textStyle: TextStyle(color: tokens.surface),
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
  );
}

SurfaceProjection _projectASwitchTrack(
  _PackATokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.primary,
      borderRadius: BorderRadius.circular(4),
    ),
  );
}

SurfaceProjection _projectASwitchThumb(
  _PackATokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(decoration: BoxDecoration(color: tokens.surface));
}

SurfaceProjection _projectACheckbox(
  _PackATokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.primary,
      border: Border.all(color: tokens.foreground),
    ),
    contentColor: tokens.surface,
  );
}

SurfaceProjection _projectARadio(_PackATokens tokens, InteractionPhase phase) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.surface,
      border: Border.all(color: tokens.primary),
    ),
    contentColor: tokens.primary,
  );
}

SurfaceProjection _projectAAlert(_PackATokens tokens, _AlertState state) {
  final Color bg = switch (state) {
    _AlertState.nominal => const Color(0xFF12B76A),
    _AlertState.elevated => const Color(0xFFF79009),
    _AlertState.critical => const Color(0xFFF04438),
  };
  return SurfaceProjection(
    decoration: BoxDecoration(color: bg),
    contentColor: tokens.surface,
    padding: const EdgeInsets.all(10),
  );
}

SurfaceProjection _projectBButton(_PackBTokens tokens, InteractionPhase phase) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.accent,
      borderRadius: BorderRadius.circular(18),
    ),
    contentColor: tokens.ink,
    textStyle: TextStyle(color: tokens.ink),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
  );
}

SurfaceProjection _projectBBaseOnly(
  _PackBTokens tokens,
  InteractionPhase phase,
) {
  return SurfaceProjection(
    decoration: BoxDecoration(color: tokens.ink),
    contentColor: tokens.accent,
  );
}

TypedProjectedThemePack<_PackATokens> _buildPackA({
  _PackATokens tokens = const _PackATokens(
    primary: Color(0xFF2563EB),
    surface: Color(0xFFFFFFFF),
    foreground: Color(0xFF111827),
  ),
  ProjectedMotionPolicy motion = const ProjectedMotionPolicy(
    duration: Duration(milliseconds: 90),
    curve: Curves.linear,
    overrideProjectorMotion: true,
  ),
  ProjectedThemePack? fallback,
  void Function(ProjectedPartRegistry<_PackATokens>)? registerParts,
}) {
  return ProjectedThemePack.define<_PackATokens>(
    id: 'test.pack_a',
    tokens: tokens,
    registerParts: registerParts,
    options: ProjectedPackOptions(
      displayName: 'Pack A',
      motion: motion,
      fallback: fallback,
      extensions: const <ProjectedPackExtension>[_DensityExt('compact')],
    ),
    registerSlots: (ProjectedSlotRegistry<_PackATokens> slots) {
      slots
        ..register<InteractionPhase>(
          ProjectedSlots.buttonPrimary,
          _projectAButton,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.buttonSecondary,
          _projectAButtonSecondary,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.buttonOutlined,
          _projectAButtonSecondary,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.buttonGhost,
          _projectAButtonSecondary,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.buttonDanger,
          _projectAButtonDanger,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.buttonSelected,
          _projectAButton,
        )
        ..register<InteractionPhase>(ProjectedSlots.iconButton, _projectAButton)
        ..register<InteractionPhase>(ProjectedSlots.surface, _projectASurface)
        ..register<InteractionPhase>(ProjectedSlots.panel, _projectASurface)
        ..register<InteractionPhase>(ProjectedSlots.card, _projectASurface)
        ..register<ProjectedTone>(ProjectedSlots.badge, _projectABadge)
        ..register<InteractionPhase>(
          ProjectedSlots.switchTrackSelected,
          _projectASwitchTrack,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.switchTrackUnselected,
          _projectASurface,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.switchThumbSelected,
          _projectASwitchThumb,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.switchThumbUnselected,
          _projectASwitchThumb,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.checkboxSelected,
          _projectACheckbox,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.checkboxUnselected,
          _projectASurface,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.radioSelected,
          _projectARadio,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.radioUnselected,
          _projectASurface,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.segmentTrack,
          _projectASurface,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.segmentSelected,
          _projectAButton,
        )
        ..register<InteractionPhase>(
          ProjectedSlots.segmentUnselected,
          _projectAButtonSecondary,
        )
        ..register<_AlertState>(_alertSlot, _projectAAlert);
    },
  );
}

TypedProjectedThemePack<_PackBTokens> _buildPackB({
  _PackBTokens tokens = const _PackBTokens(
    accent: Color(0xFF10B981),
    ink: Color(0xFF064E3B),
  ),
  ProjectedThemePack? fallback,
}) {
  return ProjectedThemePack.define<_PackBTokens>(
    id: 'test.pack_b',
    tokens: tokens,
    options: ProjectedPackOptions(
      displayName: 'Pack B',
      fallback: fallback,
      extensions: const <ProjectedPackExtension>[_OtherExt(12)],
    ),
    registerSlots: (ProjectedSlotRegistry<_PackBTokens> slots) {
      slots
        ..register<InteractionPhase>(
          ProjectedSlots.buttonPrimary,
          _projectBButton,
        )
        ..register<InteractionPhase>(_onlyBaseSlot, _projectBBaseOnly);
    },
  );
}

Widget _wrapTree(
  ProjectedThemePack pack,
  Widget child, {
  PlatformTarget? platformTarget,
  bool disableAnimations = false,
}) {
  Widget tree = Directionality(
    textDirection: TextDirection.ltr,
    child: Shortcuts(
      shortcuts: WidgetsApp.defaultShortcuts,
      child: ProjectedThemePackScope(
        pack: pack,
        child: Center(child: child),
      ),
    ),
  );
  if (platformTarget != null) {
    tree = ProjectedPlatformScope(target: platformTarget, child: tree);
  }
  return MediaQuery(
    data: MediaQueryData(disableAnimations: disableAnimations),
    child: tree,
  );
}

void main() {
  group('ProjectedThemePack & cache contracts', () {
    test(
      'memoizes custom and built-in slots in O(1) via ProjectionMatrixCache',
      () {
        final ProjectionMatrixCache cache = ProjectionMatrixCache();
        final TypedProjectedThemePack<_PackATokens> p1 = _buildPackA();
        final TypedProjectedThemePack<_PackATokens> p2 = _buildPackA();

        expect(p1, equals(p2));
        expect(p1.hashCode, equals(p2.hashCode));

        final ProjectedSlotResolver<_AlertState> r1 = p1.resolve<_AlertState>(
          _alertSlot,
          cache: cache,
        );
        expect(cache.misses, 1);
        expect(cache.hits, 0);

        final SurfaceProjection crit = r1.project(_AlertState.critical);
        expect(
          (crit.decoration as BoxDecoration).color,
          const Color(0xFFF04438),
        );
        expect(crit.duration, const Duration(milliseconds: 90));
        expect(crit.curve, Curves.linear);

        final ProjectedSlotResolver<_AlertState> r2 = p2.resolve<_AlertState>(
          _alertSlot,
          cache: cache,
        );
        expect(cache.hits, 1);
        expect(cache.misses, 1);
        expect(r2(_AlertState.nominal), isNot(equals(crit)));
      },
    );

    test('supports heterogeneous fallback across different TTokens and throws ProjectedMissingSlotError when missing', () {
      final TypedProjectedThemePack<_PackBTokens> baseB = _buildPackB();
      final TypedProjectedThemePack<_PackATokens> packAWithFallback =
          _buildPackA(fallback: baseB);

      // Local slot wins over fallback.
      final SurfaceProjection primary = packAWithFallback.project(
        ProjectedSlots.buttonPrimary,
        InteractionPhase.idle,
      );
      expect(
        (primary.decoration as BoxDecoration).color,
        const Color(0xFF2563EB),
      );

      // Slot registered only in PackB<_PackBTokens> resolves seamlessly from PackA<_PackATokens>.
      expect(packAWithFallback.hasSlot(_onlyBaseSlot), isTrue);
      final SurfaceProjection baseOnly = packAWithFallback.project(
        _onlyBaseSlot,
        InteractionPhase.idle,
      );
      expect(
        (baseOnly.decoration as BoxDecoration).color,
        const Color(0xFF064E3B),
      );

      // Extensions fall back across heterogeneous packs too.
      expect(packAWithFallback.extension<_DensityExt>()?.mode, 'compact');
      expect(packAWithFallback.extension<_OtherExt>()?.columns, 12);

      // tokensAs can resolve either local or fallback token type.
      expect(packAWithFallback.tokensAs<_PackATokens>(), isNotNull);
      expect(packAWithFallback.tokensAs<_PackBTokens>(), isNotNull);

      // Unregistered slot without matching fallback throws descriptive error.
      const ProjectedSlot<InteractionPhase> missing =
          ProjectedSlot<InteractionPhase>('unknown.slot');
      expect(
        () => baseB.resolve<InteractionPhase>(missing),
        throwsA(
          isA<ProjectedMissingSlotError>().having(
            (ProjectedMissingSlotError e) => e.message,
            'message',
            contains('unknown.slot'),
          ),
        ),
      );
    });

    test('customize() clones pack cleanly and overrides requested fields', () {
      final TypedProjectedThemePack<_PackATokens> base = _buildPackA();
      final TypedProjectedThemePack<_PackATokens> forked = base.customize(
        id: 'test.pack_a.fork',
        tokens: const _PackATokens(
          primary: Color(0xFFFF006E),
          surface: Color(0xFF111111),
          foreground: Color(0xFFFFFFFF),
          radius: 14.0,
        ),
        options: const ProjectedPackOptions(
          displayName: 'Pack A Fork',
          extensions: <ProjectedPackExtension>[_OtherExt(4)],
        ),
      );

      expect(base.id, 'test.pack_a');
      expect(forked.id, 'test.pack_a.fork');
      expect(
        (base
                    .project(
                      ProjectedSlots.buttonPrimary,
                      InteractionPhase.idle,
                    )
                    .decoration
                as BoxDecoration)
            .color,
        const Color(0xFF2563EB),
      );
      expect(
        (forked
                    .project(
                      ProjectedSlots.buttonPrimary,
                      InteractionPhase.idle,
                    )
                    .decoration
                as BoxDecoration)
            .color,
        const Color(0xFFFF006E),
      );
      expect(forked.extension<_DensityExt>()?.mode, 'compact');
      expect(forked.extension<_OtherExt>()?.columns, 4);
    });

    test('ProjectedPlatformAdapters.standard adapts padding without mutating null padding', () {
      const SurfaceProjection withPad = SurfaceProjection(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      );
      const SurfaceProjection noPad = SurfaceProjection();
      const PlatformTarget mouse = LinuxTarget(
        input: InputModality.precisionMouse,
        windowClass: WindowClass.expanded,
        textScaleFactor: 1.0,
      );
      const PlatformTarget touch = AndroidTarget(
        input: InputModality.touch,
        windowClass: WindowClass.compact,
        textScaleFactor: 1.0,
      );

      final SurfaceProjection adaptedMouse = ProjectedPlatformAdapters.standard(
        withPad,
        mouse,
        ProjectedSlots.buttonPrimary,
      );
      final SurfaceProjection adaptedTouch = ProjectedPlatformAdapters.standard(
        withPad,
        touch,
        ProjectedSlots.buttonPrimary,
      );
      final SurfaceProjection adaptedNull = ProjectedPlatformAdapters.standard(
        noPad,
        mouse,
        ProjectedSlots.surface,
      );

      expect(
        adaptedMouse.padding,
        const EdgeInsets.symmetric(horizontal: 17, vertical: 8),
      );
      expect(
        adaptedTouch.padding,
        const EdgeInsets.symmetric(horizontal: 20, vertical: 12.5),
      );
      expect(adaptedNull.padding, isNull);
    });
  });

  group('ProjectedThemePackScope & Pack-Agnostic Projected* widgets', () {
    testWidgets(
      'ProjectedThemePackScope notifies only on pack inequality and supports fallback pack tokens',
      (WidgetTester tester) async {
        int builds = 0;
        final Widget consumer = Builder(
          builder: (BuildContext context) {
            builds++;
            final ProjectedThemePack pack = context.projectedPack;
            final _PackATokens tokens =
                ProjectedThemePackScope.tokensOf<_PackATokens>(context);
            return Text('${pack.id}:${tokens.radius}');
          },
        );

        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: ProjectedThemePackScope(
              pack: _buildPackA(),
              child: consumer,
            ),
          ),
        );
        expect(builds, 1);
        expect(find.text('test.pack_a:6.0'), findsOneWidget);

        // Equal pack skips dependent notification.
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: ProjectedThemePackScope(
              pack: _buildPackA(),
              child: consumer,
            ),
          ),
        );
        expect(builds, 1);

        // Updated pack triggers dependent rebuild.
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: ProjectedThemePackScope(
              pack: _buildPackA(
                tokens: const _PackATokens(
                  primary: Color(0xFF000000),
                  surface: Color(0xFFFFFFFF),
                  foreground: Color(0xFF000000),
                  radius: 2.0,
                ),
              ),
              child: consumer,
            ),
          ),
        );
        expect(builds, 2);
        expect(find.text('test.pack_a:2.0'), findsOneWidget);
      },
    );

    testWidgets(
      'custom ProjectedParts render in ProjectedButton, ProjectedPanel, ProjectedCheckbox, ProjectedRadio, and ProjectedSwitch',
      (WidgetTester tester) async {
        final TypedProjectedThemePack<_PackATokens> packWithParts = _buildPackA(
          registerParts: (ProjectedPartRegistry<_PackATokens> parts) {
            parts
              ..register<ProjectedSurfaceChromeData>(
                ProjectedParts.surfaceChrome,
                (
                  BuildContext context,
                  _PackATokens tokens,
                  ProjectedSurfaceChromeData data,
                ) {
                  return Container(
                    key: ValueKey<String>('chrome:${data.slot.name}'),
                    child: data.child,
                  );
                },
              )
              ..register<ProjectedCheckboxIndicatorData>(
                ProjectedParts.checkboxIndicator,
                (
                  BuildContext context,
                  _PackATokens tokens,
                  ProjectedCheckboxIndicatorData data,
                ) {
                  return Text(data.selected ? 'X-MARK' : 'EMPTY');
                },
              )
              ..register<ProjectedRadioIndicatorData>(
                ProjectedParts.radioIndicator,
                (
                  BuildContext context,
                  _PackATokens tokens,
                  ProjectedRadioIndicatorData data,
                ) {
                  return Text(data.selected ? 'DIAMOND' : 'O');
                },
              )
              ..register<ProjectedSwitchLayoutData>(
                ProjectedParts.switchLayout,
                (
                  BuildContext context,
                  _PackATokens tokens,
                  ProjectedSwitchLayoutData data,
                ) {
                  return Text(data.selected ? 'SW:ON' : 'SW:OFF');
                },
              )
              ..register<ProjectedPanelFrameData>(ProjectedParts.panelFrame, (
                BuildContext context,
                _PackATokens tokens,
                ProjectedPanelFrameData data,
              ) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const Text('FRAME-HEADER'),
                    ?data.title,
                    data.child,
                  ],
                );
              });
          },
        );

        await tester.pumpWidget(
          _wrapTree(
            packWithParts,
            Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                ProjectedPanel(
                  title: const Text('Panel Title'),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      ProjectedButton(
                        onPressed: () {},
                        child: const Text('Go'),
                      ),
                      ProjectedCheckbox(value: true, onChanged: (_) {}),
                      ProjectedRadio<String>(
                        value: 'a',
                        groupValue: 'a',
                        onChanged: (_) {},
                      ),
                      ProjectedSwitch(value: false, onChanged: (_) {}),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );

        expect(find.text('FRAME-HEADER'), findsOneWidget);
        expect(find.text('Panel Title'), findsOneWidget);
        expect(find.text('X-MARK'), findsOneWidget);
        expect(find.text('DIAMOND'), findsOneWidget);
        expect(find.text('SW:OFF'), findsOneWidget);
        expect(
          find.byKey(const ValueKey<String>('chrome:projected.button.primary')),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Projected* components support Semantics, keyboard activation, disabled stateResolver, and live pack hot-swap',
      (WidgetTester tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        try {
          int taps = 0;
          bool sw = false;
          bool cb = false;
          String seg = 'one';
          String radio = 'a';
          bool usePackB = false;

          final TypedProjectedThemePack<_PackATokens> packA = _buildPackA();
          final TypedProjectedThemePack<_PackBTokens> packB = _buildPackB(
            fallback: packA,
          );

          await tester.pumpWidget(
            StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return _wrapTree(
                  usePackB ? packB : packA,
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      ProjectedButton(
                        key: const ValueKey<String>('btn'),
                        semanticLabel: 'Run job',
                        onPressed: () => setState(() => taps++),
                        child: const Text('RUN'),
                      ),
                      const ProjectedButton(
                        key: ValueKey<String>('disabled_btn'),
                        child: Text('LOCKED'),
                      ),
                      ProjectedIconButton(
                        key: const ValueKey<String>('icon_btn'),
                        semanticLabel: 'Pin item',
                        icon: const SizedBox(width: 12, height: 12),
                        onPressed: () => setState(() => taps++),
                      ),
                      ProjectedSwitch(
                        semanticLabel: 'Auto deploy',
                        value: sw,
                        onChanged: (bool next) => setState(() => sw = next),
                      ),
                      ProjectedCheckbox(
                        semanticLabel: 'Accept policy',
                        value: cb,
                        onChanged: (bool next) => setState(() => cb = next),
                      ),
                      ProjectedRadio<String>(
                        semanticLabel: 'Radio A',
                        value: 'a',
                        groupValue: radio,
                        onChanged: (String? next) {
                          if (next != null) setState(() => radio = next);
                        },
                      ),
                      ProjectedSegmentedControl<String>(
                        semanticLabel: 'Mode switch',
                        selected: seg,
                        onChanged: (String next) => setState(() => seg = next),
                        segments: const <ProjectedSegment<String>>[
                          ProjectedSegment<String>(
                            value: 'one',
                            label: Text('ONE'),
                            semanticLabel: 'One',
                          ),
                          ProjectedSegment<String>(
                            value: 'two',
                            label: Text('TWO'),
                            semanticLabel: 'Two',
                          ),
                        ],
                      ),
                      const ProjectedBadge(
                        tone: ProjectedTone.danger,
                        semanticLabel: 'Alert status',
                        child: Text('ERR'),
                      ),
                      ProjectedButton.secondary(
                        onPressed: () => setState(() => usePackB = !usePackB),
                        child: const Text('SWAP'),
                      ),
                    ],
                  ),
                );
              },
            ),
          );

          expect(
            tester.getSemantics(find.bySemanticsLabel('Run job')),
            isSemantics(
              isButton: true,
              hasEnabledState: true,
              isEnabled: true,
              hasTapAction: true,
              label: 'Run job',
            ),
          );
          expect(
            tester.getSemantics(
              find.byKey(const ValueKey<String>('disabled_btn')),
            ),
            isSemantics(
              isButton: true,
              hasEnabledState: true,
              isEnabled: false,
              hasTapAction: false,
              label: 'LOCKED',
            ),
          );
          expect(
            tester.getSemantics(find.bySemanticsLabel('One')),
            isSemantics(
              isButton: true,
              isInMutuallyExclusiveGroup: true,
              hasSelectedState: true,
              isSelected: true,
              hasEnabledState: true,
              isEnabled: true,
              hasTapAction: true,
              label: 'One',
            ),
          );
          expect(
            tester.getSemantics(find.bySemanticsLabel('Alert status')),
            isSemantics(label: 'Alert status'),
          );

          // Keyboard Space activation on button & segment
          Focus.of(
            tester.element(
              find
                  .descendant(
                    of: find.byKey(const ValueKey<String>('btn')),
                    matching: find.byType(ProjectedSurface),
                  )
                  .first,
            ),
          ).requestFocus();
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.space);
          await tester.pumpAndSettle();
          expect(taps, 1);

          await tester.tap(find.text('TWO'));
          await tester.pumpAndSettle();
          expect(seg, 'two');

          Focus.of(tester.element(find.text('ONE'))).requestFocus();
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.space);
          await tester.pumpAndSettle();
          expect(seg, 'one');

          await tester.tap(find.bySemanticsLabel('Auto deploy'));
          await tester.tap(find.bySemanticsLabel('Accept policy'));
          await tester.tap(find.byKey(const ValueKey<String>('icon_btn')));
          await tester.pumpAndSettle();
          expect(sw, isTrue);
          expect(cb, isTrue);
          expect(taps, 2);

          // Live hot-swap from Pack A to Pack B
          final AnimatedContainer beforeSwap = tester.widget<AnimatedContainer>(
            find
                .descendant(
                  of: find.byKey(const ValueKey<String>('btn')),
                  matching: find.byType(AnimatedContainer),
                )
                .first,
          );
          expect(
            (beforeSwap.decoration! as BoxDecoration).color,
            const Color(0xFF2563EB),
          );

          await tester.tap(find.text('SWAP'));
          await tester.pumpAndSettle();

          final AnimatedContainer afterSwap = tester.widget<AnimatedContainer>(
            find
                .descendant(
                  of: find.byKey(const ValueKey<String>('btn')),
                  matching: find.byType(AnimatedContainer),
                )
                .first,
          );
          expect(
            (afterSwap.decoration! as BoxDecoration).color,
            const Color(0xFF10B981),
          );
        } finally {
          handle.dispose();
        }
      },
    );

    testWidgets(
      'ProjectedTextField and ProjectedSlider resolve slots from ProjectedThemePackScope',
      (WidgetTester tester) async {
        final TypedProjectedThemePack<_PackATokens> packWithFieldAndSlider =
            _buildPackA().customize(
              registerSlots: (ProjectedSlotRegistry<_PackATokens> slots) {
                slots
                  ..register<InteractionPhase>(
                    ProjectedSlots.textField,
                    _projectAButtonSecondary,
                  )
                  ..register<InteractionPhase>(
                    ProjectedSlots.sliderActiveTrack,
                    _projectAButton,
                  )
                  ..register<InteractionPhase>(
                    ProjectedSlots.sliderInactiveTrack,
                    _projectAButtonSecondary,
                  )
                  ..register<InteractionPhase>(
                    ProjectedSlots.sliderThumb,
                    _projectAButton,
                  );
              },
            );

        double sliderValue = 0.4;
        String latestText = '';
        await tester.pumpWidget(
          _wrapTree(
            packWithFieldAndSlider,
            StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    ProjectedTextField(
                      placeholder: 'Search pack',
                      onChanged: (String v) => latestText = v,
                    ),
                    ProjectedSlider(
                      value: sliderValue,
                      semanticLabel: 'Gain',
                      onChanged: (double v) => setState(() => sliderValue = v),
                    ),
                  ],
                );
              },
            ),
          ),
        );

        await tester.enterText(find.byType(EditableText), 'alpha');
        await tester.pump();
        expect(latestText, 'alpha');

        await tester.tap(find.byType(ProjectedSlider));
        await tester.pump();
        expect(sliderValue, closeTo(0.5, 0.1));
      },
    );
  });
}
