import 'package:flutter/widgets.dart';

import '../contracts/projected_state_interface.dart';
import '../projections/surface_projection.dart';
import '../state/standard_interaction_phase.dart';

/// Semantic status tone states for badges and alerts.
enum ProjectedTone implements ProjectedStateInterface {
  neutral('neutral'),
  accent('accent'),
  info('info'),
  success('success'),
  warning('warning'),
  danger('danger');

  @override
  final String stateName;

  @override
  bool get isInteractive => false;

  const ProjectedTone(this.stateName);
}

@immutable
/// Typed identifier for a surface projection slot registered in a [ProjectedThemePack].
class ProjectedSlot<TState extends ProjectedStateInterface> {
  final String name;
  final Iterable<TState>? defaultStates;

  const ProjectedSlot(this.name, {this.defaultStates});

  Type get stateType => TState;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProjectedSlot<ProjectedStateInterface> &&
        other.name == name &&
        other.stateType == stateType;
  }

  @override
  int get hashCode => Object.hash(name, stateType);

  @override
  String toString() => 'ProjectedSlot<$TState>($name)';
}

@immutable
/// Typed identifier for a custom widget chrome/part builder registered in a [ProjectedThemePack].
class ProjectedPartSlot<TData> {
  final String name;

  const ProjectedPartSlot(this.name);

  Type get dataType => TData;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProjectedPartSlot<Object?> &&
        other.name == name &&
        other.dataType == dataType;
  }

  @override
  int get hashCode => Object.hash(name, dataType);

  @override
  String toString() => 'ProjectedPartSlot<$TData>($name)';
}

@immutable
/// Payload passed to [ProjectedParts.surfaceChrome] builders.
class ProjectedSurfaceChromeData {
  final ProjectedSlot<ProjectedStateInterface> slot;
  final SurfaceProjection projection;
  final ProjectedStateInterface state;
  final Widget child;

  const ProjectedSurfaceChromeData({
    required this.slot,
    required this.projection,
    required this.state,
    required this.child,
  });
}

@immutable
/// Payload passed to [ProjectedParts.checkboxIndicator] builders.
class ProjectedCheckboxIndicatorData {
  final bool selected;
  final InteractionPhase phase;
  final SurfaceProjection projection;

  const ProjectedCheckboxIndicatorData({
    required this.selected,
    required this.phase,
    required this.projection,
  });
}

@immutable
/// Payload passed to [ProjectedParts.radioIndicator] builders.
class ProjectedRadioIndicatorData {
  final bool selected;
  final InteractionPhase phase;
  final SurfaceProjection projection;
  final Duration duration;
  final Curve curve;

  const ProjectedRadioIndicatorData({
    required this.selected,
    required this.phase,
    required this.projection,
    required this.duration,
    required this.curve,
  });
}

@immutable
/// Payload passed to [ProjectedParts.switchLayout] builders.
class ProjectedSwitchLayoutData {
  final bool selected;
  final InteractionPhase phase;
  final SurfaceProjection trackProjection;
  final SurfaceProjection thumbProjection;
  final Duration duration;
  final Curve curve;

  const ProjectedSwitchLayoutData({
    required this.selected,
    required this.phase,
    required this.trackProjection,
    required this.thumbProjection,
    required this.duration,
    required this.curve,
  });
}

@immutable
/// Payload passed to [ProjectedParts.panelFrame] builders.
class ProjectedPanelFrameData {
  final Widget? title;
  final Widget? trailing;
  final Widget child;
  final SurfaceProjection projection;
  final bool isCard;

  const ProjectedPanelFrameData({
    this.title,
    this.trailing,
    required this.child,
    required this.projection,
    required this.isCard,
  });
}

