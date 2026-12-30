# Branch, CI/CD, and Release Workflow

`Milestones-Media-Group-LLC/projected` follows Milestones Media Group's **Two-Trunk Modified Git Flow** with public GitHub Actions workflows on `ubuntu-latest`.

## Branches & Promotion Model

- **`integration`** (default trunk): Rebase-only PRs with linear commit history. Accepts `{user}/{type}/{slug}` feature/fix/chore branches and external fork branches targeting `integration`.
- **`main`** (release trunk): Merge-commit promotions from same-repository `integration`, `{user}/promote/{slug}`, or `{user}/hotfix/{slug}`.
- **No backmerges:** Never merge `main` back into `integration`. Always rebase active work branches on `integration`.

## GitHub Actions Workflows (`.github/workflows/`)

1. **Continuous Integration ([`ci.yml`](../../.github/workflows/ci.yml)):**
   - `check` (`Analyze, Format, Invariants & Tests`): Runs `flutter pub get`, version parity check against `VERSION`, `dart analyze --fatal-infos`, `dart run melos run format:check`, `dart run melos run lint:invariants`, and `dart run melos run test` on `ubuntu-latest` with `contents: read` and `persist-credentials: false`.
   - `web` (`Example Web Build`): Builds `apps/example` for Flutter Web on `ubuntu-latest`.
   - `gate` (`All Quality Gates Passed`): Fail-closed quality gate aggregator requiring both `check` and `web` to succeed.
2. **PR Policy ([`pr-policy.yml`](../../.github/workflows/pr-policy.yml)):** Uses SHA-pinned [`Milestones-Media-Group-LLC/gitops-public`](https://github.com/Milestones-Media-Group-LLC/gitops-public) `brick-pr-policy.yml` on `ubuntu-latest` to validate PR branch promotion rules and require maintainer review for external PRs (`Validate PR Promotion Source`).
3. **Melos Lockstep Release ([`release.yml`](../../.github/workflows/release.yml)):** Manual `workflow_dispatch` from `main` running `dart run melos version` (`mode: fixed`, `workspaceTag: true`, `branch: main`) with `tool/sync_version.dart --stage` to bump versions, update changelogs, create the `vX.Y.Z` tag, push, and create a GitHub Release.
4. **pub.dev Publishing ([`publish.yml`](../../.github/workflows/publish.yml)):** Triggered by `vX.Y.Z` / `vX.Y.Z-*` release tags (or manual `dry_run: true`). Verifies lockstep tag parity (`tool/sync_version.dart --check --expect`) and `dart run melos run publish:check`, then publishes via GitHub OIDC (`environment: pub.dev`, `id-token: write`) using `dart run melos publish --no-dry-run --yes --no-git-tag-version`.

## Branch Rulesets (`.github/rulesets/`)

Canonical ruleset definitions live in [`integration.json`](../../.github/rulesets/integration.json) and [`main.json`](../../.github/rulesets/main.json).
