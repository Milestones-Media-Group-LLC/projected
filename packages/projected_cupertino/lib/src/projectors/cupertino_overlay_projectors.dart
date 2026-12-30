import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:projected/projected.dart';

import '../tokens/cupertino_tokens.dart';

/// Projects a Cupertino modal dialog surface for [tokens] and [phase].
SurfaceProjection projectCupertinoDialog(
  CupertinoTokens tokens,
  InteractionPhase phase,
) {
  final isDark = tokens.background.computeLuminance() < 0.5;
  final surfaceColor = isDark
      ? const Color(0xFF1C1C1E)
      : const Color(0xFFF2F2F7);

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: surfaceColor,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(
        color: tokens.onBackground.withAlpha((255 * 0.12).round()),
        width: 0.5,
      ),
      boxShadow: const [
        BoxShadow(
          color: Color(0x33000000),
          blurRadius: 24,
          offset: Offset(0, 8),
        ),
      ],
    ),
    contentColor: tokens.onBackground,
    textStyle: TextStyle(
      color: tokens.onBackground,
      fontSize: 15,
      height: 1.35,
    ),
    padding: const EdgeInsets.all(20),
  );
}

/// Projects a Cupertino sheet surface anchored to [side] for [tokens] and
/// [phase].
SurfaceProjection projectCupertinoSheet(
  CupertinoTokens tokens,
  InteractionPhase phase, {
  ProjectedSheetSide side = ProjectedSheetSide.bottom,
}) {
  final isDark = tokens.background.computeLuminance() < 0.5;
  final surfaceColor = isDark
      ? const Color(0xFF1C1C1E)
      : const Color(0xFFFFFFFF);
  final radius = switch (side) {
    ProjectedSheetSide.left => const BorderRadius.horizontal(
      right: Radius.circular(16),
    ),
    ProjectedSheetSide.right => const BorderRadius.horizontal(
      left: Radius.circular(16),
    ),
    ProjectedSheetSide.bottom => const BorderRadius.vertical(
      top: Radius.circular(16),
    ),
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: surfaceColor,
      borderRadius: radius,
      border: Border.all(
        color: tokens.onBackground.withAlpha((255 * 0.12).round()),
        width: 0.5,
      ),
      boxShadow: const [
        BoxShadow(
          color: Color(0x33000000),
          blurRadius: 20,
          offset: Offset(0, -4),
        ),
      ],
    ),
    contentColor: tokens.onBackground,
    textStyle: TextStyle(
      color: tokens.onBackground,
      fontSize: 15,
      height: 1.35,
    ),
    padding: const EdgeInsets.all(20),
  );
}
