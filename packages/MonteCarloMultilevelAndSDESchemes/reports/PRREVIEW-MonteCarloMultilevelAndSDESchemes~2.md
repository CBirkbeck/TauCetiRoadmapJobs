# Review of MonteCarloMultilevelAndSDESchemes (pull request #3236 at 5d89572)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: the last Check of §3.3 says the remainder set of {v, (1,1)} lacks (0) and (1), and by the definition of §3.2 it contains both. All eight remarks of the previous review are repaired, and every theorem, including the 22 statements of `Suggested.lean`, survived the adversarial pass; none closes with one tactic. There are three small corrections and no format note. For the human reviewers: wording and arrangement could not be compared with four of the six sources, Kloeden–Platen (the largest share of locators) among them.

## R01 (P2) — The negative control of §3.3 says the remainder set of {v, (1,1)} does not contain (0) and (1); it contains both

The Check (README lines 352–354) reads "for it the remainder-set formula would not produce the terms (0) and (1) that carry the drift and the diffusion". A reader who tests the definition of §3.2 on this set gets the opposite, and learns the wrong reason why a hierarchical set is required.

By §3.2 the remainder set consists of the multi-indices outside the set whose tail lies in it. For A = {v, (1,1)} and m = 1 the tail of (0) and of (1) is v ∈ A, and neither is in A, so the remainder set is {(0), (1), (0,1,1), (1,1,1)}. I confirmed with `simp [remainderSet]` on a probe copy of the file that `[0]` and `[1]` belong to `remainderSet {[], [1, 1]}`. The remainder integrals I₍₀₎[f₍₀₎(·, X)] and I₍₁₎[f₍₁₎(·, X)] already sum to f(t, X t) − f(0, X 0), so what goes wrong is that the (1,1) term is counted on top of them. For X = W and f(t, x) = x²: the term of (1,1) is 2 I₍₁,₁₎[1] = W² − t, the remainder terms are t, W² − t, 0 and 0, and the formula gives 2W² − t, not W².

Smallest change: replace the clause by the true defect, for example "and for it the remainder-set formula fails: its remainder set {(0), (1), (0,1,1), (1,1,1)} already carries the whole increment in (0) and (1), so the (1,1) term is counted twice; for X = W and f(t, x) = x² the right side is 2W² − t."

## C01 — The examples with 4⁻ˡ h₀ and 2⁻ˡ h₀ in [G, §5.1] are on p. 288, not p. 287

In the Sources paragraph of §2.4 (line 239) the examples are placed "on p. 287". In the copy on the author's page §5.1 opens on its page 29 and the two examples stand on its page 30 (G lines 1386–1387); the article begins on p. 259, so these are pp. 287 and 288. The locator "p. 287" for the bound `V l ≤ 2 (…)` in the last Check of §2.4 is right (G lines 1378–1383). This assumes the copy's page breaks are the printed ones; I could not read the publisher's version.

## C02 — The first Check of §2.3 attributes an allocation to "[G, proof of Theorem 2.1]" that the source does not write down

The text I could read gives a sketch only (G lines 302–309): sample sizes proportional to 2^(−(β+γ)l/2), rounded up, with the squared bias and the variance each below ε²/2. The numbers of the Check depend on the constants chosen. They do reproduce (cost ratios from 19.56 to 60.95, mean square error below ε² in all twelve cases) with L the least level with 2^(−2αL) < ε²/2 and N l = ⌈2 ε⁻² √(V l / C l) Σₖ √(V k C k)⌉. Stating this allocation in the Check would let a reader recompute it.

## C03 — "Layer 5 uses only independent Gaussian increments" leaves out the supplier that §5.1 consumes

In "How to read the build" (line 48). The bullet "The equation" of §5.1 takes the second moment of geometric Brownian motion from StochasticCalculus §9.4, as the supplier contracts say. Add "and, for the exact solution in §5.1, StochasticCalculus §9.4".

## Questions for the author

