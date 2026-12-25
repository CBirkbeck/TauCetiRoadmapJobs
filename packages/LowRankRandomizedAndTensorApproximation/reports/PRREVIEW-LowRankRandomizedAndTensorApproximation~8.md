# Review of LowRankRandomizedAndTensorApproximation (pull request #8422 at 3406cbf)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `5006ff2`. Accepted: the supplier addition §3.6 (the limit of Gaussian-width increments along a polyhedral cone) and its Lean statement are true, in the roadmap's generality, and stated nowhere else; I recomputed seven instances, both Checks and each step of the route, elaborated the file and resolved the consumer's citation. There are no findings, three small corrections and one format note, none blocking; two of the corrections concern old lines that a supplier addition leaves alone, and one licence fact is left for the humans.

## C01 — The roadmap does not say which roadmap uses 3.6
A reader of this roadmap meets a limit theorem with no stated use: **Downstream consumers** (line 848) names reduced-order models, compressed sensing, randomized least squares and hierarchical matrices, and nothing that takes a width increment. PressureLawsAndTaggedPacketsPartIV, added by the same pull request, cites §§3.1 and 3.6 in its 5.10(e) (its *Needs:* line 507). A supplier addition may add one entry at the end of that list, for example: "PressureLawsAndTaggedPacketsPartIV uses 3.1 and 3.6 for the width increment over a slope sector (its 5.10(e))."

## C02 — The completion list and the guides to Layer 3 leave out 3.6
Item 3 of **Scope and ownership** (lines 858–866, under "The roadmap is complete when Tau Ceti proves all of the following") lists chi means, widths of subspaces and finite sets, concentration, the upper comparison, Gordon's tails and the two embeddings, and so by the roadmap's own criterion it would be complete without 3.6; the Summary's third bullet (line 10) and the Layer 3 paragraph of **How to read the build** (line 62) do not name it either. These are old lines, which a supplier addition does not change, so nothing is asked of this pull request: at the roadmap's next revision, add "the width increment along a polyhedral cone" to item 3 and a clause to the Layer 3 guide.

## C03 — Untouched text: Prior formalization, last paragraph (line 999)
The paragraph says that no Lean library known to the roadmap formalizes Gaussian widths. The openai/math library does, at the commit 25d68c0 that PressureLawsAndTaggedPacketsPartIV cites: `lean/OAI/NumberTheory/RankCircuits/GWidth.lean` defines `gwidth s` as `√(2π)·∫ ⨆ x : s, ⟪x, g⟫` against `stdGaussian E` (√(2π) times the width of 3.1 on a finite set), and `lean/OAI/NumberTheory/EllipticRank/Apex/Wind/Width.lean` proves `width_limit`, the case of 3.6 in which `N` is the set of normals of a slope sector. A separate pull request could add a sentence saying so.

## N01 — The *Needs:* line of 3.6 (line 488) leaves out the Mathlib inputs of two steps of its route
That a hyperplane `⟪a, ·⟫ = 0` with `a ≠ 0` is γ-null rests on the law of a linear form under `stdGaussian` (Mathlib `ProbabilityTheory.IsGaussian.map_eq_gaussianReal`, `ProbabilityTheory.variance_dual_stdGaussian`, `ProbabilityTheory.gaussianReal_absolutelyContinuous`), and that `‖q‖` is γ-integrable on `ProbabilityTheory.IsGaussian.integrable_id`. Naming them would make the line complete.

## Verified sound

