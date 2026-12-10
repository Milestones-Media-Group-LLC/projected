import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';
import '../adapters/cupertino_adapter.dart';
import '../projectors/cupertino_overlay_projectors.dart';

class CupertinoProjectedDialog extends StatelessWidget {
  final Widget? title;
  final Widget content;
  final List<Widget> actions;
  final double maxWidth;

  const CupertinoProjectedDialog({
    super.key,
    this.title,
    required this.content,
    this.actions = const [],
    this.maxWidth = 340,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();
    final projection = projectCupertinoDialog(tokens, InteractionPhase.idle);

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth, minWidth: 260),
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
                    color: tokens.onBackground,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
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

class CupertinoProjectedSheet extends StatelessWidget {
  final Widget? title;
  final Widget child;
  final Widget? footer;
  final ProjectedSheetSide side;
  final double width;

  const CupertinoProjectedSheet({
    super.key,
    this.title,
    required this.child,
    this.footer,
    this.side = ProjectedSheetSide.bottom,
    this.width = 360,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();
    final projection = projectCupertinoSheet(
      tokens,
      InteractionPhase.idle,
      side: side,
    );
    final isVertical = side == ProjectedSheetSide.bottom;

    final inner = SafeArea(
      top: !isVertical,
      child: Column(
        mainAxisSize: isVertical ? MainAxisSize.min : MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (isVertical)
            Center(
              child: Container(
                width: 36,
                height: 5,
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: tokens.onBackground.withAlpha((255 * 0.25).round()),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          if (title != null) ...[
            DefaultTextStyle(
              style: TextStyle(
                color: tokens.onBackground,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              child: title!,
            ),
            const SizedBox(height: 12),
          ],
          if (isVertical) child else Expanded(child: child),
          if (footer != null) ...[const SizedBox(height: 16), footer!],
        ],
      ),
    );

    if (isVertical) {
      return ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: SizedBox(
          width: double.infinity,
          child: ProjectedSurface(projection: projection, child: inner),
        ),
      );
    }

    final maxSheetWidth = MediaQuery.sizeOf(context).width * 0.85;
    final effectiveWidth = width < maxSheetWidth ? width : maxSheetWidth;

    return SizedBox(
      width: effectiveWidth,
      height: double.infinity,
      child: ProjectedSurface(projection: projection, child: inner),
    );
  }
}

Future<T?> showCupertinoProjectedDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
}) {
  final inheritedTheme = CupertinoTheme.of(context);
  return showProjectedModal<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (dialogContext) =>
        CupertinoTheme(data: inheritedTheme, child: builder(dialogContext)),
  );
}

Future<T?> showCupertinoProjectedSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  ProjectedSheetSide side = ProjectedSheetSide.bottom,
  bool barrierDismissible = true,
}) {
  final inheritedTheme = CupertinoTheme.of(context);
  return showProjectedSheet<T>(
    context: context,
    side: side,
    barrierDismissible: barrierDismissible,
    builder: (sheetContext) =>
        CupertinoTheme(data: inheritedTheme, child: builder(sheetContext)),
  );
}
