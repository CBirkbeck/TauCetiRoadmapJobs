# Review of ResolutionInPositiveCharacteristicPartIV (pull request #9179 at b8b36aa)
**Verdict:** accepted

**Summary.** Accepted: the 14 lines changed since the review of `28f9b8d` restate the carrier of `IsMetricUltrapower` as Mathlib's `lp (fun _ : ℕ ↦ E) ⊤` with its ring structure, which is the same ring as before, and bring the two README sentences that name the carrier into line with it; the file elaborates with `sorry` as its only warning. There is no finding, no small correction and no format note. The licence question about declarations adapted from OAI26lib remains for the human reviewers.

## Deferred findings

- D01 — stands

## Previous findings

The previous report has no finding (R); its one small correction is accounted for here.

- C01 — repaired: the validation paragraph now reads “the diff has 1 path outside the roadmap folder, the supplier addition `TauCetiRoadmap/PadicFunctionalAnalysis/README.md`, and none beyond it”, which the diff against the base confirms.

## Verified sound

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| `IsMetricUltrapower` (6.2), carrier `lp (fun _ : ℕ ↦ E) ⊤` against the former `lpInftySubring` | ring structure at the pin; constant sequence `x`; `a = (1,0,1,0,…)` | `lp.inftyRing` is `inferInstanceAs (Ring (lpInftySubring B))`: same carrier `{f | Memℓp f ∞}`, same operations. Constant `x`: `‖j x‖ = ‖x‖`. `a² = a`: `g(a) ∈ {0,1}`, limit along the ultrafilter is `0` or `1` | same proposition as before; consistent, not vacuous (`hyperfilter ℕ` is an `Ultrafilter`, so `lim_U ‖a_m‖` exists for bounded `a`) | none |
| 6.4, `exists_isMetricUltrapower_diagonalStable`, which mentions the changed definition | elaborated type read | conclusion still `IsMetricUltrapower (Subfield.inclusion hEΩ) ∧ Φ.DiagonalStable Ω`; binders `{E Ω} [NormedField E] [NormedField Ω] (j : E →+* Ω)` unchanged | agrees with the README's 6.2 and 6.4 | none |
| README 6.2 “Lean:” line and the Mathlib supplier entry | the two changed sentences against the Lean and the pin | both now name `lp` with exponent `∞`; the Lean uses `lp … ⊤` (`⊤ = ∞` in `ℝ≥0∞`); `NormedField E` gives the `NormOneClass` the ring instance needs | true | none |

The rows for all other statements stand as in the previous review, of `28f9b8d`: no other statement changed.

The changed passages add or alter no `*Needs:*` citation of another roadmap; the one cited by the changed text's section (6.2: MetricUltraproductsOfNormedRings §§2.4, 3.1, 3.6, 6.4 and 6.5) is untouched and resolves at the head of the open pull request that adds that roadmap.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | MetricUltraproductsOfNormedRings §§3.1 and 3.6 | yes (open head) | yes | the class map from bounded sequences with `‖[a]‖ = lim_U ‖a_m‖`; unchanged by this diff |
| 8.2, 8.3 | ResolutionInPositiveCharacteristicPartV §2.1 | yes (main) | yes | Cartier frames and Cartier coefficients of a p-basis; see the line on checks set aside |

- Change since `28f9b8d`: 6 insertions and 8 deletions in the folder (README lines 1219 and 1868–1869; the body of `IsMetricUltrapower` in `Suggested.lean`); nothing outside the folder. The diff adds no section, target, source, layer or supplier.
- Library declarations opened at the pin, 5: `lp`, `lp.inftyRing`, `lpInftySubring`, `lp.infty_coeFn_mul` (Mathlib/Analysis/Normed/Lp/lpSpace.lean), `Filter.hyperfilter` (Mathlib/Order/Filter/Ultrafilter/Basic.lean). The header imports `Mathlib.Analysis.Normed.Lp.lpSpace`.
- Elaboration: `lake env lean` on `Suggested.lean` succeeds with eight `sorry` warnings (the eight stated theorems) and nothing else; no `set_option`, no sorry'd data. No theorem statement changed, so the one-tactic probe has nothing new to test; the changed declaration is a definition with a real body.
- The title and description against this head: the supplier-addition paragraph, the list of places citing PadicFunctionalAnalysis §1.5 and the validation paragraph agree with the head; the change of this round (the carrier's name in one definition) alters nothing they describe. No sentence is contradicted.
- Automatic checks: the targeted build, the dependency check (`depcheck: 155 roadmaps, 1080 edges, 0 problem(s)`) and the supplier-gap check pass. The section check reports two `UNRESOLVED` lines, both for ResolutionInPositiveCharacteristicPartV §2.1 (lines 1616 and 1677), and nothing else; see below.
- Filed text: one passage compared (6.2's Lean form, not a filed statement; the mathematical statement of 6.2 is unchanged); departures: none.
- Overlap check: read ResolutionInPositiveCharacteristicPartVII, ResolutionInPositiveCharacteristicPartVI and MetricUltraproductsOfNormedRings as in the previous reviews; nothing shared beyond what they record (MetricUltraproductsOfNormedRings §6.5 owns the distortion of a p-basis; 3.1 and 3.5 extend it here). The one overlap fact, three open pull requests adding a §1.5 to PadicFunctionalAnalysis, is D01.

Source independence: changed passages only — 3 passages (two README sentences and one Lean body) compared with 1 source and the pinned Mathlib; they hold a library name and a definition body forced by it, no source wording. Largest share OAI26lib, all 36 locator groups, as in the previous reviews; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The README connects these normed-field and unipotent results to the OpenAI collection's log-resolution route (OpenAI, 2026), then to the conditional function-field BSD statement of DivisorClassesOnSurfacesOverFiniteFields. Section 7.2 identifies the residue-rank condition with inseparable defect. This connection rests on the README, the downstream roadmap and the source declarations read, not on a refereed publication of the new engine.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) covers the unrefereed OpenAI/math source and the published-mathematics, personal-mathematics and importance tests. The field is mathematics: normed fields, unipotent algebra and resolution. Source owner OpenAI does not match CBirkbeck. The lowest rung uses pinned unitriangular groups, bounded series and p-bases.

## Not verifiable

- OAI26lib's own form of `IsMetricUltrapower` (NA/Saturation/Ultrapower.lean) is not in the text of the source available to this review, which holds no line on ultrapowers; the changed Lean body was compared with the README's statement of 6.2 and with Mathlib, not with that file.
- The description's count of earlier rounds (“3 independent review rounds and 2 red-team rounds”) is a statement about the board's process, not about the change; it was not checked.

Automatic checks set aside as false positives: the section check — its two unresolved citations are of ResolutionInPositiveCharacteristicPartV §2.1, reported as a roadmap that does not exist; that roadmap reached main after this branch's merge base (so it is neither in the branch's tree nor among the open pull requests the check reads), and on main its README has `### 2.1 Cartier frames` under Layer 2, which defines Cartier frames and the Cartier coefficients of a p-basis that 8.2 and 8.3 use. The citation is right and needs no change; merging main into the branch makes the check see it.

## Source issues

- none

## For the human reviewers

- Licence: assess the adaptation of OAI26lib declarations in `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartIV/Suggested.lean`: retract characters, frame actions, diagonal and defect data, and the strict-bound theorem follow openai/math's UT/Character, AR/FrameAction, NA/Saturation/Diagonal, AR/DefectField and AR/StrictDisplacement files.
