# Review of MultipleImportanceSampling (pull request #6263 at 845c555)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed (the fifteen theorems, all numerical Checks in exact arithmetic, the routes of 3.4, 4.1, 4.2 and 4.3 by hand) and every locator into Veach, Owen and He–Owen was read at its place; the sign condition the roadmap adds to Veach's Theorem 9.2 is needed, and the coefficient `c/m` of 3.5 and 3.6 is what Veach's argument gives. There are four small corrections and two format notes, none blocking. The locators into Kondapaneni et al. could not be read, and the standing of the sources (a thesis, a book draft, a preprint) is left to the human reviewers.

## C01 — 3.2 adds the sign condition to Veach's Theorem 9.5 without saying so

A reader who compares 3.2 with its source finds the hypothesis `μᵢ ≥ 0` in the roadmap and not in the theorem (Veach, p. 294, is stated for any unbiased estimator of the form (9.27)), and nothing in 3.2 says which is right. The roadmap is right: in the example of 1.2 (`f = (1, −1)`, `w = (1_a, 1_b)`, `n = (1, 1)`, `k = 1`, `J = 2`, `μ = 0`) the balance heuristic has variance `18/25`, while `J Var F_w + ((J − 1)/N) μ² = 2 · 2/9 + 0 = 4/9`. The printed theorem inherits the gap from Theorem 9.2, which its proof applies (p. 295).

One sentence in 3.2 would do, in the manner of the bullet of 3.1: the sign condition is not in the printed Theorem 9.5 and is needed, with the value above as a Check.

## C02 — The measurability hypotheses of 2.3, 3.3, 4.1 and 4.3 differ between the README and the Lean file

The README's 3.3 names no measurability hypothesis on `f` or on the weights, while `variance_oneSampleEstimator_balanceHeuristic_le` assumes both a.e. strongly measurable (`hf`, `hwm`). In the other direction, 2.3, 4.1 and 4.3 say "measurable `f`" where `integral_sq_div_sum_le`, `exists_techniqueMatrix_mulVec_eq` and `variance_mixtureEstimator_le` take `AEStronglyMeasurable f ν`. No statement is false either way; the prose and the formal statement simply cannot be matched hypothesis for hypothesis.

Writing "`f` (and every `wᵢ`) almost everywhere strongly measurable" in those four items, as 1.2 already does, makes them agree.

## C03 — The convention that `Var` is `0` off `L²` holds only for a.e. strongly measurable functions

The Conventions say (line 62) that Mathlib's variance "is `0` for a function that is not square integrable". Mathlib proves this as `ProbabilityTheory.variance_of_not_memLp` in `Mathlib/Probability/Moments/Variance.lean`, under the hypothesis `AEStronglyMeasurable X μ`; for a function that is not a.e. measurable the variance is the real part of a lower integral and need not vanish. No theorem of the roadmap depends on the difference, since each carries hypotheses that put the estimators in `L²`.

Adding "a.e. strongly measurable" to that sentence makes it exact.

## C04 — The reference list places Veach's (9.16) and (9.27) in §9.2

The entry for Veach in the References lists "(9.4), (9.12)–(9.16), (9.27)" under "§9.2, pp. 259–276". Equation (9.16) is on p. 288 and (9.27) on p. 294, both in Appendix 9.A; the locators in 1.1 and 1.2 give those pages correctly, so the list contradicts the text it summarises. Moving the two equation numbers to the Appendix 9.A half of the entry repairs it.

## N01 — Two lines of `Suggested.lean` exceed 100 characters

Lines 54 (the signature of `integral_misEstimator`) and 180 (in the docstring of `variance_oneSampleEstimator_balanceHeuristic_le`).

## N02 — The needs lines of 3.3 and 4.3 omit the change of variables their routes use

