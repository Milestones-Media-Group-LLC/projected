import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import 'package:projected_chronos/projected_chronos.dart';

class ChronosGallery extends StatefulWidget {
  final InputModality? inputModality;
  final VoidCallback? onToggleInputModality;

  const ChronosGallery({
    super.key,
    this.inputModality,
    this.onToggleInputModality,
  });

  @override
  State<ChronosGallery> createState() => _ChronosGalleryState();
}

class _ChronosGalleryState extends State<ChronosGallery> {
  ChronosTheme _activeTheme = ChronosTheme.lcars;

  @override
  Widget build(BuildContext context) {
    final ChronosTokens tokens = _activeTheme.tokens;
    final bool isTouch = widget.inputModality == InputModality.touch;

    return ChronosThemeScope.preset(
      theme: _activeTheme,
      child: DefaultTextStyle(
        style: TextStyle(fontFamily: 'Courier', color: tokens.foreground),
        child: LcarsScaffold(
          telemetryHeader: 'SYS 49204.4 // ${tokens.name.toUpperCase()}',
          stardate: '89104.3',
          navigationRail: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                ChronosButton(onPressed: () {}, child: const Text('BUTTONS')),
                const SizedBox(height: 8),
                const ChronosButton(child: Text('PANELS')),
                if (widget.onToggleInputModality != null) ...<Widget>[
                  const SizedBox(height: 16),
                  ChronosButton(
                    selected: isTouch,
                    onPressed: widget.onToggleInputModality,
                    semanticLabel: isTouch
                        ? 'Switch to mouse density'
                        : 'Switch to touch density',
                    child: Text(isTouch ? 'TOUCH' : 'MOUSE'),
                  ),
                ],
              ],
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _sectionHeading('THEME PRESET', tokens),
                const SizedBox(height: 12),
                ChronosSegmentedControl<ChronosTheme>(
                  semanticLabel: 'Chronos theme preset',
                  selected: _activeTheme,
                  onChanged: (ChronosTheme next) {
                    setState(() {
                      _activeTheme = next;
                    });
                  },
                  segments: const <ChronosSegment<ChronosTheme>>[
                    ChronosSegment<ChronosTheme>(
                      value: ChronosTheme.lcars,
                      label: Text('LCARS'),
                      semanticLabel: 'LCARS Federation theme',
                    ),
                    ChronosSegment<ChronosTheme>(
                      value: ChronosTheme.tokyoNight,
                      label: Text('TOKYO'),
                      semanticLabel: 'Tokyo Night theme',
                    ),
                    ChronosSegment<ChronosTheme>(
                      value: ChronosTheme.catppuccin,
                      label: Text('MOCHA'),
                      semanticLabel: 'Catppuccin Mocha theme',
                    ),
                    ChronosSegment<ChronosTheme>(
                      value: ChronosTheme.solarized,
                      label: Text('SOLAR'),
                      semanticLabel: 'Solarized Dark theme',
                    ),
                    ChronosSegment<ChronosTheme>(
                      value: ChronosTheme.phosphor84,
                      label: Text('CRT84'),
                      semanticLabel: 'Phosphor 84 theme',
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                _sectionHeading('BUTTON COMPONENTS', tokens),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    ChronosButton(
                      onPressed: () {},
                      child: const Text('INITIATE'),
                    ),
                    ChronosButton.filled(
                      onPressed: () {},
                      child: const Text('ENGAGE'),
                    ),
                    ChronosButton(
                      selected: true,
                      onPressed: () {},
                      child: const Text('LOCKED'),
                    ),
                    ChronosButton.ghost(
                      onPressed: () {},
                      child: const Text('SCAN'),
                    ),
                    ChronosButton.danger(
                      onPressed: () {},
                      child: const Text('ABORT'),
                    ),
                    const ChronosButton(child: Text('DISABLED')),
                    ChronosIconButton(
                      semanticLabel: 'Target reticle',
                      onPressed: () {},
                      icon: const _ChronosReticleIcon(),
                    ),
                    ChronosIconButton(
                      semanticLabel: 'Active reticle',
                      selected: true,
                      onPressed: () {},
                      icon: const _ChronosReticleIcon(),
                    ),
                    ChronosIconButton(
                      semanticLabel: 'Danger alert',
                      danger: true,
                      onPressed: () {},
                      icon: const _ChronosReticleIcon(),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                _sectionHeading('STATUS BADGES & TELEMETRY', tokens),
                const SizedBox(height: 16),
                const Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    ChronosBadge(label: 'IDLE', showIndicatorDot: true),
                    ChronosBadge(
                      label: 'ACTIVE',
                      tone: ChronosBadgeTone.accent,
                      showIndicatorDot: true,
                    ),
                    ChronosBadge(
                      label: 'SYNC',
                      tone: ChronosBadgeTone.info,
                      showIndicatorDot: true,
                    ),
                    ChronosBadge(
                      label: 'LIVE',
                      tone: ChronosBadgeTone.success,
                      showIndicatorDot: true,
                    ),
                    ChronosBadge(
                      label: 'WARN',
                      tone: ChronosBadgeTone.warning,
                      showIndicatorDot: true,
                    ),
                    ChronosBadge(
                      label: 'ALERT',
                      tone: ChronosBadgeTone.danger,
                      showIndicatorDot: true,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Row(
                  children: <Widget>[
                    Expanded(
                      child: ChronosProgress.linear(
                        value: 0.94,
                        semanticLabel: 'Warp core capacity',
                      ),
                    ),
                    SizedBox(width: 16),
                    ChronosProgress.circular(
                      value: 0.72,
                      size: 28,
                      semanticLabel: 'Telemetry sync progress',
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                _sectionHeading('TOGGLE COMPONENTS', tokens),
                const SizedBox(height: 16),
                const _ChronosSwitchGallery(),
                const SizedBox(height: 32),
                _sectionHeading('SLIDER COMPONENTS', tokens),
                const SizedBox(height: 16),
                const _ChronosSliderGallery(),
                const SizedBox(height: 32),
                _sectionHeading('TEXT FIELDS', tokens),
                const SizedBox(height: 16),
                const _ChronosTextFieldGallery(),
                const SizedBox(height: 32),
                _sectionHeading('CHECKBOX COMPONENTS', tokens),
                const SizedBox(height: 16),
                const _ChronosCheckboxGallery(),
                const SizedBox(height: 32),
                _sectionHeading('RADIO COMPONENTS', tokens),
                const SizedBox(height: 16),
                const _ChronosRadioGallery(),
                const SizedBox(height: 32),
                _sectionHeading('PANEL COMPONENTS', tokens),
                const SizedBox(height: 16),
                const ChronosPanel(
                  child: Text(
                    'DIAGNOSTIC READOUT:\n\nALL SYSTEMS NOMINAL.\nWARP CORE AT 94% CAPACITY.',
                  ),
                ),
                const SizedBox(height: 16),
                const ChronosPanel.card(
                  header: Text('EDGE NODE TELEMETRY'),
                  child: Text(
                    'SIDELINE RELAY ONLINE · LATENCY 12MS · ZERO MOCK TRANSPORT',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionHeading(String title, ChronosTokens tokens) {
    return Text(
      title,
      style: TextStyle(
        color: tokens.accent,
        fontWeight: FontWeight.bold,
        fontSize: 18,
      ),
    );
  }
}

class _ChronosReticleIcon extends StatelessWidget {
  const _ChronosReticleIcon();

  @override
  Widget build(BuildContext context) {
    final Color color =
        IconTheme.of(context).color ?? ChronosThemeScope.of(context).foreground;
    return SizedBox(
      width: 16,
      height: 16,
      child: CustomPaint(painter: _ChronosReticlePainter(color: color)),
    );
  }
}

class _ChronosReticlePainter extends CustomPainter {
  final Color color;

  const _ChronosReticlePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;
    final Offset c = size.center(Offset.zero);
    canvas.drawCircle(c, size.width * 0.35, paint);
    canvas.drawLine(Offset(c.dx, 0), Offset(c.dx, size.height * 0.25), paint);
    canvas.drawLine(
      Offset(c.dx, size.height * 0.75),
      Offset(c.dx, size.height),
      paint,
    );
    canvas.drawLine(Offset(0, c.dy), Offset(size.width * 0.25, c.dy), paint);
    canvas.drawLine(
      Offset(size.width * 0.75, c.dy),
      Offset(size.width, c.dy),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _ChronosReticlePainter oldDelegate) {
    return color != oldDelegate.color;
  }
}

class _ChronosSliderGallery extends StatefulWidget {
  const _ChronosSliderGallery();

  @override
  State<_ChronosSliderGallery> createState() => _ChronosSliderGalleryState();
}

class _ChronosSliderGalleryState extends State<_ChronosSliderGallery> {
  double _value = 0.5;

  @override
  Widget build(BuildContext context) {
    final ChronosTokens tokens = ChronosThemeScope.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'ACTIVE THRESHOLD',
          style: TextStyle(color: tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 300,
          child: ChronosSlider(
            value: _value,
            onChanged: (double val) => setState(() => _value = val),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'OFFLINE SENSOR',
          style: TextStyle(color: tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        const SizedBox(width: 300, child: ChronosSlider(value: 0.5)),
      ],
    );
  }
}

class _ChronosSwitchGallery extends StatefulWidget {
  const _ChronosSwitchGallery();

  @override
  State<_ChronosSwitchGallery> createState() => _ChronosSwitchGalleryState();
}

class _ChronosSwitchGalleryState extends State<_ChronosSwitchGallery> {
  bool _switch1 = true;
  bool _switch2 = false;

  @override
  Widget build(BuildContext context) {
    final ChronosTokens tokens = ChronosThemeScope.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'ACTIVE',
          style: TextStyle(color: tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Row(
          children: <Widget>[
            ChronosSwitch(
              value: _switch1,
              onChanged: (bool value) => setState(() => _switch1 = value),
            ),
            const SizedBox(width: 16),
            ChronosSwitch(
              value: _switch2,
              onChanged: (bool value) => setState(() => _switch2 = value),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          'OFFLINE',
          style: TextStyle(color: tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        const Row(
          children: <Widget>[
            ChronosSwitch(value: true),
            SizedBox(width: 16),
            ChronosSwitch(value: false),
          ],
        ),
      ],
    );
  }
}

class _ChronosTextFieldGallery extends StatelessWidget {
  const _ChronosTextFieldGallery();

  @override
  Widget build(BuildContext context) {
    final ChronosTokens tokens = ChronosThemeScope.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'DEFAULT',
          style: TextStyle(color: tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        const ChronosTextField(placeholder: 'ENTER COMMAND...'),
        const SizedBox(height: 16),
        const ChronosTextField(placeholder: 'ACCESS DENIED', enabled: false),
      ],
    );
  }
}

class _ChronosCheckboxGallery extends StatefulWidget {
  const _ChronosCheckboxGallery();

  @override
  State<_ChronosCheckboxGallery> createState() =>
      _ChronosCheckboxGalleryState();
}

class _ChronosCheckboxGalleryState extends State<_ChronosCheckboxGallery> {
  bool _checkbox1 = true;
  bool _checkbox2 = false;

  @override
  Widget build(BuildContext context) {
    final ChronosTokens tokens = ChronosThemeScope.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'ACTIVE',
          style: TextStyle(color: tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Row(
          children: <Widget>[
            ChronosCheckbox(
              value: _checkbox1,
              onChanged: (bool value) => setState(() => _checkbox1 = value),
            ),
            const SizedBox(width: 16),
            ChronosCheckbox(
              value: _checkbox2,
              onChanged: (bool value) => setState(() => _checkbox2 = value),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          'OFFLINE',
          style: TextStyle(color: tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        const Row(
          children: <Widget>[
            ChronosCheckbox(value: true),
            SizedBox(width: 16),
            ChronosCheckbox(value: false),
          ],
        ),
      ],
    );
  }
}

class _ChronosRadioGallery extends StatefulWidget {
  const _ChronosRadioGallery();

  @override
  State<_ChronosRadioGallery> createState() => _ChronosRadioGalleryState();
}

class _ChronosRadioGalleryState extends State<_ChronosRadioGallery> {
  int _radioValue = 1;

  @override
  Widget build(BuildContext context) {
    final ChronosTokens tokens = ChronosThemeScope.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'ACTIVE',
          style: TextStyle(color: tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Row(
          children: <Widget>[
            ChronosRadio<int>(
              value: 1,
              groupValue: _radioValue,
              onChanged: (int? value) {
                if (value != null) {
                  setState(() => _radioValue = value);
                }
              },
            ),
            const SizedBox(width: 16),
            ChronosRadio<int>(
              value: 2,
              groupValue: _radioValue,
              onChanged: (int? value) {
                if (value != null) {
                  setState(() => _radioValue = value);
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          'OFFLINE',
          style: TextStyle(color: tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        const Row(
          children: <Widget>[
            ChronosRadio<int>(value: 1, groupValue: 1, onChanged: null),
            SizedBox(width: 16),
            ChronosRadio<int>(value: 2, groupValue: 1, onChanged: null),
          ],
        ),
      ],
    );
  }
}
