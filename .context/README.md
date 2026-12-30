# `.context/` — Canonical Repository Context

This directory holds the single source of truth for `projected` architecture,
invariants, coding standards, verification gates, contracts, knowledge graph,
and Kanban task state.

## Directory Layout

- `standards/`: Architectural invariants (`INV-01..INV-08`) and Dart 3 / Flutter coding rules
- `system/`: Workspace topology, [testing gotchas](system/testing-gotchas.md), and verification commands
- `orchestration/`: SME roles, Modified Git Flow + GitHub Actions workflows, Kanban lifecycle, and handoff schema
- `contracts/`: Authoritative [`registry.yaml`](contracts/registry.yaml) tracing contracts to verification suites
- `graph/`: Machine-readable [`knowledge_graph.yaml`](graph/knowledge_graph.yaml) mapping packages, suites, and tests
- `kanban/`: Authoritative [`board.yaml`](kanban/board.yaml) milestone history and active task state

Start at [index.md](index.md).
