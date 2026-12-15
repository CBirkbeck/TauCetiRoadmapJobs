# Review of LevyItoDecomposition (pull request #6323 at e88245d)

**Verdict:** accepted

**Summary.** Accepted: no statement was found false, unsupported or unowned, and the four remarks of the previous review are all repaired. The twelve targets were recomputed on explicit processes (Poisson with jumps `1` and `2`, Poisson plus drift, Brownian motion, the Gamma and Cauchy processes, the zero process, the two-point sample space of the new Check of 3.2, `ν = ∞·δ_0`), the eleven source locators were read again at their place, and every supplier section and pinned declaration the changed routes use exists and states what is used. There is one small correction (three Checks state as identities what holds only almost surely) and no format note. One point is left to the human reviewers: the README's account of external Lean developments was checked for one repository only.

## C01 — Three Checks state pathwise identities that hold only almost surely, which the Check of 3.2 itself shows

The Check of 3.2 now says that "almost surely" is needed and gives the two-point sample space on which `M^n_1(ω₀) = ∑_{k ≤ n} 1/k` for a Poisson random measure of intensity `0`. The same qualifier is missing where the same objects are evaluated later: the second Check of 4.2 (line 441) writes `M_t = N((0, t] × ℝ) − t`, `L = 0` and `Y_t = N((0, t] × ℝ)` for an arbitrary Poisson random measure of intensity `ds ⊗ δ_1`, which may carry marks other than `1` on a null event; the first Check of 4.2 (line 440) writes `Y = B`, where `M` and `L` vanish only almost surely (the example of 3.2 has `ν = 0` and `M^n_1(ω₀) ≠ 0`, and `L_1(ω₀)` would be nonzero with a mark `2` added); and the first Check of 4.1 (line 394) writes `M_t = X_t − t`, `L = 0`, where a Poisson process all of whose paths are càdlàg may still have a null set of paths with other jumps. Inserting "almost surely" in each, as in the Checks of 3.2, makes them agree with that Check.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 jump measure measurable | constant path; one jump at `1`; time `0` | `leftLim` at `0` is the value: no atom at `s = 0`; measure `0`; `δ_{(1,1)}` | holds; supplier sections found on main | none |
| 1.2 covariation along grids, with summability | `f = g = 1_{[1,∞)}`, `(0,2)`, `n = 1, 2`; `s = t`; `s > t` in Lean | `1+0`; `0+1+0`; limit `1`; family `{1}` summable. `s ≥ t`: `t − s = 0` in `ℝ≥0`, sum `0`, index set empty, `tsum = 0` | holds; bound `2 sup|g|·V` of step 4 recomputed | none |
| 2.1 unit jumps give Poisson | Poisson rate `λ`; `Y ≡ 0`; `Y = 2Ñ` | `r = λ`; `r = 0`, law `δ_0`; `P(Y_1=0) = e^{−1}` forces `r = 1`, `P(Y_1=1) = 0 ≠ e^{−1}` | holds; jump hypothesis needed | none |
| 2.2 jumps in `U` split off | Poisson, `U = {1}`; jumps `±1`, `U = {1}`; Brownian | `X − J^U = 0`; `J^U = N⁺`, `X − J^U = −N⁻`, independent; `N = 0`, `J = 0` | holds; step 5: `e^{ivJ}` has at most as many steps as `J` (`v = 2π`, jump `1`: none) | none |
| 3.1 jumps form a Poisson random measure | Poisson rate `λ`; `X ≡ 0`; `A = ℝ≥0 × {1}` | `N((0,t]×{1}) ∼ Poisson(λt)`; `N = 0 = Λ`; `Λ(A) = ∞`, `N(A) = ∞` a.s. | holds; three clauses of the pinned definition matched | none |
| 3.2 uniform convergence on bounded intervals | `ν = 0` on `Ω = {ω₀, ω₁}`; `ν = δ_1`; `ν = ∞·δ_0`; constants | `N(ω₀)`: `M^n_1 = ∑_{k≤n} 1/k`, `k ≤ n ⇔ 1/k > 1/(n+1)`, diverges, `M_1(ω₀) = 0`, `P{ω₀} = 0`; `M^0 = 0`, `M^n_t = N_t − t` a.s.; `M = 0`; `4·4·T₀ε_k`, Chebyshev `16T₀2^{−k}` | holds; new Check true | none |
| 3.3 compensated sum is Lévy | `ν = δ_1`; `ν = ∞·δ_0` | charFun `exp(t(e^{iu} − 1 − iu))`, `E M_t² = t`; exponent `0`, intensity not σ-finite and `identDistrib` asks no σ-finiteness | holds; route now applies | none |
| 4.1 Lévy–Itô | Poisson rate `1`; jump `2`; Brownian `(b, σ²)`; `X ≡ 0` | `(1,0,δ_1)`: `M_t = X_t − t`, `L = 0`, `G_t = t = bt` a.s. (split at `<1`: `G = 0 ≠ t`); `(0,0,δ_2)`: `G = 0`; `G = X`; `N(0,0) = δ_0` | holds; convention pinned | C01 |
| 4.2 synthesis | `(1, 0, δ_1)`; `(0, 1, 0)`; `L` càdlàg | `Y_t = t + (N_t − t) = N_t` a.s., charFun `exp(e^{iu} − 1)`; `Y = B` a.s.; `min(f_T,1) = 1_{(0,T]×{|r|>1}}`, integral `Tν{|r|>1} < ∞` | holds | C01 |
| 5.1 drift plus jumps, with integrability | Poisson rate `1`; `N_t + t`; `X_t = ct`; Gamma | drift `1 − 1 = 0`; `2 − 1 = 1`; `ν = 0`, drift `c`; `∫_{(0,1]} x·x^{−1}e^{−x} dx < ∞`, jumps summable | holds; `min(f_T,1) = f_T` since `|r| ≤ 1` | none |
| 5.2 finite variation | Poisson; Brownian; Gamma; Cauchy | true/true; false/false (`σ² = 1`); true/true; false/false (`∫_0^1 x·x^{−2} dx = ∞`) | iff holds both ways | none |
| 5.3 compound Poisson | Poisson rate `1`; `N_t + t`; `X ≡ 0`; Gamma | true/true (`b = 1 = ∫ x dδ_1`); false/false (`b = 2`); true/true; false/false (`ν` infinite) | iff holds both ways | none |
| definition of `M` | divergent shell sums; convergent | indicator of the convergence set times `limUnder`: `0` and the limit; measurable by the two Mathlib lemmas | agrees with Conventions | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | StableSupremumLadder §1.2 | yes, on main | yes: `jumpPointMeasure`, `measurable_jumpPointMeasure` | Lean copy identical, other namespace |
| 1.1 | SkorokhodSpace §1.4 | yes, on main | yes: `Cadlag.measurableSpace_eq_iSup_comap_eval` | name now with its namespace |
| 3.1 | StableSupremumLadder §1.2 | yes | yes: compensation formula, measurable `G ≥ 0`, proved there without this roadmap | |
| 3.1 | SkorokhodSpace §1.4 | yes | yes | |
| 3.2 | ShotNoiseAndCampbellTheorem §1.6, §1.7 | yes, on main | yes: mean for `f ∈ L¹(Λ)`, covariance for `L¹ ∩ L²`, no σ-finiteness | |
| 3.3 | ShotNoiseAndCampbellTheorem §1.5, §1.7 | yes | yes: `∫ min(|f|,1) dΛ ≤ tν(S_n) < ∞` | |
| 4.1 | LevyProcesses §1.2, §2.2 | yes, on main | yes: `charFun μ_t = exp(tψ)`; `ν = 0`, `σ² > 0` gives Brownian motion | |
| 4.1 | ShotNoiseAndCampbellTheorem §1.5 | yes | yes | |
| 4.2 | ShotNoiseAndCampbellTheorem §1.4, §1.5 | yes | yes: §1.4 gives almost sure integrability when `∫ min(|f|,1) dΛ < ∞`, measurable `f` | |
| 5.1 | ShotNoiseAndCampbellTheorem §1.4 | yes | yes | |
| 5.2 | ShotNoiseAndCampbellTheorem §1.4 | yes | yes: both halves of the dichotomy | |