- [G] Theorem 2.1: the copy on the author's page labels the complexity theorem "Theorem 1" (G line 259), on the pages you cite. Is "Theorem 2.1" the label in the printed article? I could not read the publisher's version.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `sampleVariance`, `integral_sampleVariance` | (1,2,6); R = 0, 1; R = 2 Bernoulli(½) | mean 3, Σ = 14, 14/2 = 7; junk 0; E s² = ¼, divisor R gives ⅛ | true | none |
| 1.2 `tendsto_sampleVariance_ae` | Rademacher; independent N(0, r+1) | R/(R−1)(1 − x̄²) → 1; mean of Z² ~ R/2 → ∞ | true | none |
| 1.3 studentized mean | s_R = 0; R = 0, 1 | junk only where s_R² < σ²/2, probability → 0 | true | none |
| 1.3 coverage | q < 0; q = 0; variance 0; q = 1.96 | N(∅) = 0; P(x̄ = μ) → N({0}) = 0; constant sequence covers with probability 1; 0.950004 | true | none |
| 2.1 mean and MSE | L = 0; N l = 0; deterministic D | Σ(m l − m(l−1)) = m L; N = 0 loses a mean term; variance ΣV l/N l | true | none |
| 2.2 allocation | V = (4,1), C = (1,4); equal N | S = 4, cost 16/ε², N = (8,2)/ε²; ΣV/N = ε²; equal: 25/ε² | true | none |
| 2.3 deterministic form | c₁ = 0; c₂, c₃ < 0; three triples, four ε | ceiling cost ~ ε^(−γ/α) ≤ regime iff α ≥ ½min(β,γ); ratios 19.56–60.95 | true | C02 |
| 2.3 negative control | α = ¼, β = γ = 1 | 2^(−L/2) < ε² forces 2^L > ε⁻⁴; ε⁻⁴/(ε⁻² log²ε) unbounded | true | none |
| 2.3 estimator form | bias l = m l − z | MSE = (m L − z)² + ΣV/N by 2.1 | true | none |
| 2.4 bias and second moments | c h < 0; φ = id, Sₗ = S + √(c hₗ) | ofReal = 0 forces S = Sₗ a.e., both sides 0; bound attained, K = 1 | true | none |
| 2.4 cost at order ½ | l ≥ 1; level 0 not in L²; c < 0 | V ≤ K²c(1+√2)²2⁻ˡ, 5.828 < 6; Mathlib variance 0; both sides 0 | true | C01 (page) |
| 3.1 predicate, existence, uniqueness | [], [0], [j+1]; raw filtration | g; t; Wʲ; adapted continuous version by left limits along rationals | true | none |
| 3.1 zero mean | [0,0]; [j+1,0]; [0,j+1], g = 1 | t²/2 ≠ 0 excluded; ∫E K ds = 0; E K_s² ≤ C²s² | true | none |
| 3.1 repeated index | Itô against Stratonovich; (1,2) | (W² − t)/2 against W²/2; E I₍₁,₂₎² = ∫ s ds = t²/2 | true | none |
| 3.2 operators, coefficients, sets | f = x, x²; a = x, b = 1; m = 1 | f₍₀,₁₎ = L⁰b = 0, reversed L¹a = 1; L⁰x² = 2ax + Σb²; 5-element remainder | true | none |
| 3.3 `itoTaylor_expansion` | A = {v}; X = W, f = x², A = {v,(0),(1)}; m = 0 | Itô's formula; W² = 0 + t + 0 + (W² − t); ODE Taylor step | true | none |
| 3.3 negative control | A = {v,(1,1)}, X = W, f = x² | remainder {(0),(1),(0,1,1),(1,1,1)}; formula gives 2W² − t | Check false | R01 |
| 3.3 `itoTaylor_milstein` | coefficients for f = x; m = 0 | a, bⱼ, bⱼ₁∂ₓbⱼ₂; inner j₁, outer j₂; set {v,(0)}, remainder {(0,0)} | true | none |
| 4.1 local error | g only C²; f = 0, g = σx | (1,1) difference: ∫∫ O(u) du ds = O(h³); step mean x₀, without −h: x₀(1 + ½σ²h) | true | none |
| 4.2 scalar strong order one | n = 0; h > T; g = 0 | error 0; only n = 0 admissible; Euler global error | true | none |
| 4.2 several noises (prose) | m = 1; commutative case | reduces to scalar target; Σ c I₍ⱼ₁,ⱼ₂₎ = Σ c ½(ΔWΔW − δh) for symmetric c | true | none |
| 4.3 Clark–Cameron | one step; N = 0; h = 0; left endpoint | h²/2 + h²/4 − 2·h²/4 = h²/4; 0; 0; h²/2 | true | none |
| 5.1 amplification, second moments | h = 0; σ = 0, θ = 0, 1; r = −8, σ = 3, θ = 0, h = ¼ | R = 1; (1+rh)², (1−rh)⁻²; 1 + 2.25 = 3.25 | true | C03 |
| 5.1 the equation (prose) | u₀ = 0 excluded | e^((2r+σ²)t) u₀² → 0 iff 2r + σ² < 0 for u₀ ≠ 0 | true | none |
| 5.2 stability and regimes | r = −8, σ = 3; θ = ½, r = 4, h = ½ | 7/64; R = 0.94, 1.0816, 0.5625, 0.3611; 3.25⁵ = 362.6; junk 0 < 1 | true | none |

