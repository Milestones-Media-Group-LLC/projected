import 'package:flutter/widgets.dart';

/// Edge from which a projected sheet slides into view.
enum ProjectedSheetSide { left, right, bottom }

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
