# Review of DimensionOfBrownianPaths (pull request #3905 at de93416)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review (the Gaussian negative moments restated although the pinned Tau Ceti has them) is repaired, and every statement, route constant, Check and Bishop–Peres locator was recomputed or read at this head without a defect; `Suggested.lean` elaborates with its eight `sorry` warnings only. There is one small correction and one format note, neither blocking. Two points are left to the human reviewers: the exclusion of the zero-set equality `dimH {t | B t = 0} = 1/2`, and the status of the single source (a 2015 draft on an author's page).

## C01 — StochasticCalculus does state the bracket of an Itô integral, in prose; only its Lean file does not

In "Not treated here" (Scope, first bullet, line 531) the README says "StochasticCalculus states no bracket of an Itô integral and states the Skorokhod maps in prose only". A reader concludes that the pathwise route to the lower bound for the zero set has no owner for its first step. On main, StochasticCalculus 3.3 states, for `Y = ∫ X dM`, the measure identity `μ_Y(A) = ∫_A X² dμ_M` and names it "the measure form of the bracket identity `⟨∫X dM⟩ = ∫X² d⟨M⟩`"; its `Suggested.lean` has `IsQuadraticVariation`, `brownian_quadraticVariation` and the existence, uniqueness and isometry of `IsItoIntegral`, but no bracket of an integral. Both are thus "in prose only", like the Skorokhod maps of 6.6.

The smallest change: "StochasticCalculus states the bracket of an Itô integral (3.3) and the Skorokhod maps (6.6) in prose only". The sentence that follows ("that route rests on statements that do not exist as Lean statements") then stands as written. The same wording is in the description's "Boundaries" paragraph ("which StochasticCalculus does not state in Lean"), which is already accurate.

## N01 — Five Mathlib names used in routes are missing from the Mathlib contract

`Real.dimH_univ_eq_finrank` ((R)), `gaussianReal_map_const_mul` and `iIndepFun_iff_map_fun_eq_pi_map` (2.2), `IsPreBrownianReal.congr` and `IndepFun.congr` (4.1) are cited in the routes and exist at the pin, but "From Mathlib" does not list them. Adding them would make that list the complete one it reads as.

## Earlier findings