Previous remarks: C01 (σ-finite lemma in 3.3) repaired: the route, the *Needs:* line and the contracts cite `TauCeti.Probability.IsPoissonRandomMeasure.identDistrib`. C02 (Bretagnolle locator in 2.2) repaired: "Theorem 2.1, for the vanishing covariation, and Corollary 3.8 and the paragraph after it". N01 (namespace) repaired. N02 ("to be replaced") repaired in both docstrings.

- Source locators checked against the text: 11 (Schilling Thm 7.5, Thm 8.1, Lemma 9.4, Lemma 9.8, Thm 9.9, Cor 9.10, Cor 9.11, Thm 9.12 with steps 1–2 of its proof, Sch16 line 2217, 2307, 2697, 2806, 2811, 2897, 2986, 3045; Bretagnolle Thm 2.1, Cor 3.8 with the paragraph after it, Thm 3.12, BO15 line 123, 300–321, 416); all support the statements as cited.
- Library declarations opened at the pin: 12 this round, among them `TauCeti.Probability.IsPoissonRandomMeasure` and `.identDistrib` (`Probability/PointProcess/Poisson/Basic.lean`, `Law.lean`), `TauCeti.IsLevyProcess`, `IsLevyProcessInLaw` (`Probability/LevyProcesses/Basic.lean`), `TauCeti.Cadlag.finite_setOf_jumpSize_gt`, `Martingale.integral_sq_partialSups_norm_le` (Banach-valued), the quadratic-variation theorem, the small-time Poisson characterisation, Mathlib `StronglyMeasurable.measurableSet_exists_tendsto`, `StronglyMeasurable.limUnder`, `tendsto_choose_mul_pow_of_tendsto_mul_atTop`.
- Cross-roadmap citations resolved: 13 in *Needs:* lines (table above) and 6 in Scope (SkorokhodSpace §4.4, LevyProcesses §5.1 and §§3.1–3.2, MarkovChainsAndRenewal §7.2, StableHeightProcess §1.3 and StableSupremumLadder §1.2 with their quoted sentences).
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/LevyItoDecomposition/Suggested.lean`: 12 `sorry` warnings, no error. Elaborated types of the 18 declarations compared with the README: the four definitions listed as having lost `[MeasurableSpace Ω]` do not use it; every theorem carries its hypotheses.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 12 theorems closes. No padding.
- Headline theorems (3.1, 4.1, 4.2, 5.1–5.3, with 1.1–3.3 supporting): all stated in `Suggested.lean`; none declared not statable.
- Downstream use: StableHeightProcess §1.3 "a subordinator without drift is the sum of its jumps", 5 clauses: Lévy process with càdlàg paths → pin and Conventions; `σ² = 0`, `∫ min(1,x) dν < ∞` → LevyProcesses §3.1; no drift, `b = ∫_{(0,1]} x dν` → LevyProcesses §3.2; jump measure → §1.1; conclusion with absolute summability → §5.1. Downstream use: the decomposition, 6 clauses: triplet → pin; jump measure Poisson → §3.1; `M` → §§3.2–3.3; `L`, `G` → definitions of 4.1; Gaussian law and independence → §4.1; Brownian motion → Mathlib `IsBrownianReal`, LevyProcesses §2.2.

Overlap check: read LevyProcesses, StableSupremumLadder, SpectrallyPositiveLevyProcesses, SkorokhodSpace, ShotNoiseAndCampbellTheorem; the jump measure of a path is shared with StableSupremumLadder §1.2, its owner, and is cited (the Lean copy is in this roadmap's namespace); the Lévy–Itô decomposition is named as not treated by LevyProcesses, SpectrallyPositiveLevyProcesses, SkorokhodSpace, StableSupremumLadder and InfinitelyDivisibleLawsAndTriangularArrays, and no open pull request states it or declares these names, so this roadmap is its only owner.

Source independence: 16 passages compared with 2 sources (11 statements at their locators and 5 routes against the proofs of Schilling Thm 7.5, 8.1, 9.4, 9.9, 9.12), none shared; largest share Schilling, 11 of 15 locators; contents compared with Schilling Chapters 7–9: independent (Layers 1 and 5 have no counterpart, Layer 2 draws on Chapters 8 and 9, Layer 4 on 9 and 7; 2.2 before 3.1 is forced by the *Needs:* line of 3.1).

Research link: The targets are the Lévy–Itô decomposition as in Schilling (2016), Theorem 9.12, and Bretagnolle (1973, tr. Ouwehand), Theorem 3.12; §5.1 supplies the sum-of-jumps representation that StableHeightProcess §1.3 works around. Rests on the README's References and Consumers paragraph and the two texts read.

## Not verifiable

- The "Prior formalization" paragraph of Scope for google-deepmind/formal-papers and formal-papers-2024: the repositories were not opened. For slink/LeanLevy, `LevyJumpPath.lean` was read at the commit the description names and agrees with the README (annuli `1/(n + 1) ≤ |x| < 1`, a subsequence, large jumps `|x| ≥ 1`, `SigmaFinite ν`, `isLevyProcess_levyJumpPath`); its last part was not read.
- "No public Lean development proves the decomposition of a given Lévy process" (Scope): a claim about all public repositories; not checkable.

## Source issues

- none

## For the human reviewers

- Licence: the README (Scope, "Prior formalization") names three public Lean repositories with related statements (Apache-2.0, Apache-2.0, MIT) and the description says nothing is copied; `Suggested.lean` was compared with none of their files beyond the reading of `LevyJumpPath.lean` noted above.
