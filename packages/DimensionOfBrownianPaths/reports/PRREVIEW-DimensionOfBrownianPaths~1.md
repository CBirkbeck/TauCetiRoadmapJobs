# Review of DimensionOfBrownianPaths (pull request #3905 at b61233c)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: the negative-moment criterion for a standard Gaussian vector (1.2), which the roadmap lists as its own target, proves anew and restates in `Suggested.lean`, is already in the pinned Tau Ceti as the law of the norm plus the integrability criterion for the chi distribution, while the README says nothing from Tau Ceti is used. The dimension statements themselves (range, McKean, graph, level sets, record times, the hitting probability) survived the computed checks, and every Bishop–Peres locator of the sample supports its statement. There are two small corrections and one format note, none blocking; three points are left for the human reviewers.

## R01 (P2) — The Gaussian negative-moment criterion of 1.2 is already proved in the pinned Tau Ceti, so it is neither this roadmap's target nor "Mathlib only"

An implementer who follows 1.2 would rebuild, through product densities and polar coordinates, a fact the library has, and the README tells them not to look: "From Tau Ceti: Nothing is used: … its fractal and Gaussian files are not needed beyond Mathlib" (supplier contracts), and "This roadmap owns: the negative moments of a Gaussian vector (1.2)" (Scope).

At the pin, `TauCeti/Probability/Distributions/Chi/Gaussian.lean` has `TauCeti.Probability.stdGaussian_map_norm`: the image of `stdGaussian E` under the norm is `chiMeasure (finrank ℝ E) 1`; and `TauCeti/Probability/Distributions/Chi/Moments.lean` has `integrable_rpow_chiMeasure_iff (hk : 0 < k) (hs : 0 < s) (q : ℝ) : Integrable (fun x => x ^ q) (chiMeasure k s) ↔ -k < q`, together with `integral_rpow_chiMeasure`, whose value `s^q 2^(q/2) Γ((k+q)/2)/Γ(k/2)` is the closed formula of 1.2's first Check at `q = −α`. I elaborated the reduction against the pins: for nontrivial finite-dimensional `E`,

```lean
example (α : ℝ) : Integrable (fun x : E => ‖x‖ ^ (-α)) (stdGaussian E) ↔ α < Module.finrank ℝ E := by
  have hk : (0 : ℝ) < Module.finrank ℝ E := by exact_mod_cast Module.finrank_pos
  have h := integrable_rpow_chiMeasure_iff hk one_pos (-α)
  rw [← stdGaussian_map_norm E, integrable_map_measure (by fun_prop) (by fun_prop)] at h
  rw [← neg_lt_neg_iff, ← h]; rfl
```

compiles with no error. What separates this from `lintegral_norm_rpow_neg_stdGaussian_lt_top_iff` is only the passage from Bochner integrability to a finite lower integral, where the two integrands differ at the single point `0`, a null set for nontrivial `E`.

The smallest change: cite the two declarations (and `integral_rpow_chiMeasure` for the Check) under `### From Tau Ceti`, replace the route of 1.2 by this reduction, and take 1.2 out of the owned list and out of `Suggested.lean`; the lower-integral form that 2.2 consumes can stay as a route step beside (V), (H), (M), (R), derived from the cited declarations. Layer 1's "Mathlib only" line and the description's first bullet under "What it asks for" change with it.

## C01 — The route step (M) is labelled "proved here" although FractalGeometry 2.1 and 2.4 state the same three facts

A reader takes monotonicity of the box dimensions and `lowerBoxDim ≤ upperBoxDim` to be this roadmap's work. On main, FractalGeometry 2.1 lists `lowerBoxDim A ≤ upperBoxDim A` as a fact of the definition, and 2.4 lists "Both dimensions are monotone in the set", with the same argument through `N(ε, A) ≤ N(ε/2, B)`. In (M) (Conventions, lines 99–105), cite FractalGeometry 2.1 and 2.4 for these, as is already done there for `dimH_le_lowerBoxDim`, and add 2.1 and 2.4 to the *Needs* lines of 3.1 and 4.3 and to the FractalGeometry contract.

## C02 — Two Bishop–Peres locators point beside the statement

In Scope (line 544), "Kaufman's uniform dimension doubling for `d ≥ 2` (BP Theorem 7.1.5)": Theorem 7.1.5 (p. 200) is headed and proved for `d ≥ 3`, and the planar case is left to Exercise 7.1; the statement for dimension at least 2 is Theorem 6.4.5 (p. 172). Cite 6.4.5 for the statement, or write "for `d ≥ 3`, and `d = 2` by Exercise 7.1". In 4.1 and 4.2 (lines 348, 395), Lemma 6.10.4 and its proof are entirely on p. 185; p. 184 carries only the display (6.10.1) it refers to. BP's lemma and exercise are for the open window `(a, a + ε)`; the closed window of 4.1 has the same probability since endpoints are hit with probability zero, which 4.1's route covers.

