# Review of MarkovRandomFieldsAndAutoModels (pull request #3228 at fbfc754)

**Verdict:** needs changes

**Summary.** Changes are needed, and the change is one number. This incremental re-review of the 143 lines changed since `3c088ad` finds every point of the previous review repaired and every rewritten Check correct on recomputation, but the repair of the Check in 2.1 left a Check of 2.2 quoting the old value `V_{12}(1,1) = −2.288` for a law whose value is now `log (2/3) = −0.405`. There is one format note and no small correction. The source locators remain unverified (no source could be read legally), which is left to the human reviewers.

## R01 (P2) — The negative control of 2.2 gives `V_{12}(1,1) = −2.288` for "the law of 2.1's Check"; for that law the value is `log (2/3) = −0.405465`

A reader who follows the cross-reference from the Check of 2.2 (README line 363–365: "the law of 2.1's Check, with `V_{12}(1,1) = −2.288`, is not") to the Check of 2.1 finds a different number, and cannot tell which of the two is wrong. The Check of 2.1 now fixes the law `π(0,0) = 0.1`, `π(0,1) = 0.2`, `π(1,0) = 0.3`, `π(1,1) = 0.4` and states `V_{12}(1,1) = log (2/3) = −0.405465` (line 316–320). I recomputed it: `V_{12}(1,1) = log [π(1,1) π(0,0) / (π(1,0) π(0,1))] = log (0.04/0.06) = log (2/3)`. The value `−2.288` belonged to the unspecified random law of the earlier text. The conclusion of the Check is unaffected: `V_{12} ≠ 0`, so the law is not a product law and not a Markov random field for two non-adjacent sites.

The smallest change: in the Check of 2.2 write `V_{12}(1,1) = log (2/3)` in place of `V_{12}(1,1) = −2.288`.

## N01 — "Downstream consumers" speaks of "the open pull requests"

The first sentence of that section (line 748) says that no roadmap "on main or among the open pull requests" consumes this one, which dates the text. "No other roadmap consumes this one" says the same without it.

## Previous findings