/// Standard semantic [ProjectedSlot] constants shared by all pack-agnostic widgets.
abstract final class ProjectedSlots {
  static const ProjectedSlot<InteractionPhase> buttonPrimary =
      ProjectedSlot<InteractionPhase>(
        'projected.button.primary',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> buttonSecondary =
      ProjectedSlot<InteractionPhase>(
        'projected.button.secondary',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> buttonOutlined =
      ProjectedSlot<InteractionPhase>(
        'projected.button.outlined',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> buttonGhost =
      ProjectedSlot<InteractionPhase>(
        'projected.button.ghost',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> buttonDanger =
      ProjectedSlot<InteractionPhase>(
        'projected.button.danger',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> buttonSelected =
      ProjectedSlot<InteractionPhase>(
        'projected.button.selected',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> iconButton =
      ProjectedSlot<InteractionPhase>(
        'projected.icon_button',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> iconButtonSelected =
      ProjectedSlot<InteractionPhase>(
        'projected.icon_button.selected',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> iconButtonDanger =
      ProjectedSlot<InteractionPhase>(
        'projected.icon_button.danger',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> surface =
      ProjectedSlot<InteractionPhase>(
        'projected.surface',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> panel =
      ProjectedSlot<InteractionPhase>(
        'projected.panel',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> card =
      ProjectedSlot<InteractionPhase>(
        'projected.card',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<ProjectedTone> badge =
      ProjectedSlot<ProjectedTone>(
        'projected.badge',
        defaultStates: ProjectedTone.values,
      );

  static const ProjectedSlot<InteractionPhase> switchTrackSelected =
      ProjectedSlot<InteractionPhase>(
        'projected.switch.track.selected',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> switchTrackUnselected =
      ProjectedSlot<InteractionPhase>(
        'projected.switch.track.unselected',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> switchThumbSelected =
      ProjectedSlot<InteractionPhase>(
        'projected.switch.thumb.selected',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> switchThumbUnselected =
      ProjectedSlot<InteractionPhase>(
        'projected.switch.thumb.unselected',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> checkboxSelected =
      ProjectedSlot<InteractionPhase>(
        'projected.checkbox.selected',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> checkboxUnselected =
      ProjectedSlot<InteractionPhase>(
        'projected.checkbox.unselected',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> radioSelected =
      ProjectedSlot<InteractionPhase>(
        'projected.radio.selected',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> radioUnselected =
      ProjectedSlot<InteractionPhase>(
        'projected.radio.unselected',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> segmentTrack =
      ProjectedSlot<InteractionPhase>(
        'projected.segment.track',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> segmentSelected =
      ProjectedSlot<InteractionPhase>(
        'projected.segment.selected',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> segmentUnselected =
      ProjectedSlot<InteractionPhase>(
        'projected.segment.unselected',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> sliderActiveTrack =
      ProjectedSlot<InteractionPhase>(
        'projected.slider.active_track',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> sliderInactiveTrack =
      ProjectedSlot<InteractionPhase>(
        'projected.slider.inactive_track',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> sliderThumb =
      ProjectedSlot<InteractionPhase>(
        'projected.slider.thumb',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> textField =
      ProjectedSlot<InteractionPhase>(
        'projected.text_field',
        defaultStates: InteractionPhase.values,
      );
}

/// Standard [ProjectedPartSlot] constants for custom chrome, indicators, and frames.
abstract final class ProjectedParts {
  static const ProjectedPartSlot<ProjectedSurfaceChromeData> surfaceChrome =
      ProjectedPartSlot<ProjectedSurfaceChromeData>(
        'projected.part.surface_chrome',
      );

  static const ProjectedPartSlot<ProjectedCheckboxIndicatorData>
  checkboxIndicator = ProjectedPartSlot<ProjectedCheckboxIndicatorData>(
    'projected.part.checkbox_indicator',
  );

  static const ProjectedPartSlot<ProjectedRadioIndicatorData> radioIndicator =
      ProjectedPartSlot<ProjectedRadioIndicatorData>(
        'projected.part.radio_indicator',
      );

  static const ProjectedPartSlot<ProjectedSwitchLayoutData> switchLayout =
      ProjectedPartSlot<ProjectedSwitchLayoutData>(
        'projected.part.switch_layout',
      );

  static const ProjectedPartSlot<ProjectedPanelFrameData> panelFrame =
      ProjectedPartSlot<ProjectedPanelFrameData>('projected.part.panel_frame');
}
