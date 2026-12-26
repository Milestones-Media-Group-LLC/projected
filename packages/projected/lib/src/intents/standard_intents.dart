import '../contracts/projected_intent_interface.dart';

/// Base sealed hierarchy for built-in pointer, hover, and focus intents.
sealed class StandardIntent implements ProjectedIntentInterface {
  @override
  final DateTime timestamp;

  StandardIntent() : timestamp = DateTime.now();
}

/// Intent emitted when an [InteractiveBoundary] is activated.
final class TapIntent extends StandardIntent {
  @override
  String get intentType => 'intent.tap';
}

/// Intent emitted when pointer hover state changes on an [InteractiveBoundary].
final class HoverIntent extends StandardIntent {
  final bool isHovered;
  HoverIntent(this.isHovered);

  @override
  String get intentType => 'intent.hover';
}

/// Intent emitted when keyboard focus state changes on an [InteractiveBoundary].
final class FocusIntent extends StandardIntent {
  final bool isFocused;
  FocusIntent(this.isFocused);

  @override
  String get intentType => 'intent.focus';
}
