import 'package:flutter/material.dart';
import 'package:projected/projected.dart';

class M3Gallery extends StatelessWidget {
  const M3Gallery({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Material 3 Design System')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildButtonSection('Filled Buttons', (explicitState, onPressed) {
            return M3Button.filled(
              explicitState: explicitState,
              onPressed: onPressed,
              child: const Text('Button'),
            );
          }),
          const SizedBox(height: 32),
          _buildButtonSection('Tonal Buttons', (explicitState, onPressed) {
            return M3Button.tonal(
              explicitState: explicitState,
              onPressed: onPressed,
              child: const Text('Button'),
            );
          }),
          const SizedBox(height: 32),
          _buildButtonSection('Outlined Buttons', (explicitState, onPressed) {
            return M3Button.outlined(
              explicitState: explicitState,
              onPressed: onPressed,
              child: const Text('Button'),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildButtonSection(
      String title,
      Widget Function(InteractionPhase? explicitState, VoidCallback? onPressed)
          builder) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _buildStateItem('Enabled', builder(null, () {})),
            _buildStateItem('Disabled', builder(null, null)),
            _buildStateItem('Hovered', builder(InteractionPhase.hovered, () {})),
            _buildStateItem('Focused', builder(InteractionPhase.focused, () {})),
            _buildStateItem('Pressed', builder(InteractionPhase.pressed, () {})),
          ],
        ),
      ],
    );
  }

  Widget _buildStateItem(String stateName, Widget button) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        button,
        const SizedBox(height: 8),
        Text(stateName, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
