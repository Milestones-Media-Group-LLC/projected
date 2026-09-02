import 'package:flutter/material.dart';
import 'package:projected_m3/projected_m3.dart';

class MaterialGallery extends StatelessWidget {
  const MaterialGallery({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text('Radios', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          const _RadioGallery(),
          const SizedBox(height: 32),
          Text('Buttons', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          const _ButtonGallery(),
          const SizedBox(height: 32),
          Text('Text Fields', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          const _TextFieldGallery(),
          const SizedBox(height: 32),
          Text('Switches', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          const _SwitchGallery(),
          const SizedBox(height: 32),
          Text('Checkboxes', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          const _CheckboxGallery(),
          const SizedBox(height: 32),
          Text('Sliders', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          const _SliderGallery(),
        ],
      ),
    );
  }
}

class _SliderGallery extends StatefulWidget {
  const _SliderGallery();

  @override
  State<_SliderGallery> createState() => _SliderGalleryState();
}

class _SliderGalleryState extends State<_SliderGallery> {
  double _value1 = 0.5;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Enabled', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        SizedBox(
          width: 300,
          child: M3Slider(
            value: _value1,
            onChanged: (value) => setState(() => _value1 = value),
          ),
        ),
        const SizedBox(height: 24),
        const Text('Disabled', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const SizedBox(
          width: 300,
          child: M3Slider(
            value: 0.5,
            onChanged: null,
          ),
        ),
      ],
    );
  }
}

class _CheckboxGallery extends StatefulWidget {
  const _CheckboxGallery();

  @override
  State<_CheckboxGallery> createState() => _CheckboxGalleryState();
}

class _CheckboxGalleryState extends State<_CheckboxGallery> {
  bool _checkbox1 = true;
  bool _checkbox2 = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Enabled', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            M3Checkbox(
              value: _checkbox1,
              onChanged: (value) => setState(() => _checkbox1 = value),
            ),
            const SizedBox(width: 16),
            M3Checkbox(
              value: _checkbox2,
              onChanged: (value) => setState(() => _checkbox2 = value),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text('Disabled', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            const M3Checkbox(
              value: true,
              onChanged: null,
            ),
            const SizedBox(width: 16),
            const M3Checkbox(
              value: false,
              onChanged: null,
            ),
          ],
        ),
      ],
    );
  }
}

class _SwitchGallery extends StatefulWidget {
  const _SwitchGallery();

  @override
  State<_SwitchGallery> createState() => _SwitchGalleryState();
}

class _SwitchGalleryState extends State<_SwitchGallery> {
  bool _switch1 = true;
  bool _switch2 = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Enabled', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            M3Switch(
              value: _switch1,
              onChanged: (value) => setState(() => _switch1 = value),
            ),
            const SizedBox(width: 16),
            M3Switch(
              value: _switch2,
              onChanged: (value) => setState(() => _switch2 = value),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text('Disabled', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            const M3Switch(
              value: true,
              onChanged: null,
            ),
            const SizedBox(width: 16),
            const M3Switch(
              value: false,
              onChanged: null,
            ),
          ],
        ),
      ],
    );
  }
}

class _ButtonGallery extends StatelessWidget {
  const _ButtonGallery();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        _GallerySection(
          title: 'Filled',
          child: Column(
            children: [
              M3Button.filled(
                onPressed: () {},
                child: const Text('Enabled'),
              ),
              const SizedBox(height: 8),
              M3Button.filled(
                child: const Text('Disabled'),
              ),
            ],
          ),
        ),
        _GallerySection(
          title: 'Tonal',
          child: Column(
            children: [
              M3Button.tonal(
                onPressed: () {},
                child: const Text('Enabled'),
              ),
              const SizedBox(height: 8),
              M3Button.tonal(
                child: const Text('Disabled'),
              ),
            ],
          ),
        ),
        _GallerySection(
          title: 'Outlined',
          child: Column(
            children: [
              M3Button.outlined(
                onPressed: () {},
                child: const Text('Enabled'),
              ),
              const SizedBox(height: 8),
              M3Button.outlined(
                child: const Text('Disabled'),
              ),
            ],
          ),
        ),
        _GallerySection(
          title: 'Elevated',
          child: Column(
            children: [
              M3Button.elevated(
                onPressed: () {},
                child: const Text('Enabled'),
              ),
              const SizedBox(height: 8),
              M3Button.elevated(
                child: const Text('Disabled'),
              ),
            ],
          ),
        ),
        _GallerySection(
          title: 'Text',
          child: Column(
            children: [
              M3Button.text(
                onPressed: () {},
                child: const Text('Enabled'),
              ),
              const SizedBox(height: 8),
              M3Button.text(
                child: const Text('Disabled'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TextFieldGallery extends StatelessWidget {
  const _TextFieldGallery();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Filled', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        M3TextField.filled(
          placeholder: 'Enabled Text Field',
        ),
        const SizedBox(height: 8),
        M3TextField.filled(
          placeholder: 'Disabled Text Field',
          enabled: false,
        ),
        const SizedBox(height: 24),
        const Text('Outlined', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        M3TextField.outlined(
          placeholder: 'Enabled Text Field',
        ),
        const SizedBox(height: 8),
        M3TextField.outlined(
          placeholder: 'Disabled Text Field',
          enabled: false,
        ),
      ],
    );
  }
}

class _GallerySection extends StatelessWidget {
  final String title;
  final Widget child;

  const _GallerySection({
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _RadioGallery extends StatefulWidget {
  const _RadioGallery();

  @override
  State<_RadioGallery> createState() => _RadioGalleryState();
}

class _RadioGalleryState extends State<_RadioGallery> {
  int _radioValue = 1;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Enabled', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            M3Radio<int>(
              value: 1,
              groupValue: _radioValue,
              onChanged: (value) => setState(() => _radioValue = value!),
            ),
            const SizedBox(width: 16),
            M3Radio<int>(
              value: 2,
              groupValue: _radioValue,
              onChanged: (value) => setState(() => _radioValue = value!),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text('Disabled', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            const M3Radio<int>(
              value: 1,
              groupValue: 1,
              onChanged: null,
            ),
            const SizedBox(width: 16),
            const M3Radio<int>(
              value: 2,
              groupValue: 1,
              onChanged: null,
            ),
          ],
        ),
      ],
    );
  }
}
