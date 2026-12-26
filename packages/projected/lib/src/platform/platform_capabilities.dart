/// Primary input modality used to tune hit targets and density.
enum InputModality { touch, precisionMouse, gamepadOrRemote }

/// Material/adaptive 5-tier viewport width classification.
enum WindowClass {
  compact,
  medium,
  expanded,
  large,
  extraLarge;

  factory WindowClass.fromWidth(double width) {
    if (width < 600) return WindowClass.compact;
    if (width < 840) return WindowClass.medium;
    if (width < 1200) return WindowClass.expanded;
    if (width < 1600) return WindowClass.large;
    return WindowClass.extraLarge;
  }
}
