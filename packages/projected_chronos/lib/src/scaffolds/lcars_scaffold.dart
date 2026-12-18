import 'package:flutter/widgets.dart';

import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';
import 'chronos_scaffold.dart';
import 'lcars_elbow_painter.dart';

class LcarsScaffold extends StatelessWidget {
  final String telemetryHeader;
  final String? stardate;
  final Widget navigationRail;
  final Widget body;
  final Widget? bottomProtocolBar;
  final ChronosTokens? tokens;

  const LcarsScaffold({
    super.key,
    required this.telemetryHeader,
    required this.navigationRail,
    required this.body,
    this.stardate,
    this.bottomProtocolBar,
    this.tokens,
  });

  static double _contrastRatio(Color a, Color b) {
    final la = a.computeLuminance();
    final lb = b.computeLuminance();
    final lighter = la > lb ? la : lb;
    final darker = la > lb ? lb : la;
    return (lighter + 0.05) / (darker + 0.05);
  }

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final bgContrast = _contrastRatio(
      effectiveTokens.accent,
      effectiveTokens.background,
    );
    final fgContrast = _contrastRatio(
      effectiveTokens.accent,
      effectiveTokens.foreground,
    );
    final headerInk = bgContrast >= fgContrast
        ? effectiveTokens.background
        : effectiveTokens.foreground;
    final compact =
        MediaQuery.sizeOf(context).width < kChronosCompactBreakpoint;
    final railWidth = compact ? 16.0 : 160.0;

    return Container(
      color: effectiveTokens.background,
      child: SafeArea(
        child: Column(
          children: [
            // Top Frame: Sweeping Elbow + Header Readout
            SizedBox(
              height: 52,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: LcarsElbowPainter(
                        tokens: effectiveTokens,
                        railWidth: railWidth,
                        railHeight: 36,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: railWidth + 12,
                    right: 16,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            telemetryHeader,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Courier',
                              fontWeight: FontWeight.bold,
                              color: headerInk,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        if (stardate != null) ...[
                          const SizedBox(width: 12),
                          Text(
                            compact ? 'SD $stardate' : 'STARDATE $stardate',
                            style: TextStyle(
                              fontFamily: 'Courier',
                              fontWeight: FontWeight.bold,
                              color: headerInk.withValues(alpha: 0.85),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),

            if (compact) ...[
              Padding(
                padding: EdgeInsets.only(left: railWidth),
                child: chronosCompactNavigation(navigationRail),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(railWidth + 12, 8, 12, 12),
                  child: body,
                ),
              ),
            ] else
              // Middle: Side Nav Column + Main Viewport
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Left Navigation Column
                    SizedBox(
                      width: 160,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8.0, right: 8.0),
                        child: navigationRail,
                      ),
                    ),

                    // Main Body Viewport
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: body,
                      ),
                    ),
                  ],
                ),
              ),

            // Optional Bottom Command Protocol Rail
            if (bottomProtocolBar != null)
              Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: effectiveTokens.borderMuted,
                      width: 1,
                    ),
                  ),
                ),
                child: bottomProtocolBar!,
              ),
          ],
        ),
      ),
    );
  }
}
