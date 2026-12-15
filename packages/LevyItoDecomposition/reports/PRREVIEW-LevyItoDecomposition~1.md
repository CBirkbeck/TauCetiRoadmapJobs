# Review of LevyItoDecomposition (pull request #6323 at 46a8ff3)

**Verdict:** accepted

**Summary.** Accepted: no statement was found false, unsupported or unowned. Each of the twelve targets was recomputed on explicit Lévy processes (Poisson with jumps `1` and `2`, Poisson plus drift, Brownian motion, the Gamma subordinator, the zero process, `ν = ∞·δ_0`), the eleven source locators were read at their place, and every supplier section and pinned declaration the routes use exists and states what is used. There are two small corrections (a route step in 3.3 cites a library lemma whose σ-finiteness hypothesis the theorem does not grant, although the pin has the lemma without it; a locator in 2.2 does not say what it is cited for) and two format notes, none blocking. One point is left to the human reviewers: the README's account of external Lean developments was not checked.

## C01 — Step 2 of the route of 3.3 cites a lemma that needs a σ-finite intensity, which the hypotheses of 3.3 do not give

An implementer who follows the route for stationarity of the increments reaches `TauCeti.Probability.isPoissonRandomMeasure_iff_hasLaw_poissonLaw` (line 344, and the contract at line 620, which itself says "σ-finite intensity") and cannot apply it: 3.3 assumes only that `ν` is s-finite. For `ν = ∞·δ_0`, which is s-finite and has `∫_{|r| ≤ 1} r² dν = 0`, every measurable subset of `ℝ≥0 × {0}` has `ds ⊗ ν`-measure `0` or `∞`, so the intensity is not σ-finite, and the theorem is stated (and true, with `M = 0`) for it.

The pin has what the step needs without that hypothesis: `TauCeti.Probability.IsPoissonRandomMeasure.identDistrib` (`TauCeti/Probability/PointProcess/Poisson/Law.lean`) says that two Poisson random measures of the same intensity, on any measurable space, have the same law; I elaborated it against two Poisson random measures of intensity `nnvolume.prod ν` with no instance on `ν`. Citing it in step 2, in the *Needs:* line of 3.3 and in the Tau Ceti contracts, in place of the σ-finite characterisation, makes the route go through as written.

## C02 — In 2.2, Bretagnolle's Theorem 2.1 is cited beside Schilling's Theorem 9.9 as if it stated the splitting

