import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

class _CustomTokenSet {
  final Color primary;
  final String name;

  const _CustomTokenSet(this.primary, this.name);

  @override
  bool operator ==(Object other) {
    return other is _CustomTokenSet &&
        other.primary == primary &&
        other.name == name;
  }

  @override
  int get hashCode => Object.hash(primary, name);
}

void main() {
  group('ProjectedTheme', () {
    testWidgets(
      'resolves ambient tokens, supports fallback, and throws FlutterError when missing',
      (WidgetTester tester) async {
        _CustomTokenSet? maybeFound;
        _CustomTokenSet? fallbackFound;
        Object? caughtError;

        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Builder(
              builder: (BuildContext context) {
                maybeFound = ProjectedTheme.maybeOf<_CustomTokenSet>(context);
                fallbackFound = ProjectedTheme.of<_CustomTokenSet>(
                  context,
                  fallback: const _CustomTokenSet(
                    Color(0xFF000000),
                    'fallback',
                  ),
                );
                try {
                  ProjectedTheme.of<_CustomTokenSet>(context);
                } catch (error) {
                  caughtError = error;
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        );

        expect(maybeFound, isNull);
        expect(
          fallbackFound,
          const _CustomTokenSet(Color(0xFF000000), 'fallback'),
        );
        expect(caughtError, isA<FlutterError>());
      },
    );

    testWidgets(
      'notifies dependents only when tokens change and isolates distinct generic types',
      (WidgetTester tester) async {
        int customBuildCount = 0;
        _CustomTokenSet? observedCustom;
        String? observedString;

        final Widget probe = Builder(
          builder: (BuildContext context) {
            customBuildCount++;
            observedCustom = ProjectedTheme.of<_CustomTokenSet>(context);
            observedString = ProjectedTheme.maybeOf<String>(context);
            return const SizedBox.shrink();
          },
        );

        // ignore: prefer_const_constructors
        final _CustomTokenSet tokensA1 = _CustomTokenSet(
          const Color(0xFF112233),
          'alpha',
        );
        // ignore: prefer_const_constructors
        final _CustomTokenSet tokensA2 = _CustomTokenSet(
          const Color(0xFF112233),
          'alpha',
        );
        const _CustomTokenSet tokensB = _CustomTokenSet(
          Color(0xFF445566),
          'beta',
        );

        await tester.pumpWidget(
          ProjectedTheme<String>(
            tokens: 'outer-string',
            child: ProjectedTheme<_CustomTokenSet>(
              tokens: tokensA1,
              child: probe,
            ),
          ),
        );

        expect(customBuildCount, 1);
        expect(observedCustom, equals(tokensA1));
        expect(observedString, equals('outer-string'));

        // Value-equal non-identical tokens should not trigger dependent rebuilds.
        await tester.pumpWidget(
          ProjectedTheme<String>(
            tokens: 'outer-string',
            child: ProjectedTheme<_CustomTokenSet>(
              tokens: tokensA2,
              child: probe,
            ),
          ),
        );
        expect(customBuildCount, 1);

        // Changing tokens triggers dependent rebuild while preserving outer String scope.
        await tester.pumpWidget(
          ProjectedTheme<String>(
            tokens: 'outer-string',
            child: ProjectedTheme<_CustomTokenSet>(
              tokens: tokensB,
              child: probe,
            ),
          ),
        );
        expect(customBuildCount, 2);
        expect(observedCustom, equals(tokensB));
        expect(observedString, equals('outer-string'));
      },
    );
  });
}
