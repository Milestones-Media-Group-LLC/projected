import 'package:cupertino_ui/cupertino_ui.dart';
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

    return ProjectedDialog(
      projection: projection,
      title: title,
      titleStyle: TextStyle(
        color: tokens.onBackground,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      titleTextAlign: TextAlign.center,
      content: content,
      actions: actions,
      minWidth: 260,
      maxWidth: maxWidth,
      titleSpacing: 12,
      actionsTopSpacing: 20,
      actionSpacing: 10,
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

    return ProjectedSheet(
      projection: projection,
      side: side,
      width: width,
      maxWidth: 640,
      dragHandle: isVertical
          ? Center(
              child: Container(
                width: 36,
                height: 5,
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: tokens.onBackground.withAlpha((255 * 0.25).round()),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            )
          : null,
      title: title,
      titleStyle: TextStyle(
        color: tokens.onBackground,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      titleSpacing: 12,
      footer: footer,
      child: child,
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