## N01 — A time-bound phrase in the README

The *Prior formalization* paragraph says no statement was found in "the open pull requests" (line 553), which dates the text; "the other roadmaps of this repository" says the same without a date.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 copied definitions | compared with StochasticCalculus and FractalGeometry `Suggested.lean` on main | `IsBrownianVector`, `upperBoxDim`, `lowerBoxDim` identical line for line; empty set: `N = 0`, dimension 0; unbounded: `N = ∞`, infimum over nothing `= ∞` | agree | none |
| 1.2 Gaussian negative moments | `n=2, α=1`; `n=3, α=2`; `α=n`; `E=0` at `α=0` | `√(π/2)`; `2⁻¹Γ(1/2)/Γ(3/2) = 1`; `∫₀¹dr/r = ∞`; `0^0 = 1` finite while `0 < 0` false | true; already in Tau Ceti | R01 |
| (H) Hölder constant | maximise `2u·e^(−2βu)`, `β = 1/2 − γ` | maximum `1/(βe)` at `u = 1/(2β)`, so `K_γ = √(2/(e(1−2γ)))` at `h = e^(−1/(1−2γ))` | matches | none |
| 2.1 uniform upper bound | `d = 0`; `d = 1, A = [0,1]`; `P` not a probability measure with `d = 0` | image a point, `0 ≤ 0`; bound 2 against dimension 1; hypothesis vacuous, conclusion still true | true | none |
| 2.2 McKean | `d = 1, A = [0,1]`; `dimH A = 1/2, d = 1`; `d = 0`; harmonic set | hypothesis `2 ≤ 1` fails and `dimH = 1 ≠ 2`; `2α < 1 = d` for all `α < 1/2`; forces `dimH A = 0`; both sides 0 | true; BP Thm 7.1.2 has the same hypotheses | none |
| 2.3 range | `d = 1`; `I = ℚ≥0 ∩ [0,1]`; `I = [0,∞)` | interval, dimension 1; countable image, 0; upper bound `2·dimH I ≤ 2`, lower from `[q,q'] ⊆ I` | true | none |
| 3.1 graph | covering count; `g(u)` bound at `α = 1.2, 1.49, 3/2`; unbounded `I` | `(2n/ε)(2Cε^(γ−1)+2) ≤ 4n(C+1)ε^(γ−2)`; `0.7979·6 = 4.787`, exponents `−0.7, −0.6`; `−0.99`; `−1` diverges; box dimensions `∞` | true | none |
| 4.1 hitting probability | `ε = a, 3a, a/3, 0`; `a = 0` | `1/2, 2/3, 1/3, 0`; `arccos √(a/(a+ε)) = arctan √(ε/a)`; at `a = 0` probability 1 against junk value 0, excluded by `0 < a` | true | none |
| 4.2 level bound | constant; `ε = a, c = 0` | `(2√ε/√(2πa))·√(2/π) = (2/π)√(ε/a)`; `1/2 ≤ 2/π = 0.637` | true | none |
| 4.3 level sets | `m = 4`; `m = 10`; general `m` | `Σ_{j≤15} j^(−1/2) = 6.414 ≤ 7.746`, `1 + (2/π)6.414 = 5.083 ≤ 12`; `1 + (2/π)62.52 = 40.8`; `1 + (4/π)2^(m/2) ≤ 3·2^(m/2)` | true | none |
| 4.4 record times | `T = 0`; window `[s, T]` with `B s < −2` | set `{0}`, dimension 0, excluded by `0 < T`; `B < −1 < 0 ≤ M s`, no record time | true | none |
| (M) box-dimension order | against FractalGeometry 2.1, 2.4 | same statements and same `N(ε,A) ≤ N(ε/2,B)` argument | duplicate route step | C01 |
| Layer 1 example | `d = 2, α = 1` on `[0,1]²` | `∫∫|t−s|^(−1/2) = 2(2 − 2/3) = 8/3`, times `√(π/2)` | matches BP (6.4.2) | none |

