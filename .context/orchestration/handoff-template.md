# Handoff & Session Continuity Schema

Standardized card schema for [`.context/kanban/board.yaml`](../kanban/board.yaml) and asynchronous agent handoffs.

```yaml
id: "PROJ-00X"
title: "Short task title"
status: "IN_PROGRESS" # BACKLOG | READY | IN_PROGRESS | REVIEW | DONE | BLOCKED
owner: "primary_agent"
depends_on: []
scope:
  - packages/projected/lib/src/primitives/interactive_boundary.dart
acceptance_criteria:
  - Concrete invariant, component behavior, or verification requirement
verification:
  - working_directory: "."
    command: "dart analyze --fatal-infos && dart run melos run lint:invariants && dart run melos run test"
    result: "pass | fail | not_run (reason)"
blockers: []
next_action: "Concrete next step"
```
