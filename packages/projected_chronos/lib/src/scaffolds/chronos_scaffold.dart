import 'package:flutter/widgets.dart';

import '../tokens/chronos_tokens.dart';

/// Screen width below which Chronos scaffolds move the navigation rail into a
/// horizontal strip above the body.
const double kChronosCompactBreakpoint = 600;

/// Wraps a compact navigation strip so it scrolls horizontally when it does
/// not fit the screen width.
Widget chronosCompactNavigation(Widget navigationRail) {
  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    child: navigationRail,
  );
}

/// Responsive telemetry workspace layout with header, navigation rail, body, and optional bottom bar.
class ChronosScaffold extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget navigationRail;
  final Widget body;
  final Widget? bottomBar;
  final ChronosTokens tokens;

  const ChronosScaffold({
    super.key,
    required this.title,
    required this.navigationRail,
    required this.body,
    this.subtitle,
    this.bottomBar,
    this.tokens = ChronosTokens.tokyoNight,
  });

  @override
  Widget build(BuildContext context) {
    final compact =
        MediaQuery.sizeOf(context).width < kChronosCompactBreakpoint;

    return Container(
      color: tokens.background,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: tokens.surface,
                border: Border(
                  bottom: BorderSide(color: tokens.borderMuted, width: 1),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Row(
                      children: [
                        Container(width: 8, height: 8, color: tokens.accent),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontWeight: FontWeight.bold,
                              color: tokens.foreground,
                              fontSize: 13,
                              letterSpacing: 1.1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (subtitle != null && !compact)
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        color: tokens.foregroundMuted,
                        fontSize: 12,
                      ),
                    ),
                ],
              ),
            ),
            if (compact)
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: tokens.surface,
                  border: Border(
                    bottom: BorderSide(color: tokens.borderMuted, width: 1),
                  ),
                ),
                child: chronosCompactNavigation(navigationRail),
              ),
            if (compact)
              Expanded(
                child: Padding(padding: const EdgeInsets.all(16), child: body),
              )
            else
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 160,
                      decoration: BoxDecoration(
                        color: tokens.surface,
                        border: Border(
                          right: BorderSide(
                            color: tokens.borderMuted,
                            width: 1,
                          ),
                        ),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: navigationRail,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: body,
                      ),
                    ),
                  ],
                ),
              ),
            if (bottomBar != null)
              Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: tokens.surface,
                  border: Border(
                    top: BorderSide(color: tokens.borderMuted, width: 1),
                  ),
                ),
                child: bottomBar!,
              ),
          ],
        ),
      ),
    );
  }
}
