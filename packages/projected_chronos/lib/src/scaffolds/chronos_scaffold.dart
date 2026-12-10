import 'package:flutter/widgets.dart';
import '../tokens/chronos_tokens.dart';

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
                  Row(
                    children: [
                      Container(width: 8, height: 8, color: tokens.accent),
                      const SizedBox(width: 10),
                      Text(
                        title,
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.bold,
                          color: tokens.foreground,
                          fontSize: 13,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ],
                  ),
                  if (subtitle != null)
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
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 160,
                    decoration: BoxDecoration(
                      color: tokens.surface,
                      border: Border(
                        right: BorderSide(color: tokens.borderMuted, width: 1),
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
