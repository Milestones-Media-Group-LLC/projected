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
          Text('Buttons', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          const _ButtonGallery(),
          const SizedBox(height: 32),
          Text(
            'Button Groups',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          const _ButtonGroupGallery(),
          const SizedBox(height: 32),
          Text('Radios', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          const _RadioGallery(),
          const SizedBox(height: 32),
          Text(
            'Text Fields',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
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
        Text(
          'Enabled (${(_value1 * 100).round()}%)',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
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
          child: M3Slider(value: 0.5, onChanged: null),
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
        Text(
          'Enabled (${_checkbox1 ? 'Checked' : 'Unchecked'} / ${_checkbox2 ? 'Checked' : 'Unchecked'})',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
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
        const Row(
          children: [
            M3Checkbox(value: true, onChanged: null),
            SizedBox(width: 16),
            M3Checkbox(value: false, onChanged: null),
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
        Text(
          'Enabled (${_switch1 ? 'ON' : 'OFF'} / ${_switch2 ? 'ON' : 'OFF'})',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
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
        const Row(
          children: [
            M3Switch(value: true, onChanged: null),
            SizedBox(width: 16),
            M3Switch(value: false, onChanged: null),
          ],
        ),
      ],
    );
  }
}

class _ButtonGallery extends StatefulWidget {
  const _ButtonGallery();

  @override
  State<_ButtonGallery> createState() => _ButtonGalleryState();
}

class _ButtonGalleryState extends State<_ButtonGallery> {
  int _elevatedCount = 0;
  String _lastAction = 'Tap any button to trigger an action or overlay';

  Future<void> _openModal() async {
    final result = await showM3Dialog<String>(
      context: context,
      builder: (dialogContext) => M3Dialog(
        title: const Text('Projected M3 Dialog'),
        content: const Text(
          'Rendered via headless showProjectedModal and M3 surface projections.',
        ),
        actions: [
          M3Button.text(
            onPressed: () => Navigator.of(dialogContext).pop('Cancelled modal'),
            child: const Text('Cancel'),
          ),
          M3Button.filled(
            onPressed: () => Navigator.of(dialogContext).pop('Confirmed modal'),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
    if (result != null && mounted) {
      setState(() => _lastAction = result);
    }
  }

  Future<void> _openSideSheet() async {
    final result = await showM3SideSheet<String>(
      context: context,
      builder: (sheetContext) => M3SideSheet(
        title: const Text('M3 Side Sheet'),
        footer: Align(
          alignment: Alignment.centerRight,
          child: M3Button.filled(
            onPressed: () => Navigator.of(sheetContext).pop('Saved side sheet'),
            child: const Text('Done'),
          ),
        ),
        child: const Text(
          'Slide-in side panel built on showProjectedSheet without Material scaffold dependencies.',
        ),
      ),
    );
    if (result != null && mounted) {
      setState(() => _lastAction = result);
    }
  }

  Future<void> _openBottomSheet() async {
    final result = await showM3BottomSheet<String>(
      context: context,
      builder: (sheetContext) => M3BottomSheet(
        title: const Text('M3 Bottom Sheet'),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Projected bottom sheet with drag handle and deterministic surface tokens.',
            ),
            const SizedBox(height: 16),
            M3Button.tonal(
              onPressed: () =>
                  Navigator.of(sheetContext).pop('Closed bottom sheet'),
              child: const Text('Close Sheet'),
            ),
          ],
        ),
      ),
    );
    if (result != null && mounted) {
      setState(() => _lastAction = result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _GallerySection(
              title: 'Filled',
              child: Column(
                children: [
                  M3Button.filled(
                    onPressed: _openModal,
                    child: const Text('Open Modal'),
                  ),
                  const SizedBox(height: 8),
                  M3Button.filled(child: const Text('Disabled')),
                ],
              ),
            ),
            _GallerySection(
              title: 'Tonal',
              child: Column(
                children: [
                  M3Button.tonal(
                    onPressed: _openSideSheet,
                    child: const Text('Side Sheet'),
                  ),
                  const SizedBox(height: 8),
                  M3Button.tonal(child: const Text('Disabled')),
                ],
              ),
            ),
            _GallerySection(
              title: 'Outlined',
              child: Column(
                children: [
                  M3Button.outlined(
                    onPressed: _openBottomSheet,
                    child: const Text('Bottom Sheet'),
                  ),
                  const SizedBox(height: 8),
                  M3Button.outlined(child: const Text('Disabled')),
                ],
              ),
            ),
            _GallerySection(
              title: 'Elevated',
              child: Column(
                children: [
                  M3Button.elevated(
                    onPressed: () => setState(() {
                      _elevatedCount++;
                      _lastAction = 'Incremented counter to $_elevatedCount';
                    }),
                    child: Text(
                      _elevatedCount == 0 ? 'Count' : 'Count ($_elevatedCount)',
                    ),
                  ),
                  const SizedBox(height: 8),
                  M3Button.elevated(child: const Text('Disabled')),
                ],
              ),
            ),
            _GallerySection(
              title: 'Text',
              child: Column(
                children: [
                  M3Button.text(
                    onPressed: () => setState(() {
                      _elevatedCount = 0;
                      _lastAction = 'Reset gallery state';
                    }),
                    child: const Text('Reset'),
                  ),
                  const SizedBox(height: 8),
                  M3Button.text(child: const Text('Disabled')),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Status: $_lastAction',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _ButtonGroupGallery extends StatefulWidget {
  const _ButtonGroupGallery();

  @override
  State<_ButtonGroupGallery> createState() => _ButtonGroupGalleryState();
}

class _ButtonGroupGalleryState extends State<_ButtonGroupGallery> {
  Set<String> _view = {'day'};
  Set<String> _formats = {'bold'};

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 24,
      runSpacing: 16,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Single Select (${_view.first})',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            M3ButtonGroup<String>(
              selected: _view,
              onSelectionChanged: (next) => setState(() => _view = next),
              items: const [
                M3ButtonGroupItem(value: 'day', label: Text('Day')),
                M3ButtonGroupItem(value: 'week', label: Text('Week')),
                M3ButtonGroupItem(value: 'month', label: Text('Month')),
              ],
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Multi Select (${_formats.isEmpty ? 'none' : _formats.join(', ')})',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            M3ButtonGroup<String>(
              selected: _formats,
              multiSelectionEnabled: true,
              emptySelectionAllowed: true,
              onSelectionChanged: (next) => setState(() => _formats = next),
              items: const [
                M3ButtonGroupItem(value: 'bold', label: Text('Bold')),
                M3ButtonGroupItem(value: 'italic', label: Text('Italic')),
                M3ButtonGroupItem(value: 'underline', label: Text('Underline')),
              ],
            ),
          ],
        ),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Disabled', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            M3ButtonGroup<String>(
              selected: {'locked'},
              onSelectionChanged: null,
              items: [
                M3ButtonGroupItem(value: 'locked', label: Text('Locked')),
                M3ButtonGroupItem(value: 'off', label: Text('Off')),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class _TextFieldGallery extends StatefulWidget {
  const _TextFieldGallery();

  @override
  State<_TextFieldGallery> createState() => _TextFieldGalleryState();
}

class _TextFieldGalleryState extends State<_TextFieldGallery> {
  String _filledValue = '';
  String _outlinedValue = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _filledValue.isEmpty ? 'Filled' : 'Filled ("$_filledValue")',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        M3TextField.filled(
          placeholder: 'Enabled Text Field',
          onChanged: (value) => setState(() => _filledValue = value),
        ),
        const SizedBox(height: 8),
        M3TextField.filled(placeholder: 'Disabled Text Field', enabled: false),
        const SizedBox(height: 24),
        Text(
          _outlinedValue.isEmpty ? 'Outlined' : 'Outlined ("$_outlinedValue")',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        M3TextField.outlined(
          placeholder: 'Enabled Text Field',
          onChanged: (value) => setState(() => _outlinedValue = value),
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

  const _GallerySection({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final cardWidth = screenWidth < 500 ? (screenWidth - 48 - 16) / 2 : 200.0;

    return Container(
      width: cardWidth.clamp(156.0, 220.0),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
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
        Text(
          'Enabled (Option $_radioValue)',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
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
        const Row(
          children: [
            M3Radio<int>(value: 1, groupValue: 1, onChanged: null),
            SizedBox(width: 16),
            M3Radio<int>(value: 2, groupValue: 1, onChanged: null),
          ],
        ),
      ],
    );
  }
}