- R01 (Gaussian negative moments already in Tau Ceti): repaired. Target 1.2 and its Lean statement are gone; the route step (G) derives the criterion from "`TauCeti.Probability.stdGaussian_map_norm`" and "`TauCeti.Probability.integrable_rpow_chiMeasure_iff`", the Scope lists them as Tau Ceti's, and "From Tau Ceti" quotes all four declarations with their hypotheses (checked at the pin).
- C01 (route step (M) labelled as proved here): repaired. (M) now reads "(FractalGeometry 2.4, from Mathlib's `coveringNumber_subset_le` …)" and "(FractalGeometry 2.1)", and 3.1, 4.3 and the contract list 2.1 and 2.4.
- C02 (two locators): repaired. Scope reads "stated as BP Theorem 6.4.5, p. 172; proved as BP Theorem 7.1.5, p. 200, for `d ≥ 3`, with `d = 2` left as Exercise 7.1"; 4.1 and 4.2 cite "BP Lemma 6.10.4, p. 185".
- N01 (dated phrase): repaired. The paragraph reads "the other roadmaps of this repository".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 copied definitions | compared with StochasticCalculus and FractalGeometry `Suggested.lean` on main; `A = ∅`; `A` unbounded | three bodies identical; `N = 0 ≤ ε^0`, dimension 0; `N = ⊤`, infimum over nothing `= ∞` | agree | none |
| (G) negative moments | `n=2, α=1`; `n=3, α=2`; `E = 0` with `α >0, =0, <0` | `2^(−1/2)Γ(1/2)/Γ(1) = √(π/2)`; `2⁻¹Γ(1/2)/Γ(3/2) = 1`; `∞, 1, 0` against `α < 0` | true; `n ≥ 1` needed | none |
| (H) Hölder step | maximise `2u e^(−2βu)`, `β = 1/2 − γ`; `sSup` in supplier | maximum `1/(βe)` at `u = 1/(2β)`: `K_γ = √(2/(e(1−2γ)))`; set bounded on `[0,n]` by continuity | matches | none |
| 2.1 uniform upper bound | `d = 0`; `d = 1, A = [0,1]`; `γ = 1/2 − 1/k` | image a point, `0 ≤ 0`; bound 2 against 1; `dimH A/γ ↓ 2 dimH A` since `dimH A ≤ 1` | true; BP Cor. 6.4.2 p. 171 | none |
| 2.2 McKean | `d=1, A=[0,1]`; `d=0`; harmonic set; zero set, `d=1`; kernel bound | `2 ≤ 1` fails, `dimH = 1 ≠ 2`; forces `dimH A = 0`; both 0; uniform version would give `1/2 = 0`; `r^(−α) ≤ n^(s−α) r^(−s)` for `r ≤ n` | true; BP Thm 7.1.2 p. 199 same hypotheses | none |
| 2.3 range | `d = 1`; `I = ℚ≥0 ∩ [0,1]`; `I = [0,∞)` | dimension 1; countable image, 0; `2 ≤ dimH X(I) ≤ 2·dimH I ≤ 2` | true; BP Thm 6.4.3 p. 172 | none |
| 3.1 graph | covering count; `g(u)` at `α = 1.2`, `3/2`; unbounded `I` | `(2n/ε)(2Cε^(γ−1)+2) ≤ 4n(C+1)ε^(γ−2)`; `0.7979·6 = 4.787`, exponents `−0.7, −0.6`; `−1` diverges; box dimensions `∞` | true; BP pp. 171–174 | none |
| 4.1 hitting zero | `ε = a, 3a, a/3, 0`; `a = 0` | `1/2, 2/3, 1/3, 0`; `1 − (2/π)arctan√(a/ε) = (2/π)arctan√(ε/a)`; at `a = 0` probability 1 against junk 0, excluded | true; BP Exercise 6.12 | none |
| 4.2 level bound | constant; `ε = a, c = 0`; `ε = 0` | `(2√ε/√(2πa))·√(2/π) = (2/π)√(ε/a)`; `1/2 ≤ 0.637`; `0 ≤ 0` | true | none |
| 4.3 level sets | `m = 4`; `m = 10`; general `m`; unbounded `I` | `6.414 ≤ 7.746`, `5.083 ≤ 12`; `1 + (2/π)·62.52 = 40.8`; `1 + (4/π)2^(m/2) ≤ 3·2^(m/2)`; box dimension `∞` | true; BP Lemma 6.10.5 p. 186 | none |
| 4.4 record times | `T = 0`; window after `B s < −2`; ball of radius `r` | `{0}`, dimension 0, excluded; `B < −1 < 0 ≤ M s`, no record; mass `≤ C(2r)^γ`, `ν(R) = M T > 0` | true; BP Lemma 6.10.3 p. 184 | none |
| Layer 1 example | `d = 2, α = 1` on `[0,1]²` | `2(2 − 2/3) = 8/3`, times `√(π/2)` | matches BP (6.4.2) | none |
| Scope, zero-set route (C01) | StochasticCalculus 3.3, 5.5, 6.6 and its Lean file | bracket identity in 3.3 prose; no bracket of an integral in Lean; Skorokhod maps prose in 6.6 | sentence inaccurate | C01 |