A reader who opens Bretagnolle, Theorem 2.1 (line 159–160 of the README) finds the identity `E[M_t N_t] = E ∑ ΔM_{T_n} 1{T_n ≤ t}` for a centred square-integrable martingale `M` and a Poisson process `N` with jump times `T_n`: the orthogonality identity that plays the part of the covariation step (the README's §1.2 and steps 4–5 of the route), not the independence statement. Bretagnolle's independence statement for jumps in disjoint sets away from `0` is Corollary 3.8, which the README cites at 3.1. Saying "Bretagnolle, Theorem 2.1, for the vanishing covariation, and Corollary 3.8" at 2.2 would let the locator be matched to what it supports.

## N01 — A supplier name without its namespace

The route of 1.1 and the SkorokhodSpace contract write `measurableSpace_eq_iSup_comap_eval`; SkorokhodSpace §1.4 calls it `Cadlag.measurableSpace_eq_iSup_comap_eval`.

## N02 — "To be replaced by that declaration" in two docstrings

The module docstring and the docstring of `jumpPointMeasure` in `Suggested.lean` say the copy "is to be replaced by that declaration": that describes a later step, not the mathematics. "A copy of the definition of StableSupremumLadder §1.2, which owns it" says all a reader needs.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 jump measure measurable | constant path; path with one jump at `1`; time `0` | `leftLim` at `0` is the value, so no atom at `s = 0`; constant path gives measure `0`; jump path gives `δ_{(1,1)}` | holds; rests on StableSupremumLadder §1.2 and SkorokhodSpace §1.4, both found | none |
| 1.2 covariation along grids | `f = g = 1_{[1,∞)}`, `(s,t) = (0,2)`, `n = 1, 2`; `(s,t) = (1,2)`; `s > t` | `n=1`: `1+0`; `n=2`: `0+1+0`; limit `Δf_1Δg_1 = 1`. From `s = 1`: sums `0`, `(1,2]` has no jump. `s > t`: `t − s = 0`, sum `0`, empty index | holds; jump at `s` excluded on both sides | none |
| 2.1 unit jumps give Poisson | Poisson rate `λ`; `Y ≡ 0`; `Y = 2Ñ` | `r = λ`; `r = 0`, law `δ_0`; for `2Ñ`: `P(Y_1=0) = e^{−1}` forces `r = 1`, `P(Y_1=1) = 0 ≠ e^{−1}` | holds; jump hypothesis needed; `ℕ` subtraction harmless on monotone paths | none |
| 2.2 jumps in `U` split off | Poisson rate `λ`, `U = {1}`; jumps `±1` at rates `λ₁, λ₂`, `U = {1}` | `X − J^U = 0`; second: `J^U = N⁺`, `X − J^U = −N⁻`, independent Poisson processes by thinning | holds; Schilling Thm 9.9 read | none (C02 on the second locator) |
| 3.1 jumps form a Poisson random measure | Poisson rate `λ`; `X ≡ 0`; `A = ℝ≥0 × {1}` | `N((0,t]×{1}) ∼ Poisson(λt) = Λ`; `N = 0`, `Λ = 0`; `Λ(A) = ∞` and `N(A) = ∞` a.s. | holds; matches the three clauses of the pinned definition | none |
| 3.2 uniform convergence of shell sums | `ν = 0`; `ν = δ_1`; `ν = ∞·δ_0`; Doob constants | `M^n = 0`; `S_0 = ∅`, `M^0 = 0`, `M^n_t = N_t − t` for `n ≥ 1`; shells miss `0`, `M = 0`; `4·4·T₀ε_k`, Chebyshev `16T₀·8^{−k}·4^{k} = 16T₀2^{−k}` | holds | none |
| 3.3 compensated sum is Lévy | `ν = δ_1`; `ν = ∞·δ_0` | charFun `exp(t(e^{iu} − 1 − iu))`, `E M_t² = t`; exponent `0`, `E M_t² = 0`, intensity not σ-finite | statement holds; cited lemma does not apply in the second case | C01 |
| 4.1 Lévy–Itô | Poisson rate `1`; Poisson of jump `2`; Brownian `(b, σ²)`; `X ≡ 0` | `(1,0,δ_1)`: `M_t = X_t − t`, `L = 0`, `G_t = t = bt` (split at `<1` gives `G = 0 ≠ t`); `(0,0,δ_2)`: `M = 0`, `L = X`, `G = 0`; `G = X`; `G = 0 ∼ N(0,0)` | holds; convention pinned by the first row | none |
| 4.2 synthesis | `(1, 0, δ_1)`; `(0, 1, 0)` | `Y_t = t + (N_t − t) = N_t`, charFun `e^{iu}·exp(e^{iu} − 1 − iu) = exp(e^{iu} − 1)`; `Y = B` a.s. | holds | none |
| 5.1 drift plus jumps | Poisson rate `1`; jump `2`; `N_t + t`; `X_t = ct` | drift `1 − 1 = 0`; `0 − 0 = 0`; `2 − 1 = 1`, `X_t = t + N_t`; `ν = 0`, drift `c` | holds | none |
| 5.2 finite variation | Poisson; Brownian; Gamma; Cauchy | both sides true; false/false (`σ² = 1`); true/true (`∫ min(1,x) x^{−1}e^{−x} dx < ∞`); false/false (`∫_0^1 x·x^{−2} dx = ∞`) | iff holds in both directions | none |
| 5.3 compound Poisson | Poisson rate `1`; `N_t + t`; `X ≡ 0`; Gamma | true/true (`b = 1 = ∫ x dδ_1`); false/false (`b = 2 ≠ 1`); true/true; false/false (`ν` infinite, infinitely many jumps) | iff holds in both directions | none |
| truncation convention | library `levyIntegrand` at `x = 1` | `if |x| ≤ 1` branch subtracts `iux` at `x = 1`: jump `1` is compensated, as the README's shells `|r| ≤ 1` | agrees with the pin | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | StableSupremumLadder §1.2 | yes, on main | yes: `jumpPointMeasure`, its Borel measurability | definition identical to the copy |
| 1.1 | SkorokhodSpace §1.4 | yes, on main | yes: Borel σ-algebra generated by evaluations, `E` separable | N01 on the name |
| 3.1 | StableSupremumLadder §1.2 | yes | yes: compensation formula for a Lévy law on the path space with a triplet | transfer to the library's carriers is written in step 2 |
| 3.1 | SkorokhodSpace §1.4 | yes | yes | |
| 3.2 | ShotNoiseAndCampbellTheorem §1.6, §1.7 | yes, on main | yes: mean for `f ∈ L¹(Λ)`, covariance for `L¹ ∩ L²`, no σ-finiteness | |
| 3.3 | ShotNoiseAndCampbellTheorem §1.5, §1.7 | yes | yes: characteristic functional under `∫ min(|f|,1) dΛ < ∞`; here `≤ tν(S_n) < ∞` | |
| 4.1 | LevyProcesses §1.2, §2.2 | yes, on main | yes: `charFun μ_t = exp(tψ)`; `ν = 0`, `σ² > 0` gives Brownian motion | |
| 4.1 | ShotNoiseAndCampbellTheorem §1.5 | yes | yes; `∫ min ≤ tν{|r| > 1} < ∞` | |
| 4.2 | ShotNoiseAndCampbellTheorem §1.5 | yes | yes | |
| 5.1 | ShotNoiseAndCampbellTheorem §1.6 | yes | yes | |
| 5.2 | ShotNoiseAndCampbellTheorem §1.4 | yes | yes: both halves of the dichotomy | |

- Source locators checked against the text: 11 (Schilling Thm 7.5, Thm 8.1, Lemma 9.4, Lemma 9.8, Thm 9.9, Cor 9.10, Cor 9.11, Thm 9.12 and its proof steps 2–3; Bretagnolle Thm 2.1, Cor 3.8, Thm 3.12); all found, Schilling line 2217, 2307, 2697, 2806, 2811, 2897, 2986, 3045; Bretagnolle line 123, 300, 416.
- Library declarations opened at the pin: 24, among them `TauCeti.IsLevyProcess` (`Probability/LevyProcesses/Basic.lean`), `TauCeti.levyIntegrand` (`Probability/InfinitelyDivisible/Exponent.lean`), `TauCeti.Probability.IsPoissonRandomMeasure`, `.restrict`, `.map`, `.iIndepFun_restrict`, `.identDistrib`, `isPoissonRandomMeasure_of_laplaceFunctional`, `isPoissonRandomMeasure_iff_hasLaw_poissonLaw`, `TauCeti.Cadlag.ofFun`, `coe_ofFun`, `finite_setOf_jumpSize_gt`, `map_path_eq`, `Martingale.integral_sq_partialSups_norm_le` (Banach-valued), the quadratic-variation theorem, the small-time Poisson characterisation, Mathlib `IsCadlag`, `IsRightContinuous`, `IsBrownianReal`, `HasIndepIncrements`.
- Cross-roadmap citations resolved: 11 in *Needs:* lines (table above) and 5 in Scope (SkorokhodSpace §4.4, LevyProcesses §5.1 and §§3.1–3.2, MarkovChainsAndRenewal §7.2, StableHeightProcess §1.3 with its quoted sentence, StableSupremumLadder §1.2 with its quoted sentence).
- Dependency check: `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/LevyItoDecomposition/Suggested.lean`: 12 `sorry` warnings, no error. `#check` types of the 18 declarations compared with the README: the four definitions reported as having lost `[MeasurableSpace Ω]` do not use it; every theorem carries its hypotheses.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy of the file: none of the 12 theorems closes. No padding.
- Headline theorems (3.1, 4.1, 4.2, 5.1–5.3 and the supporting 1.1–3.3): all stated in `Suggested.lean`; none declared not statable.
- Downstream use: StableHeightProcess §1.3 "a subordinator without drift is the sum of its jumps", 5 clauses: Lévy process with càdlàg paths → pin and Conventions; `σ² = 0`, `ν(−∞,0] = 0`, `∫ min(1,x) dν < ∞` → LevyProcesses §3.1; no drift, `b = ∫_{(0,1]} x dν` → LevyProcesses §3.2; jump measure → §1.1; conclusion → §5.1 with drift coefficient `0`. Downstream use: the decomposition, 6 clauses: triplet → pin; jump measure Poisson → §3.1; `M` → §§3.2–3.3; `L`, `G` → definitions of 4.1; Gaussian law and independence → §4.1; Brownian motion → Mathlib `IsBrownianReal`, LevyProcesses §2.2.

Overlap check: read LevyProcesses, StableSupremumLadder, SpectrallyPositiveLevyProcesses, ShotNoiseAndCampbellTheorem, SkorokhodSpace; the jump measure of a path is shared with StableSupremumLadder §1.2, its owner, and is cited (the Lean copy lives in this roadmap's namespace); the Lévy–Itô decomposition is listed as not treated by LevyProcesses, SpectrallyPositiveLevyProcesses, SkorokhodSpace and StableSupremumLadder, so this roadmap is its only owner. No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap; no open pull request states these objects.

Source independence: 17 passages compared with 2 sources (11 statements at their locators and 6 routes against the proofs of Schilling Thm 7.5, 8.1, 9.9, 9.12 and Bretagnolle Thm 2.1), none shared; largest share Schilling, 11 of 14 locators; contents compared with Schilling Chapters 7–9: independent (Layers 1 and 5 have no counterpart, Layer 2 draws on Chapters 8 and 9, Layer 4 on 9 and 7; 2.2 before 3.1 is forced by the *Needs:* line of 3.1).

Research link: The targets are the Lévy–Itô decomposition as in Schilling (2016), Theorem 9.12, and Bretagnolle (1973, tr. Ouwehand), Theorem 3.12; §5.1 supplies the sum-of-jumps representation that StableHeightProcess §1.3 works around. Rests on the README's References and Consumers paragraph and the two texts read.

## Not verifiable

- The "Prior formalization" paragraph of Scope (what google-deepmind/formal-papers and formal-papers-2024 contain): the repositories were not opened; nothing in the roadmap depends on it.

## Source issues

- none

## For the human reviewers

- Licence: the README (Scope, "Prior formalization") names two Apache-2.0 Lean repositories with related statements, and the description says nothing is copied; `Suggested.lean` was not compared against those files.