Both routes compute the mean and second moment of a function of a sample from an integral against `ν`, which is `HasLaw.integral_comp` with `integral_withDensity_eq_integral_toReal_smul` (as listed in 1.1); 4.3 lists only the two variance lemmas and 3.3 only `variance_eq_sub` and `Measure.map`.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 unbiasedness | Check (W2 fails); `nᵢ = 0`; `ι` empty; `P = 0` | `F_w = 1`, `μ = 2`; `nᵢ = 0` gives term `0` and `μᵢ = 0`; empty `ι` forces `f = 0` a.e. | true as stated | none |
| 1.2 variance | `{a,b}`, `f=(1,−1)`, `p=(.9,.1),(.1,.9)`, indicators | each technique `10/9 − 1 = 1/9`; total `2/9` on both sides | true | none |
| 1.3 library estimator | `p = 1_a`, `f = 1`; `p < 0` somewhere | `ν.rnDeriv q = 1/p` `q`-a.e.; both estimators `1`, `∫ f = 2`; `q{p ≤ 0} = 0` | true | none |
| 2.1 power-two inequality | `J = 0, 1`; `q = (3,1,1,1)`; general `(1+√J,1,…)` | `0 ≤ 0`; `q⁴ = q⁴`; `180 ≤ 216`; ratio `(3+√J)/4` | true | none |
| 2.2 cutoff inequality | `q=(1,2/5,2/5)`, `t=1/2`; `t=−1`; `t>1`; `J=0` | `1 ≤ 10/9`; `1/2 > 0`; `t>1` keeps only `q = 0`, left side `0`; `0 ≤ 0` | true for `t ≥ 0` | none |
| 2.3 second-moment term | `q=(2,1)`: maximum and balance weights | `1/2` and `1/3 = 1/∑q`; identity `∑w²/q − 1/Q = ∑(w − q/Q)²/q` expanded | true | none |
| 3.1 Veach's bound | Check 1 (signed `f`); Check 2 (signed `w`); `ι` empty | `18/25 > 2/9`; `Var F_w = 0`, `Var F̂ = 327668/87025 > 2`; empty: `0 ≤ 0` | true with `μᵢ ≥ 0`; false without | none |
| 3.2 equal allocation | `n=(2,0)`, `w=(1,0)`, `f=1`; no sign condition; `k = 0` | `Var F_w = 32/9`, `Var F̂ = 0`; without sign `18/25 > 4/9`; `k=0`: `0 ≤ 0` | true with `μᵢ ≥ 0` | C01 |
| 3.3 one-sample model | `c=(1/2,1/2)`, `f=1`, indicators | balance estimator constant `2`; indicators: mean `2`, second moment `40/9`, variance `4/9` | true | C02 |
| 3.4 comparison principle | `c < 1` with `f ≠ 0`; `f = 0` a.e.; `q=(2,1)` maximum | `c ≥ 1` forced by `1/S ≤ ∑w'²/q`; both sides `0`; `1/2 ≤ 2/3` | true | none |
| 3.5 power heuristic | `J = 1`; weights `q²/∑q²` | `∑w'²/q = ∑q³/(∑q²)²`; `c = 1` reduces to 3.1 | true with `c/m` | none |
| 3.6 cutoff heuristic | `t = −1`, `f = 1_a`; `t > 1`; `t = 0, 1` | left `9/50`, right `−1/2`; `t>1` weights all `0`, W1 fails; `t=0` balance | true for `0 ≤ t ≤ 1` | none |
| 4.1 technique matrix | `p₁ = p₂`, `n = (1,1)` | `aᵢₖ = 1/2`, `bᵢ = μ/2`; kernel vectors orthogonal to `b` by `∫(∑γp)²/S = 0` | true | C02 |
| 4.2 optimal weights | one technique; `f = 6p₂ − 4p₁` | `β = μ`; `β = (−4, 6)`, `g = 0`, `F° = 2`; cross term `∫(g/S)∑nᵢpᵢDᵢ = 0` | true | none |
| 4.3 mixture bound | `p_{i₀} = f/μ`; `N = 0`; parse of the Lean body | `σ² = 0`; `0 ≤ 0`; body is `N⁻¹·∑ⱼ(g/q_c)(Xⱼ) + ∑β` (closed by `rfl`) | true | C02 |