Earlier findings, all repaired at this head: R01 (§4.2 now reads "with a and each bⱼ C², Lipschitz and with bounded second derivatives, and each bⱼ₁ ∂ₓbⱼ₂ Lipschitz"); R02 ("so for u₀ ≠ 0"); C01 (the route of §4.1 uses {v, (0), (1)}); C02 (the Caflisch locators are (2.13)–(2.15), p. 6 and (2.5), p. 4); C03 (no pointer to a missing file; the numbers are in the Checks); C04 (taken up in §2.2 and the docstring); N01, N02 (no TeX subscripts, no dated phrases).

- Source locators checked against the text: 10 in [G] (estimator p. 261, (1.1) p. 262 with the Lagrange multiplier, (2.1)–(2.3) p. 264, the theorem pp. 264–265, §5.1 p. 287 three times, the examples, §§5.2–5.3, §§2.7 and 3.5) and 4 in [C] ((2.5) p. 4, Theorem 2.1 with (2.9)–(2.11) p. 5, (2.13)–(2.15) p. 6 twice); one is off by a page (C01).
- Library declarations opened at the pin: `strong_law_ae` (Mathlib/Probability/StrongLaw.lean:787), `tendstoInDistribution_inv_sqrt_mul_sum_sub` (Mathlib/Probability/CentralLimitTheorem.lean:122), `IsBrownianReal` (Mathlib/Probability/BrownianMotion/Basic.lean:302), `TauCeti.integral_finiteMean_sub_sq` (TauCeti/Probability/Moments/SampleMean.lean:111); the ten `#check` pins elaborate. No sample variance, multilevel estimator, multiple Itô integral or Milstein scheme in Mathlib or Tau Ceti at the pins.
- Cross-roadmap citations resolved on main: 16 (StochasticCalculus Conventions, §§1.3, 3.2, 5.1, 6.4, 9.1, 9.4, 9.6; MathematicalStatisticsFoundations §§2.4, 5.2, 8.4, 8.5, 9.1; MathematicalStatisticsHigherOrderAndResampling §4.5; MarkovChainsAndRenewal §2.4; ImportanceSamplingAndVarianceReduction §1.2). The local copies are identical to StochasticCalculus's definitions, and the solution hypotheses match its `IsStrongSolution`, progressive measurability included.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`. No change outside the folder.
- Elaboration of `Suggested.lean`: `sorry` warnings only (22). One-tactic probe (`rfl`, `intros; rfl`, `intros; trivial`, `simp`, `intros; simp_all`, `infer_instance`) on a probe copy: none of the 22 theorems closes. Elaborated types compared with the README for all 42 declarations: `multilevelEstimator` and `milsteinScheme` drop only the unused `[MeasurableSpace Ω]`.
- Description read against the head: the counts (22 theorems, 12 owned definitions), the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d), the imports and the suppliers agree.

