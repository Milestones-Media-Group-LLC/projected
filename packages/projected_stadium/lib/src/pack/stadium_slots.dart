import 'package:flutter/widgets.dart';
import 'package:projected/projected.dart';

import '../tokens/stadium_tokens.dart';

/// Football / sports ODKR unit phases used in RIVET sideline tagging and
/// DNA OS film workflows.
enum StadiumOdkPhase implements ProjectedStateInterface {
  offense('offense', 'OFF', 'O', 'Offense'),
  defense('defense', 'DEF', 'D', 'Defense'),
  kicking('kicking', 'ST-K', 'K', 'Kicking'),
  returnUnit('returnUnit', 'ST-R', 'R', 'Return');

  @override
  final String stateName;

  /// Full broadcast / tagging code (`OFF`, `DEF`, `ST-K`, `ST-R`).
  final String code;

  /// Compact 1-character phase badge (`O`, `D`, `K`, `R`).
  final String shortLabel;

  /// Human-readable phase name for accessibility semantics.
  final String fullName;

  @override
  bool get isInteractive => true;

  const StadiumOdkPhase(
    this.stateName,
    this.code,
    this.shortLabel,
    this.fullName,
  );
}

/// Live stream, ingest, and replay connectivity states for sports HUD widgets.
enum StadiumLiveStatus implements ProjectedStateInterface {
  offline('offline', 'OFFLINE'),
  syncing('syncing', 'SYNC'),
  live('live', 'LIVE'),
  replay('replay', 'REPLAY'),
  error('error', 'ERROR');

  @override
  final String stateName;

  /// Default concise status label.
  final String defaultLabel;

  @override
  bool get isInteractive => false;

  const StadiumLiveStatus(this.stateName, this.defaultLabel);
}

/// Broadcast tally states for camera feeds and sideline capture pipelines.
enum StadiumTallyState implements ProjectedStateInterface {
  inactive('inactive', 'IDLE'),
  preview('preview', 'PVW'),
  program('program', 'PGM'),
  recording('recording', 'REC');

  @override
  final String stateName;

  /// Default concise tally badge code.
  final String defaultLabel;

  @override
  bool get isInteractive => false;

  const StadiumTallyState(this.stateName, this.defaultLabel);
}

/// Sports-domain projection slots exposed by [stadiumThemePack].
abstract final class StadiumSlots {
  static const ProjectedSlot<StadiumOdkPhase> odkActive =
      ProjectedSlot<StadiumOdkPhase>(
        'stadium.odk.active',
        defaultStates: StadiumOdkPhase.values,
      );

  static const ProjectedSlot<StadiumOdkPhase> odkInactive =
      ProjectedSlot<StadiumOdkPhase>(
        'stadium.odk.inactive',
        defaultStates: StadiumOdkPhase.values,
      );

  static const ProjectedSlot<StadiumLiveStatus> liveStatus =
      ProjectedSlot<StadiumLiveStatus>(
        'stadium.live_status',
        defaultStates: StadiumLiveStatus.values,
      );

  static const ProjectedSlot<StadiumTallyState> tallyIndicator =
      ProjectedSlot<StadiumTallyState>(
        'stadium.tally_indicator',
        defaultStates: StadiumTallyState.values,
      );

  static const ProjectedSlot<InteractionPhase> scoreboard =
      ProjectedSlot<InteractionPhase>(
        'stadium.scoreboard',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> playTag =
      ProjectedSlot<InteractionPhase>(
        'stadium.play_tag',
        defaultStates: InteractionPhase.values,
      );

  static const ProjectedSlot<InteractionPhase> playTagSelected =
      ProjectedSlot<InteractionPhase>(
        'stadium.play_tag.selected',
        defaultStates: InteractionPhase.values,
      );
}

/// Typed extension attached to [stadiumThemePack] carrying sideline ergonomics
/// metrics and broadcast tabular typography.
@immutable
final class StadiumPackExtension extends ProjectedPackExtension {
  final StadiumPreset preset;
  final double minTouchTarget;
  final double compactRowHeight;
  final double scoreboardStripHeight;
  final TextStyle tabularClockStyle;

  const StadiumPackExtension({
    this.preset = StadiumPreset.nightStadium,
    this.minTouchTarget = 48.0,
    this.compactRowHeight = 36.0,
    this.scoreboardStripHeight = 56.0,
    this.tabularClockStyle = const TextStyle(
      fontFamily: 'monospace',
      fontWeight: FontWeight.w800,
      fontSize: 18.0,
      letterSpacing: 1.0,
      fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
    ),
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StadiumPackExtension &&
        other.preset == preset &&
        other.minTouchTarget == minTouchTarget &&
        other.compactRowHeight == compactRowHeight &&
        other.scoreboardStripHeight == scoreboardStripHeight &&
        other.tabularClockStyle == tabularClockStyle;
  }

  @override
  int get hashCode => Object.hash(
    preset,
    minTouchTarget,
    compactRowHeight,
    scoreboardStripHeight,
    tabularClockStyle,
  );
}
