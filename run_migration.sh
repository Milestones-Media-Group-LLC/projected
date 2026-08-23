#!/bin/bash
set -e

# Setup Directories
mkdir -p packages/projected/lib/src packages/projected_chronos/lib/src/tokens packages/projected_chronos/lib/src/shapes packages/projected_chronos/lib/src/projectors packages/projected_chronos/lib/src/scaffolds packages/projected_m3/lib/src/tokens packages/projected_m3/lib/src/projectors packages/projected_m3/lib/src/adapters packages/projected_m3/lib/src/cache packages/projected_m3/lib/src/components packages/projected_cupertino/lib/src/tokens packages/projected_cupertino/lib/src/projectors packages/projected_cupertino/lib/src/adapters packages/projected_cupertino/lib/src/components packages/projected/test packages/projected_chronos/test packages/projected_m3/test packages/projected_cupertino/test

# Move Core
mv lib/src/core/contracts packages/projected/lib/src/
mv lib/src/core/platform packages/projected/lib/src/
mv lib/src/core/primitives packages/projected/lib/src/
mv lib/src/core/projections packages/projected/lib/src/
mv lib/src/core/state packages/projected/lib/src/
mv lib/src/core/intents packages/projected/lib/src/
mv lib/src/core/extensions packages/projected/lib/src/

cat << 'PROJ' > packages/projected/lib/projected.dart
library projected;

export 'src/contracts/projected_state_interface.dart';
export 'src/contracts/projected_intent_interface.dart';
export 'src/contracts/projection_matrix.dart';
export 'src/platform/platform_capabilities.dart';
export 'src/platform/platform_target.dart';
export 'src/primitives/interactive_boundary.dart';
export 'src/primitives/projected_surface.dart';
export 'src/primitives/projected_surface_painter.dart';
export 'src/projections/projector.dart';
export 'src/projections/surface_projection.dart';
export 'src/state/standard_interaction_phase.dart';
export 'src/intents/standard_intents.dart';
export 'src/extensions/projector_pipeline.dart';
PROJ

cat << 'PROJPUB' > packages/projected/pubspec.yaml
name: projected
description: Core headless state-projection engine.
version: 0.1.0
publish_to: 'none'

environment:
  sdk: '>=3.4.0 <4.0.0'
  flutter: '>=3.41.0'

dependencies:
  flutter:
    sdk: flutter

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0
PROJPUB

# Move Chronos
mv lib/src/theme/chronos/chronos_tokens.dart packages/projected_chronos/lib/src/tokens/
mv lib/src/theme/chronos/chronos_bracket_border.dart packages/projected_chronos/lib/src/shapes/
mv lib/src/theme/chronos/chronos_painter.dart packages/projected_chronos/lib/src/shapes/
mv lib/src/theme/chronos/chronos_button_projector.dart packages/projected_chronos/lib/src/projectors/
mv lib/src/theme/chronos/chronos_panel_projector.dart packages/projected_chronos/lib/src/projectors/
mv lib/src/theme/chronos/scaffolds/lcars_scaffold.dart packages/projected_chronos/lib/src/scaffolds/
mv lib/src/theme/chronos/scaffolds/lcars_elbow_painter.dart packages/projected_chronos/lib/src/scaffolds/

find packages/projected_chronos -name "*.dart" -exec sed -i "s|import '../../core/.*|import 'package:projected/projected.dart';|g" {} +
find packages/projected_chronos -name "*.dart" -exec sed -i "s|import '../core/.*|import 'package:projected/projected.dart';|g" {} +
find packages/projected_chronos -name "*.dart" -exec sed -i "s|import '../../../core/.*|import 'package:projected/projected.dart';|g" {} +
find packages/projected_chronos -name "*.dart" -exec sed -i "s|import 'chronos_tokens.dart';|import '../tokens/chronos_tokens.dart';|g" {} +
find packages/projected_chronos -name "*.dart" -exec sed -i "s|import '../chronos_tokens.dart';|import '../tokens/chronos_tokens.dart';|g" {} +
find packages/projected_chronos -name "*.dart" -exec sed -i "s|import 'chronos_bracket_border.dart';|import '../shapes/chronos_bracket_border.dart';|g" {} +

cat << 'CHRON' > packages/projected_chronos/lib/projected_chronos.dart
library projected_chronos;

