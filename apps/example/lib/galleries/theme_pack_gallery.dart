import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import 'package:projected_chronos/projected_chronos.dart';
import 'package:projected_cupertino/projected_cupertino.dart';
import 'package:projected_m3/projected_m3.dart';
import 'package:projected_stadium/projected_stadium.dart';

import '../packs/neo_brutalist_pack.dart';

enum _PackChoice { neoBrutalist, m3, cupertino, chronos, stadium, customFork }

class ThemePackGallery extends StatefulWidget {
  final bool isDark;

  const ThemePackGallery({super.key, this.isDark = false});

  @override
  State<ThemePackGallery> createState() => _ThemePackGalleryState();
}

class _ThemePackGalleryState extends State<ThemePackGallery> {
  _PackChoice _choice = _PackChoice.neoBrutalist;
  StadiumPreset _stadiumPreset = StadiumPreset.nightStadium;
  bool _stadiumTeamBrand = false;
  StadiumOdkPhase _odkPhase = StadiumOdkPhase.offense;
  String _selectedPlayTag = 'RUN';
  bool _switchValue = true;
  bool _checkboxValue = true;
  String _radioValue = 'slots';
  String _segmentValue = 'design';
  int _buttonPressCount = 0;

  StadiumTokens _resolveStadiumTokens() {
    final StadiumTokens base = StadiumTokens.fromPreset(_stadiumPreset);
    if (!_stadiumTeamBrand) {
      return base;
    }
    return base.withTeamColors(
      primary: const Color(0xFFB91C1C),
      secondary: const Color(0xFFFACC15),
      name: '${base.name} (Team Brand)',
    );
  }

