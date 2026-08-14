# Architectural Contracts

1. **Zero Material Dependency:** Only import `package:flutter/widgets.dart` and `package:flutter/foundation.dart`. Absolutely NO `package:flutter/material.dart` or `package:material_ui`.
2. **Pure State Projections:** All styling is computed via deterministic pure functions: `Projector<TTokens, TState extends ProjectedStateInterface> = (Tokens, TState) -> Projection`.
3. **Generic State Interfaces:** The core state contracts are `ProjectedStateInterface` and `ProjectedIntentInterface`. They allow generic state machine definitions separate from default interaction states.
4. **Native Dart 3 Primitives:** Use native sealed classes, pattern matching, records, and exhaustive switch expressions. Zero code generation (`build_runner`) dependencies.
