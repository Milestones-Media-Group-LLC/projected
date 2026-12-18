import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected_chronos/projected_chronos.dart';

void main() {
  testWidgets(
    'showChronosModal and showChronosSideSheet open and dismiss without Material',
    (tester) async {
      final tokens = ChronosTheme.tokyoNight.tokens;

      await tester.pumpWidget(
        WidgetsApp(
          color: tokens.background,
          pageRouteBuilder:
              <T>(RouteSettings settings, WidgetBuilder builder) =>
                  PageRouteBuilder<T>(
                    settings: settings,
                    pageBuilder: (context, _, _) => builder(context),
                  ),
          home: Builder(
            builder: (context) => Column(
              children: [
                ChronosButton(
                  tokens: tokens,
                  onPressed: () {
                    showChronosModal<void>(
                      context: context,
                      builder: (dialogContext) => ChronosModal(
                        tokens: tokens,
                        title: const Text('CHRONOS ALERT'),
                        content: const Text('Telemetry payload'),
                        actions: [
                          ChronosButton(
                            tokens: tokens,
                            onPressed: () => Navigator.of(dialogContext).pop(),
                            child: const Text('ACK'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: const Text('OPEN MODAL'),
                ),
                ChronosButton(
                  tokens: tokens,
                  onPressed: () {
                    showChronosSideSheet<void>(
                      context: context,
                      builder: (sheetContext) => ChronosSideSheet(
                        tokens: tokens,
                        title: const Text('TELEMETRY DRAWER'),
                        footer: ChronosButton(
                          tokens: tokens,
                          onPressed: () => Navigator.of(sheetContext).pop(),
                          child: const Text('CLOSE DRAWER'),
                        ),
                        child: const Text('Drawer body'),
                      ),
                    );
                  },
                  child: const Text('OPEN DRAWER'),
                ),
                ChronosButton(
                  tokens: tokens,
                  onPressed: () {
                    showChronosBottomSheet<void>(
                      context: context,
                      builder: (sheetContext) => ChronosBottomSheet(
                        tokens: tokens,
                        title: const Text('TELEMETRY SHEET'),
                        footer: ChronosButton(
                          tokens: tokens,
                          onPressed: () => Navigator.of(sheetContext).pop(),
                          child: const Text('CLOSE SHEET'),
                        ),
                        child: const Text('Bottom sheet body'),
                      ),
                    );
                  },
                  child: const Text('OPEN BOTTOM'),
                ),
              ],
            ),
          ),
        ),
      );

      await tester.tap(find.text('OPEN MODAL'));
      await tester.pumpAndSettle();
      expect(find.text('CHRONOS ALERT'), findsOneWidget);

      await tester.tap(find.text('ACK'));
      await tester.pumpAndSettle();
      expect(find.text('CHRONOS ALERT'), findsNothing);

      await tester.tap(find.text('OPEN DRAWER'));
      await tester.pumpAndSettle();
      expect(find.text('TELEMETRY DRAWER'), findsOneWidget);

      await tester.tap(find.text('CLOSE DRAWER'));
      await tester.pumpAndSettle();
      expect(find.text('TELEMETRY DRAWER'), findsNothing);

      await tester.tap(find.text('OPEN BOTTOM'));
      await tester.pumpAndSettle();
      expect(find.text('TELEMETRY SHEET'), findsOneWidget);

      await tester.tap(find.text('CLOSE SHEET'));
      await tester.pumpAndSettle();
      expect(find.text('TELEMETRY SHEET'), findsNothing);
    },
  );
}
