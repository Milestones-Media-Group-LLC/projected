# `projected` — `pub.dev` & Internal Leverage Context Engineering Loop Plan

Status: Active (`2026-12-26`, MMG Open-Source Package Set).

## 1. Objective & Packaging Topology

Ship **`projected`** as an open-source **Milestones Media Group LLC** Flutter package set on `pub.dev` (under the MMG verified publisher) while leveraging it as the shared headless projection layer across internal MMG apps (`dna_ui`, `noctunes`, `rivet_ui`).

| Package | Publish Wave | Role | Public Boundary Notes |
| --- | --- | --- | --- |
| `projected` | **Wave 1 (`pub.dev`)** | Core headless deterministic state-projection engine (`InteractiveBoundary`, `ProjectedSurface`, `ProjectedThemePack`, `ComposedProjector`, pack-agnostic `Projected*` components, `PlatformTarget` / 5-tier `WindowClass`) | Zero Material/Cupertino (`INV-01`); self-contained `analysis_options.yaml` (`flutter_lints`) |
| `projected_chronos` | **Wave 1 (`pub.dev`)** | Flagship high-density telemetry & LCARS design system pack (5 presets) | Zero Material/Cupertino (`INV-02`); visual differentiator for `pub.dev` |
| `projected_m3` | **Wave 2 (`pub.dev`)** | Material 3 theme pack & projectors over `material_ui` | Depends on separated `material_ui` (`INV-08`) |
| `projected_cupertino` | **Wave 2 (`pub.dev`)** | Apple HIG Cupertino theme pack & projectors over `cupertino_ui` | Depends on separated `cupertino_ui` (`INV-08`) |
| `projected_stadium` | **Wave 2 / Sports Pack** | High-contrast broadcast/sideline sports theme pack (4 lighting presets + WCAG `withTeamColors`) | Scrub internal product names ("RIVET", "DNA OS") from public copy before open-sourcing, or keep internal until scrubbed |
| `projected_benchmark` | **Wave 2 (`dev_dependency`)** | Reusable microbenchmark & `WidgetTester` UI/X testbed for `projected` and consuming apps (`ProjectionBenchmarkSuite`, `ThemePackBenchmarkSuite`, `WidgetTreeBenchmarkSuite`, Markdown/JSON reports & budgets) | Pure headless `lib/` (`INV-02`); `dev_dependencies` dogfood all suites + `material_ui` baseline |
| `projected_cli` | **Wave 3 (Deferred)** | Pure-Dart `create-pack` scaffolder + `benchmark` runner/regression gate (`INV-03`) | Do **not** publish until stubbed `add` command is replaced with real templates and redundant `import` command is either dropped (in favor of `facetd_tokens_core`) or upgraded to full W3C DTCG |

---

## 2. Closed Context Engineering Loop (NFRD + Ponytail + Barberism)

Every refinement iteration $S_t \to S_{t+1}$ follows the **NFRD Context Engineering Loop** governed by **Ponytail** (deletion over indirection, shallow control flow, disjoint file slicing) and **Barberism** (`barberism.audit` `BRB-001..BRB-010`, `barberism.diff-audit` `BRD-001..BRD-006`).

### Formal Convergence Potential (Lyapunov Gate)

$$\Psi(S_t) = \Big(\ \Phi_{\text{high}}(C_t),\ \ \Phi_{\text{rev}}(C_t) + U_{\text{inv}}(S_t),\ \ \text{LOC}_{\text{excess}}(C_t)\ \Big)$$

- $\Phi_{\text{high}}(C_t)$: count of `Severity::High` Barberism findings across `packages/` and `tool/`.
- $\Phi_{\text{rev}}(C_t)$: count of `Severity::Review` Barberism findings across `packages/` and `tool/`.
- $U_{\text{inv}}(S_t)$: count of unsatisfied verification & `pub.dev` obligations (analyzer issues, invariant violations, failing tests, missing `example/` apps, packages under 20% Dartdoc, `pana` deductions, `pub publish --dry-run` warnings).
- $\text{LOC}_{\text{excess}}(C_t) = \sum_f \max(0, \text{code\_lines}(f) - 400)$.