Earlier remarks at this head (the previous review read the same head; it had no finding):
- C01 (no consumer entry): not repaired; "Roadmaps on reduced-order models …" (line 850) is unchanged. Carried as C01.
- C02 (completion list): not repaired; item 3 still ends "the subspace embedding and the Johnson–Lindenstrauss embedding". Carried as C02, old lines.
- C03 (Prior formalization): not repaired; "No Lean library known to us formalizes Gaussian widths" stands. Carried as C03, untouched text.
- C04 (the description's validation line): the description read for this review says "outside the roadmap folder the diff changes only the `README.md` and `Suggested.lean` of the two supplier folders named above", which the head bears out (two files here, two in SieveMethodsAndPrimePatterns). Repaired; no remark on the pull request's text remains.
- N01 (*Needs:* line): not repaired. Carried as N01.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.6, README and Lean | `ℝ²`, `N = {e₁, e₂}`, `U = {0}`, `U′ = {0, (−1,−1)}` | LHS 0.49311, 0.41677, 0.39923, 0.39897 at t = 1, 10, 100, 1000; RHS 0.39897 (exact `1/√(2π)` = 0.398942) | holds | none |
| 3.6 | `N = {(1,1)}`, `U = {e₁}`, `U′ = {e₁, e₂}` | LHS 0.28208 at every t; RHS 0.2823 by grid, exact `1/(2√π)` = 0.282095 | holds | none |
| 3.6, degenerate cone | `N = {e₁, −e₁}` (`C` a line, γ-null), `U = {0}`, `U′ = {0, e₂}` | LHS 0.16518, 0.01963, 0.00027, 0.00000; RHS 0 | holds; the null set `{h_N = 0}` is handled | none |
| 3.6, parallel normals | `N = {e₁, 2e₁}`, `U = {0}`, `U′ = {0, −e₁, 3e₂}` | LHS 1.15050, 0.87463, 0.83229, 0.83026; RHS 0.83026 | holds | none |
| 3.6, `N = ∅`; `n = 0`; `U = U′` | `U = {0}`, `U′ = {0, e₁}` | both sides 0.39897 for every t (`C` is the whole space, the image of `∅` is empty); `n = 0` forces `N = ∅`, both sides 0; `U = U′` gives 0 = 0 | holds | none |
| 3.6, route | `max(a,b′) − max(a,b)`, `b ≤ b′` | `a=1,b=0,b′=2`: 1 ∈ [0,2]; `a=3`: 0; `a=−5`: 2 = b′ − b. `{h_N = 0}` ⊆ ⋃ hyperplanes since the max is attained | holds | none |
| 3.6, Check 1 | `e = e₂`, `S = {e₁}` | `w({te, 0}) = t/√(2π)`; increment 0.28208, 0.20930, 0.19962, 0.19948; limit `w({e₁,0})/2` = 0.199471 | holds | none |
| 3.6, Check 2 (`0 ∈ N`) | `ℝ`, `N = {0}`, `U = {−1}`, `U′ = {−1, 1}` | constant difference 0.39897 = `E|g| − E g⁻` = 0.398942; formula 0.79794 = `2/√(2π)` = 0.797885 | holds; `0 ∉ N` is needed | none |
| 3.6, other inner product spaces | Mathlib `stdGaussian_map` read | `(stdGaussian E).map f = stdGaussian F` for `f : E ≃ₗᵢ[ℝ] F`; with `⟪ιx, ιq⟫ = ⟪x, q⟫` the width is `∫ max ⟪x,q⟫ dγ_V` | holds | none |
| Lean `tendsto_gaussianWidth_union_smul_sub` | elaborated type; `t < 0`; padding probe | binders `N U U′`, `0 ∉ N`, `U.Nonempty`, `U ⊆ U′`, `atTop`, set integral over `{q | ∀ a ∈ N, ⟪a,q⟫ ≤ 0}`, `sup'` on both sets: the README's generality; negative `t` irrelevant under `atTop`; not closed by unfolding (`gaussianWidth_def` is `rfl`, the limit is not) | holds; no binder lost | none |
| 3.1 `gaussianWidth` (cited by 3.6) | `K = {e₁, 0}`; MT §8.4 | `∫ ⨆ u : K, ⟪g,u⟫` is the max on a finite nonempty set, value 0.398942; MT line 1595 defines `w(E)` as the expected supremum | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.6 | 3.1 (this roadmap) | yes | yes: the width as `∫ ⨆ u : K, ⟪g,u⟫ dγ` | no other roadmap is cited |
| PressureLawsAndTaggedPacketsPartIV 5.10(e) | LowRankRandomizedAndTensorApproximation §§3.1 and 3.6 | yes, at this head | yes: nonzero normals, `U ⊆ U′` with `U` nonempty, the form on an inner product space | read as the consumer of the addition |

- Downstream use: PressureLawsAndTaggedPacketsPartIV 5.10(e), 5 clauses: normals nonzero → 3.6's `0 ∉ N`; `C = cone(K)` → its own 5.10(a); the pair of finite sets, the smaller nonempty → 3.6's hypotheses; the space Mom rather than `ℝⁿ` → 3.6's paragraph on other inner product spaces; the factor √(2π) → ArithmeticTensorProductFormula §1.1.
- Placement and record: 3.6 stands right after 3.5, the last unit of Layer 3, as a `###` heading like 3.5; the README at `5006ff2` never mentions 3.6; 0 lines removed, no layer removed or retitled, no unit's fingerprint changed, no list line added. The Lean declaration is one whole declaration after the namespace's `end`, with its full name.
- Library declarations opened at the pin: 7 in Mathlib (`stdGaussian`, `stdGaussian_map`, `variance_dual_stdGaussian` in `Probability/Distributions/Gaussian/Multivariate.lean`; `tendsto_integral_filter_of_dominated_convergence` in `MeasureTheory/Integral/DominatedConvergence.lean`; `IsGaussian.integrable_id` in `Probability/Distributions/Gaussian/Fernique.lean`; `gaussianReal_absolutelyContinuous` in `Probability/Distributions/Gaussian/Real.lean`; `IsGaussian.map_eq_gaussianReal` by its use). Tau Ceti's `Set.meanWidth` (`Analysis/Convex/MeanWidth.lean`) averages over the sphere and is another object; neither library has a Gaussian width or this limit.
- External texts read: openai/math at 25d68c0, `Width.lean` (`width_limit`, statement and docstring) and `GWidth.lean` (`gwidth`).
- Elaboration of `Suggested.lean`: 43 `sorry` warnings (the new theorem's at line 704), no other warning, no error.
- Automatic checks: the dependency check ends `depcheck: 122 roadmaps, 551 edges, 0 problem(s)`, no UPWARD or CYCLE line; the section check ends `sections: 0 finding(s) against 5006ff29e224`; the text checks of my own run all pass. `metadata.toml` has `core = true` and is unchanged.
- Overlap check: read CompressedSensingRecovery, GaussianComparisonInequalities, RandomProjectionsAndSketching (main: the first cites this roadmap's §§3.2 and 3.4, the second states the width inline in its 5.2, none states a limit of widths), SpectralPointsOfPlacedTensors and ArithmeticTensorProductFormula (open), and searched every open and main roadmap for the limit by object; the one shared object is the far-point limit of ArithmeticTensorProductFormula §1.2(c), the case `N = {e}`, `U = {0}` for that roadmap's own rescaled width, which the consumer compares and does not use; owner of the general limit: this roadmap. The other open pull request that changes this roadmap merges cleanly with this one.
- Filed text: none found.

Source independence: changed passages only; 6 passages (3.6's statement, route, paragraph on other inner product spaces, two Checks, the Lean docstring) compared with 2 texts (MT §8.4; openai/math `Width.lean`), none shared; the change adds no locator, so the largest share stays Hackbusch 2012's as the earlier reviews counted it; the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Layer 2 states the range-finder bounds of Halko–Martinsson–Tropp (2011) as surveyed by Martinsson–Tropp (2020); Layer 3, Gordon's (1988) bounds through Gaussian widths; Layer 4, border rank after De Silva–Lim (2008) and Lim (2021); Layers 5–7, Hackbusch (2012, 2015). 3.6 serves PressureLawsAndTaggedPacketsPartIV 5.10(e). Rests on the README and the texts of MT and HMT.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the added §3.6, unrefereed: its sector case is `width_limit` of openai/math (EllipticRank/Apex/Wind/Width.lean, 25d68c0). Field: probability, numerical analysis; no cited work is the author's; the roadmap's headlines are refereed (HMT, SIAM Review 53, 2011; MT, Acta Numerica 29, 2020; venues per README).

## Filed text

Filed text: none found.

## Not verifiable

- The printed journal pages of MT (pp. 448–449, cited in the untouched 3.1): only the arXiv text was read.
- The seeded sample outside the change (1.1, 1.2, 2.1, 2.4, 3.3, 3.5, 4.1, 4.2, 4.4, 5.3, 6.1, 6.3, 7.1, 7.2) lies in untouched text that the change does not affect and was not read again; 3.6, the one sampled target in the change, cites no source.

## Source issues

- none

## For the human reviewers

- Licence: 3.6 names no source. Its sector case and its dominated-convergence idea are `width_limit` in openai/math, `lean/OAI/NumberTheory/EllipticRank/Apex/Wind/Width.lean`, commit 25d68c0; the Lean name, binders and statement differ. That file carries no licence header; the repository's licence was not read.
