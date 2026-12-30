import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme;
import 'package:projected/projected.dart';

import '../adapters/m3_adapter.dart';
import '../projectors/m3_overlay_projectors.dart';

/// Material 3 modal dialog container styled via [projectM3Dialog].
class M3Dialog extends StatelessWidget {
  /// Optional header widget shown above [content].
  final Widget? title;

  /// Primary body content displayed inside the dialog.
  final Widget content;

  /// Action buttons rendered along the bottom of the dialog.
  final List<Widget> actions;

  /// Maximum logical width constraint for the dialog surface.
  final double maxWidth;

  /// Creates a Material 3 projected dialog.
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

    return ProjectedDialog(
      projection: projection,
      title: title,
      titleStyle: TextStyle(
        color: tokens.onSurface,
        fontSize: 22,
        fontWeight: FontWeight.w500,
      ),
      content: content,
      actions: actions,
      minWidth: 280,
      maxWidth: maxWidth,
      titleSpacing: 16,
      actionsTopSpacing: 24,
      actionSpacing: 8,
    );
  }
}

/// Material 3 side sheet container styled via [projectM3SideSheet].
class M3SideSheet extends StatelessWidget {
  /// Optional header widget displayed above [child].
  final Widget? title;

  /// Scrollable body content displayed inside the sheet.
  final Widget child;

  /// Optional footer widget pinned beneath [child].
  final Widget? footer;

  /// Target logical width for the side sheet panel.
  final double width;

  /// Screen edge from which the side sheet slides into view.
  final ProjectedSheetSide side;

  /// Creates a Material 3 projected side sheet.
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

    return ProjectedSheet(
      projection: projection,
      side: side,
      width: width,
      title: title,
      titleStyle: TextStyle(
        color: tokens.onSurface,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
      titleSpacing: 16,
      scrollable: true,
      footer: footer,
      child: child,
    );
  }
}

/// Material 3 bottom sheet container styled via [projectM3BottomSheet].
class M3BottomSheet extends StatelessWidget {
  /// Optional header widget displayed above [child].
  final Widget? title;

  /// Primary body content displayed inside the bottom sheet.
  final Widget child;

  /// Whether a drag handle pill is rendered at the top of the sheet.
  final bool showDragHandle;

  /// Creates a Material 3 projected bottom sheet.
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

    return ProjectedSheet(
      projection: projection,
      side: ProjectedSheetSide.bottom,
      maxWidth: 640,
      dragHandle: showDragHandle
          ? Center(
              child: Container(
                width: 32,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: tokens.onSurfaceVariant.withAlpha((255 * 0.4).round()),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            )
          : null,
      title: title,
      titleStyle: TextStyle(
        color: tokens.onSurface,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
      titleSpacing: 12,
      child: child,
    );
  }
}

/// Displays a modal dialog using [showProjectedModal].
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

/// Displays a side sheet anchored to [side] using [showProjectedSheet].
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

/// Displays a bottom sheet using [showProjectedSheet].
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
