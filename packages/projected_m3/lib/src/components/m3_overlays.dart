import 'package:flutter/material.dart' show Theme;
import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../adapters/m3_adapter.dart';
import '../projectors/m3_overlay_projectors.dart';

class M3Dialog extends StatelessWidget {
  final Widget? title;
  final Widget content;
  final List<Widget> actions;
  final double maxWidth;

  const M3Dialog({
    super.key,
    this.title,
    required this.content,
    this.actions = const [],
    this.maxWidth = 420,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();
    final projection = projectM3Dialog(tokens, InteractionPhase.idle);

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
                    color: tokens.onSurface,
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                  ),
                  child: title!,
                ),
                const SizedBox(height: 16),
              ],
              content,
              if (actions.isNotEmpty) ...[
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    for (int i = 0; i < actions.length; i++) ...[
                      if (i > 0) const SizedBox(width: 8),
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

class M3SideSheet extends StatelessWidget {
  final Widget? title;
  final Widget child;
  final Widget? footer;
  final double width;
  final ProjectedSheetSide side;

  const M3SideSheet({
    super.key,
    this.title,
    required this.child,
    this.footer,
    this.width = 360,
    this.side = ProjectedSheetSide.right,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();
    final projection = projectM3SideSheet(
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
                    color: tokens.onSurface,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                  child: title!,
                ),
                const SizedBox(height: 16),
              ],
              Expanded(child: SingleChildScrollView(child: child)),
              if (footer != null) ...[const SizedBox(height: 16), footer!],
            ],
          ),
        ),
      ),
    );
  }
}

class M3BottomSheet extends StatelessWidget {
  final Widget? title;
  final Widget child;
  final bool showDragHandle;

  const M3BottomSheet({
    super.key,
    this.title,
    required this.child,
    this.showDragHandle = true,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();
    final projection = projectM3BottomSheet(tokens, InteractionPhase.idle);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 640),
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
                if (showDragHandle)
                  Center(
                    child: Container(
                      width: 32,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: tokens.onSurfaceVariant.withAlpha(
                          (255 * 0.4).round(),
                        ),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                if (title != null) ...[
                  DefaultTextStyle(
                    style: TextStyle(
                      color: tokens.onSurface,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                    child: title!,
                  ),
                  const SizedBox(height: 12),
                ],
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<T?> showM3Dialog<T>({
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

Future<T?> showM3SideSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  ProjectedSheetSide side = ProjectedSheetSide.right,
  bool barrierDismissible = true,
}) {
  return showProjectedSheet<T>(
    context: context,
    builder: builder,
    side: side,
    barrierDismissible: barrierDismissible,
  );
}

Future<T?> showM3BottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
}) {
  return showProjectedSheet<T>(
    context: context,
    builder: builder,
    side: ProjectedSheetSide.bottom,
    barrierDismissible: barrierDismissible,
  );
}
