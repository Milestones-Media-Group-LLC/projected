import 'package:flutter/cupertino.dart';
import 'package:projected_cupertino/projected_cupertino.dart';

class CupertinoGallery extends StatelessWidget {
  const CupertinoGallery({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Projected Cupertino Gallery'),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Buttons',
                style: CupertinoTheme.of(context).textTheme.navTitleTextStyle.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 16),
              const _CupertinoButtonGallery(),
              const SizedBox(height: 32),
              Text(
                'Switches',
                style: CupertinoTheme.of(context).textTheme.navTitleTextStyle.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 16),
              const _CupertinoSwitchGallery(),
              const SizedBox(height: 32),
              Text(
                'Sliders',
                style: CupertinoTheme.of(context).textTheme.navTitleTextStyle.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 16),
              const _CupertinoSliderGallery(),

              const SizedBox(height: 32),
              Text(
                'Text Fields',
                style: CupertinoTheme.of(context).textTheme.navTitleTextStyle.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 16),
              const _CupertinoTextFieldGallery(),
              const SizedBox(height: 32),
              Text(
                'Checkboxes',
                style: CupertinoTheme.of(context).textTheme.navTitleTextStyle.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 16),
              const _CupertinoCheckboxGallery(),
              const SizedBox(height: 32),
              Text(
                'Radios',
                style: CupertinoTheme.of(context).textTheme.navTitleTextStyle.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 16),
              const _CupertinoRadioGallery(),
            ],
          ),
        ),
      ),
    );
  }
}

class _CupertinoSliderGallery extends StatefulWidget {
  const _CupertinoSliderGallery();

  @override
  State<_CupertinoSliderGallery> createState() => _CupertinoSliderGalleryState();
}

class _CupertinoSliderGalleryState extends State<_CupertinoSliderGallery> {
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
          child: CupertinoProjectedSlider(
            value: _value1,
            onChanged: (value) => setState(() => _value1 = value),
          ),
        ),
        const SizedBox(height: 24),
        const Text('Disabled', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const SizedBox(
          width: 300,
          child: CupertinoProjectedSlider(
            value: 0.5,
            onChanged: null,
          ),
        ),
      ],
    );
  }
}

class _CupertinoSwitchGallery extends StatefulWidget {
  const _CupertinoSwitchGallery();

  @override
  State<_CupertinoSwitchGallery> createState() => _CupertinoSwitchGalleryState();
}

class _CupertinoSwitchGalleryState extends State<_CupertinoSwitchGallery> {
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
            CupertinoProjectedSwitch(
              value: _switch1,
              onChanged: (value) => setState(() => _switch1 = value),
            ),
            const SizedBox(width: 16),
            CupertinoProjectedSwitch(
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
            const CupertinoProjectedSwitch(
              value: true,
              onChanged: null,
            ),
            const SizedBox(width: 16),
            const CupertinoProjectedSwitch(
              value: false,
              onChanged: null,
            ),
          ],
        ),
      ],
    );
  }
}


class _CupertinoButtonGallery extends StatelessWidget {
  const _CupertinoButtonGallery();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        _CupertinoGallerySection(
          title: 'Filled',
          child: Column(
            children: [
              CupertinoProjectedButton.filled(
                onPressed: () {},
                child: const Text('Enabled'),
              ),
              const SizedBox(height: 8),
              CupertinoProjectedButton.filled(
                child: const Text('Disabled'),
              ),
            ],
          ),
        ),
        _CupertinoGallerySection(
          title: 'Tinted',
          child: Column(
            children: [
              CupertinoProjectedButton.tinted(
                onPressed: () {},
                child: const Text('Enabled'),
              ),
              const SizedBox(height: 8),
              CupertinoProjectedButton.tinted(
                child: const Text('Disabled'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CupertinoGallerySection extends StatelessWidget {
  final String title;
  final Widget child;

  const _CupertinoGallerySection({
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(
          color: CupertinoTheme.of(context).primaryColor.withValues(alpha: 0.5),
        ),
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

class _CupertinoTextFieldGallery extends StatelessWidget {
  const _CupertinoTextFieldGallery();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Default', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const CupertinoProjectedTextField(
          placeholder: 'Enter text...',
        ),
        const SizedBox(height: 16),
        const CupertinoProjectedTextField(
          placeholder: 'Disabled',
          enabled: false,
        ),
      ],
    );
  }
}

class _CupertinoCheckboxGallery extends StatefulWidget {
  const _CupertinoCheckboxGallery();

  @override
  State<_CupertinoCheckboxGallery> createState() => _CupertinoCheckboxGalleryState();
}

class _CupertinoCheckboxGalleryState extends State<_CupertinoCheckboxGallery> {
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
            CupertinoProjectedCheckbox(
              value: _checkbox1,
              onChanged: (value) => setState(() => _checkbox1 = value),
            ),
            const SizedBox(width: 16),
            CupertinoProjectedCheckbox(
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
            const CupertinoProjectedCheckbox(
              value: true,
              onChanged: null,
            ),
            const SizedBox(width: 16),
            const CupertinoProjectedCheckbox(
              value: false,
              onChanged: null,
            ),
          ],
        ),
      ],
    );
  }
}

class _CupertinoRadioGallery extends StatefulWidget {
  const _CupertinoRadioGallery();

  @override
  State<_CupertinoRadioGallery> createState() => _CupertinoRadioGalleryState();
}

class _CupertinoRadioGalleryState extends State<_CupertinoRadioGallery> {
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
            CupertinoProjectedRadio<int>(
              value: 1,
              groupValue: _radioValue,
              onChanged: (value) => setState(() => _radioValue = value!),
            ),
            const SizedBox(width: 16),
            CupertinoProjectedRadio<int>(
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
            const CupertinoProjectedRadio<int>(
              value: 1,
              groupValue: 1,
              onChanged: null,
            ),
            const SizedBox(width: 16),
            const CupertinoProjectedRadio<int>(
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
