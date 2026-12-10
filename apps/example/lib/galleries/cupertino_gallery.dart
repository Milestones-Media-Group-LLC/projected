import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Theme;
import 'package:projected/projected.dart';
import 'package:projected_cupertino/projected_cupertino.dart';

class CupertinoGallery extends StatelessWidget {
  const CupertinoGallery({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;
    final textColor = isDark ? CupertinoColors.white : CupertinoColors.black;
    final cupertinoTheme = CupertinoThemeData(
      brightness: brightness,
      primaryColor: isDark
          ? CupertinoColors.systemBlue.darkColor
          : CupertinoColors.activeBlue,
      scaffoldBackgroundColor: isDark
          ? CupertinoColors.systemBackground.darkColor
          : CupertinoColors.systemBackground.color,
      textTheme: CupertinoTextThemeData(
        textStyle: TextStyle(color: textColor),
        navTitleTextStyle: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
          fontSize: 17,
        ),
      ),
    );

    return CupertinoTheme(
      data: cupertinoTheme,
      child: CupertinoPageScaffold(
        backgroundColor: cupertinoTheme.scaffoldBackgroundColor,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Buttons',
                  style: cupertinoTheme.textTheme.navTitleTextStyle.copyWith(
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 16),
                const _CupertinoButtonGallery(),
                const SizedBox(height: 32),
                Text(
                  'Switches',
                  style: cupertinoTheme.textTheme.navTitleTextStyle.copyWith(
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 16),
                const _CupertinoSwitchGallery(),
                const SizedBox(height: 32),
                Text(
                  'Sliders',
                  style: cupertinoTheme.textTheme.navTitleTextStyle.copyWith(
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 16),
                const _CupertinoSliderGallery(),
                const SizedBox(height: 32),
                Text(
                  'Text Fields',
                  style: cupertinoTheme.textTheme.navTitleTextStyle.copyWith(
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 16),
                const _CupertinoTextFieldGallery(),
                const SizedBox(height: 32),
                Text(
                  'Checkboxes',
                  style: cupertinoTheme.textTheme.navTitleTextStyle.copyWith(
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 16),
                const _CupertinoCheckboxGallery(),
                const SizedBox(height: 32),
                Text(
                  'Radios',
                  style: cupertinoTheme.textTheme.navTitleTextStyle.copyWith(
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 16),
                const _CupertinoRadioGallery(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CupertinoSliderGallery extends StatefulWidget {
  const _CupertinoSliderGallery();

  @override
  State<_CupertinoSliderGallery> createState() =>
      _CupertinoSliderGalleryState();
}

class _CupertinoSliderGalleryState extends State<_CupertinoSliderGallery> {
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
          child: CupertinoProjectedSlider(value: 0.5, onChanged: null),
        ),
      ],
    );
  }
}

class _CupertinoSwitchGallery extends StatefulWidget {
  const _CupertinoSwitchGallery();

  @override
  State<_CupertinoSwitchGallery> createState() =>
      _CupertinoSwitchGalleryState();
}

class _CupertinoSwitchGalleryState extends State<_CupertinoSwitchGallery> {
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
        const Row(
          children: [
            CupertinoProjectedSwitch(value: true, onChanged: null),
            SizedBox(width: 16),
            CupertinoProjectedSwitch(value: false, onChanged: null),
          ],
        ),
      ],
    );
  }
}

class _CupertinoButtonGallery extends StatefulWidget {
  const _CupertinoButtonGallery();

  @override
  State<_CupertinoButtonGallery> createState() =>
      _CupertinoButtonGalleryState();
}

class _CupertinoButtonGalleryState extends State<_CupertinoButtonGallery> {
  String _lastAction = 'Tap a button to open a modal or sheet';

  Future<void> _openModal() async {
    final result = await showCupertinoProjectedDialog<String>(
      context: context,
      builder: (dialogContext) => CupertinoProjectedDialog(
        title: const Text('Cupertino Modal'),
        content: const Text(
          'Apple HIG dialog projected from CupertinoTokens in light and dark mode.',
        ),
        actions: [
          CupertinoProjectedButton.tinted(
            onPressed: () =>
                Navigator.of(dialogContext).pop('Dismissed Cupertino modal'),
            child: const Text('Cancel'),
          ),
          CupertinoProjectedButton.filled(
            onPressed: () =>
                Navigator.of(dialogContext).pop('Confirmed Cupertino modal'),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    if (result != null && mounted) {
      setState(() => _lastAction = result);
    }
  }

  Future<void> _openSideSheet() async {
    final result = await showCupertinoProjectedSheet<String>(
      context: context,
      side: ProjectedSheetSide.right,
      builder: (sheetContext) => CupertinoProjectedSheet(
        title: const Text('Inspector'),
        side: ProjectedSheetSide.right,
        footer: Align(
          alignment: Alignment.centerRight,
          child: CupertinoProjectedButton.filled(
            onPressed: () =>
                Navigator.of(sheetContext).pop('Closed Cupertino side sheet'),
            child: const Text('Done'),
          ),
        ),
        child: const Text('Right-edge Cupertino inspector side sheet.'),
      ),
    );
    if (result != null && mounted) {
      setState(() => _lastAction = result);
    }
  }

  Future<void> _openBottomSheet() async {
    final result = await showCupertinoProjectedSheet<String>(
      context: context,
      side: ProjectedSheetSide.bottom,
      builder: (sheetContext) => CupertinoProjectedSheet(
        title: const Text('Cupertino Sheet'),
        footer: Align(
          alignment: Alignment.centerRight,
          child: CupertinoProjectedButton.filled(
            onPressed: () =>
                Navigator.of(sheetContext).pop('Closed Cupertino bottom sheet'),
            child: const Text('Done'),
          ),
        ),
        child: const Text(
          'Projected bottom sheet built on headless showProjectedSheet.',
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
            _CupertinoGallerySection(
              title: 'Filled',
              child: Column(
                children: [
                  CupertinoProjectedButton.filled(
                    onPressed: _openModal,
                    child: const Text('Open Modal'),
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
                    onPressed: _openSideSheet,
                    child: const Text('Side Sheet'),
                  ),
                  const SizedBox(height: 8),
                  CupertinoProjectedButton.tinted(
                    child: const Text('Disabled'),
                  ),
                ],
              ),
            ),
            _CupertinoGallerySection(
              title: 'Sheet',
              child: Column(
                children: [
                  CupertinoProjectedButton.tinted(
                    onPressed: _openBottomSheet,
                    child: const Text('Bottom Sheet'),
                  ),
                  const SizedBox(height: 8),
                  CupertinoProjectedButton.filled(
                    child: const Text('Disabled'),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Status: $_lastAction',
          style: TextStyle(
            color: CupertinoTheme.of(
              context,
            ).textTheme.textStyle.color?.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}

class _CupertinoGallerySection extends StatelessWidget {
  final String title;
  final Widget child;

  const _CupertinoGallerySection({required this.title, required this.child});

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

class _CupertinoTextFieldGallery extends StatefulWidget {
  const _CupertinoTextFieldGallery();

  @override
  State<_CupertinoTextFieldGallery> createState() =>
      _CupertinoTextFieldGalleryState();
}

class _CupertinoTextFieldGalleryState
    extends State<_CupertinoTextFieldGallery> {
  String _text = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _text.isEmpty ? 'Default' : 'Default ("$_text")',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        CupertinoProjectedTextField(
          placeholder: 'Enter text...',
          onChanged: (value) => setState(() => _text = value),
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
  State<_CupertinoCheckboxGallery> createState() =>
      _CupertinoCheckboxGalleryState();
}

class _CupertinoCheckboxGalleryState extends State<_CupertinoCheckboxGallery> {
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
        const Row(
          children: [
            CupertinoProjectedCheckbox(value: true, onChanged: null),
            SizedBox(width: 16),
            CupertinoProjectedCheckbox(value: false, onChanged: null),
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
        Text(
          'Enabled (Option $_radioValue)',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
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
        const Row(
          children: [
            CupertinoProjectedRadio<int>(
              value: 1,
              groupValue: 1,
              onChanged: null,
            ),
            SizedBox(width: 16),
            CupertinoProjectedRadio<int>(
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
