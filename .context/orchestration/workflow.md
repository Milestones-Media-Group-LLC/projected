# Branch, CI/CD, and Release Workflow

`Milestones-Media-Group-LLC/projected` follows Milestones Media Group's **Two-Trunk Modified Git Flow** and composes its CI/CD pipelines from [`Milestones-Media-Group-LLC/gitops`](https://github.com/Milestones-Media-Group-LLC/gitops).

## Branches & Promotion Model

- **`integration`** (default trunk): Rebase-only PRs with linear commit history. Accepts `{user}/{type}/{slug}` feature/fix/chore branches (e.g., `antigravity/chore/modernize-projected`) and same-repo automation branches (`dependabot/`, `renovate/`, `ci-bot/`, etc.).
- **`main`** (release trunk): Merge-commit promotions from same-repository `integration`, `{user}/promote/{slug}`, or `{user}/hotfix/{slug}`.
- **No backmerges:** Never merge `main` back into `integration`. Always rebase active work branches on `integration`.

## GitOps CI/CD Workflows (`.github/workflows/`)

Workflows compose **Layer-3 reusable job bricks** (`Milestones-Media-Group-LLC/gitops/.github/workflows/brick-*.yml@integration`) and **Layer-1 pre-built GHCR runtime containers** (`ghcr.io/milestones-media-group-llc/gitops/ci-{flutter,gitops}:integration`), with `packages: read` declared on caller workflows.

1. **Continuous Integration ([`ci.yml`](../../.github/workflows/ci.yml)):**
   - `flutter` (`brick-flutter-check.yml@integration`): Runs `dart pub get`, `dart run melos bootstrap`, `dart analyze --fatal-infos`, and `dart run melos run test` (`test:dart` + `test:flutter` excluding goldens) inside `ghcr.io/milestones-media-group-llc/gitops/ci-flutter:integration`.
   - `context` (`brick-context-version.yml@integration`): Validates `.context/` YAML paths, Markdown links, whitespace, and `VERSION` / `pubspec.yaml` SemVer alignment inside `ghcr.io/milestones-media-group-llc/gitops/ci-gitops:integration`.
   - `invariants` (`Invariants, Format & Web Build`): Runs `dart pub get`, `dart run melos run lint:invariants`, `dart run melos run format:check`, and `flutter build web` in `apps/example` inside `ghcr.io/milestones-media-group-llc/gitops/ci-flutter:integration`.
   - `gate` (`All Quality Gates Passed`): Fail-closed quality gate aggregator via `actions/ci-gate@integration`.
2. **PR Policy ([`pr-policy.yml`](../../.github/workflows/pr-policy.yml)):** Runs `mmg-pr-policy --event-path "$GITHUB_EVENT_PATH"` directly inside `ghcr.io/milestones-media-group-llc/gitops/ci-gitops:integration` so the check context remains `Validate PR Promotion Source`.
3. **FIFO Auto-Merge Queue & Rebaser ([`merge-queue.yml`](../../.github/workflows/merge-queue.yml)):** Reconciles auto-merge PRs and `/rebase` commands via `brick-merge-queue.yml@integration` inside `ci-gitops:integration`.
4. **Monorepo Sync Notifier ([`notify-monorepo.yml`](../../.github/workflows/notify-monorepo.yml)):** Dispatches `repository_dispatch: subrepo-updated` to `Milestones-Media-Group-LLC/monorepo` on pushes to `integration` via `brick-notify-monorepo.yml@integration` inside `ci-gitops:integration`.
5. **RC Auto-Tag ([`rc-autotag.yml`](../../.github/workflows/rc-autotag.yml)):** Computes and pushes `vX.Y.Z-rc.N` tags on `main` after `CI` succeeds via `brick-rc-autotag.yml@integration` inside `ci-gitops:integration`.

## Branch Rulesets (`.github/rulesets/`)

Canonical ruleset definitions live in [`integration.json`](../../.github/rulesets/integration.json) and [`main.json`](../../.github/rulesets/main.json) and can be previewed or applied via `gitops/scripts/sh/configure_github.sh`.
