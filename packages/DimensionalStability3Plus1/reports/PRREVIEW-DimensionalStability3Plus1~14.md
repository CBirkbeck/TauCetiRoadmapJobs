# Review of DimensionalStability3Plus1 (pull request #3910 at 42ad187)

**Verdict:** accepted

**Summary.** Accepted: the 16 changed lines apply all four small corrections and both format notes of the previous review, change no statement, and introduce no new problem. The restored derivation of the sharp constant `−k²/4` in 3.4 is correct and rests on a hypothesis case the supplier actually states (`p = 1 < n + s = 3`, compact support). One format note, not blocking; the scope and licence questions stay with the human reviewers.

## N01 — The overview still writes "Landau–Lifshitz (1977), §35" without the volume

The second paragraph of the Summary (line 5) is the one place left without "Vol. 3", while the description says the form "Vol. 3, §35, pp. 114–116" is used throughout. Adding "Vol. 3" there makes both true.

## Questions for the author

- Does Martini–Shcherba state both bounds, `6` and `8`, with their equality cases, in §1 on printed page 70? The publisher's page could not be opened in the previous review and was not tried again.
- Does §35 of the 1977 edition end on page 116? The book could not be read; the content attributed to it (critical `γ = 1/4` for `−β/r²` in three dimensions) agrees with the Hardy constant `(3 − 2)²/4` in the units `ħ = 2m = 1`.

## Previous findings

The previous report had no finding (no R item); its small corrections and format notes are accounted for here.

