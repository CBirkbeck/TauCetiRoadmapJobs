# Review of LowRankRandomizedAndTensorApproximation (pull request #8422 at 3406cbf)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `5006ff2`. Accepted: the supplier addition §3.6 (Gaussian-width increments along a polyhedral cone) and its Lean statement are true and in the roadmap's generality. I checked them against the elaborated signature, two worked instances and both Checks, and the route is complete apart from two Mathlib inputs its *Needs:* line leaves unnamed. There are no findings, four small corrections and one format note, none blocking; two corrections concern old text a supplier addition may not edit, and one licence fact is left for the humans.

## C01 — The roadmap does not say who 3.6 is for
A reader of this roadmap meets a limit theorem with no stated use. The Summary, the guide and **Downstream consumers** (line 848) all leave it out. The pull request's own PressureLawsAndTaggedPacketsPartIV cites §§3.1 and 3.6 in its 5.10(e), and is listed nowhere here. A supplier addition may add one entry to Downstream consumers, for example: "PressureLawsAndTaggedPacketsPartIV uses 3.1 and 3.6 for the width increment over a slope sector (its 5.10(e))."

## C02 — The completion list and the guides to Layer 3 leave out 3.6
The guides are the Summary's third bullet (line 10) and the Layer 3 paragraph of **How to read the build** (line 62). The completion list is item 3 of **Scope and ownership**, under "The roadmap is complete when Tau Ceti proves all of the following" (lines 858–866). None of them names the new width-increment limit, so by the roadmap's own criterion it would be complete without 3.6. A supplier addition may not change these lines, so the repair is for the roadmap's next revision: add "the width increment along a polyhedral cone" to item 3, and a clause to the Layer 3 guide.

## C03 — Untouched text: Prior formalization, last paragraph (line 999)
The paragraph says no Lean library known to the roadmap formalizes Gaussian widths. The openai/math library does, at commit 25d68c0, the same commit PressureLawsAndTaggedPacketsPartIV cites:
- `RankCircuits/GWidth.lean` defines `gwidth`, which is √(2π) times the width of 3.1.
- `EllipticRank/Apex/Wind/Width.lean` proves `width_limit`, the case of 3.6 where `N` is the set of normals of a slope sector.

A separate pull request could add a sentence saying so.

## C04 — The description's validation line says nothing outside the roadmap's folder changes
The description ends its validation line by saying that no path outside the roadmap's folder changes. Outside PressureLawsAndTaggedPacketsPartIV, though, the pull request changes four files: this folder's README and `Suggested.lean`, and two in SieveMethodsAndPrimePatterns. These are supplier additions, which the pull request may make, but a reader of that line is told there are none. The right text would be: "apart from the supplier additions named above, no file outside the roadmap's folder changes".

## N01 — The *Needs:* line of 3.6 (line 488) leaves out two Mathlib inputs the route uses
- That the hyperplanes `⟪a, ·⟫ = 0` with `a ≠ 0` are γ-null: Mathlib `ProbabilityTheory.IsGaussian.map_eq_gaussianReal`, `ProbabilityTheory.variance_dual_stdGaussian` and `ProbabilityTheory.gaussianReal_absolutelyContinuous`.
- That `‖q‖` is γ-integrable: Mathlib `ProbabilityTheory.IsGaussian.integrable_id`.

Naming them would make the line complete.

## Verified sound

The previous report found nothing (no finding, correction or note), so there was nothing to repair.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.6, README and Lean | `n = 2`, `N = {e₁, e₂}`, `U = {0}`, `U′ = {0, (−1,−1)}` | LHS 0.493114 (t=1), 0.416933 (t=10), 0.399936 (t=100); RHS `1/√(2π)` = 0.398942 (quadrature 0.398953) | holds | none |
| 3.6 | `N = {(1,1)}`, `U = {e₁}`, `U′ = {e₁, e₂}`, `C = {q₁+q₂ ≤ 0}` | LHS 0.282087 at t = 1, 10, 100; RHS `√2·½·E v⁺ = 1/(2√π)` = 0.282095 | holds | none |
| 3.6, degenerate | `n = 0`; `N = ∅`; `U = U′` | `n = 0`: `0 ∉ N` forces `N = ∅`, both sides 0. `N = ∅`, `U = {0}`, `U′ = {0, e}`: both sides `E g⁺` = 0.398942. `U = U′`: both 0 | holds | none |
| 3.6, route steps | `max(a,b′) − max(a,b)` with `b ≤ b′`; `|h_X(q)| ≤ ‖q‖Σ‖x‖` | `a=1,b=0,b′=2`: 1 ∈ [0,2]; `a=3`: 0. `X={(1,0),(0,−2)}`, `q=(−1,1)`: `|h| = 1 ≤ 4.243` | holds | none |
| 3.6, Check 1 (far point) | `e = e₂`, `S = {e₁}` | `w({te,0}) = t/√(2π)` (39.8942 at t=100). `w({te,e₁,0}) − t/√(2π)` = 0.282095, 0.209420, 0.200468, 0.199571 at t = 1, 10, 100, 1000; limit `w({e₁,0})/2` = 0.199471 | holds | none |
| 3.6, Check 2 (`0 ∈ N`) | `ℝ`, `N = {0}`, `U = {−1}`, `U′ = {−1,1}` | `E|g| − E g⁻` = 0.797885 − 0.398942 = 0.398942; formula `E|g|` = 0.797885 | holds; the hypothesis `0 ∉ N` is needed | none |
| 3.6, other inner product spaces | `ι` a rotation of `ℝ²`; `X = {(1,0), 0}` | `w(ιX) = E (g₂)⁺` = 0.398942 `= ∫ max⟪x,q⟫ dγ_V`; Mathlib `stdGaussian_map`: `(stdGaussian E).map f = stdGaussian F` for `f : E ≃ₗᵢ[ℝ] F` | holds | none |
| Lean `tendsto_gaussianWidth_union_smul_sub` | `#check`; `t < 0`; one-tactic probe | Binders `N U U'`, `0 ∉ N`, `U.Nonempty`, `U ⊆ U'`; `atTop`; set integral over the cone. Same generality as the README. `t < 0` is irrelevant under `atTop`. `simp` leaves the goal open | holds; not padding | none |
| 3.1 `gaussianWidth` (cited by 3.6) | MT §8.4; `K = {e₁, 0}` | MT defines `w(E) = E sup ⟪g,x⟫` (MT line 1594); the Lean `∫ ⨆ u : K` is the max on finite nonempty `K`; value 0.398942 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.6 | 3.1 (own) | yes | yes: the width as `∫ ⨆ u : K` | |
| 3.6 | Mathlib `ProbabilityTheory.stdGaussian_map` | `Probability/Distributions/Gaussian/Multivariate.lean` | yes: map by a linear isometry equivalence | |
| 3.6 | Mathlib `MeasureTheory.tendsto_integral_filter_of_dominated_convergence` | `MeasureTheory/Integral/DominatedConvergence.lean` | yes: countably generated filter, `atTop` on ℝ | |

