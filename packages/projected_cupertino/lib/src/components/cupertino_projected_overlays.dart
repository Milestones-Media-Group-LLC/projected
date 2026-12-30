import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';

import '../adapters/cupertino_adapter.dart';
import '../projectors/cupertino_overlay_projectors.dart';

/// Cupertino modal dialog container styled via [projectCupertinoDialog].
class CupertinoProjectedDialog extends StatelessWidget {
  /// Optional header widget shown above [content].
  final Widget? title;

  /// Primary body content of the dialog.
  final Widget content;

  /// Action buttons rendered along the bottom of the dialog.
  final List<Widget> actions;

  /// Maximum logical width constraint for the dialog surface.
  final double maxWidth;

  /// Creates a Cupertino projected dialog.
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

/// Cupertino sheet container styled via [projectCupertinoSheet].
class CupertinoProjectedSheet extends StatelessWidget {
  /// Optional header widget displayed above [child].
  final Widget? title;

  /// Main content rendered inside the sheet.
  final Widget child;

  /// Optional footer widget pinned below [child].
  final Widget? footer;

  /// Screen edge from which the sheet slides into view.
  final ProjectedSheetSide side;

  /// Target width for left- or right-anchored sheets.
  final double width;

  /// Creates a Cupertino projected sheet.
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

/// Displays a modal dialog inheriting the ambient [CupertinoTheme].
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

/// Displays a sheet anchored to [side] inheriting the ambient [CupertinoTheme].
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