- R01 — repaired: "the variant of the normalization asking `V_A(a) = 0` for every `A` fails at `A = ∅` whenever `π(a) ≠ 1`; the normalization as stated is vacuous at `A = ∅`"; `A.Nonempty` is gone from both Lean statements. The repair left the stale value of this report's R01.
- R02 — repaired: "for a positive target, a sweep that visits every site and a random scan with positive site probabilities both converge in total variation uniformly in the initial state".
- C01 — repaired: "the hypothesis on the intermediate configurations is needed (second Check)".
- C02 — repaired: "HiddenMarkovModels 6.1 states the one-step contraction of the `ℓ¹` distance under a minorization for mass functions on countable spaces; Doeblin's bound of 6.4 is its `N`-step variant", and the route of 6.4 names it.
- N01 — repaired: the Check of 1.2 is an explicit law `p ∝ f(x₁, x₂) g(x₂, x₃)` with total weight `18`, with both sides evaluated and a perturbation that breaks both.
- Question on measurability in 2.3 and 5.1 — answered: 5.1 and `setConditional_eq_prod_of_isIndepSet` now assume `Measurable π`; the route of 2.3 says the constant comes out of the lower integral of any function, which is `lintegral_const_mul'` at the pin.
- Checks computed from unstated random data (1.4, 2.1, 4.1, 4.3, 5.2) — replaced by explicit instances, all recomputed below.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 `canonicalPotential_spec` (third conjunct without `A.Nonempty`) | `A = ∅`; `S = ∅`; two binary sites | `A = ∅`: hypothesis `∃ i ∈ ∅` false, vacuous; `V_∅ = log π(a)` unconstrained; `V_{12}(0,1) = log .2 − log .2 − log .1 + log .1 = 0` | true; equivalent to the earlier form | none |
| 2.1 `eq_canonicalPotential` (`hnorm` without `A.Nonempty`) | `S = ∅`; `V_∅` shifted by a constant | `S = ∅`: `hsum` gives `V_∅ = log π(a)`; a shift of `V_∅` violates `hsum` | true; hypothesis equivalent to the earlier one | none |
| 2.1 Check (explicit law `.1, .2, .3, .4`) | all four points | `V_∅ = log .1`, `V_1(1) = log 3`, `V_2(1) = log 2`, `V_{12}(1,1) = log (2/3) = −0.405465`; conditional ratios `2` and `3` | true | none |
| 2.2 negative control (cites 2.1's Check) | the law of 2.1's Check | README: `−2.288`; computed: `log (2/3) = −0.405` | value stale, conclusion true | R01 |
| 1.2 Check (explicit `f`, `g`; perturbation) | all 3 sites × 8 configurations, exact rationals | weight `8 + 10 = 18`; margin identity: 0 failures of 24, definition holds; perturbed: weight `26`, `(2/5, 3/5)`, `(1/7, 6/7)`, `6/169` vs `15/676`, definition fails | true | none |
| 1.4 Check (`p(a,b) = (3a+b+1)/21`) | `x = (1,2)`, `y = (0,0)` | masses sum `6 + 15 = 21`; `π(x)/π(y) = 6`; factors `4/1` and `6/4 = 3/2`, product `6` | true | none |
| 2.3 route (constant out of the block integral) | non-measurable integrand; constant `0`, `∞` | `lintegral_const_mul'` needs only `r ≠ ∞`, any `f` (`Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean` line 420); factor is positive finite since `π > 0` | route sound | none |
| 4.1 Check (path precision) | `Q = [[2,−1,0],[−1,2,−1],[0,−1,2]]` | `Q⁻¹ = [[3,2,1],[2,4,2],[1,2,3]]/4`; `C = N/2`; conditional mean `−Q₁₂x₂/Q₁₁ = 1/2`, variance `1/Q₁₁ = 1/2` | true | none |
| 4.3 Check (explicit `B`, `λ`) | `b₁₂ = 1/2, b₂₃ = 1/4, b₃₁ = 1/2`, `λ = (1, 2, 1/2)` | `det (I−B) = 15/16`; diagonal `3/2, 3/4, 65/32`; off-diagonal `Q₁₂ = −1/2, Q₁₃ = −1, Q₂₃ = −1/8`; `C` as printed; `Q₁₃` from `k = 3` term only | true | none |
| 5.1 `setConditional_eq_prod_of_isIndepSet` with `Measurable π` | `C = ∅`; elaborated type | `C = ∅`: block normalizer `π(x)`, ratio `1`, empty product `1`; `Measurable π →` present in the elaborated type | true; README and Lean agree | none |
| 5.2 Check (4-cycle, `x = (1,2,0,−1)`) | by hand | `Wx = (1,1,1,1)`, `⟨x,Wx⟩ = 2`, `⟨Wx,Wx⟩ = 4`, `⟨x,x⟩ = 6`; `b̂ = 1/2`, `k̂ = 5/4`; misprinted form `(6 − 4/2)/4 = 1`; `x` not a multiple of `Wx` | true | none |
| Summary, Gibbs bullet vs 6.4 | uniform on `{00, 11}` | not positive, so excluded by the new clause; hypotheses now those of the two convergence theorems | agrees with 6.4 | none |

The rows for the untouched statements stand as in the previous review, of `3c088ad`.

- Source locators checked against the text: 0; the change adds no locator, and the sources were found unreadable at the previous review and not asked for again.
- Library declarations opened at the pin: 1 (`lintegral_const_mul'`, `Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean` line 420).
- Cross-roadmap citations resolved on main: 1 new (HiddenMarkovModels 6.1, "Contraction under minorization", `tsum_abs_bind_sub_le`); the relative link resolves.
- Elaboration of `TauCetiRoadmap/MarkovRandomFieldsAndAutoModels/Suggested.lean` at the pins: 37 `sorry` warnings, no error, no other warning. `#check @name` on the three changed theorems: types as in the README (table above).
- Automatic checks: all pass at this head. Dependency check output: `depcheck: 47 roadmaps, 415 edges, 0 problem(s)`.
- Nothing changed outside the roadmap folder.
- Pull-request text: title and description still describe the head (a new roadmap, 37 `sorry`, the suppliers on main, no open supplier); the change added no supplier and removed no section or declaration.
- Padding probes: not repeated; the two statements whose hypothesis changed are logically equivalent to the ones probed before, and the third gained a hypothesis.

Overlap check: read FiniteGibbsPointProcesses, SecondOrderRandomFields, GlauberDynamicsOfTheIsingModel, RestrictedBoltzmannMachines, SimulatedAnnealing (open), GraphicalModelsAndConditionalIndependence, MarkovChainMixing, GibbsMeasuresAndTheIsingModel (main), as in the previous review, the change touching none of the shared objects; the finite Hammersley–Clifford theorem and Moussouris' law: GraphicalModelsAndConditionalIndependence (cited); the Glauber kernel and the distances `d`, `d̄`: MarkovChainMixing (cited); contraction under a minorization: HiddenMarkovModels 6.1 on main (now cited); nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources (none of the eight could be read legally); largest share Gaetan–Guyon, 23 of 80 locators, then Besag 21 and van Lieshout 16; contents not compared with any source; the change adds, removes or reorders no layer.

Research link: Layers 1–3 and 5 state the conditional-specification theory of Besag (1974): Brook's lemma, the Hammersley–Clifford theorem, auto-models and coding; Layer 4 the Gaussian autoregressions of Rue–Held (2005); Layer 6 the Gibbs sampler of Winkler (2003). Rests on the README's references only; no source text was read.

## Not verifiable

- The source locators in the changed passages of 2.1 and 5.1 (van Lieshout, Besag, Gaetan–Guyon, Cressie): unchanged by the diff; the texts resolved only to paywalled pages at the previous review and were not requested again.
- The four source slips the README reports (Rue–Held and the Handbook on Brook's lemma; Gaetan–Guyon pp. 37, 69, 193): the sources were not read.
- "which numerical maximization reproduces" in the Check of 5.2: the closed form was verified, no numerical maximization was run.

## Source issues

- none

## For the human reviewers

- **Not tested.** Gaetan–Guyon (2010) has the largest share of locators (23 of 80), then Besag (1974) with 21; neither text nor table of contents could be read, so wording and arrangement were not checked against them.
- **Licence.** `Suggested.lean` shares declaration names (`brook_factorization`, `exists_autoModel`, `isMarkovRandomField_iff_factorization`, and others) with lean-MSSS, `MSSS/Lattice/MarkovField.lean`, commit 6826ba2, which README "Prior formalization" names as Apache-2.0 and by the roadmap's author; I did not open that repository.
