import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart' show MaterialApp;
import 'package:projected/projected.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ScaffoldWidget(),
    );
  }
}

class ScaffoldWidget extends StatelessWidget {
  const ScaffoldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFFFFFF),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Standard Interaction', style: TextStyle(color: Color(0xFF000000), fontSize: 18)),
            const SizedBox(height: 16),
            ProjectedButton<M3ColorScheme, InteractionPhase, StandardIntent>(
              tokens: const M3ColorScheme(surface: Color(0xFFFFFFFF),
                primary: Color(0xFF6750A4),
                onPrimary: Color(0xFFFFFFFF),
                secondaryContainer: Color(0xFFE8DEF8),
                onSecondaryContainer: Color(0xFF1D192B),
                onSurface: Color(0xFF1C1B1F),
                outline: Color(0xFF79747E),
              ),
              projector: projectM3Filled,
              onIntent: (intent) {
                // print('Intent: \${intent.intentType}');
              },
              onTap: () {
                // print('Tapped Standard');
              },
              child: const Text('Standard Button'),
            ),
            const SizedBox(height: 32),
            const Text('Custom Interaction', style: TextStyle(color: Color(0xFF000000), fontSize: 18)),
            const SizedBox(height: 16),
            ProjectedButton<int, CustomState, ProjectedIntentInterface>(
              tokens: 42,
              projector: (tokens, state) {
                return SurfaceProjection(
                  decoration: BoxDecoration(
                    color: state == CustomState.loading ? const Color(0xFFCCCCCC) : const Color(0xFF0000FF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentColor: const Color(0xFFFFFFFF),
                  textStyle: const TextStyle(color: Color(0xFFFFFFFF), fontSize: 14),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                );
              },
              explicitState: CustomState.loading,
              child: const Text('Custom Button (Loading)'),
            ),
          ],
        ),
      ),
    );
  }
}

enum CustomState implements ProjectedStateInterface {
  normal,
  loading,
  error;

  @override
  bool get isInteractive => this == CustomState.normal;

  @override
  String get stateName => name;
}
