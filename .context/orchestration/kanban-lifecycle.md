# Guarded Kanban Lifecycle

[`.context/kanban/board.yaml`](../kanban/board.yaml) is the authoritative task tracker and session continuity log for `projected` (respecting `wip_limits.IN_PROGRESS: 3`).

## Lifecycle States & Entry Gates

| Board State | Meaning & Entry Gate |
| --- | --- |
| `BACKLOG` | Planned enhancement, component parity task, or maintenance item awaiting refinement. |
| `READY` | Affected nodes/contracts identified, `depends_on` cards `DONE`, concrete acceptance criteria and verification commands specified. |
| `IN_PROGRESS` | Dependencies satisfied, owner assigned, active WIP under `wip_limits.IN_PROGRESS` (`3`). |
| `REVIEW` | Local standard verification gate passes (`analyze`, `format:check`, `lint:invariants`, `test`, `verify_context`, `verify-versions`) and PR targeting `integration` is open. |
| `DONE` | All acceptance criteria satisfied, local gate and live GitHub Actions green, exact verification evidence recorded in [board.yaml](../kanban/board.yaml). |
| `BLOCKED` | Concrete impediment recorded in `blockers` with exact error output and remediation path. |

```text
BACKLOG ──► READY ──► IN_PROGRESS ──► REVIEW ──► DONE
  │           │            │            │
  └───────────┴────────────┴────────────┴──► BLOCKED (returns to prior state once resolved)
```

## Definition of Ready (`DoR`)

- Affected nodes in [knowledge_graph.yaml](../graph/knowledge_graph.yaml) and contracts in [registry.yaml](../contracts/registry.yaml) are identified.
- All `depends_on` cards are `DONE`.
- Clear acceptance criteria and verification commands are stated.

## Definition of Done (`DoD`)

- `dart analyze --fatal-infos`, `dart run melos run format:check`, `dart run melos run lint:invariants`, and `dart run melos run test` pass cleanly.
- `apps/example` web build succeeds and `.context/` + `VERSION` checks pass.
- Live GitHub Actions [`ci.yml`](../../.github/workflows/ci.yml) and [`pr-policy.yml`](../../.github/workflows/pr-policy.yml) succeed on the exact tested commit SHA.
- Verification evidence is recorded on the card in [board.yaml](../kanban/board.yaml).
