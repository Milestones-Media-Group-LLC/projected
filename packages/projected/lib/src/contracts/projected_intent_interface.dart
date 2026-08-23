import 'package:flutter/foundation.dart';

/// Marker contract for all user-initiated declarative intents and commands.
@immutable
abstract interface class ProjectedIntentInterface {
  /// Intent type identifier for wire transmission and telemetry.
  String get intentType;

  /// Timestamp when the intent was generated.
  DateTime get timestamp;
}