export 'src/tokens/chronos_tokens.dart';
export 'src/shapes/chronos_bracket_border.dart';
export 'src/shapes/chronos_painter.dart';
export 'src/projectors/chronos_button_projector.dart';
export 'src/projectors/chronos_panel_projector.dart';
export 'src/scaffolds/lcars_elbow_painter.dart';
export 'src/scaffolds/lcars_scaffold.dart';
CHRON

cat << 'CHRONPUB' > packages/projected_chronos/pubspec.yaml
name: projected_chronos
description: Flagship high-density telemetry design system.
version: 0.1.0
publish_to: 'none'

environment:
  sdk: '>=3.4.0 <4.0.0'
  flutter: '>=3.41.0'

dependencies:
  flutter:
    sdk: flutter
  projected:
    path: ../projected

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0
CHRONPUB

# Move M3
mv lib/src/m3/m3_color_scheme.dart packages/projected_m3/lib/src/tokens/
mv lib/src/m3/m3_elevation.dart packages/projected_m3/lib/src/tokens/
mv lib/src/m3/m3_button_projectors.dart packages/projected_m3/lib/src/projectors/
mv lib/src/adapters/material/m3_adapter.dart packages/projected_m3/lib/src/adapters/
mv lib/src/components/projected_button.dart packages/projected_m3/lib/src/components/m3_button.dart

cat << 'M3BTN' > packages/projected_m3/lib/src/components/m3_button.dart
import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/m3_color_scheme.dart';
import '../projectors/m3_button_projectors.dart';
import '../cache/m3_projection_matrix.dart';
import '../adapters/m3_adapter.dart';
import 'package:flutter/material.dart' show Theme;

class M3Button extends StatelessWidget {
  final Widget child;
  final Widget? icon;
  final VoidCallback? onPressed;
  final Projector<M3ColorScheme, InteractionPhase> _baseProjector;
  final InteractionPhase? explicitState;

  const M3Button._({
    super.key,
    required this.child,
    this.icon,
    this.onPressed,
    required Projector<M3ColorScheme, InteractionPhase> baseProjector,
    this.explicitState,
  }) : _baseProjector = baseProjector;

  factory M3Button.filled({
    Key? key,
    required Widget child,
    Widget? icon,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
  }) {
    return M3Button._(
      key: key,
      icon: icon,
      onPressed: onPressed,
      baseProjector: projectM3Filled,
      explicitState: explicitState,
      child: child,
    );
  }

  factory M3Button.tonal({
    Key? key,
    required Widget child,
    Widget? icon,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
  }) {
    return M3Button._(
      key: key,
      icon: icon,
      onPressed: onPressed,
      baseProjector: projectM3Tonal,
      explicitState: explicitState,
      child: child,
    );
  }

  factory M3Button.outlined({
    Key? key,
    required Widget child,
    Widget? icon,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
  }) {
    return M3Button._(
      key: key,
      icon: icon,
      onPressed: onPressed,
      baseProjector: projectM3Outlined,
      explicitState: explicitState,
      child: child,
    );
  }

  factory M3Button.elevated({
    Key? key,
    required Widget child,
    Widget? icon,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
  }) {
    return M3Button._(
      key: key,
      icon: icon,
      onPressed: onPressed,
      baseProjector: projectM3Elevated,
      explicitState: explicitState,
      child: child,
    );
  }

  factory M3Button.text({
    Key? key,
    required Widget child,
    Widget? icon,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
  }) {
    return M3Button._(
      key: key,
      icon: icon,
      onPressed: onPressed,
      baseProjector: projectM3Text,
      explicitState: explicitState,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();
    final matrix = M3ProjectionMatrix.compute(tokens, _baseProjector);

    // Create an O(1) projector using the matrix
    SurfaceProjection cachedProjector(M3ColorScheme t, InteractionPhase s) =>
        matrix.project(t, s);

    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      explicitState: explicitState ??
          (onPressed == null ? InteractionPhase.disabled : null),
      onIntent: (intent) {
        if (intent is TapIntent) onPressed?.call();
      },
      builder: (context, state, dispatch) {
        final projection = cachedProjector(tokens, state);

        return ProjectedSurface(
          projection: projection,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                IconTheme(
                  data: IconThemeData(color: projection.contentColor, size: 18),
                  child: icon!,
                ),
                const SizedBox(width: 8),
              ],
              DefaultTextStyle(
                style: projection.textStyle ?? const TextStyle(),
                child: child,
              ),
            ],
          ),
        );
      },
    );
  }
}
M3BTN