- Downstream use: PressureLawsAndTaggedPacketsPartIV 5.10(e), 5 clauses:
  - `N` = the normals, nonzero → 3.6's hypothesis `0 ∉ N`;
  - `C = cone(K)` → its 5.10(a);
  - `U′ ⊆ V′` finite, the smaller set nonempty → 3.6's hypotheses `U.Nonempty` and `U ⊆ U′`;
  - on Mom, not on `ℝⁿ` → 3.6's paragraph on other inner product spaces;
  - the scale √(2π) → ArithmeticTensorProductFormula §1.1.
- Placement and record: 3.6 comes right after 3.5 at the end of Layer 3. The id is free: the README at `5006ff2` never mentions 3.6. No layer is removed or retitled, and no unit of the folder changes its fingerprint. No list line was added.
- Library declarations opened at the pin: 7 (Mathlib `stdGaussian`, `stdGaussian_map`, `tendsto_integral_filter_of_dominated_convergence`, `variance_dual_stdGaussian`, `IsGaussian.map_eq_gaussianReal`, `IsGaussian.integrable_id`, `gaussianReal_absolutelyContinuous`). Neither Mathlib nor Tau Ceti has a Gaussian width.
- External texts read: openai/math `Width.lean` (`width_limit` and its proof) and `GWidth.lean` (`gwidth`), commit 25d68c0.
- Elaboration of `Suggested.lean`: 43 `sorry` warnings, including the new theorem's at line 704. No other warning, no error.
- Automatic checks: the dependency check gives `depcheck: 108 roadmaps, 493 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The section check gives `sections: 0 finding(s) against 5006ff29e224`. My run of the gate passed every text check.
- Overlap check: read CompressedSensingRecovery, GaussianComparisonInequalities and RandomProjectionsAndSketching (main), and SpectralPointsOfPlacedTensors, GroupTheoreticMatrixMultiplication, ArithmeticTensorPrices and ArithmeticTensorProductFormula (open), searching each by object. The only shared object is in ArithmeticTensorProductFormula §1.2(c): its far-point limit of the first intrinsic volume is the case `N = {e}`, `U = {0}` of 3.6. That is a separate statement about another object, and the consumer only compares the two. Owner of the general limit: this roadmap.
- Filed text: none found.

Source independence: changed passages only. Six passages (3.6's statement, its route, its paragraph on other inner product spaces, its two Checks, the Lean docstring) were compared with two texts: MT §8.4, and openai/math `Width.lean` with its docstring and proof. No wording is shared; the route follows the idea of the proof of `width_limit` in its own words. The change adds no locator. The largest share of the README's locators is still Hackbusch 2012's, as in the earlier review. The diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 2 states the range-finder bounds of Halko–Martinsson–Tropp (2011) as surveyed by Martinsson–Tropp (2020); Layer 3, Gordon's (1988) bounds through Gaussian widths; Layer 4, border rank after De Silva–Lim (2008) and Lim (2021); Layers 5–7, Hackbusch (2012, 2015). 3.6 serves PressureLawsAndTaggedPacketsPartIV 5.10(e). Rests on the README and the texts of MT and HMT.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the added §3.6, unrefereed: its sector case is `width_limit` of openai/math (EllipticRank/Apex/Wind/Width.lean, 25d68c0). Field: probability, numerical analysis; no cited work is the author's; the roadmap's headlines are refereed (HMT, SIAM Review 53, 2011; MT, Acta Numerica 29, 2020; venues per README).

## Filed text

Filed text: none found.

## Not verifiable

- The printed journal pages of MT (pp. 448–449, cited in 3.1): only the arXiv version was read. 3.1 is untouched.

Automatic checks set aside as false positives: in my own run of the automatic checks, the rule that a pull request changes nothing outside its roadmap's folder except by a supplier addition counted the three files of PressureLawsAndTaggedPacketsPartIV as such changes. That folder is the roadmap this pull request adds, so they are its own files, not a change outside it.

## Source issues

- none

## For the human reviewers

- Licence: 3.6 names no source. Its case for the normals of a slope sector, and its dominated-convergence route, are `width_limit` and its proof in openai/math, `lean/OAI/NumberTheory/EllipticRank/Apex/Wind/Width.lean`, commit 25d68c0. The Lean name and binders differ. The licence of openai/math was not read.
