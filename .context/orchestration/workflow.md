# Branch, CI/CD, and Release Workflow

`Milestones-Media-Group-LLC/projected` follows Milestones Media Group's **Two-Trunk Modified Git Flow** and composes its CI/CD pipelines from [`Milestones-Media-Group-LLC/gitops`](https://github.com/Milestones-Media-Group-LLC/gitops).

## Branches & Promotion Model

- **`integration`** (default trunk): Rebase-only PRs with linear commit history. Accepts `{user}/{type}/{slug}` feature/fix/chore branches (e.g., `antigravity/chore/modernize-projected`) and same-repo automation branches (`dependabot/`, `renovate/`, `ci-bot/`, etc.).
- **`main`** (release trunk): Merge-commit promotions from same-repository `integration`, `{user}/promote/{slug}`, or `{user}/hotfix/{slug}`.
- **No backmerges:** Never merge `main` back into `integration`. Always rebase active work branches on `integration`.

## GitOps CI/CD Workflows (`.github/workflows/`)

Workflows compose **Layer-2 GitOps composite actions** (`Milestones-Media-Group-LLC/gitops/actions/*@integration`) on standard `ubuntu-latest` runners (Layer-3 `brick-*.yml` container jobs can be adopted once org-level GHCR package read access is granted on `gitops` container images).

1. **Continuous Integration ([`ci.yml`](../../.github/workflows/ci.yml)):**
   - `flutter` (`Flutter & Dart Analyze & Test`): Uses `subosito/flutter-action@v2` (`3.50.0`) with pub caching, runs `dart pub get`, `dart run melos bootstrap`, `dart analyze --fatal-infos`, and `dart run melos run test` (`test:dart` + `test:flutter` excluding goldens).
   - `invariants` (`Invariants, Format & Web Build`): Uses `subosito/flutter-action@v2` (`3.50.0`), runs `dart pub get`, `dart run melos run lint:invariants`, `dart run melos run format:check`, and `flutter build web` in `apps/example`.
   - `context` (`Context & Version Invariants`): Validates `.context/` YAML paths, Markdown links, whitespace, and `VERSION` / `pubspec.yaml` SemVer alignment via `actions/verify-context@integration` and `actions/verify-versions@integration`.
   - `gate` (`All Quality Gates Passed`): Fail-closed quality gate aggregator via `actions/ci-gate@integration`.
2. **PR Policy ([`pr-policy.yml`](../../.github/workflows/pr-policy.yml)):** Guards PR promotion rules (`Validate PR Promotion Source`) via `actions/pr-policy@integration`.
3. **FIFO Auto-Merge Queue & Rebaser ([`merge-queue.yml`](../../.github/workflows/merge-queue.yml)):** Mints queue tokens via `actions/mint-sync-token@integration` and reconciles auto-merge PRs and `/rebase` commands via `actions/merge-queue@integration`.
4. **Monorepo Sync Notifier ([`notify-monorepo.yml`](../../.github/workflows/notify-monorepo.yml)):** Mints a dispatch token via `actions/mint-sync-token@integration` and sends `repository_dispatch: subrepo-updated` to `Milestones-Media-Group-LLC/monorepo` on pushes to `integration` via `actions/notify-monorepo@integration`.
5. **RC Auto-Tag ([`rc-autotag.yml`](../../.github/workflows/rc-autotag.yml)):** Computes and pushes `vX.Y.Z-rc.N` tags on `main` after `CI` succeeds via `actions/rc-autotag@integration`.

## Branch Rulesets (`.github/rulesets/`)

Canonical ruleset definitions live in [`integration.json`](../../.github/rulesets/integration.json) and [`main.json`](../../.github/rulesets/main.json) and can be previewed or applied via `gitops/scripts/sh/configure_github.sh`.
