import 'package:flutter/widgets.dart';
import 'package:projected_chronos/projected_chronos.dart';

class ChronosGallery extends StatefulWidget {
  const ChronosGallery({super.key});

  @override
  State<ChronosGallery> createState() => _ChronosGalleryState();
}

class _ChronosGalleryState extends State<ChronosGallery> {
  ChronosTheme _theme = ChronosTheme.lcars;
  int _initiateCount = 0;
  String _lastCommand = '';

  static String _shortLabel(ChronosTheme theme) => switch (theme) {
    ChronosTheme.lcars => 'LCARS',
    ChronosTheme.tokyoNight => 'TOKYO',
    ChronosTheme.catppuccin => 'MOCHA',
    ChronosTheme.solarized => 'SOLAR',
    ChronosTheme.phosphor84 => 'CRT-84',
  };

  @override
  Widget build(BuildContext context) {
    final tokens = _theme.tokens;
    final isLcars = _theme == ChronosTheme.lcars;

    final compact =
        MediaQuery.sizeOf(context).width < kChronosCompactBreakpoint;
    final navigationRail = Flex(
      direction: compact ? Axis.horizontal : Axis.vertical,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: compact
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.stretch,
      children: [
        for (final theme in ChronosTheme.values) ...[
          ChronosButton(
            tokens: tokens,
            selected: _theme == theme,
            onPressed: () => setState(() => _theme = theme),
            child: Text(_shortLabel(theme)),
          ),
          const SizedBox(width: 8, height: 8),
        ],
      ],
    );

    final body = SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'BUTTON COMPONENTS',
            style: TextStyle(
              color: tokens.accent,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ChronosButton(
                tokens: tokens,
                onPressed: () => setState(() => _initiateCount++),
                child: Text(
                  _initiateCount == 0
                      ? 'INITIATE'
                      : 'INITIATE ($_initiateCount)',
                ),
              ),
              ChronosButton(tokens: tokens, child: const Text('DISABLED')),
              ChronosButton(
                tokens: tokens,
                onPressed: () {
                  showChronosModal<void>(
                    context: context,
                    builder: (dialogContext) => ChronosModal(
                      tokens: tokens,
                      title: Text(isLcars ? 'LCARS ALERT' : 'TELEMETRY MODAL'),
                      content: Text(
                        'ACTIVE PALETTE: ${tokens.name.toUpperCase()}\n'
                        'HEADLESS MODAL OVERLAY.',
                      ),
                      actions: [
                        ChronosButton(
                          tokens: tokens,
                          onPressed: () => Navigator.of(dialogContext).pop(),
                          child: const Text('ACKNOWLEDGE'),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text('OPEN MODAL'),
              ),
              ChronosButton(
                tokens: tokens,
                onPressed: () {
                  showChronosSideSheet<void>(
                    context: context,
                    builder: (sheetContext) => ChronosSideSheet(
                      tokens: tokens,
                      title: Text(
                        isLcars ? 'LCARS SIDE PANEL' : 'TELEMETRY DRAWER',
                      ),
                      footer: Align(
                        alignment: Alignment.centerRight,
                        child: ChronosButton(
                          tokens: tokens,
                          onPressed: () => Navigator.of(sheetContext).pop(),
                          child: const Text('CLOSE'),
                        ),
                      ),
                      child: Text(
                        'LIVE SIDE SHEET FOR ${tokens.name.toUpperCase()}.\n'
                        'ZERO MATERIAL OR CUPERTINO DEPENDENCIES.',
                      ),
                    ),
                  );
                },
                child: const Text('SIDE SHEET'),
              ),
              ChronosButton(
                tokens: tokens,
                onPressed: () {
                  showChronosBottomSheet<void>(
                    context: context,
                    builder: (sheetContext) => ChronosBottomSheet(
                      tokens: tokens,
                      title: Text(
                        isLcars ? 'LCARS SUB-CONSOLE' : 'TELEMETRY SHEET',
                      ),
                      footer: Align(
                        alignment: Alignment.centerRight,
                        child: ChronosButton(
                          tokens: tokens,
                          onPressed: () => Navigator.of(sheetContext).pop(),
                          child: const Text('DISMISS'),
                        ),
                      ),
                      child: Text(
                        'BOTTOM SHEET IN ${tokens.name.toUpperCase()} PALETTE.\n'
                        'BUILT ON HEADLESS showProjectedSheet.',
                      ),
                    ),
                  );
                },
                child: const Text('BOTTOM SHEET'),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            'TOGGLE COMPONENTS',
            style: TextStyle(
              color: tokens.accent,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          _ChronosSwitchGallery(tokens: tokens),
          const SizedBox(height: 32),
          Text(
            'SLIDER COMPONENTS',
            style: TextStyle(
              color: tokens.accent,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          _ChronosSliderGallery(tokens: tokens),
          const SizedBox(height: 32),
          Text(
            'TEXT FIELDS',
            style: TextStyle(
              color: tokens.accent,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          _ChronosTextFieldGallery(
            tokens: tokens,
            onChanged: (value) => setState(() => _lastCommand = value),
          ),
          const SizedBox(height: 32),
          Text(
            'CHECKBOX COMPONENTS',
            style: TextStyle(
              color: tokens.accent,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          _ChronosCheckboxGallery(tokens: tokens),
          const SizedBox(height: 32),
          Text(
            'RADIO COMPONENTS',
            style: TextStyle(
              color: tokens.accent,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          _ChronosRadioGallery(tokens: tokens),
          const SizedBox(height: 32),
          Text(
            'PANEL COMPONENTS',
            style: TextStyle(
              color: tokens.accent,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          ChronosPanel(
            tokens: tokens,
            child: Text(
              isLcars
                  ? 'LCARS DIAGNOSTIC READOUT:\n\n'
                        'ALL SYSTEMS NOMINAL.\n'
                        'INITIATIONS: $_initiateCount\n'
                        'LAST COMMAND: ${_lastCommand.isEmpty ? "NONE" : _lastCommand}'
                  : 'TELEMETRY READOUT [${tokens.name.toUpperCase()}]:\n\n'
                        'STATUS: NOMINAL\n'
                        'ACTIONS: $_initiateCount\n'
                        'LAST INPUT: ${_lastCommand.isEmpty ? "NONE" : _lastCommand}',
            ),
          ),
        ],
      ),
    );

    return DefaultTextStyle(
      style: TextStyle(
        fontFamily: isLcars ? 'Courier' : 'monospace',
        color: tokens.foreground,
      ),
      child: isLcars
          ? LcarsScaffold(
              telemetryHeader: 'SYS 49204.4 // ${tokens.name.toUpperCase()}',
              stardate: '89104.3',
              tokens: tokens,
              navigationRail: navigationRail,
              body: body,
            )
          : ChronosScaffold(
              title: 'CHRONOS // ${tokens.name.toUpperCase()}',
              subtitle: 'TELEMETRY CONSOLE',
              tokens: tokens,
              navigationRail: navigationRail,
              body: body,
            ),
    );
  }
}

class _ChronosSliderGallery extends StatefulWidget {
  final ChronosTokens tokens;
  const _ChronosSliderGallery({required this.tokens});

  @override
  State<_ChronosSliderGallery> createState() => _ChronosSliderGalleryState();
}

class _ChronosSliderGalleryState extends State<_ChronosSliderGallery> {
  double _value = 0.5;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ACTIVE THRESHOLD (${(_value * 100).round()}%)',
          style: TextStyle(color: widget.tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 300,
          child: ChronosSlider(
            value: _value,
            onChanged: (val) => setState(() => _value = val),
            tokens: widget.tokens,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'OFFLINE SENSOR',
          style: TextStyle(color: widget.tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 300,
          child: ChronosSlider(
            value: 0.5,
            onChanged: null,
            tokens: widget.tokens,
          ),
        ),
      ],
    );
  }
}

class _ChronosSwitchGallery extends StatefulWidget {
  final ChronosTokens tokens;
  const _ChronosSwitchGallery({required this.tokens});

  @override
  State<_ChronosSwitchGallery> createState() => _ChronosSwitchGalleryState();
}

class _ChronosSwitchGalleryState extends State<_ChronosSwitchGallery> {
  bool _switch1 = true;
  bool _switch2 = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ACTIVE (${_switch1 ? 'ON' : 'OFF'} / ${_switch2 ? 'ON' : 'OFF'})',
          style: TextStyle(color: widget.tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            ChronosSwitch(
              value: _switch1,
              onChanged: (value) => setState(() => _switch1 = value),
              tokens: widget.tokens,
            ),
            const SizedBox(width: 16),
            ChronosSwitch(
              value: _switch2,
              onChanged: (value) => setState(() => _switch2 = value),
              tokens: widget.tokens,
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          'OFFLINE',
          style: TextStyle(color: widget.tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            ChronosSwitch(value: true, onChanged: null, tokens: widget.tokens),
            const SizedBox(width: 16),
            ChronosSwitch(value: false, onChanged: null, tokens: widget.tokens),
          ],
        ),
      ],
    );
  }
}

class _ChronosTextFieldGallery extends StatelessWidget {
  final ChronosTokens tokens;
  final ValueChanged<String>? onChanged;
  const _ChronosTextFieldGallery({required this.tokens, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'DEFAULT',
          style: TextStyle(color: tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        ChronosTextField(
          placeholder: 'ENTER COMMAND...',
          tokens: tokens,
          onChanged: onChanged,
        ),
        const SizedBox(height: 16),
        ChronosTextField(
          placeholder: 'ACCESS DENIED',
          enabled: false,
          tokens: tokens,
        ),
      ],
    );
  }
}

class _ChronosCheckboxGallery extends StatefulWidget {
  final ChronosTokens tokens;
  const _ChronosCheckboxGallery({required this.tokens});

  @override
  State<_ChronosCheckboxGallery> createState() =>
      _ChronosCheckboxGalleryState();
}

class _ChronosCheckboxGalleryState extends State<_ChronosCheckboxGallery> {
  bool _checkbox1 = true;
  bool _checkbox2 = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ACTIVE (${_checkbox1 ? 'CHECKED' : 'UNCHECKED'} / ${_checkbox2 ? 'CHECKED' : 'UNCHECKED'})',
          style: TextStyle(color: widget.tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            ChronosCheckbox(
              value: _checkbox1,
              onChanged: (value) => setState(() => _checkbox1 = value),
              tokens: widget.tokens,
            ),
            const SizedBox(width: 16),
            ChronosCheckbox(
              value: _checkbox2,
              onChanged: (value) => setState(() => _checkbox2 = value),
              tokens: widget.tokens,
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          'OFFLINE',
          style: TextStyle(color: widget.tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            ChronosCheckbox(
              value: true,
              onChanged: null,
              tokens: widget.tokens,
            ),
            const SizedBox(width: 16),
            ChronosCheckbox(
              value: false,
              onChanged: null,
              tokens: widget.tokens,
            ),
          ],
        ),
      ],
    );
  }
}

class _ChronosRadioGallery extends StatefulWidget {
  final ChronosTokens tokens;
  const _ChronosRadioGallery({required this.tokens});

  @override
  State<_ChronosRadioGallery> createState() => _ChronosRadioGalleryState();
}

class _ChronosRadioGalleryState extends State<_ChronosRadioGallery> {
  int _radioValue = 1;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ACTIVE (CHANNEL $_radioValue)',
          style: TextStyle(color: widget.tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            ChronosRadio<int>(
              value: 1,
              groupValue: _radioValue,
              onChanged: (value) => setState(() => _radioValue = value!),
              tokens: widget.tokens,
            ),
            const SizedBox(width: 16),
            ChronosRadio<int>(
              value: 2,
              groupValue: _radioValue,
              onChanged: (value) => setState(() => _radioValue = value!),
              tokens: widget.tokens,
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          'OFFLINE',
          style: TextStyle(color: widget.tokens.foregroundMuted, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            ChronosRadio<int>(
              value: 1,
              groupValue: 1,
              onChanged: null,
              tokens: widget.tokens,
            ),
            const SizedBox(width: 16),
            ChronosRadio<int>(
              value: 2,
              groupValue: 1,
              onChanged: null,
              tokens: widget.tokens,
            ),
          ],
        ),
      ],
    );
  }
}