**Admission Rule:** An iteration PR is admissible into `integration` iff:
1. `dart analyze --fatal-infos`, `dart run melos run format:check`, `dart run melos run lint:invariants`, and `dart run melos run test` all pass.
2. $\Phi_{\text{high}}(C_{t+1}) = 0$ on all production files (`packages/` + `tool/`).
3. $\Psi(S_{t+1}) <_{\text{lex}} \Psi(S_t)$ (strict lexicographic descent) — or $U_{\text{inv}}$ strictly decreases without regressing $\Phi_{\text{high}}$.

### Session Loop Commands

```bash
# 1. Boot session context (0-drift workspace facts & invariants)
nfrd --workspace . doctor
nfrd --workspace . prime --tier compact

# 2. Scope-bounded architectural & AST checks
nfrd --workspace . workspace index --scope packages-projected --out .nfrd/snapshot.json
nfrd --workspace . workspace audit .nfrd/snapshot.json

# 3. Deterministic verification gate
dart analyze --fatal-infos
dart run melos run format:check
dart run melos run lint:invariants
dart run melos run test

# 4. Barberism diff check before commit/PR
git diff origin/integration | nfrd --enable barberism run barberism.diff-audit --stdin
```

---

## 3. Iterative Refinement Loops

### Precursor Wave (`PROJ-007` — Completed in Precursor PR)
- Initialized `.nfrd/` workspace (`barberism` enabled, `[[scopes]]` wired to `INV-01..INV-04`, verified `.nfrd/memory.toml`).
- Hardened `ProjectorFluentPipeline` with value-equatable `ComposedProjector` + `ProjectorModifier` (`O(1)` cache hits preserved across rebuilds) and `ShapeDecoration` support.
- Expanded `WindowClass` to 5 tiers (`compact`, `medium`, `expanded`, `large`, `extraLarge`).
- Added production `ProjectedTextField` ergonomics (`readOnly`, `maxLines`, `minLines`, `keyboardType`, `textInputAction`, `label`, `errorText`, `prefix`, `suffix`) across core, Chronos, M3, and Cupertino.
- Upgraded `tool/lint_invariants.dart` to enforce `INV-01..INV-08` (including `VERSION` parity).
- Drove production Barberism `High` findings from `16` to `0` (`-100%`), `Review` findings from `88` to `66` (`-25%`), and `LOC_excess` from `1,285` to `64` (`-95%`) via Ponytail modularization (`ProjectedPackOptions`, `PlatformPaddingConfig`, domain sub-barrels, modular `stadium_projectors`, deduplicated `chronos_button_projector`, and modular `pack_scaffold_emitter` templates).

---

### Loop 1 — Pack-Agnostic Completeness & Internal Dogfood (`PROJ-008`)
**Goal:** Eliminate dual-API friction and prove the public API against 3 real MMG apps before freezing `0.1.0`/`0.2.0` on `pub.dev`.
- **Slice 1A (`packages/projected` + final `LOC_excess` trim — Completed in Loop 1+2 PR):**
  - Made `ProjectedTextField` (`ProjectedSlots.textField`) and `ProjectedSlider` (`ProjectedSlots.sliderActiveTrack` / `sliderInactiveTrack` / `sliderThumb`) pack-aware via `ProjectedThemePackScope` with optional `pack` / `slot` overrides and widget tests.
  - Split `stadium_button_projectors.dart` (`stadium_surface_projectors.dart`) and `cupertino_theme_pack.dart` (`cupertino_theme_pack_projectors.dart`), driving production Barberism to **$\Psi_{\text{prod}}(S_2) = (0, 63, 0)$** and **`0 Bloated` production files** across all 146 production Dart files.
- **Slice 1B (Internal Dogfood — `dna_ui`, `noctunes`, `rivet_ui` — Queued after PR merge):**
  - Migrate `dna_ui/packages/dna_design_system/lib/src/components/projected_controls.dart` onto `ProjectedThemePackScope` + `ProjectedButton` / `ProjectedPanel` (with `dnaThemePack` extending `chronosThemePack`).
  - Migrate `monorepo/apps/noctunes/lib/ui/widgets/adaptive_controls.dart` from per-widget `useCupertino ? ... : ...` branching to root `ProjectedThemePackScope` swapping `m3ThemePack` / `cupertinoThemePack`.
  - Adopt `projected` + `projected_stadium` (`nightStadium` / `sunlightSideline`) on 2–3 core HUD primitives in `rivet_ui`.
