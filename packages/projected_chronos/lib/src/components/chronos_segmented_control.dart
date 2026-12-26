import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../cache/chronos_projection_matrix.dart';
import '../projectors/chronos_segmented_projectors.dart';
import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';

@immutable
/// Option descriptor for a single item inside [ChronosSegmentedControl].
class ChronosSegment<T> {
  final T value;
  final Widget label;
  final Widget? icon;
  final String? semanticLabel;

  const ChronosSegment({
    required this.value,
    required this.label,
    this.icon,
    this.semanticLabel,
  });
}

/// Multi-option segmented mode selector projected from [ChronosTokens].
class ChronosSegmentedControl<T> extends StatelessWidget {
  final List<ChronosSegment<T>> segments;
  final T selected;
  final ValueChanged<T>? onChanged;
  final ChronosTokens? tokens;
  final String? semanticLabel;

  const ChronosSegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
    this.onChanged,
    this.tokens,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final PlatformTarget? platformTarget = ProjectedPlatformScope.maybeOf(
      context,
    );
    final ChronosProjectionMatrix selectedMatrix =
        ChronosProjectionMatrix.compute(
          effectiveTokens,
          projectChronosSegmentSelected,
          platformTarget: platformTarget,
        );
    final ChronosProjectionMatrix unselectedMatrix =
        ChronosProjectionMatrix.compute(
          effectiveTokens,
          projectChronosSegmentUnselected,
          platformTarget: platformTarget,
        );

    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: semanticLabel,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: effectiveTokens.surface,
          borderRadius: BorderRadius.circular(4.0),
          border: Border.all(color: effectiveTokens.borderMuted),
        ),
        child: Padding(
          padding: const EdgeInsets.all(3.0),
          child: Wrap(
            spacing: 4.0,
            runSpacing: 4.0,
            children: <Widget>[
              for (final ChronosSegment<T> segment in segments)
                _buildSegment(
                  segment: segment,
                  isSelected: segment.value == selected,
                  tokens: effectiveTokens,
                  matrix: segment.value == selected
                      ? selectedMatrix
                      : unselectedMatrix,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSegment({
    required ChronosSegment<T> segment,
    required bool isSelected,
    required ChronosTokens tokens,
    required ChronosProjectionMatrix matrix,
  }) {
    return Semantics(
      container: true,
      button: true,
      inMutuallyExclusiveGroup: true,
      selected: isSelected,
      enabled: onChanged != null,
      label: segment.semanticLabel,
      child: InteractiveBoundary<InteractionPhase, StandardIntent>(
        stateResolver: (Set<WidgetState> states) =>
            InteractionPhase.resolve(states, disabled: onChanged == null),
        onIntent: (StandardIntent intent) {
          if (intent is TapIntent && !isSelected) {
            onChanged?.call(segment.value);
          }
        },
        builder:
            (
              BuildContext context,
              InteractionPhase state,
              IntentDispatcher<StandardIntent>? dispatch,
            ) {
              final SurfaceProjection projection = matrix.project(
                tokens,
                state,
              );
              return ProjectedSurface(
                projection: projection,
                child: ExcludeSemantics(
                  excluding: segment.semanticLabel != null,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      if (segment.icon != null) ...<Widget>[
                        IconTheme(
                          data: IconThemeData(
                            color: projection.contentColor,
                            size: 14,
                          ),
                          child: segment.icon!,
                        ),
                        const SizedBox(width: 6),
                      ],
                      DefaultTextStyle(
                        style: projection.textStyle ?? const TextStyle(),
                        child: segment.label,
                      ),
                    ],
                  ),
                ),
              );
            },
      ),
    );
  }
}