- Source locators checked against the text: 20 in the Bishop–Peres draft (Lemma 5.1.2; Corollaries 6.4.1, 6.4.2; Theorems 6.4.3 with both proof parts, 6.4.5, 6.4.6; Remark 6.4.7; (6.4.2); Theorems 6.8.2, 6.9.5; Proposition 6.9.6; Theorem 6.10.1; Lemmas 6.10.3–6.10.5; Theorem 6.10.6; Exercises 6.12, 7.1; Theorems 7.1.2, 7.1.5); every printed page as cited.
- Library declarations: 54 cited names elaborated with `#check` at the pins, none missing; types read for `IsPreBrownianReal.hasLaw_sub`, `.indepFun_shift`, `.congr`, `IsBrownianReal.shift`, `.neg`, `Measure.le_map_apply`, `lintegral_lintegral_swap`, the three covering-number lemmas (`Mathlib/Topology/MetricSpace/CoveringNumbers.lean`) and the four Tau Ceti chi declarations.
- Cross-roadmap citations resolved on main: StochasticCalculus §1.1, 3.3, 6.1, 6.2, 6.3, 6.4, 6.6 with `brownian_reflection`, `brownian_exact_uniform_modulus`, `brownian_lil`, `IsBrownianVector`; FractalGeometry 2.1, 2.2, 2.3, 2.4, 3.1, 3.2, 3.3 and its scope sentence; ProjectionsSlicesAndKakeya 1.1, 1.2; YoungIntegrationAndRoughPaths 7.2. Signatures quoted in the contracts match.
- Automatic checks: all passed. Dependency check output: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` gives eight `sorry` warnings and nothing else; single `import Mathlib`, no `set_option`, no sorried data. Elaborated types compared with the README statements: no binder lost, same generality. One-tactic probe (`rfl`, `simp`, `infer_instance`) closes none of the eight theorems.
- Headline theorems (range 2.3, McKean 2.1–2.2, graph 3.1, level sets 4.3, record times 4.4, hitting probability 4.1) are all stated; the docstring names none as not statable, correctly.
- Downstream use (statements taken from the Summary's headline list; the README has no consumers section): range `dimH X(I) = 2`, 4 clauses: Brownian motion in `E` → 1.1 `IsBrownianVector` on `OrthonormalBasis` coordinates; `d ≥ 2` → hypothesis; all `I` with interior → (R); `dimH` → Mathlib.
- Downstream use: McKean, 3 clauses: closed `A` → `IsClosed`; `2 dimH A ≤ d` → hypothesis in `ℝ≥0∞`; capacitary measure → ProjectionsSlicesAndKakeya 1.1–1.2. Graph, 4 clauses: `IsBrownianReal` → Mathlib; product metric → Conventions; box dimensions → 1.1; boundedness → `Bornology.IsBounded`.

Overlap check: read FractalGeometry, ProjectionsSlicesAndKakeya, LevyProcesses (main) and SelfAffineCarpets, GraphDirectedSystemsAndSchiefsTheorem, DimensionOfMeasuresAndDigitSets (open, scope sections at their heads), with a search of all open heads for Brownian dimension, record-time and graph statements; nothing shared: box dimensions and the energy criterion are FractalGeometry's and are cited, capacity is ProjectionsSlicesAndKakeya's and is cited, and no other roadmap states a dimension of a Brownian set.

Source independence: 20 locators and 5 further passages (route steps (V) and (H), the support argument of 4.4, the module docstring, the Scope paragraph) compared with 1 source, none shared beyond formulas; largest share BishopPeres, all of the README's source locators; contents compared with BishopPeres: independent (Layer 2 joins the second half of §6.4 with §7.1, Layer 3 takes the first half of §6.4 with §5.1, Layer 4 takes part of §6.10; Layer 1 has no counterpart).

Research link: The headlines are Taylor's (1953) dimensions of the Brownian graph and range and McKean's (1955) dimension doubling, with Kaufman's (1968) uniform version and Lévy's (1940) planar measure theorem named as outside; attributions as in the Bishop–Peres draft, §6.4 and §7.1, which the README cites.

## Not verifiable

- Of the outside formalisations credited in the *Prior formalization* paragraph, two files were opened at their repositories' main branches (formal-papers `PaperLib/Probability/StochasticProcess/FractionalGraph.lean`; formal-papers-2023 `arxiv/2312.13800/Papers/arxiv_2312_13800/MainResults.lean`): the three theorems named there exist with the statements described and no `sorry`. The quoted commits, and atlas-lean, lean-CKMA, LeanPool, lean-fractal-geometry and the other formal-papers files, were not opened.
- The published Cambridge University Press edition of Bishop–Peres was not read; the README cites the 2015 draft by that draft's page numbers.

## Source issues

- **Gap** in BishopPeres at Theorem 6.4.4, printed p. 172: the source says the image of every subset of the half-line has dimension the minimum of twice its dimension and `d`; it should be noted that only closed sets of dimension at most `d/2` are proved (Theorem 7.1.2); affects nothing.

## For the human reviewers

- Scope: the equality `dimH {t | B t = 0} = 1/2` (BP Theorem 6.10.6) is excluded (README Scope, "Not treated here"); StochasticCalculus 3.3, 5.5 and 6.6 state the inputs of the pathwise route, in prose rather than Lean.
- Licence: the only source is the 1 December 2015 draft of Bishop–Peres on Bishop's Stony Brook course page (an author's page); the numbering of the published 2017 book was not compared.
- Licence: the README credits several outside Lean repositories with commit hashes and says no route step is taken from them; two files were opened and no declaration of `Suggested.lean` shares a name with them.
