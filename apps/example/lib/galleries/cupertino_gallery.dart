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
            ],
          ),
        ),
      ),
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