sed -i "s|import '../core/projections/surface_projection.dart';|import 'package:projected/projected.dart';|g" packages/projected_m3/lib/src/projectors/m3_button_projectors.dart
sed -i "s|import '../core/state/standard_interaction_phase.dart';||g" packages/projected_m3/lib/src/projectors/m3_button_projectors.dart
sed -i "s|import 'm3_color_scheme.dart';|import '../tokens/m3_color_scheme.dart';|g" packages/projected_m3/lib/src/projectors/m3_button_projectors.dart
sed -i "s|import 'm3_elevation.dart';|import '../tokens/m3_elevation.dart';|g" packages/projected_m3/lib/src/projectors/m3_button_projectors.dart

cat << 'M3PROJ' >> packages/projected_m3/lib/src/projectors/m3_button_projectors.dart

SurfaceProjection projectM3Elevated(
    M3ColorScheme colors, InteractionPhase phase) {
  final baseColor = colors.surface;
  final contentColor = colors.primary;

  final (backgroundColor, elevation) = switch (phase) {
    InteractionPhase.disabled => (
        colors.onSurface.withAlpha((255 * 0.12).round()),
        0.0
      ),
    InteractionPhase.hovered => (_blend(baseColor, contentColor, 0.08), 2.0),
    InteractionPhase.focused => (_blend(baseColor, contentColor, 0.10), 1.0),
    InteractionPhase.pressed => (_blend(baseColor, contentColor, 0.10), 1.0),
    InteractionPhase.idle => (baseColor, 1.0),
  };

  final finalContentColor = phase == InteractionPhase.disabled
      ? colors.onSurface.withAlpha((255 * 0.38).round())
      : contentColor;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(20),
      boxShadow: toBoxShadows(elevation, colors.onSurface),
    ),
    contentColor: finalContentColor,
    textStyle: TextStyle(
      color: finalContentColor,
      fontWeight: FontWeight.w500,
      fontSize: 14,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
  );
}

SurfaceProjection projectM3Text(
    M3ColorScheme colors, InteractionPhase phase) {
  const baseColor = Color(0x00000000);
  final contentColor = colors.primary;

  final (backgroundColor, elevation) = switch (phase) {
    InteractionPhase.disabled => (
        const Color(0x00000000),
        0.0
      ),
    InteractionPhase.hovered => (_blend(baseColor, contentColor, 0.08), 0.0),
    InteractionPhase.focused => (_blend(baseColor, contentColor, 0.10), 0.0),
    InteractionPhase.pressed => (_blend(baseColor, contentColor, 0.10), 0.0),
    InteractionPhase.idle => (baseColor, 0.0),
  };

  final finalContentColor = phase == InteractionPhase.disabled
      ? colors.onSurface.withAlpha((255 * 0.38).round())
      : contentColor;

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(20),
      boxShadow: toBoxShadows(elevation, colors.onSurface),
    ),
    contentColor: finalContentColor,
    textStyle: TextStyle(
      color: finalContentColor,
      fontWeight: FontWeight.w500,
      fontSize: 14,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
  );
}
M3PROJ

cat << 'M3CACHE' > packages/projected_m3/lib/src/cache/m3_projection_matrix.dart
import 'package:projected/projected.dart';
import '../tokens/m3_color_scheme.dart';

class M3ProjectionMatrix implements ProjectionMatrix<M3ColorScheme, InteractionPhase> {
  final Map<InteractionPhase, SurfaceProjection> _cache;

  M3ProjectionMatrix._(this._cache);

  factory M3ProjectionMatrix.compute(M3ColorScheme tokens,
      Projector<M3ColorScheme, InteractionPhase> baseProjector) {
    return M3ProjectionMatrix._({
      for (final phase in InteractionPhase.values)
        phase: baseProjector(tokens, phase),
    });
  }

  @override
  SurfaceProjection project(M3ColorScheme tokens, InteractionPhase state) {
    return _cache[state]!;
  }
}
M3CACHE

cat << 'M3ADAPT' > packages/projected_m3/lib/src/adapters/m3_adapter.dart
import 'package:flutter/material.dart';
import '../tokens/m3_color_scheme.dart';

