import 'package:flutter/widgets.dart';

import '../pack/projected_slot.dart';
import '../pack/projected_theme_pack.dart';
import '../pack/projected_theme_pack_scope.dart';
import '../platform/projected_platform_scope.dart';
import '../primitives/projected_surface.dart';
import '../projections/surface_projection.dart';

/// Pack-agnostic status badge widget resolved from [ProjectedThemePackScope].
class ProjectedBadge extends StatelessWidget {
  final Widget child;
  final Widget? icon;
  final ProjectedTone tone;
  final String? semanticLabel;
  final ProjectedSlot<ProjectedTone>? slot;
  final ProjectedThemePack? pack;

  const ProjectedBadge({
    super.key,
    required this.child,
    this.icon,
    this.tone = ProjectedTone.neutral,
    this.semanticLabel,
    this.slot,
    this.pack,
  });

  @override
  Widget build(BuildContext context) {
    final ProjectedThemePack activePack =
        pack ?? ProjectedThemePackScope.of(context);
    final ProjectedSlot<ProjectedTone> effectiveSlot =
        slot ?? ProjectedSlots.badge;
    final SurfaceProjection projection = activePack.project<ProjectedTone>(
      effectiveSlot,
      tone,
      platformTarget: ProjectedPlatformScope.maybeOf(context),
    );

    final Widget content = ExcludeSemantics(
      excluding: semanticLabel != null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            IconTheme(
              data: IconThemeData(color: projection.contentColor, size: 12),
              child: icon!,
            ),
            const SizedBox(width: 4),
          ],
          DefaultTextStyle(
            style: projection.textStyle ?? const TextStyle(),
            child: child,
          ),
        ],
      ),
    );

    return Semantics(
      container: true,
      label: semanticLabel,
      child: activePack.wrapSurfaceChrome(
        context,
        slot: effectiveSlot,
        projection: projection,
        state: tone,
        child: ProjectedSurface.flat(projection: projection, child: content),
      ),
    );
  }
}
