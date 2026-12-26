import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

void main() => runApp(const ProjectedExampleApp());

@immutable
class _BrandTokens {
  const _BrandTokens();
  final Color primary = const Color(0xFF00D4AA);
  final Color onPrimary = const Color(0xFF06161B);
  final Color surface = const Color(0xFF101922);
  final Color onSurface = const Color(0xFFEAF3F7);
  final Color border = const Color(0xFF2B4154);
}

TypedProjectedThemePack<_BrandTokens> _buildBrandPack() {
  return ProjectedThemePack.define<_BrandTokens>(
    id: 'example.brand',
    tokens: const _BrandTokens(),
    registerSlots: (ProjectedSlotRegistry<_BrandTokens> slots) {
      slots.register<InteractionPhase>(
        ProjectedSlots.buttonPrimary,
        (tokens, phase) => SurfaceProjection(
          decoration: BoxDecoration(
            color: phase == InteractionPhase.pressed
                ? tokens.primary.withValues(alpha: 0.8)
                : tokens.primary,
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          textStyle: TextStyle(
            color: tokens.onPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
      slots.register<InteractionPhase>(
        ProjectedSlots.textField,
        (tokens, phase) => SurfaceProjection(
          decoration: BoxDecoration(
            color: tokens.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: phase == InteractionPhase.focused
                  ? tokens.primary
                  : tokens.border,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          textStyle: TextStyle(color: tokens.onSurface),
        ),
      );
      slots.register<InteractionPhase>(
        ProjectedSlots.sliderActiveTrack,
        (tokens, _) => SurfaceProjection(
          decoration: BoxDecoration(
            color: tokens.primary,
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      );
      slots.register<InteractionPhase>(
        ProjectedSlots.sliderInactiveTrack,
        (tokens, _) => SurfaceProjection(
          decoration: BoxDecoration(
            color: tokens.border,
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      );
      slots.register<InteractionPhase>(
        ProjectedSlots.sliderThumb,
        (tokens, _) => SurfaceProjection(
          decoration: BoxDecoration(
            color: tokens.onSurface,
            shape: BoxShape.circle,
          ),
        ),
      );
    },
  );
}

class ProjectedExampleApp extends StatefulWidget {
  const ProjectedExampleApp({super.key});

  @override
  State<ProjectedExampleApp> createState() => _ProjectedExampleAppState();
}

class _ProjectedExampleAppState extends State<ProjectedExampleApp> {
  final TextEditingController _controller = TextEditingController(
    text: 'Deterministic UI',
  );
  double _sliderValue = 0.6;
  int _taps = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: ProjectedThemePackScope(
        pack: _buildBrandPack(),
        child: Container(
          color: const Color(0xFF0A1016),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              ProjectedButton(
                onPressed: () => setState(() => _taps++),
                child: Text('Projected taps: $_taps'),
              ),
              const SizedBox(height: 16),
              ProjectedTextField(
                controller: _controller,
                placeholder: 'Type here',
              ),
              const SizedBox(height: 16),
              ProjectedSlider(
                value: _sliderValue,
                onChanged: (double value) =>
                    setState(() => _sliderValue = value),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
