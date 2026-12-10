import 'package:flutter/widgets.dart';
import '../tokens/chronos_tokens.dart';
import 'lcars_elbow_painter.dart';

class LcarsScaffold extends StatelessWidget {
  final String telemetryHeader;
  final String? stardate;
  final Widget navigationRail;
  final Widget body;
  final Widget? bottomProtocolBar;
  final ChronosTokens tokens;

  const LcarsScaffold({
    super.key,
    required this.telemetryHeader,
    required this.navigationRail,
    required this.body,
    this.stardate,
    this.bottomProtocolBar,
    this.tokens = ChronosTokens.lcars,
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
    final bgContrast = _contrastRatio(tokens.accent, tokens.background);
    final fgContrast = _contrastRatio(tokens.accent, tokens.foreground);
    final headerInk = bgContrast >= fgContrast
        ? tokens.background
        : tokens.foreground;

    return Container(
      color: tokens.background,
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
                        tokens: tokens,
                        railWidth: 160,
                        railHeight: 36,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 172,
                    right: 16,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          telemetryHeader,
                          style: TextStyle(
                            fontFamily: 'Courier',
                            fontWeight: FontWeight.bold,
                            color: headerInk,
                            fontSize: 13,
                          ),
                        ),
                        if (stardate != null)
                          Text(
                            'STARDATE $stardate',
                            style: TextStyle(
                              fontFamily: 'Courier',
                              fontWeight: FontWeight.bold,
                              color: headerInk.withValues(alpha: 0.85),
                              fontSize: 12,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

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
                    top: BorderSide(color: tokens.borderMuted, width: 1),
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