- Source locators checked against the text: 18 in the Bishop–Peres draft (Lemma 5.1.2; Corollaries 6.4.1, 6.4.2; Theorems 6.4.3 with both proof parts, 6.4.5, 6.4.6; Remark 6.4.7; (6.4.2); Theorems 6.8.2, 6.9.5; Proposition 6.9.6; Theorem 6.10.1; Lemmas 6.10.3–6.10.5; Theorem 6.10.6; Exercise 6.12; Theorems 7.1.2, 7.1.5); printed page = file page − 6.
- Library declarations: all 44 cited Mathlib names exist at the pin; statements opened in `Mathlib/Probability/BrownianMotion/Basic.lean` (`hasLaw_eval`, `hasLaw_sub`, `eval_zero_ae_eq_zero`, `indepFun_shift`, `congr`, `IsBrownianReal.shift`, `.neg`) and `Mathlib/Topology/MetricSpace/CoveringNumbers.lean` (`coveringNumber`, `coveringNumber_subset_le`, `coveringNumber_two_mul_le_externalCoveringNumber`); Tau Ceti `Probability/Distributions/Chi/Gaussian.lean` and `Moments.lean` opened and elaborated.
- Cross-roadmap citations resolved on main: StochasticCalculus §1.1, 6.1, 6.2, 6.3, 6.4, 6.6 and `brownian_lil`; FractalGeometry 2.1, 2.2, 2.3, 3.1, 3.2, 3.3 and its scope sentence; ProjectionsSlicesAndKakeya 1.1, 1.2; YoungIntegrationAndRoughPaths 7.2. All signatures quoted in the supplier contracts match.
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 239 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with nine `sorry` warnings and nothing else. Elaborated types of all 12 declarations compared with the README statements: no binder lost, same generality. One-tactic probe (`rfl`, `simp`, `infer_instance`) closes none of the nine theorems.
- Headline theorems (2.1–2.3, 3.1, 4.1, 4.3, 4.4) are all stated; the module docstring names none as not statable, correctly.
- Downstream use: range `dimH X(I) = 2`, 4 clauses: Brownian motion in `E` → 1.1 `IsBrownianVector` with `OrthonormalBasis`; `d ≥ 2` → hypothesis; all `I` with interior → (R); `dimH` → Mathlib.
- Downstream use: graph `dimH = 3/2` and box dimensions, 4 clauses: `IsBrownianReal` → Mathlib; product metric → Conventions; box dimensions → 1.1 copies of FractalGeometry 2.1; boundedness → `Bornology.IsBounded`.
- Downstream use: McKean, 3 clauses: closed `A` → `IsClosed`; `2 dimH A ≤ d` → hypothesis; capacitary measure → ProjectionsSlicesAndKakeya 1.1–1.2.

Overlap check: read FractalGeometry, ProjectionsSlicesAndKakeya, LevyProcesses (main) and SelfAffineCarpets, GraphDirectedSystemsAndSchiefsTheorem, DimensionOfMeasuresAndDigitSets, GaussianFieldsSupremaAndExcursions, RandomTelegraphProcess (open, by search at their heads); box dimensions and their monotonicity: FractalGeometry (C01); Hölder paths of Brownian motion: StochasticCalculus §1.1 and 6.3, consumed here; no dimension of a Brownian set is stated elsewhere.

Source independence: 15 passages compared with 1 source, none shared beyond formulas; largest share BishopPeres, all 27 locators; contents compared with BishopPeres: independent (Layer 2 joins §6.4 and §7.1, Layer 3 splits §6.4, Layer 1 has no section there).

Research link: The headline targets are Taylor's (1953) dimension of the Brownian graph and range and McKean's (1955) dimension doubling, with Kaufman's (1968) uniform version and Lévy's (1940) planar measure result named as outside; attributions as given in the Bishop–Peres draft, §6.4 and §7.1, which the README cites.

## Not verifiable

- The outside formalisations named in the *Prior formalization* paragraph (atlas-lean, lean-CKMA, LeanPool, formal-papers, lean-fractal-geometry) were not opened: the declaration names and commit hashes quoted there are unchecked.
- The published Cambridge University Press edition of Bishop–Peres was not read; the README cites the 2015 draft it used, by that draft's page numbers.

## Source issues

- **Gap** in BishopPeres at Theorem 6.4.4, p. 172: the source says McKean's doubling holds for every subset of the half-line; it should be for closed sets with dimension at most half the space dimension, as proved in Theorem 7.1.2; affects nothing.

## For the human reviewers

- Scope: the equality `dimH {t | B t = 0} = 1/2` is not a target; README Scope (lines 533–540) gives only the upper bound here and assigns the lower bound to no roadmap.
- Licence: the only source is the 1 December 2015 draft of Bishop–Peres on Bishop's Stony Brook course page (author page); the published 2017 book's numbering was not compared.
- Licence: README lines 552–580 name five outside Lean repositories with commit hashes and say nothing is taken from them; those repositories were not opened in this review.