  ProjectedThemePack _buildActivePack() {
    switch (_choice) {
      case _PackChoice.neoBrutalist:
        return neoBrutalistThemePack();
      case _PackChoice.m3:
        return m3ThemePack(
          widget.isDark ? _darkM3Scheme : _lightM3Scheme,
          displayName: widget.isDark ? 'Material 3 Dark' : 'Material 3 Light',
        );
      case _PackChoice.cupertino:
        return cupertinoThemePack(
          widget.isDark ? _darkCupertinoTokens : _lightCupertinoTokens,
          displayName: widget.isDark ? 'Cupertino Dark' : 'Cupertino Light',
        );
      case _PackChoice.chronos:
        return chronosThemePackPreset(ChronosTheme.lcars);
      case _PackChoice.stadium:
        return stadiumThemePack(_resolveStadiumTokens());
      case _PackChoice.customFork:
        return chronosThemePackPreset(ChronosTheme.tokyoNight).customize(
          id: 'example.user_fork.amber_ops',
          options: const ProjectedPackOptions(
            displayName: 'User Fork (Tokyo Night + Amber Primary)',
          ),
          registerSlots: (ProjectedSlotRegistry<ChronosTokens> slots) {
            slots.register<InteractionPhase>(
              ProjectedSlots.buttonPrimary,
              _projectForkedAmberButton,
            );
          },
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ProjectedThemePack activePack = _buildActivePack();
    final Color canvasBackground = switch (_choice) {
      _PackChoice.neoBrutalist => const Color(0xFFFFF7D6),
      _PackChoice.m3 =>
        widget.isDark ? _darkM3Scheme.surface : _lightM3Scheme.surface,
      _PackChoice.cupertino =>
        widget.isDark ? const Color(0xFF0B0B0D) : const Color(0xFFF2F2F7),
      _PackChoice.chronos => ChronosTokens.lcars.background,
      _PackChoice.stadium => StadiumTokens.fromPreset(_stadiumPreset).canvas,
      _PackChoice.customFork => ChronosTokens.tokyoNight.background,
    };

    return DecoratedBox(
      decoration: BoxDecoration(color: canvasBackground),
      child: ProjectedThemePackScope(
        pack: activePack,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Builder(
            builder: (BuildContext scopedContext) {
              final NeoBrutalistGridExtension? gridExt =
                  ProjectedThemePackScope.extensionOf<
                    NeoBrutalistGridExtension
                  >(scopedContext);
              final bool hasCustomCallout = activePack.hasSlot(
                neoBrutalistCalloutSlot,
              );

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  ProjectedPanel(
                    title: Text('ACTIVE PACK // ${activePack.displayName}'),
                    trailing: ProjectedBadge(
                      tone: ProjectedTone.accent,
                      child: Text(activePack.id),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Text(
                          'One pack-agnostic widget tree below renders M3, Cupertino, Chronos, Stadium, your own Neo-Brutalist pack, or a forked pack override.',
                        ),
                        if (gridExt != null) ...<Widget>[
                          const SizedBox(height: 8),
                          ProjectedBadge(
                            tone: ProjectedTone.info,
                            child: Text(gridExt.manifestoLabel),
                          ),
                        ],
                        const SizedBox(height: 12),
                        ProjectedSegmentedControl<_PackChoice>(
                          semanticLabel: 'Theme pack switcher',
                          selected: _choice,
                          onChanged: (_PackChoice next) {
                            setState(() => _choice = next);
                          },
                          segments: const <ProjectedSegment<_PackChoice>>[
                            ProjectedSegment<_PackChoice>(
                              value: _PackChoice.neoBrutalist,
                              label: Text('Neo-Brutalist'),
                            ),
                            ProjectedSegment<_PackChoice>(
                              value: _PackChoice.m3,
                              label: Text('Material 3'),
                            ),
                            ProjectedSegment<_PackChoice>(
                              value: _PackChoice.cupertino,
                              label: Text('Cupertino'),
                            ),
                            ProjectedSegment<_PackChoice>(
                              value: _PackChoice.chronos,
                              label: Text('Chronos'),
                            ),
                            ProjectedSegment<_PackChoice>(
                              value: _PackChoice.stadium,
                              label: Text('Stadium'),
                            ),
                            ProjectedSegment<_PackChoice>(
                              value: _PackChoice.customFork,
                              label: Text('Custom Fork'),
                            ),
                          ],
                        ),
                        if (_choice == _PackChoice.stadium) ...<Widget>[
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: <Widget>[
                              ProjectedSegmentedControl<StadiumPreset>(
                                semanticLabel: 'Stadium lighting preset',
                                selected: _stadiumPreset,
                                onChanged: (StadiumPreset next) {
                                  setState(() => _stadiumPreset = next);
                                },
                                segments:
                                    const <ProjectedSegment<StadiumPreset>>[
                                      ProjectedSegment<StadiumPreset>(
                                        value: StadiumPreset.nightStadium,
                                        label: Text('Night'),
                                      ),
                                      ProjectedSegment<StadiumPreset>(
                                        value: StadiumPreset.sunlightSideline,
                                        label: Text('Sunlight'),
                                      ),
                                      ProjectedSegment<StadiumPreset>(
                                        value: StadiumPreset.filmRoom,
                                        label: Text('Film Room'),
                                      ),
                                      ProjectedSegment<StadiumPreset>(
                                        value: StadiumPreset.pressBox,
                                        label: Text('Press Box'),
                                      ),
                                    ],
                              ),
                              ProjectedButton(
                                selected: _stadiumTeamBrand,
                                onPressed: () {
                                  setState(
                                    () =>
                                        _stadiumTeamBrand = !_stadiumTeamBrand,
                                  );
                                },
                                child: const Text('Team Brand'),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (_choice == _PackChoice.stadium) ...<Widget>[
                    const SizedBox(height: 16),
                    ProjectedPanel.card(
                      title: Text(
                        'RIVET / DNA OS SPORTS HUD // ${_odkPhase.code} · $_selectedPlayTag',
                      ),
                      trailing: const StadiumTallyBadge(
                        state: StadiumTallyState.recording,
                        channel: 'CAM 1',
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          const StadiumScoreboardStrip(
                            homeTeam: 'HOME',
                            homeScore: 24,
                            awayTeam: 'AWAY',
                            awayScore: 17,
                            period: 'Q3',
                            clock: '04:22',
                            downAndDistance: '2ND & 4 · OPP 32',
                            liveStatus: StadiumLiveStatus.live,
                          ),
                          const SizedBox(height: 12),
                          const Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: <Widget>[
                              StadiumLiveBadge(
                                status: StadiumLiveStatus.live,
                                detail: '1080p60',
                              ),
                              StadiumLiveBadge(
                                status: StadiumLiveStatus.syncing,
                                detail: 'MINIO',
                              ),
                              StadiumTallyBadge(
                                state: StadiumTallyState.program,
                                channel: 'PGM 2',
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          StadiumOdkSelector(
                            selected: _odkPhase,
                            onChanged: (StadiumOdkPhase next) {
                              setState(() => _odkPhase = next);
                            },
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children:
                                <(String label, String shortcut)>[
                                  ('RUN', 'R'),
                                  ('PASS', 'P'),
                                  ('BLITZ', 'B'),
                                  ('1ST DN', '1'),
                                ].map(((String label, String shortcut) item) {
                                  return StadiumPlayTagButton(
                                    label: item.$1,
                                    shortcutHint: item.$2,
                                    selected: _selectedPlayTag == item.$1,
                                    onPressed: () {
                                      setState(
                                        () => _selectedPlayTag = item.$1,
                                      );
                                    },
                                  );
                                }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  ProjectedPanel.card(
                    title: Text('ACTIONS & VARIANTS ($_buttonPressCount)'),
                    trailing: const ProjectedBadge(
                      tone: ProjectedTone.success,
                      child: Text('HOT-SWAP'),
                    ),
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        ProjectedButton(
                          semanticLabel: 'Primary pack action',
                          onPressed: () {
                            setState(() => _buttonPressCount++);
                          },
                          child: const Text('PRIMARY'),
                        ),
                        ProjectedButton.secondary(
                          onPressed: () {
                            setState(() => _buttonPressCount++);
                          },
                          child: const Text('SECONDARY'),
                        ),
                        ProjectedButton.outlined(
                          onPressed: () {
                            setState(() => _buttonPressCount++);
                          },
                          child: const Text('OUTLINED'),
                        ),
                        ProjectedButton.ghost(
                          onPressed: () {
                            setState(() => _buttonPressCount++);
                          },
                          child: const Text('GHOST'),
                        ),
                        ProjectedButton.danger(
                          onPressed: () {
                            setState(() => _buttonPressCount++);
                          },
                          child: const Text('DANGER'),
                        ),
                        ProjectedButton(
                          selected: true,
                          onPressed: () {
                            setState(() => _buttonPressCount++);
                          },
                          child: const Text('SELECTED'),
                        ),
                        const ProjectedButton(child: Text('DISABLED')),
                        ProjectedIconButton(
                          selected: _switchValue,
                          semanticLabel: 'Pack icon action',
                          icon: const SizedBox(
                            width: 14,
                            height: 14,
                            child: _BoltGlyph(),
                          ),
                          onPressed: () {
                            setState(() => _switchValue = !_switchValue);
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  ProjectedPanel(
                    title: const Text('CUSTOM PARTS & SELECTION'),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Wrap(
                          spacing: 16,
                          runSpacing: 12,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: <Widget>[
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                ProjectedSwitch(
                                  value: _switchValue,
                                  semanticLabel: 'Pack switch',
                                  onChanged: (bool next) {
                                    setState(() => _switchValue = next);
                                  },
                                ),
                                const SizedBox(width: 8),
                                Text(_switchValue ? 'ON' : 'OFF'),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                ProjectedCheckbox(
                                  value: _checkboxValue,
                                  semanticLabel: 'Pack checkbox',
                                  onChanged: (bool next) {
                                    setState(() => _checkboxValue = next);
                                  },
                                ),
                                const SizedBox(width: 8),
                                const Text('Custom part'),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                ProjectedRadio<String>(
                                  value: 'slots',
                                  groupValue: _radioValue,
                                  semanticLabel: 'Slots option',
                                  onChanged: (String? next) {
                                    if (next != null) {
                                      setState(() => _radioValue = next);
                                    }
                                  },
                                ),
                                const SizedBox(width: 6),
                                const Text('Slots'),
                                const SizedBox(width: 12),
                                ProjectedRadio<String>(
                                  value: 'parts',
                                  groupValue: _radioValue,
                                  semanticLabel: 'Parts option',
                                  onChanged: (String? next) {
                                    if (next != null) {
                                      setState(() => _radioValue = next);
                                    }
                                  },
                                ),
                                const SizedBox(width: 6),
                                const Text('Parts'),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        ProjectedSegmentedControl<String>(
                          semanticLabel: 'Feature focus',
                          selected: _segmentValue,
                          onChanged: (String next) {
                            setState(() => _segmentValue = next);
                          },
                          segments: const <ProjectedSegment<String>>[
                            ProjectedSegment<String>(
                              value: 'design',
                              label: Text('Tokens'),
                            ),
                            ProjectedSegment<String>(
                              value: 'geometry',
                              label: Text('Geometry'),
                            ),
                            ProjectedSegment<String>(
                              value: 'motion',
                              label: Text('Motion'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        const Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: <Widget>[
                            ProjectedBadge(
                              tone: ProjectedTone.neutral,
                              child: Text('NEUTRAL'),
                            ),
                            ProjectedBadge(
                              tone: ProjectedTone.accent,
                              child: Text('ACCENT'),
                            ),
                            ProjectedBadge(
                              tone: ProjectedTone.info,
                              child: Text('INFO'),
                            ),
                            ProjectedBadge(
                              tone: ProjectedTone.success,
                              child: Text('SUCCESS'),
                            ),
                            ProjectedBadge(
                              tone: ProjectedTone.warning,
                              child: Text('WARNING'),
                            ),
                            ProjectedBadge(
                              tone: ProjectedTone.danger,
                              child: Text('DANGER'),
                            ),
                          ],
                        ),
                        if (hasCustomCallout) ...<Widget>[
                          const SizedBox(height: 14),
                          InteractiveBoundary<InteractionPhase, StandardIntent>(
                            stateResolver: InteractionPhase.resolve,
                            onIntent: (StandardIntent intent) {
                              if (intent is TapIntent) {
                                setState(() => _buttonPressCount++);
                              }
                            },
                            builder:
                                (
                                  BuildContext ctx,
                                  InteractionPhase phase,
                                  IntentDispatcher<StandardIntent>? dispatch,
                                ) {
                                  final SurfaceProjection projection = ctx
                                      .projectSlot(
                                        neoBrutalistCalloutSlot,
                                        phase,
                                      );
                                  return ProjectedSurface(
                                    projection: projection,
                                    child: Text(
                                      'CUSTOM DOMAIN SLOT (${neoBrutalistCalloutSlot.name}) // ${phase.stateName.toUpperCase()}',
                                    ),
                                  );
                                },
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

SurfaceProjection _projectForkedAmberButton(
  ChronosTokens tokens,
  InteractionPhase phase,
) {
  const Color amber = Color(0xFFFFB800);
  final Color bg = switch (phase) {
    InteractionPhase.disabled => tokens.surfaceVariant,
    InteractionPhase.pressed => const Color(0xFFE09E00),
    InteractionPhase.hovered ||
    InteractionPhase.focused => const Color(0xFFFFCF4D),
    InteractionPhase.idle => amber,
  };
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(2.0),
      border: Border.all(color: tokens.foreground, width: 1.5),
    ),
    contentColor: tokens.background,
    textStyle: TextStyle(
      color: tokens.background,
      fontFamily: 'monospace',
      fontWeight: FontWeight.w800,
      fontSize: 13,
      letterSpacing: 1.0,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
    scale: phase == InteractionPhase.pressed ? 0.96 : 1.0,
  );
}

const M3ColorScheme _lightM3Scheme = M3ColorScheme(
  primary: Color(0xFF6750A4),
  onPrimary: Color(0xFFFFFFFF),
  secondaryContainer: Color(0xFFE8DEF8),
  onSecondaryContainer: Color(0xFF1D192B),
  outline: Color(0xFF79747E),
  surface: Color(0xFFFEF7FF),
  onSurface: Color(0xFF1D1B20),
);

const M3ColorScheme _darkM3Scheme = M3ColorScheme(
  primary: Color(0xFFD0BCFF),
  onPrimary: Color(0xFF381E72),
  secondaryContainer: Color(0xFF4A4458),
  onSecondaryContainer: Color(0xFFE8DEF8),
  outline: Color(0xFF938F99),
  surface: Color(0xFF141218),
  onSurface: Color(0xFFE6E0E9),
  surfaceContainerHighest: Color(0xFF36343B),
  onSurfaceVariant: Color(0xFFCAC4D0),
  primaryContainer: Color(0xFF4F378B),
  onPrimaryContainer: Color(0xFFEADDFF),
);

const CupertinoTokens _lightCupertinoTokens = CupertinoTokens(
  primary: Color(0xFF007AFF),
  onPrimary: Color(0xFFFFFFFF),
  background: Color(0xFFFFFFFF),
  onBackground: Color(0xFF000000),
);

const CupertinoTokens _darkCupertinoTokens = CupertinoTokens(
  primary: Color(0xFF0A84FF),
  onPrimary: Color(0xFFFFFFFF),
  background: Color(0xFF1C1C1E),
  onBackground: Color(0xFFFFFFFF),
);

class _BoltGlyph extends StatelessWidget {
  const _BoltGlyph();

  @override
  Widget build(BuildContext context) {
    final Color color = IconTheme.of(context).color ?? const Color(0xFF000000);
    return CustomPaint(painter: _BoltGlyphPainter(color: color));
  }
}

class _BoltGlyphPainter extends CustomPainter {
  final Color color;

  const _BoltGlyphPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    canvas.drawRect(
      Rect.fromLTWH(2, 2, size.width - 4, size.height - 4),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _BoltGlyphPainter oldDelegate) {
    return color != oldDelegate.color;
  }
}