- Source locators read at their place: 16 in Veach (all pages and numbers agree), 3 in Owen, 3 in He–Owen; 5 in Kondapaneni et al. not read.
- Library declarations opened at the pins: 12 Mathlib (all in the files the contracts name), 4 Tau Ceti (`isWeight`, `isEstimator`, `integral_isEstimator`, `variance_isEstimator` in `TauCeti/Probability/ImportanceSampling/Basic.lean`).
- Cross-roadmap citations resolved: 2 (ImportanceSamplingAndVarianceReduction §1.4 and §3.2 on main, both named in Scope only).
- Elaboration: `Suggested.lean` elaborates with 15 `sorry` warnings and nothing else; elaborated types of the 27 declarations compared with the README, no binder lost.
- One-tactic probes (`rfl`, `simp`, `infer_instance`, `positivity`, `exact?`, `simp` with the definitions unfolded) close none of the 15 theorems.
- Dependency check: `depcheck: 25 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head.
- Numerical Checks recomputed in exact rational arithmetic: 1.2, 3.1 (both), 3.2, 3.6, and the failure of the printed Theorem 9.5.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership | ImportanceSamplingAndVarianceReduction §1.4 | yes, on main | yes (defensive mixtures) | boundary only; no needs line cites another roadmap |
| Scope and ownership | ImportanceSamplingAndVarianceReduction §3.2 | yes, on main | yes (estimated coefficient) | boundary only |

Downstream use: Veach's bound (3.1, from the Summary), 9 clauses: estimator → `misEstimator` (1.1); balance heuristic → `balanceHeuristic` (3.1); admissibility → `IsAdmissibleWeighting` (1.1); laws → Mathlib `HasLaw` with `samplingLaw`; pairwise independence → Mathlib `IndepFun`; variance → Mathlib `variance`; integrability of `(wᵢf)²/pᵢ` → hypothesis; sign condition → hypothesis; `m`, `N` → binders. Stated in `Suggested.lean` and elaborates.

Downstream use: optimal weights (4.2, from the Summary), 5 clauses: `A`, `b` → `techniqueMatrix`, `contributionVector` (4.1); `Aβ = b` → Mathlib `Matrix.mulVec`; `F°` → `misEstimator` on `f − ∑βₖpₖ` with `balanceHeuristic`; competitor → 1.2 setting; every `nᵢ ≥ 1` → hypothesis. Stated and elaborates.

Downstream use: mixture bound (4.3, from the Summary), 5 clauses: estimator → `mixtureEstimator`; mixture law → `samplingLaw ν q_c` with `HasLaw`; component a probability density → `IsProbabilityMeasure (samplingLaw ν (p i₀))`; support and `f²/p_{i₀} ∈ L¹` → hypotheses; `β = μ e_{i₀}` → Mathlib `Pi.single`. Stated and elaborates.

Overlap check: read ImportanceSamplingAndVarianceReduction (main; its scope excludes multiple importance sampling, the balance heuristic and the Owen–Zhou estimator) and MonteCarloMultilevelAndSDESchemes (main; hands variance reduction to the former); searched every open head and main for the balance heuristic, multiple importance sampling, Veach, Owen–Zhou and Kondapaneni, with hits only in the scope sentence of ImportanceSamplingAndVarianceReduction; nothing shared. The scopes of the other listed roadmaps were searched for these objects, not read in full.

Source independence: 13 passages compared with 3 sources (Veach, Owen, He–Owen), none shared; largest share Veach, about 16 of 27 locators; contents compared with Veach §9.2 and Appendix 9.A: independent (the layers separate estimators, pointwise inequalities and variance comparisons, and Layer 3 orders Theorems 9.2, 9.5, 9.4, 9.3). Kondapaneni et al. could not be read.

Research link: Layer 3 is the variance theory of Veach (1997) for multiple importance sampling; Layer 4 states the optimal weights of Kondapaneni et al. (2019) and the mixture bound of Owen and Zhou (2000) as given by He and Owen (2014). Rests on the README's references and on the three texts read.

## Not verifiable

- Kondapaneni et al. 2019, §4.2 (cited in 3.1), Appendix C (4.1), Theorem 5.2 with (13) and Appendix B (4.2): the publisher's page is closed and the author copy's address could not be confirmed as an author's page by the sources service; the statements of 4.1 and 4.2 were checked through the README's own routes instead.
- Owen and Zhou 2000: not read (the README cites it through Owen and He–Owen, which were read).
- The claim that no Lean formalisation of the subject exists: only the pinned libraries, main and the open roadmap heads were searched.

## Source issues

- **Error** in Veach1997 at Theorem 9.2, p. 264: the source says the bound holds against any unbiased estimator of the form (9.4); it should assume every `μᵢ = ∫ wᵢ f` nonnegative, as the proof on p. 289 uses (otherwise `18/25 > 2/9`); affects a stated result.
- **Error** in Veach1997 at Theorem 9.5, p. 294: the source says the equal-allocation bound holds against any unbiased estimator of the form (9.27); it should assume every `μᵢ ≥ 0`, since the proof applies Theorem 9.2 (otherwise `18/25 > 4/9`); affects a stated result.
- **Gap** in Veach1997 at Theorem 9.3, p. 274, proof p. 290: the source says the pointwise bound with constant `c` suffices for the coefficient `1/min nᵢ − 1/N`; the argument of Theorem 9.2 gives `c/min nᵢ − 1/N`; affects the proof.
- **Error** in OwenMC9 at Theorem 9.8, p. 32: the source says the bound holds for every partition of unity and any integrand; it should assume every `∫ ωⱼ f p ≥ 0` (a sign-changing integrand with indicator weights gives `18/25 > 2/9`); affects a stated result.
- **Error** in HeOwen2014 at (12), p. 9: the source says the bound holds for every real-valued partition of unity of its Definition 2; it should assume every `∫ ωⱼ f p ≥ 0`; affects a stated result.

## For the human reviewers

- Scope: the main source (16 of about 27 locators) is a PhD thesis (Veach 1997); Owen's chapter is an unpublished book draft and He–Owen an arXiv preprint. Refereed sources cited: Kondapaneni et al. (ACM TOG 2019), Owen–Zhou (JASA 2000, not read).
- Licence: Owen's chapter carries the notice that it is not to be distributed or posted without the author's permission (foot of each page); the roadmap cites it by locator and no passage was found shared.
- Licence: the author copy of Kondapaneni et al. at the address the README gives could not be classified by the sources service, so its locators are unchecked.