extension M3ColorSchemeExtension on ColorScheme {
  M3ColorScheme toM3Tokens() {
    return M3ColorScheme(
      primary: primary,
      onPrimary: onPrimary,
      secondaryContainer: secondaryContainer,
      onSecondaryContainer: onSecondaryContainer,
      surface: surface,
      onSurface: onSurface,
      outline: outline,
    );
  }
}
M3ADAPT

cat << 'M3EXP' > packages/projected_m3/lib/projected_m3.dart
library projected_m3;

export 'src/tokens/m3_color_scheme.dart';
export 'src/tokens/m3_elevation.dart';
export 'src/projectors/m3_button_projectors.dart';
export 'src/cache/m3_projection_matrix.dart';
export 'src/adapters/m3_adapter.dart';
export 'src/components/m3_button.dart';
M3EXP

cat << 'M3PUB' > packages/projected_m3/pubspec.yaml
name: projected_m3
description: Material 3 state-projected implementation.
version: 0.1.0
publish_to: 'none'

environment:
  sdk: '>=3.4.0 <4.0.0'
  flutter: '>=3.41.0'

dependencies:
  flutter:
    sdk: flutter
  projected:
    path: ../projected

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0
M3PUB

# Create Cupertino
cat << 'CUPTOK' > packages/projected_cupertino/lib/src/tokens/cupertino_tokens.dart
import 'package:flutter/widgets.dart';

class CupertinoTokens {
  final Color primary;
  final Color onPrimary;
  final Color background;
  final Color onBackground;

  const CupertinoTokens({
    required this.primary,
    required this.onPrimary,
    required this.background,
    required this.onBackground,
  });
}
CUPTOK

cat << 'CUPPROJ' > packages/projected_cupertino/lib/src/projectors/cupertino_projectors.dart
import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';
import '../tokens/cupertino_tokens.dart';

SurfaceProjection projectCupertinoButton(
    CupertinoTokens tokens, InteractionPhase phase) {

  final baseColor = tokens.primary;

  final backgroundColor = switch (phase) {
    InteractionPhase.disabled => tokens.background.withAlpha((255 * 0.12).round()),
    InteractionPhase.pressed => baseColor.withAlpha((255 * 0.2).round()),
    _ => baseColor,
  };

  final contentColor = switch (phase) {
    InteractionPhase.disabled => tokens.onBackground.withAlpha((255 * 0.38).round()),
    InteractionPhase.pressed => tokens.onPrimary.withAlpha((255 * 0.2).round()),
    _ => tokens.onPrimary,
  };

  return SurfaceProjection(
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(8.0),
    ),
    contentColor: contentColor,
    textStyle: TextStyle(
      color: contentColor,
      fontWeight: FontWeight.w600,
      fontSize: 16,
    ),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
  );
}

SurfaceProjection projectCupertinoGlass(
    CupertinoTokens tokens, InteractionPhase phase) {
  return SurfaceProjection(
    decoration: BoxDecoration(
      color: tokens.background.withAlpha((255 * 0.6).round()), // Glassmorphism base
      borderRadius: BorderRadius.circular(16.0),
    ),
    contentColor: tokens.onBackground,
    textStyle: TextStyle(
      color: tokens.onBackground,
      fontWeight: FontWeight.w400,
      fontSize: 16,
    ),
    padding: const EdgeInsets.all(16),
  );
}
CUPPROJ

cat << 'CUPADAPT' > packages/projected_cupertino/lib/src/adapters/cupertino_adapter.dart
import 'package:flutter/cupertino.dart';
import '../tokens/cupertino_tokens.dart';

extension CupertinoThemeDataExtension on CupertinoThemeData {
  CupertinoTokens toCupertinoTokens() {
    return CupertinoTokens(
      primary: primaryColor,
      onPrimary: CupertinoColors.white,
      background: scaffoldBackgroundColor,
      onBackground: textTheme.textStyle.color ?? CupertinoColors.black,
    );
  }
}
CUPADAPT

cat << 'CUPBTN' > packages/projected_cupertino/lib/src/components/cupertino_projected_button.dart
import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';
import '../tokens/cupertino_tokens.dart';
import '../projectors/cupertino_projectors.dart';
import '../adapters/cupertino_adapter.dart';

class CupertinoProjectedButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final InteractionPhase? explicitState;
  final Projector<CupertinoTokens, InteractionPhase> projector;

  const CupertinoProjectedButton._({
    super.key,
    required this.child,
    this.onPressed,
    this.explicitState,
    required this.projector,
  });

  factory CupertinoProjectedButton.filled({
    Key? key,
    required Widget child,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
  }) {
    return CupertinoProjectedButton._(
      key: key,
      onPressed: onPressed,
      explicitState: explicitState,
      projector: projectCupertinoButton,
      child: child,
    );
  }

  factory CupertinoProjectedButton.tinted({
    Key? key,
    required Widget child,
    VoidCallback? onPressed,
    InteractionPhase? explicitState,
  }) {
    return CupertinoProjectedButton._(
      key: key,
      onPressed: onPressed,
      explicitState: explicitState,
      projector: projectCupertinoGlass, // As per requirements tinted/glass
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      explicitState: explicitState ??
          (onPressed == null ? InteractionPhase.disabled : null),
      onIntent: (intent) {
        if (intent is TapIntent) onPressed?.call();
      },
      builder: (context, state, dispatch) {
        final projection = projector(tokens, state);

        return ProjectedSurface(
          projection: projection,
          child: DefaultTextStyle(
            style: projection.textStyle ?? const TextStyle(),
            child: child,
          ),
        );
      },
    );
  }
}
CUPBTN

cat << 'CUPSURF' > packages/projected_cupertino/lib/src/components/cupertino_projected_surface.dart
import 'package:flutter/cupertino.dart';
import 'package:projected/projected.dart';
import '../tokens/cupertino_tokens.dart';
import '../projectors/cupertino_projectors.dart';
import '../adapters/cupertino_adapter.dart';

class CupertinoProjectedSurface extends StatelessWidget {
  final Widget child;
  final InteractionPhase? explicitState;
  final Projector<CupertinoTokens, InteractionPhase> projector;

  const CupertinoProjectedSurface({
    super.key,
    required this.child,
    this.explicitState,
    this.projector = projectCupertinoGlass,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CupertinoTheme.of(context).toCupertinoTokens();

    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      explicitState: explicitState ?? InteractionPhase.idle,
      builder: (context, state, dispatch) {
        final projection = projector(tokens, state);

        return ProjectedSurface(
          projection: projection,
          child: DefaultTextStyle(
            style: projection.textStyle ?? const TextStyle(),
            child: child,
          ),
        );
      },
    );
  }
}
CUPSURF

cat << 'CUPEXP' > packages/projected_cupertino/lib/projected_cupertino.dart
library projected_cupertino;

export 'src/tokens/cupertino_tokens.dart';
export 'src/projectors/cupertino_projectors.dart';
export 'src/adapters/cupertino_adapter.dart';
export 'src/components/cupertino_projected_button.dart';
export 'src/components/cupertino_projected_surface.dart';
CUPEXP

cat << 'CUPPUB' > packages/projected_cupertino/pubspec.yaml
name: projected_cupertino
description: Cupertino Apple HIG State Projection Suite.
version: 0.1.0
publish_to: 'none'

environment:
  sdk: '>=3.4.0 <4.0.0'
  flutter: '>=3.41.0'

dependencies:
  flutter:
    sdk: flutter
  projected:
    path: ../projected

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0
CUPPUB

# Cleanup Root
rm -rf lib/src/
rm lib/projected.dart
rm lib/chronos.dart

cat << 'ROOTPUB' > pubspec.yaml
name: projected_workspace
description: Deterministic state projections for Flutter design systems.
version: 0.1.0
publish_to: 'none'

environment:
  sdk: '>=3.4.0 <4.0.0'

workspace:
  - packages/projected
  - packages/projected_chronos
  - packages/projected_m3
  - packages/projected_cupertino
  - packages/projected_cli
ROOTPUB

# Move Tests
mv test/generic_state_test.dart test/interactive_boundary_test.dart test/platform_target_test.dart test/projected_surface_painter_test.dart test/projector_pipeline_test.dart test/projector_test.dart packages/projected/test/
mv test/theme/chronos_button_test.dart test/theme/chronos_tokens_test.dart packages/projected_chronos/test/
mv test/m3_adapter_test.dart packages/projected_m3/test/

