import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projected/projected.dart';

enum _CustomPhase implements ProjectedStateInterface {
  ready('ready', true),
  active('active', true),
  blocked('blocked', false);

  @override
  final String stateName;
  @override
  final bool isInteractive;

  const _CustomPhase(this.stateName, this.isInteractive);
}

class _TestTokens {
  final Color color;
  final String tag;

  const _TestTokens(this.color, this.tag);

  @override
  bool operator ==(Object other) {
    return other is _TestTokens && other.color == color && other.tag == tag;
  }

  @override
  int get hashCode => Object.hash(color, tag);
}

void main() {
  group('ProjectionMatrixCache & CachedProjectionMatrix', () {
    test('memoizes custom ProjectedStateInterface across equal tokens', () {
      final ProjectionMatrixCache cache = ProjectionMatrixCache();
      int computeCount = 0;

      SurfaceProjection projector(_TestTokens tokens, _CustomPhase phase) {
        computeCount++;
        return SurfaceProjection(
          decoration: BoxDecoration(color: tokens.color),
          padding: EdgeInsets.all(phase.isInteractive ? 8.0 : 4.0),
        );
      }

      // ignore: prefer_const_constructors
      final _TestTokens tokensA = _TestTokens(Color(0xFF112233), 'primary');
      // ignore: prefer_const_constructors
      final _TestTokens tokensB = _TestTokens(Color(0xFF112233), 'primary');
      expect(identical(tokensA, tokensB), isFalse);
      expect(tokensA, equals(tokensB));

      final CachedProjectionMatrix<_TestTokens, _CustomPhase> first = cache
          .resolve<_TestTokens, _CustomPhase>(
            tokens: tokensA,
            projector: projector,
            states: _CustomPhase.values,
          );

      expect(computeCount, equals(3));
      expect(cache.length, equals(1));
      expect(cache.misses, equals(1));
      expect(cache.hits, equals(0));

      final CachedProjectionMatrix<_TestTokens, _CustomPhase> second = cache
          .resolve<_TestTokens, _CustomPhase>(
            tokens: tokensB,
            projector: projector,
            states: _CustomPhase.values,
          );

      expect(identical(first, second), isTrue);
      expect(computeCount, equals(3));
      expect(cache.misses, equals(1));
      expect(cache.hits, equals(1));

      final SurfaceProjection proj = second.project(
        tokensB,
        _CustomPhase.active,
      );
      expect(proj.padding, equals(const EdgeInsets.all(8.0)));
      expect(computeCount, equals(3));
    });

    test(
      'caches independently per variantKey and token change and skips builder on hit',
      () {
        final ProjectionMatrixCache cache = ProjectionMatrixCache();
        int computeCount = 0;
        int builderCalls = 0;

        SurfaceProjection base(_TestTokens tokens, _CustomPhase phase) {
          computeCount++;
          return SurfaceProjection(
            decoration: BoxDecoration(color: tokens.color),
          );
        }

        const _TestTokens tokens1 = _TestTokens(Color(0xFF111111), 'one');
        const _TestTokens tokens2 = _TestTokens(Color(0xFF222222), 'two');

        Projector<_TestTokens, _CustomPhase> makeVariant(double pad) {
          builderCalls++;
          return (_TestTokens t, _CustomPhase s) {
            final SurfaceProjection p = base(t, s);
            return SurfaceProjection(
              decoration: p.decoration,
              padding: EdgeInsets.all(pad),
            );
          };
        }

        final CachedProjectionMatrix<_TestTokens, _CustomPhase> touchMatrix =
            CachedProjectionMatrix.resolve<_TestTokens, _CustomPhase>(
              cache: cache,
              tokens: tokens1,
              projector: base,
              states: _CustomPhase.values,
              variantKey: 'touch',
              projectorBuilder: () => makeVariant(16.0),
            );
        expect(builderCalls, equals(1));
        expect(computeCount, equals(3));
        expect(
          touchMatrix.project(tokens1, _CustomPhase.ready).padding,
          equals(const EdgeInsets.all(16.0)),
        );

        final CachedProjectionMatrix<_TestTokens, _CustomPhase> touchHit =
            CachedProjectionMatrix.resolve<_TestTokens, _CustomPhase>(
              cache: cache,
              tokens: tokens1,
              projector: base,
              states: _CustomPhase.values,
              variantKey: 'touch',
              projectorBuilder: () => makeVariant(16.0),
            );
        expect(identical(touchMatrix, touchHit), isTrue);
        expect(builderCalls, equals(1));
        expect(computeCount, equals(3));
        expect(cache.hits, equals(1));

        final CachedProjectionMatrix<_TestTokens, _CustomPhase> mouseMatrix =
            CachedProjectionMatrix.resolve<_TestTokens, _CustomPhase>(
              cache: cache,
              tokens: tokens1,
              projector: base,
              states: _CustomPhase.values,
              variantKey: 'mouse',
              projectorBuilder: () => makeVariant(8.0),
            );
        expect(builderCalls, equals(2));
        expect(computeCount, equals(6));
        expect(cache.misses, equals(2));
        expect(
          mouseMatrix.project(tokens1, _CustomPhase.ready).padding,
          equals(const EdgeInsets.all(8.0)),
        );

        CachedProjectionMatrix.resolve<_TestTokens, _CustomPhase>(
          cache: cache,
          tokens: tokens2,
          projector: base,
          states: _CustomPhase.values,
          variantKey: 'touch',
          projectorBuilder: () => makeVariant(16.0),
        );
        expect(builderCalls, equals(3));
        expect(computeCount, equals(9));
        expect(cache.length, equals(3));
      },
    );

    test('enforces bounded LRU eviction and supports clear()', () {
      final ProjectionMatrixCache cache = ProjectionMatrixCache(maxEntries: 2);
      int computeCount = 0;

      SurfaceProjection projector(_TestTokens tokens, _CustomPhase phase) {
        computeCount++;
        return SurfaceProjection(
          decoration: BoxDecoration(color: tokens.color),
        );
      }

      const _TestTokens tokenA = _TestTokens(Color(0xFFAAAAAA), 'a');
      const _TestTokens tokenB = _TestTokens(Color(0xFFBBBBBB), 'b');
      const _TestTokens tokenC = _TestTokens(Color(0xFFCCCCCC), 'c');

      cache.resolve<_TestTokens, _CustomPhase>(
        tokens: tokenA,
        projector: projector,
        states: _CustomPhase.values,
      );
      cache.resolve<_TestTokens, _CustomPhase>(
        tokens: tokenB,
        projector: projector,
        states: _CustomPhase.values,
      );
      expect(cache.length, equals(2));
      expect(cache.misses, equals(2));

      // Touch A so B becomes least recently used.
      cache.resolve<_TestTokens, _CustomPhase>(
        tokens: tokenA,
        projector: projector,
        states: _CustomPhase.values,
      );
      expect(cache.hits, equals(1));
      expect(computeCount, equals(6));

      // Inserting C should evict B while retaining A.
      cache.resolve<_TestTokens, _CustomPhase>(
        tokens: tokenC,
        projector: projector,
        states: _CustomPhase.values,
      );
      expect(cache.length, equals(2));
      expect(cache.misses, equals(3));
      expect(computeCount, equals(9));

      // A is still cached; B must be recomputed.
      cache.resolve<_TestTokens, _CustomPhase>(
        tokens: tokenA,
        projector: projector,
        states: _CustomPhase.values,
      );
      expect(cache.hits, equals(2));
      expect(computeCount, equals(9));

      cache.resolve<_TestTokens, _CustomPhase>(
        tokens: tokenB,
        projector: projector,
        states: _CustomPhase.values,
      );
      expect(cache.misses, equals(4));
      expect(computeCount, equals(12));

      cache.clear();
      expect(cache.length, equals(0));
      expect(cache.hits, equals(0));
      expect(cache.misses, equals(0));
    });

    test(
      'project() falls back to computing directly for non-matching tokens and lazily fills missing states',
      () {
        final ProjectionMatrixCache cache = ProjectionMatrixCache();
        int computeCount = 0;

        SurfaceProjection projector(_TestTokens tokens, _CustomPhase phase) {
          computeCount++;
          return SurfaceProjection(
            decoration: BoxDecoration(color: tokens.color),
          );
        }

        const _TestTokens cachedTokens = _TestTokens(Color(0xFF102030), 'base');
        const _TestTokens otherTokens = _TestTokens(Color(0xFF405060), 'other');

        final CachedProjectionMatrix<_TestTokens, _CustomPhase> matrix = cache
            .resolve<_TestTokens, _CustomPhase>(
              tokens: cachedTokens,
              projector: projector,
              states: const <_CustomPhase>[_CustomPhase.ready],
            );
        expect(computeCount, equals(1));

        // Asking for an additional state on a cache hit populates only the new state.
        final CachedProjectionMatrix<_TestTokens, _CustomPhase> expanded = cache
            .resolve<_TestTokens, _CustomPhase>(
              tokens: cachedTokens,
              projector: projector,
              states: _CustomPhase.values,
            );
        expect(identical(matrix, expanded), isTrue);
        expect(computeCount, equals(3));

        // Asking project() with unrelated tokens avoids returning stale cachedTokens.
        final SurfaceProjection fallback = matrix.project(
          otherTokens,
          _CustomPhase.ready,
        );
        expect(
          (fallback.decoration as BoxDecoration).color,
          equals(otherTokens.color),
        );
        expect(computeCount, equals(4));
      },
    );
  });
}
