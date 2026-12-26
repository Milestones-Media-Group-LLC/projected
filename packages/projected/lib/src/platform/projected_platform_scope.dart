import 'package:flutter/widgets.dart';

import 'platform_target.dart';

/// [InheritedWidget] providing a resolved [PlatformTarget] to descendant widgets.
class ProjectedPlatformScope extends InheritedWidget {
  final PlatformTarget target;

  const ProjectedPlatformScope({
    super.key,
    required this.target,
    required super.child,
  });

  static PlatformTarget? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<ProjectedPlatformScope>()
        ?.target;
  }

  static PlatformTarget of(BuildContext context) {
    return maybeOf(context) ?? PlatformTarget.fromContext(context);
  }

  @override
  bool updateShouldNotify(ProjectedPlatformScope oldWidget) {
    return target != oldWidget.target;
  }
}
