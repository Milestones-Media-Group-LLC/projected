# Architectural Contracts

1. **Zero Material Dependency:** Only import `package:flutter/widgets.dart` and `package:flutter/foundation.dart`. Absolutely NO `package:flutter/material.dart` or `package:material_ui`.
2. **Pure State Projections:** All styling is computed via deterministic pure functions: `Projector<TTokens, TProjection> = (Tokens, InteractionPhase) -> Projection`.
3. **Native Dart 3 Primitives:** Use native sealed classes, pattern matching, records, and exhaustive switch expressions. Zero code generation (`build_runner`) dependencies.