Overlap check: read ImportanceSamplingAndVarianceReduction, QuasiMonteCarloSparseGridsAndTractability, StochasticCalculus; the variance of the crude estimate is owned by ImportanceSamplingAndVarianceReduction §1.2 and cited here as its case of equal target and proposal; Euler–Maruyama and the solution notion are StochasticCalculus's (§§9.1, 9.6) and cited; QuasiMonteCarloSparseGridsAndTractability leaves crude and multilevel estimators to this roadmap; nothing else shared.

Source independence: 9 passages compared with 2 sources ([G], [C]), none shared; largest share KP, 24 of 66 locators; contents not compared with KP, whose text and section list could not be read; against [G] (12 locators) the layers are independent (§2.1 draws on pp. 261 and 264, §2.2 on p. 262 between them).

Research link: Layer 2 is the complexity theorem of Giles (2008, 2015), in the form of Cliffe–Giles–Scheichl–Teckentrup (2011), with the allocation and the Lipschitz-payoff parameters; Layers 3–4 are the Itô–Taylor calculus and Milstein order of Kloeden–Platen (1992), which Giles's Milstein multilevel method uses (G lines 294–296, 1728); rests on the README and [G].

## Not verifiable

- [KP] Kloeden–Platen (Springer 1992): no legal copy; all 24 locators unchecked, except that Theorem 10.3.5 is the Milstein strong-order theorem (G line 1728).
- [LPS] Lord–Powell–Shardlow (CUP 2014): no legal copy; all 16 locators unchecked, among them what Lemmas 8.46–8.47 and Theorem 8.32 assume.
- [AG] Asmussen–Glynn (Springer 2007): no legal copy; all 7 locators unchecked.
- [DKS] Dick–Kuo–Sloan, Acta Numerica 2013: not read; Theorem 2.1, p. 138 unchecked.
- [G] the printed theorem label and page breaks (the author's copy reads "Theorem 1" and is paged from 1).
- The simulation Checks (§§1.3, 3.1, 4.1, 4.2, 4.3, 5.2) were not rerun; the exact values beside them were recomputed.

Automatic checks set aside as false positives: the rule that a section comment in the Lean file must have a declaration under it flags the last section, which holds the ten `#check` pins of library declarations and is meant to hold nothing else.

## Source issues

- **Misprint** in G at §5.1, p. 287: the source says the step on level ℓ is h₀ times M to the power ℓ; it should be h₀ times M to the power −ℓ, as its own examples 4^(−ℓ) h₀ and 2^(−ℓ) h₀ on the next page show; affects nothing.

## For the human reviewers

- Not tested: Kloeden–Platen has the largest share of the locators (24 of 66) and its text and section list could not be read. The README's own locators pair §3.1, §3.2, §3.3 with KP §5.2, §§5.3–5.4, §5.5; §3.3 needs both others.
- Not tested: wording was not compared with Lord–Powell–Shardlow (16 locators), Asmussen–Glynn (7) or Dick–Kuo–Sloan (2).
- Licence: `Suggested.lean` shares five declaration names with github.com/bjbraams/lean-NASC at 8efdbf7 (NASC/MonteCarlo.lean, NASC/StochasticEquations.lean), the pull request author's own repository, which the README's "Prior formalization" section gives as Apache-2.0.
- Scope: numerical analysis of stochastic differential equations and Monte Carlo; the sources are refereed surveys and monographs. Six Checks report numerical experiments whose code is not in the folder.
