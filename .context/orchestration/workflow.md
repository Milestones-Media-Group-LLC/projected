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
3. **pub.dev Publishing ([`publish-pubdev.yml`](../../.github/workflows/publish-pubdev.yml)):** Manual `workflow_dispatch` workflow using OIDC Trusted Publishing (`id-token: write`). Defaults to `dry_run: true` and gates live publishes behind `confirm_publish: PUBLISH`, OSI license checks, and zero `publish_to: none` guards on the selected wave.

## Branch Rulesets (`.github/rulesets/`)

Canonical ruleset definitions live in [`integration.json`](../../.github/rulesets/integration.json) and [`main.json`](../../.github/rulesets/main.json).