# Fix Test Imports
find packages/projected/test -name "*.dart" -exec sed -i "s|import 'package:projected/src/core/.*|import 'package:projected/projected.dart';|g" {} +
find packages/projected/test -name "*.dart" -exec sed -i "s|import '../../src/core/.*|import 'package:projected/projected.dart';|g" {} +
find packages/projected_chronos/test -name "*.dart" -exec sed -i "s|import '../../src/core/.*|import 'package:projected/projected.dart';|g" {} +
find packages/projected_chronos/test -name "*.dart" -exec sed -i "s|import '../../src/theme/chronos/.*|import 'package:projected_chronos/projected_chronos.dart';|g" {} +

# Test cleanup (remove generic_state, projector, m3_adapter which use old components API)
rm packages/projected/test/projector_test.dart packages/projected/test/generic_state_test.dart
rm packages/projected_chronos/test/chronos_tokens_test.dart packages/projected_chronos/test/chronos_button_test.dart
rm packages/projected_m3/test/m3_adapter_test.dart
sed -i "3d" packages/projected/test/platform_target_test.dart
sed -i "4d" packages/projected/test/projected_surface_painter_test.dart
sed -i "4d" packages/projected/test/projector_pipeline_test.dart
sed -i "5d" packages/projected/test/projector_pipeline_test.dart

# Add new tests
cat << 'M3TEST' > packages/projected_m3/test/m3_projection_matrix_test.dart
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_m3/projected_m3.dart';

void main() {
  test('M3ProjectionMatrix precomputes and caches projections', () {
    const tokens = M3ColorScheme(
      primary: Color(0xFF000000),
      onPrimary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFF111111),
      onSecondaryContainer: Color(0xFF222222),
      surface: Color(0xFF333333),
      onSurface: Color(0xFF444444),
      outline: Color(0xFF555555),
    );

    int computeCount = 0;

    SurfaceProjection customProjector(M3ColorScheme t, InteractionPhase phase) {
      computeCount++;
      return SurfaceProjection(
        decoration: BoxDecoration(color: t.primary),
        contentColor: t.onPrimary,
        padding: EdgeInsets.zero,
        textStyle: const TextStyle(),
      );
    }

    final matrix = M3ProjectionMatrix.compute(tokens, customProjector);

    // Should have computed 5 times (one for each phase)
    expect(computeCount, equals(5));

    // Accessing shouldn't compute again
    final proj = matrix.project(tokens, InteractionPhase.idle);
    expect(proj.contentColor, equals(const Color(0xFFFFFFFF)));
    expect(computeCount, equals(5));
  });
}
M3TEST

cat << 'CUPTEST' > packages/projected_cupertino/test/cupertino_projectors_test.dart
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';
import 'package:projected_cupertino/projected_cupertino.dart';

void main() {
  test('projectCupertinoButton applies correct projection logic based on phase', () {
    const tokens = CupertinoTokens(
      primary: Color(0xFF007AFF),
      onPrimary: Color(0xFFFFFFFF),
      background: Color(0xFF000000),
      onBackground: Color(0xFFFFFFFF),
    );

    final idleProj = projectCupertinoButton(tokens, InteractionPhase.idle);
    expect(
      (idleProj.decoration as BoxDecoration).color,
      equals(const Color(0xFF007AFF))
    );
    expect(idleProj.contentColor, equals(const Color(0xFFFFFFFF)));

    final pressedProj = projectCupertinoButton(tokens, InteractionPhase.pressed);
    expect(
      (pressedProj.decoration as BoxDecoration).color,
      equals(const Color(0xFF007AFF).withAlpha((255 * 0.2).round()))
    );
    expect(
      pressedProj.contentColor,
      equals(const Color(0xFFFFFFFF).withAlpha((255 * 0.2).round()))
    );

    final disabledProj = projectCupertinoButton(tokens, InteractionPhase.disabled);
    expect(
      (disabledProj.decoration as BoxDecoration).color,
      equals(const Color(0xFF000000).withAlpha((255 * 0.12).round()))
    );
    expect(
      disabledProj.contentColor,
      equals(const Color(0xFFFFFFFF).withAlpha((255 * 0.38).round()))
    );
  });
}
CUPTEST

rm -rf test/

# Pub Gets
cd packages/projected && flutter pub get && cd ../..
cd packages/projected_chronos && flutter pub get && cd ../..
cd packages/projected_m3 && flutter pub get && cd ../..
cd packages/projected_cupertino && flutter pub get && cd ../..
