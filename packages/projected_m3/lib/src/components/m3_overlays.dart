import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme;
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