- **Exit Gate:** All 3 internal apps pass their own test suites against `projected`; every ergonomic gap fed back into `projected` contracts.

---

### Loop 2 — `pub.dev` 160/160 Packaging, Docs, Examples & `pana` Gate (`PROJ-009`)
**Goal:** Drive $U_{\text{inv}}(\text{pub.dev}) \to 0$ on Wave 1 (`projected`, `projected_chronos`) and Wave 2 (`projected_m3`, `projected_cupertino`, `projected_stadium`).
- **Slice 2A (Isolated Analyzer Hygiene — Completed in Loop 1+2 PR):**
  - Added self-contained `analysis_options.yaml` (`include: package:flutter_lints/flutter.yaml` for Flutter packages; `include: package:lints/recommended.yaml` for `projected_cli`, removing private `package:mmg_lints/dart.yaml`).
- **Slice 2B (Examples & Visual Assets — Completed in Loop 1+2 PR):**
  - Added runnable standalone `example/lib/main.dart` (and `example/projected_cli_example.dart`) in all 6 packages.
  - Added `topics:` (5 valid slugs per package) across all 6 packages and package-local `screenshots/` + `screenshots:` metadata for `projected` and `projected_stadium`.
- **Slice 2C (Wave 1 Dartdoc & Link Validation — Completed in Loop 1+2 PR):**
  - Documented 100% of top-level public APIs across `projected` (`25.8%` element coverage, `149/577`), `projected_chronos`, and `projected_cli`; fixed relative `LICENSE`/`../projected` links in `packages/*/README.md`.
  - Verified `dart doc --validate-links` with **0 warnings and 0 errors** on `projected` and `projected_chronos`.
- **Slice 2D (`pana` Gate — Wave 1 Verified in Loop 1+2 PR; Wave 2 queued post-Wave 1 publish):**
  - `pana --no-warning` on `packages/projected`: **150/160** (100% of all technical points: `20/20` docs+example+screenshots, `20/20` 6/6 platforms + WASM-ready, `50/50` static analysis, `40/40` up-to-date deps + `pub downgrade`; only missing the intentional pre-trigger 10-pt OSI `LICENSE`, which unlocks 160/160 in Loop 3).
  - Wave 2 packages (`projected_chronos`, `projected_m3`, `projected_cupertino`, `projected_stadium`) resolve `projected: ^0.1.0` from `pub.dev` once Wave 1 core publishes; verify full `pana` 160/160 + Wave 2 Dartdoc sweep after Wave 1 publication or via local pub server.

---

### Loop 3 — CLI Decision & Open-Source Release Trigger (`PROJ-010`)
**Goal:** Pull the open-source trigger cleanly with automated OIDC publishing and zero manual token handling.
- **Slice 3A (`projected_cli` Ponytail Resolution):**
  - Either implement real ejected templates for `projected add` and delete the stubbed `import` command (delegating DTCG to `facetd_tokens_core`), or scope `projected_cli` strictly to `create-pack` before publishing in Wave 3.
- **Slice 3B (OSS License & Public Repo Flip):**
  - Restore `MIT` `LICENSE` (matching pre-`2c1f2f1` intent) across root and published packages; remove `publish_to: none` on approved packages.
  - Scrub internal-only product references (`RIVET`, `DNA OS`, private gitops refs) from public package metadata/READMEs.
  - Make `Milestones-Media-Group-LLC/projected` public (or sync to public mirror) and register the MMG verified publisher on `pub.dev`.
- **Slice 3C (Trusted Publishing OIDC Workflow):**
  - Add `.github/workflows/publish-pubdev.yml` triggered on official SemVer tags (`vX.Y.Z`, excluding `-rc.N`), publishing in topological order (`projected` → `projected_chronos` → Wave 2 suites) using `pub.dev` OIDC Trusted Publishing (`id-token: write`).
  - Switch internal consumers (`dna_ui`, `noctunes`, `rivet`) to `projected: ^0.1.0` from `pub.dev` with `pubspec_overrides.yaml` for local monorepo iteration.
