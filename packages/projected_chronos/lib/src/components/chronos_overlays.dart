import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../projectors/chronos_overlay_projectors.dart';
import '../tokens/chronos_tokens.dart';

class ChronosModal extends StatelessWidget {
  final Widget? title;
  final Widget content;
  final List<Widget> actions;
  final ChronosTokens tokens;
  final double maxWidth;

  const ChronosModal({
    super.key,
    this.title,
    required this.content,
    required this.tokens,
    this.actions = const [],
    this.maxWidth = 420,
  });

  @override
  Widget build(BuildContext context) {
    final projection = projectChronosModal(tokens, InteractionPhase.idle);

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth, minWidth: 280),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ProjectedSurface(
          projection: projection,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (title != null) ...[
                DefaultTextStyle(
                  style: TextStyle(
                    fontFamily: 'monospace',
                    color: tokens.accent,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                  child: title!,
                ),
                const SizedBox(height: 12),
              ],
              content,
              if (actions.isNotEmpty) ...[
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    for (int i = 0; i < actions.length; i++) ...[
                      if (i > 0) const SizedBox(width: 10),
                      actions[i],
                    ],
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class ChronosSideSheet extends StatelessWidget {
  final Widget? title;
  final Widget child;
  final Widget? footer;
  final ChronosTokens tokens;
  final double width;
  final ProjectedSheetSide side;

  const ChronosSideSheet({
    super.key,
    this.title,
    required this.child,
    required this.tokens,
    this.footer,
    this.width = 360,
    this.side = ProjectedSheetSide.right,
  });

  @override
  Widget build(BuildContext context) {
    final projection = projectChronosSideSheet(
      tokens,
      InteractionPhase.idle,
      side: side,
    );

    final maxSheetWidth = MediaQuery.sizeOf(context).width * 0.85;
    final effectiveWidth = width < maxSheetWidth ? width : maxSheetWidth;

    return SizedBox(
      width: effectiveWidth,
      height: double.infinity,
      child: ProjectedSurface(
        projection: projection,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (title != null) ...[
                DefaultTextStyle(
                  style: TextStyle(
                    fontFamily: 'monospace',
                    color: tokens.accent,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                  child: title!,
                ),
                const SizedBox(height: 16),
              ],
              Expanded(child: child),
              if (footer != null) ...[const SizedBox(height: 16), footer!],
            ],
          ),
        ),
      ),
    );
  }
}

class ChronosBottomSheet extends StatelessWidget {
  final Widget? title;
  final Widget child;
  final Widget? footer;
  final ChronosTokens tokens;
  final bool showHandle;

  const ChronosBottomSheet({
    super.key,
    this.title,
    required this.child,
    required this.tokens,
    this.footer,
    this.showHandle = true,
  });

  @override
  Widget build(BuildContext context) {
    final projection = projectChronosBottomSheet(tokens, InteractionPhase.idle);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 680),
      child: SizedBox(
        width: double.infinity,
        child: ProjectedSurface(
          projection: projection,
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (showHandle)
                  Center(
                    child: Container(
                      width: 40,
                      height: 3,
                      margin: const EdgeInsets.only(bottom: 14),
                      color: tokens.accent,
                    ),
                  ),
                if (title != null) ...[
                  DefaultTextStyle(
                    style: TextStyle(
                      fontFamily: 'monospace',
                      color: tokens.accent,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                    child: title!,
                  ),
                  const SizedBox(height: 12),
                ],
                child,
                if (footer != null) ...[const SizedBox(height: 16), footer!],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<T?> showChronosModal<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
}) {
  return showProjectedModal<T>(
    context: context,
    builder: builder,
    barrierDismissible: barrierDismissible,
  );
}

Future<T?> showChronosSideSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  ProjectedSheetSide side = ProjectedSheetSide.right,
  bool barrierDismissible = true,
}) {
  return showProjectedSheet<T>(
    context: context,
    side: side,
    barrierDismissible: barrierDismissible,
    builder: builder,
  );
}

Future<T?> showChronosBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
}) {
  return showProjectedSheet<T>(
    context: context,
    side: ProjectedSheetSide.bottom,
    barrierDismissible: barrierDismissible,
    builder: builder,
  );
}
