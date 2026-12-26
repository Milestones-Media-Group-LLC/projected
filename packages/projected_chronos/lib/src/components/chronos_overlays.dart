import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../projectors/chronos_overlay_projectors.dart';
import '../tokens/chronos_tokens.dart';

/// Centered tactical dialog surface projected from [ChronosTokens].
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

    return ProjectedDialog(
      projection: projection,
      title: title,
      titleStyle: TextStyle(
        fontFamily: 'monospace',
        color: tokens.accent,
        fontSize: 16,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
      content: content,
      actions: actions,
      minWidth: 280,
      maxWidth: maxWidth,
      titleSpacing: 12,
      actionsTopSpacing: 20,
      actionSpacing: 10,
    );
  }
}

/// Edge-anchored inspection drawer projected from [ChronosTokens].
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

    return ProjectedSheet(
      projection: projection,
      side: side,
      width: width,
      title: title,
      titleStyle: TextStyle(
        fontFamily: 'monospace',
        color: tokens.accent,
        fontSize: 16,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
      titleSpacing: 16,
      footer: footer,
      child: child,
    );
  }
}

/// Bottom-anchored action or telemetry sheet projected from [ChronosTokens].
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

    return ProjectedSheet(
      projection: projection,
      side: ProjectedSheetSide.bottom,
      maxWidth: 680,
      dragHandle: showHandle
          ? Center(
              child: Container(
                width: 40,
                height: 3,
                margin: const EdgeInsets.only(bottom: 14),
                color: tokens.accent,
              ),
            )
          : null,
      title: title,
      titleStyle: TextStyle(
        fontFamily: 'monospace',
        color: tokens.accent,
        fontSize: 16,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
      titleSpacing: 12,
      footer: footer,
      child: child,
    );
  }
}

/// Displays a [ChronosModal] overlay route using pure Flutter widgets.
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

/// Displays a [ChronosSideSheet] overlay route anchored to the viewport edge.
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

/// Displays a [ChronosBottomSheet] overlay route anchored to the viewport bottom.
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