- C01 — repaired: the Source lines of 1.1, 1.2, 1.3 read "Proc. Amsterdam Acad. 20, 200–209, §1 (pp. 200–202) and Appendix I (pp. 205–206)".
- C02 — repaired: "the sharp bound is `−(k²/4) ‖u‖²` … from `HardyAndRellichInequalitiesInSeveralVariables` 1.1 at `p = 1, s = 0, n = 3` (constant `1/2`) applied to `|u|²`"; the supplier contract names the same case.
- C03 — repaired: "the all-coupling statement for `-k / r^(d-2)` is proposed here as a check".
- C04 — repaired: the description's sentence on the sharp constant is true of this head, and its Sources bullet now states the Ehrenfest date and locators, the dropped Tangherlini §2 and §3 locators, and the Mathlib lemmas of 2.2.
- N01 — repaired: 2.2 cites "`Real.sin_lt`: `sin x < x` for `0 < x`; `Real.continuous_sinc` with `Real.sinc_zero`"; neither open-work sentence remains.
- N02 — repaired: 4.2 cites "Landau–Lifshitz (1977), Vol. 3, §35, pp. 114–116" (the overview still lacks the volume: N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.4 sharp-bound remark for `coulombForm_three_ge` (changed) | supplier 1.1 at `p=1, s=0, n=3` on `|u|²`; `u = e^(−k r/2)` | `1 < 3`, compact support: constant `(1/(3−1))¹ = 1/2`; `|∇|u|²| ≤ 2|u||∇u|`; `min_s (s² − k‖u‖s) = −k²‖u‖²/4`; extremal: `T = k²N/4`, `W = kN/2`, form `−k²N/4` | true and sharp | none |
| 3.4 non-sharp bound (same sentence) | Hardy `1/4`, `W ≤ 2‖u‖√T` | `min_s (s² − 2k‖u‖s) = −k²‖u‖²`; weaker than `−k²/4` by factor 4 | consistent with the sharp bound | none |
| 2.2 `ngonPerimeter_lt_two_pi`, `ngonPerimeter_tendsto` (Source line changed) | `n = 3, 6`; `n → ∞` | `5.196 < 6.283`; `6 < 6.283`; `2n sin(π/n) = 2π·sinc(π/n) → 2π·1` | true; the three lemmas exist at the pin | none |
| 1.2–1.3 (Source lines changed): `G'(r₀) = (d−4) k r₀^(−d)` | `k = r₀ = 1`, `d = 3, 4, 5`, `L² = k r₀^(4−d)` | `−3+2 = −1`; `G ≡ 0`, `G' = 0`; `−3+4 = 1` | true; locator is the one read in the previous review (table p. 201) | none |
| 3.3 `bddBelowAllCouplings_iff` (Source line changed) | `d = 3, 4, 5`, `T = W = 1` | `d=3`: min `−k²/4` at `λ = k/2`; `d=4`: `(1−k)λ²`, unbounded at `k = 2`; `d=5`: `λ² − kλ³ → −∞` | true; potential now named `−k/r^(d−2)`, matching `dilationEnergy` | none |
| Contract line for Hardy 1.1 (changed): `p = 2` constant `(2/(d−2))²`, `p = 1` constant `1/2` | `d = 3, 4`; `n = 3` | `(p/|n+s−p|)^p`: `4`, `1` (reciprocals `1/4`, `1` as in 3.4); `1/2` | agrees with supplier 1.1 | none |

The rows for the untouched statements stand as in the previous review, of `d332e5a`; the diff changes no statement.

- Source locators: the three changed Ehrenfest locators are exactly those read in the previous review at the Academy's copy (§1 pp. 200–202, Appendix I pp. 205–206); no source text was opened again this round.
- Library declarations opened at the pin: `Real.sin_lt` (Mathlib/Analysis/SpecialFunctions/Trigonometric/Bounds.lean), `Real.sinc_zero`, `Real.continuous_sinc` (Mathlib/Analysis/SpecialFunctions/Trigonometric/Sinc.lean).
- Cross-roadmap citations resolved: HardyAndRellichInequalitiesInSeveralVariables 1.1 at its open head (`p ≥ 1`; case `p < n + s` with compact support; constant `(p/|n + s − p|)^p`). The other citations are untouched.
- Dependency check: `depcheck: 50 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` (unchanged since the previous head) elaborates with `sorry` as the only warning (15 warnings, no other message).
- Changes outside the folder: none. Title and description read against the head: accurate (N01 for the word "throughout").
- Overlap check: read HardyAndRellichInequalitiesInSeveralVariables, BertrandsTheoremAndTheKeplerProblem, RigidBodyAndTheEulerTop, NBodyProblemAndCentralConfigurations (the results list is empty); several-variable Hardy: HardyAndRellichInequalitiesInSeveralVariables 1.1; instability at a maximum: BertrandsTheoremAndTheKeplerProblem 1.2; stability at a minimum: IntegrableSystems §4.2; the stability predicate: LyapunovStabilityOfODEs 1.2; nothing else shared.

Source independence: changed passages only; 8 changed passages compared with 2 sources read in the previous review (Ehrenfest §1 and Appendix I; Tangherlini's abstract), none shared: the changes are locators, lemma names and a derivation of the roadmap's own; Martini–Shcherba, Gołąb and Landau–Lifshitz could not be read; largest share Ehrenfest, 5 of 15 locators; contents not compared (no layer added, removed or reordered).

Research link: none found. The README calls the results classical (Ehrenfest 1918, Tangherlini 1963, Landau–Lifshitz §35) and names no later research that uses its targets. Rests on the README.

## Not verifiable

- Martini–Shcherba, Colloq. Math. 131 (2013), §1 at p. 70: not readable in the previous review (publisher's server error); untouched by this change.
- Landau–Lifshitz, 3rd ed. (1977), §35 at pp. 114–116: no legal copy found.
- Tangherlini 1963 beyond its abstract (paywalled), and Gołąb 1932 itself (no legal copy found; the README says its page range is taken from indexes).
- The external formalization named under Provenance was not opened; no statement of the review relies on it.

## Source issues

- none

## For the human reviewers

- **Scope.** Most Lean statements are elementary calculus on real scalars; the sources are two physics papers (1918, 1963), a textbook section and a 1932 paper used for two examples. No later theory using the targets is named.
- **Scope.** "3 + 1" is a physical reading: the README takes the temporal axis "by construction" (Summary, Conventions, Scope and ownership); the mathematical content is `d = 3` among `d ≥ 3`.
- **Licence.** The README's Provenance section says the scalar layers were formalized in an outside repository of the author's; its licence was not read and the Lean file was not compared with it.
- **Licence.** Ehrenfest was read in the digital library of the Royal Netherlands Academy, the Proceedings' publisher; the sources service puts that host in no licence class.
- **Not tested.** Tangherlini is cited from its abstract only (the README says so in 3.3, 4.1, 4.2); Martini–Shcherba, Gołąb and Landau–Lifshitz could not be read, so wording was compared with Ehrenfest and that abstract alone.
