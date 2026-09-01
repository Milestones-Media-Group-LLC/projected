import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import 'package:projected_chronos/projected_chronos.dart';

class ChronosGallery extends StatelessWidget {
  const ChronosGallery({super.key});

  @override
  Widget build(BuildContext context) {
    const tokens = ChronosTokens.lcars;

    return DefaultTextStyle(
      style: TextStyle(
        fontFamily: 'Courier',
        color: tokens.foreground,
      ),
      child: LcarsScaffold(
        telemetryHeader: 'SYS 49204.4 // GAL. CHRONOS',
        stardate: '89104.3',
        tokens: tokens,
        navigationRail: Column(
          children: [
            _ChronosButtonWrap(
              text: 'BUTTONS',
              onPressed: () {},
              tokens: tokens,
            ),
            const SizedBox(height: 8),
            _ChronosButtonWrap(
              text: 'PANELS',
              tokens: tokens,
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('BUTTON COMPONENTS', style: TextStyle(color: tokens.accent, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 16),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _ChronosButtonWrap(
                    text: 'INITIATE',
                    onPressed: () {},
                    tokens: tokens,
                  ),
                  _ChronosButtonWrap(
                    text: 'DISABLED',
                    tokens: tokens,
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Text('TOGGLE COMPONENTS', style: TextStyle(color: tokens.accent, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 16),
              _ChronosSwitchGallery(tokens: tokens),
              const SizedBox(height: 32),
              Text('SLIDER COMPONENTS', style: TextStyle(color: tokens.accent, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 16),
              _ChronosSliderGallery(tokens: tokens),
              const SizedBox(height: 32),
              Text('PANEL COMPONENTS', style: TextStyle(color: tokens.accent, fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 16),
              _ChronosPanelWrap(
                tokens: tokens,
                child: const Text('DIAGNOSTIC READOUT:\n\nALL SYSTEMS NOMINAL.\nWARP CORE AT 94% CAPACITY.'),
              ),
            ],
          ),
        ),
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
        Text('ACTIVE THRESHOLD', style: TextStyle(color: widget.tokens.foregroundMuted, fontSize: 14)),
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
        Text('OFFLINE SENSOR', style: TextStyle(color: widget.tokens.foregroundMuted, fontSize: 14)),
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
        Text('ACTIVE', style: TextStyle(color: widget.tokens.foregroundMuted, fontSize: 14)),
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
        Text('OFFLINE', style: TextStyle(color: widget.tokens.foregroundMuted, fontSize: 14)),
        const SizedBox(height: 8),
        Row(
          children: [
            ChronosSwitch(
              value: true,
              onChanged: null,
              tokens: widget.tokens,
            ),
            const SizedBox(width: 16),
            ChronosSwitch(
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

class _ChronosButtonWrap extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ChronosTokens tokens;

  const _ChronosButtonWrap({
    required this.text,
    this.onPressed,
    required this.tokens,
  });

  @override
  Widget build(BuildContext context) {
    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      stateResolver: (states) => InteractionPhase.resolve(states, disabled: onPressed == null),
      onIntent: (intent) {
        if (intent is TapIntent) onPressed?.call();
      },
      builder: (context, state, dispatch) {
        final projection = projectChronosButton(tokens, state);

        return ProjectedSurface(
          projection: projection,
          child: Text(text, style: projection.textStyle),
        );
      },
    );
  }
}

class _ChronosPanelWrap extends StatelessWidget {
  final Widget child;
  final ChronosTokens tokens;

  const _ChronosPanelWrap({
    required this.child,
    required this.tokens,
  });

  @override
  Widget build(BuildContext context) {
    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      explicitState: InteractionPhase.idle, // Panels are generally static
      stateResolver: (states) => InteractionPhase.resolve(states),
      builder: (context, state, dispatch) {
        final projection = projectChronosPanel(tokens, state);

        return ProjectedSurface(
          projection: projection,
          child: DefaultTextStyle(
            style: projection.textStyle ?? const TextStyle(),
            child: child,
          ),
        );
      },
    );
  }
}
