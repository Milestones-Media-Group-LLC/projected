# Context Index

Canonical entrypoint for AI coding agents and contributors working in `projected`.

| Topic | Reference | Purpose |
| --- | --- | --- |
| Workspace architecture | [system/architecture.md](system/architecture.md) | Pub Workspace topology, headless engine, design suites, CLI & gallery |
| Verification commands | [system/verification.md](system/verification.md) | Melos 8 scripts, Taskfile commands, goldens & CI checks |
| Testing gotchas | [system/testing-gotchas.md](system/testing-gotchas.md) | `InteractiveBoundary` gesture ownership, pure-Dart vs Flutter tests, goldens |
| Architectural invariants | [standards/invariants.md](standards/invariants.md) | `INV-01..INV-08` enforced by [`tool/lint_invariants.dart`](../tool/lint_invariants.dart) & CI |
| Coding standards | [standards/coding-standards.md](standards/coding-standards.md) | Dart `^3.9.0` strict analysis, sealed unions, `@immutable` tokens & `.scratch/` |
| Knowledge graph ontology | [graph/knowledge_graph.yaml](graph/knowledge_graph.yaml) | JIT ontology mapping all 6 workspace packages, files, tests & contracts |
| Domain contract registry | [contracts/registry.yaml](contracts/registry.yaml) | Authority, implementations, consumers & verification across contracts |
| Branch & CI/CD workflow | [orchestration/workflow.md](orchestration/workflow.md) | Two-Trunk Modified Git Flow (`integration -> main`), GitOps bricks & rulesets |
| SME roles & ownership | [orchestration/agent-matrix.md](orchestration/agent-matrix.md) | Domain SME roles, file ownership & verification responsibilities |
| Guarded Kanban lifecycle | [orchestration/kanban-lifecycle.md](orchestration/kanban-lifecycle.md) | State transitions (`BACKLOG` -> `READY` -> `IN_PROGRESS` -> `REVIEW` -> `DONE` / `BLOCKED`), DoR & DoD |
| Session handoff schema | [orchestration/handoff-template.md](orchestration/handoff-template.md) | Machine-parseable card continuity schema |
| Authoritative task board | [kanban/board.yaml](kanban/board.yaml) | Historical milestones (`M1..M18`) and active modernization/delivery cards |
| `pub.dev` Context Loop Plan | [docs/plans/pub-dev-context-loop-plan.md](docs/plans/pub-dev-context-loop-plan.md) | NFRD + Ponytail + Barberism Lyapunov plan for MMG `pub.dev` release & internal dogfooding |

## Tool Entrypoints (Thin Discovery Shims)

| Tool / Environment | Entrypoint |
| --- | --- |
| Universal / Codex / Jules | [AGENTS.md](../AGENTS.md) |
| Antigravity / Gemini | [GEMINI.md](../GEMINI.md) |
| Claude Code / Air | [CLAUDE.md](../CLAUDE.md) |
| JetBrains Junie | [.junie/guidelines.md](../.junie/guidelines.md) |
