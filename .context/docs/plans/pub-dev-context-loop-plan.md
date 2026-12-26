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
| `projected_cli` | **Wave 3 (Deferred)** | Pure-Dart `create-pack` scaffolder (`INV-03`) | Do **not** publish until stubbed `add` command is replaced with real templates and redundant `import` command is either dropped (in favor of `facetd_tokens_core`) or upgraded to full W3C DTCG |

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

### Loop 1 — Pack-Agnostic Completeness & Internal Dogfood (`PROJ-008`, `PROJ-009`)
**Goal:** Eliminate dual-API friction and prove the public API against 3 real MMG apps before freezing `0.1.0`/`0.2.0` on `pub.dev`.
- **Slice 1A (`packages/projected`):**
  - Add pack-agnostic `ProjectedTextField` / `ProjectedSlider` convenience constructors (or `ProjectedSlots.textField` / `ProjectedSlots.slider*` pack-wired widgets) so apps using `ProjectedThemePackScope` never drop back to suite-specific widgets.
  - Trim remaining `Review` Barberism findings in `packages/projected/lib/src/components/` (`BRB-001` build methods) to `Trim`.
- **Slice 1B (Internal Dogfood — `dna_ui`, `noctunes`, `rivet_ui`):**
  - Migrate `dna_ui/packages/dna_design_system/lib/src/components/projected_controls.dart` onto `ProjectedThemePackScope` + `ProjectedButton` / `ProjectedPanel` (with `dnaThemePack` extending `chronosThemePack`).
  - Migrate `monorepo/apps/noctunes/lib/ui/widgets/adaptive_controls.dart` from per-widget `useCupertino ? ... : ...` branching to root `ProjectedThemePackScope` swapping `m3ThemePack` / `cupertinoThemePack`.
  - Adopt `projected` + `projected_stadium` (`nightStadium` / `sunlightSideline`) on 2–3 core HUD primitives in `rivet_ui`.
- **Exit Gate:** All 3 internal apps pass their own test suites against `projected`; every ergonomic gap fed back into `projected` contracts.

---

### Loop 2 — `pub.dev` 160/160 Packaging, Docs, Examples & `pana` Gate (`PROJ-010`)
**Goal:** Drive $U_{\text{inv}}(\text{pub.dev}) \to 0$ on Wave 1 (`projected`, `projected_chronos`) and Wave 2 (`projected_m3`, `projected_cupertino`, `projected_stadium`).
- **Slice 2A (Isolated Analyzer Hygiene):**
  - Give each publishable package its own self-contained `analysis_options.yaml` (`include: package:flutter_lints/flutter.yaml` for Flutter packages, `include: package:lints/recommended.yaml` for pure Dart) so isolated `pana` tarball analysis never looks for private `mmg_lints`.
  - Evaluate relaxing `environment.sdk` / `flutter` lower bounds on `projected` and `projected_chronos` (which have zero `material_ui`/`cupertino_ui` dependency) vs keeping aligned with Flutter `3.50.0` separated UI baseline.
- **Slice 2B (Examples & Visual Assets):**
  - Add minimal, runnable `packages/<pkg>/example/lib/main.dart` + `pubspec.yaml` inside every publishable package.
  - Copy optimized screenshots into `packages/<pkg>/screenshots/` and declare `topics:` (up to 5) and `screenshots:` in each `pubspec.yaml`.
- **Slice 2C (Dartdoc 100% Public API Coverage):**
  - Document every exported class, constructor, slot, modifier, and projector in Wave 1 & Wave 2 packages.
  - Verify `dart doc --validate-links` with 0 warnings across every publishable package.
- **Slice 2D (`pana` & Web/WASM Gate):**
  - Run `dart pub global run pana --no-warning` on every publishable package tarball, targeting **160/160 pub points**.
  - Verify `flutter test --platform chrome` / `flutter build web --wasm` on `apps/example`.

---

### Loop 3 — CLI Decision & Open-Source Release Trigger (`PROJ-011`, `PROJ-012`)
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
