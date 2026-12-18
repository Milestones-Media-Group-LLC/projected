import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme;
import 'package:projected/projected.dart';

import '../adapters/m3_adapter.dart';
import '../projectors/m3_button_group_projectors.dart';
import '../tokens/m3_color_scheme.dart';

@immutable
class M3ButtonGroupItem<T> {
  final T value;
  final Widget label;
  final Widget? icon;
  final bool enabled;

  const M3ButtonGroupItem({
    required this.value,
    required this.label,
    this.icon,
    this.enabled = true,
  });
}

/// Material 3 connected segmented button group built on [InteractiveBoundary]
/// and [ProjectedSurface].
class M3ButtonGroup<T> extends StatelessWidget {
  final List<M3ButtonGroupItem<T>> items;
  final Set<T> selected;
  final ValueChanged<Set<T>>? onSelectionChanged;
  final bool multiSelectionEnabled;
  final bool emptySelectionAllowed;

  const M3ButtonGroup({
    super.key,
    required this.items,
    required this.selected,
    this.onSelectionChanged,
    this.multiSelectionEnabled = false,
    this.emptySelectionAllowed = false,
  });

  void _handleItemTap(T value) {
    final callback = onSelectionChanged;
    if (callback == null) return;

    final next = Set<T>.from(selected);
    if (next.contains(value)) {
      if (emptySelectionAllowed || next.length > 1) {
        next.remove(value);
      }
    } else {
      if (!multiSelectionEnabled) {
        next.clear();
      }
      next.add(value);
    }
    callback(next);
  }

  BorderRadius _radiusForIndex(int index) {
    const pill = Radius.circular(20);
    if (items.length == 1) {
      return const BorderRadius.all(pill);
    }
    if (index == 0) {
      return const BorderRadius.horizontal(left: pill);
    }
    if (index == items.length - 1) {
      return const BorderRadius.horizontal(right: pill);
    }
    return BorderRadius.zero;
  }

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).colorScheme.toM3Tokens();
    final groupDisabled = onSelectionChanged == null;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < items.length; i++)
          _M3ButtonGroupSegment<T>(
            item: items[i],
            selected: selected.contains(items[i].value),
            disabled: groupDisabled || !items[i].enabled,
            borderRadius: _radiusForIndex(i),
            drawStartBorder: i == 0,
            tokens: tokens,
            onTap: () => _handleItemTap(items[i].value),
          ),
      ],
    );
  }
}

class _M3ButtonGroupSegment<T> extends StatelessWidget {
  final M3ButtonGroupItem<T> item;
  final bool selected;
  final bool disabled;
  final BorderRadius borderRadius;
  final bool drawStartBorder;
  final M3ColorScheme tokens;
  final VoidCallback onTap;

  const _M3ButtonGroupSegment({
    required this.item,
    required this.selected,
    required this.disabled,
    required this.borderRadius,
    required this.drawStartBorder,
    required this.tokens,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InteractiveBoundary<InteractionPhase, StandardIntent>(
      stateResolver: (states) =>
          InteractionPhase.resolve(states, disabled: disabled),
      onIntent: disabled
          ? null
          : (intent) {
              if (intent is TapIntent) onTap();
            },
      builder: (context, state, dispatch) {
        final projection = projectM3ButtonGroupItem(
          tokens,
          state,
          selected: selected,
          borderRadius: borderRadius,
          drawStartBorder: drawStartBorder,
        );

        return ProjectedSurface(
          projection: projection,
          child: item.icon == null
              ? item.label
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconTheme(
                      data: IconThemeData(
                        color: projection.contentColor,
                        size: 18,
                      ),
                      child: item.icon!,
                    ),
                    const SizedBox(width: 8),
                    item.label,
                  ],
                ),
        );
      },
    );
  }
}
