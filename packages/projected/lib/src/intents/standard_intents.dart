import '../contracts/projected_intent_interface.dart';

sealed class StandardIntent implements ProjectedIntentInterface {
  @override
  final DateTime timestamp;

  StandardIntent() : timestamp = DateTime.now();
}

final class TapIntent extends StandardIntent {
  @override
  String get intentType => 'intent.tap';
}

final class HoverIntent extends StandardIntent {
  final bool isHovered;
  HoverIntent(this.isHovered);

  @override
  String get intentType => 'intent.hover';
}

final class FocusIntent extends StandardIntent {
  final bool isFocused;
  FocusIntent(this.isFocused);

  @override
  String get intentType => 'intent.focus';
}
