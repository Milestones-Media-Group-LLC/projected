import 'package:flutter/widgets.dart';

import '../theme/chronos_theme_scope.dart';
import '../tokens/chronos_tokens.dart';
import 'chronos_scaffold.dart';
import 'lcars_elbow_painter.dart';

/// LCARS-inspired structural shell combining an elbow header, navigation rail, and viewport body.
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

  Widget _buildHeader(
    ChronosTokens effectiveTokens,
    Color headerInk,
    bool compact,
    double railWidth,
  ) {
    return SizedBox(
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
    );
  }

  List<Widget> _buildMainSection(bool compact, double railWidth) {
    if (compact) {
      return [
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
      ];
    }
    return [
      Expanded(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 160,
              child: Padding(
                padding: const EdgeInsets.only(top: 8.0, right: 8.0),
                child: navigationRail,
              ),
            ),
            Expanded(
              child: Padding(padding: const EdgeInsets.all(12.0), child: body),
            ),
          ],
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final ChronosTokens effectiveTokens =
        tokens ?? ChronosThemeScope.of(context);
    final double bgContrast = _contrastRatio(
      effectiveTokens.accent,
      effectiveTokens.background,
    );
    final double fgContrast = _contrastRatio(
      effectiveTokens.accent,
      effectiveTokens.foreground,
    );
    final Color headerInk = bgContrast >= fgContrast
        ? effectiveTokens.background
        : effectiveTokens.foreground;
    final bool compact =
        MediaQuery.sizeOf(context).width < kChronosCompactBreakpoint;
    final double railWidth = compact ? 16.0 : 160.0;

    return Container(
      color: effectiveTokens.background,
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(effectiveTokens, headerInk, compact, railWidth),
            ..._buildMainSection(compact, railWidth),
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
