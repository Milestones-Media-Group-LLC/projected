import 'package:flutter/foundation.dart';

/// Contract representing any discrete component state.
@immutable
abstract interface class ProjectedStateInterface {
  /// Whether the component accepts user gestures/intents in this state.
  bool get isInteractive;

  /// Identifier or category name for logging, debugging, and analytics.
  String get stateName;
}
