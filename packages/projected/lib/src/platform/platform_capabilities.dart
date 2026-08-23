enum InputModality {
  touch,
  precisionMouse,
  gamepadOrRemote,
}

enum WindowClass {
  compact,
  medium,
  expanded;

  factory WindowClass.fromWidth(double width) {
    if (width < 600) return WindowClass.compact;
    if (width < 840) return WindowClass.medium;
    return WindowClass.expanded;
  }
}
