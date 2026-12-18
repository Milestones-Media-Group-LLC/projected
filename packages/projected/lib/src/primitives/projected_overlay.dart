import 'package:flutter/widgets.dart';

import '../projections/surface_projection.dart';
import 'projected_surface.dart';

/// Edge from which a projected sheet slides into view.
enum ProjectedSheetSide { left, right, bottom }

/// Headless dialog layout primitive owning width constraints, outer padding,
/// [ProjectedSurface] framing, optional title styling, content slot, and
/// spaced action rows.
class ProjectedDialog extends StatelessWidget {
  final SurfaceProjection projection;
  final Widget? title;
  final TextStyle? titleStyle;
  final TextAlign? titleTextAlign;
  final Widget content;
  final List<Widget> actions;
  final double minWidth;
  final double maxWidth;
  final EdgeInsetsGeometry outerPadding;
  final double titleSpacing;
  final double actionsTopSpacing;
  final double actionSpacing;

  const ProjectedDialog({
    super.key,
    required this.projection,
    this.title,
    this.titleStyle,
    this.titleTextAlign,
    required this.content,
    this.actions = const [],
    this.minWidth = 280,
    this.maxWidth = 420,
    this.outerPadding = const EdgeInsets.all(24),
    this.titleSpacing = 16,
    this.actionsTopSpacing = 24,
    this.actionSpacing = 8,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth, minWidth: minWidth),
      child: Padding(
        padding: outerPadding,
        child: ProjectedSurface(
          projection: projection,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (title != null) ...[
                if (titleStyle != null)
                  DefaultTextStyle(
                    style: titleStyle!,
                    textAlign: titleTextAlign,
                    child: title!,
                  )
                else if (titleTextAlign != null)
                  DefaultTextStyle.merge(
                    textAlign: titleTextAlign,
                    child: title!,
                  )
                else
                  title!,
                SizedBox(height: titleSpacing),
              ],
              content,
              if (actions.isNotEmpty) ...[
                SizedBox(height: actionsTopSpacing),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    for (int i = 0; i < actions.length; i++) ...[
                      if (i > 0) SizedBox(width: actionSpacing),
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

/// Headless sheet layout primitive supporting side sheets (with responsive
/// viewport width clamping) and bottom sheets (with `maxWidth` constraints),
/// [ProjectedSurface] framing, [SafeArea], optional drag handle, title styling,
/// optional scrollable body, and footer slot.
class ProjectedSheet extends StatelessWidget {
  final SurfaceProjection projection;
  final ProjectedSheetSide side;
  final Widget? title;
  final TextStyle? titleStyle;
  final Widget child;
  final Widget? footer;
  final Widget? dragHandle;
  final double width;
  final double maxWidth;
  final double maxViewportWidthFraction;
  final bool scrollable;
  final double titleSpacing;
  final double footerSpacing;

  const ProjectedSheet({
    super.key,
    required this.projection,
    this.side = ProjectedSheetSide.bottom,
    this.title,
    this.titleStyle,
    required this.child,
    this.footer,
    this.dragHandle,
    this.width = 360,
    this.maxWidth = 640,
    this.maxViewportWidthFraction = 0.85,
    this.scrollable = false,
    this.titleSpacing = 12,
    this.footerSpacing = 16,
  });

  @override
  Widget build(BuildContext context) {
    final isVertical = side == ProjectedSheetSide.bottom;
    final body = scrollable ? SingleChildScrollView(child: child) : child;

    final inner = SafeArea(
      top: !isVertical,
      child: Column(
        mainAxisSize: isVertical ? MainAxisSize.min : MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ?dragHandle,
          if (title != null) ...[
            if (titleStyle != null)
              DefaultTextStyle(style: titleStyle!, child: title!)
            else
              title!,
            SizedBox(height: titleSpacing),
          ],
          if (isVertical) body else Expanded(child: body),
          if (footer != null) ...[SizedBox(height: footerSpacing), footer!],
        ],
      ),
    );

    if (isVertical) {
      return ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: SizedBox(
          width: double.infinity,
          child: ProjectedSurface(projection: projection, child: inner),
        ),
      );
    }

    final maxSheetWidth =
        MediaQuery.sizeOf(context).width * maxViewportWidthFraction;
    final effectiveWidth = width < maxSheetWidth ? width : maxSheetWidth;

    return SizedBox(
      width: effectiveWidth,
      height: double.infinity,
      child: ProjectedSurface(projection: projection, child: inner),
    );
  }
}

/// Displays a headless modal dialog using only `package:flutter/widgets.dart`.
Future<T?> showProjectedModal<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  Color barrierColor = const Color(0x8A000000),
  bool barrierDismissible = true,
  String barrierLabel = 'Dismiss',
  Duration transitionDuration = const Duration(milliseconds: 180),
  bool useRootNavigator = true,
}) {
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierLabel: barrierLabel,
    barrierColor: barrierColor,
    transitionDuration: transitionDuration,
    useRootNavigator: useRootNavigator,
    pageBuilder: (dialogContext, animation, secondaryAnimation) {
      return SafeArea(child: Center(child: builder(dialogContext)));
    },
    transitionBuilder: (dialogContext, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.94, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  );
}

/// Displays a headless slide-in side sheet or bottom sheet using only
/// `package:flutter/widgets.dart`.
Future<T?> showProjectedSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  ProjectedSheetSide side = ProjectedSheetSide.right,
  Color barrierColor = const Color(0x8A000000),
  bool barrierDismissible = true,
  String barrierLabel = 'Dismiss',
  Duration transitionDuration = const Duration(milliseconds: 220),
  bool useRootNavigator = true,
}) {
  final alignment = switch (side) {
    ProjectedSheetSide.left => Alignment.centerLeft,
    ProjectedSheetSide.right => Alignment.centerRight,
    ProjectedSheetSide.bottom => Alignment.bottomCenter,
  };

  final beginOffset = switch (side) {
    ProjectedSheetSide.left => const Offset(-1.0, 0.0),
    ProjectedSheetSide.right => const Offset(1.0, 0.0),
    ProjectedSheetSide.bottom => const Offset(0.0, 1.0),
  };

  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierLabel: barrierLabel,
    barrierColor: barrierColor,
    transitionDuration: transitionDuration,
    useRootNavigator: useRootNavigator,
    pageBuilder: (sheetContext, animation, secondaryAnimation) {
      return Align(alignment: alignment, child: builder(sheetContext));
    },
    transitionBuilder: (sheetContext, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return SlideTransition(
        position: Tween<Offset>(
          begin: beginOffset,
          end: Offset.zero,
        ).animate(curved),
        child: child,
      );
    },
  );
}
