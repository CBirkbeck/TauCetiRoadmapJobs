# Review of ReinforcementLearningConvergence (pull request #3016 at 0f9665f)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or proof route was found false; every theorem was recomputed at degenerate parameters, every cited library declaration was opened at the pins, and the three remarks of the previous review are repaired. There are no small corrections and one format note, not blocking. The locators into the published article of Singh–Jaakkola–Littman–Szepesvári could again be checked only against the 1998 preprint, whose numbering differs; that is left to the human reviewers.

## N01 — The contract with PolicyGradientMethods does not say that its weight-table objects are Tau Ceti's

4.2 applies PolicyGradientMethods 3.1 (`softmaxGrad`) and 3.2 (`lojasiewicz_softmax`) to `TauCeti.MDP.objective` and `TauCeti.MDP.visitation`, while that roadmap's Lean file states both for its own `MDP`, `objective` and `visitation`. The bodies agree (the structure field by field, the objective up to unfolding `dotProduct`), so nothing is wrong; one clause under "From TauCetiRoadmap.PolicyGradientMethods" saying so would spare an implementer the comparison.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 contraction, `weightedSq_tdOperator_sub_le` | three-state chain, 9 pairs `(γ, λ)`, 125 vectors; uniform weights, `v = e_1`; one state | `dP = (8/15, 1/5, 4/15)`; LHS ≤ `κ²`·RHS in all; `κ(9/10, 1/2) = 9/11`; uniform: `5/12 > 1/3`; one state: equality | holds; stationarity needed | none |
| 1.1 `projectedBellman` | `λ = 1`; `γ = 0`; `k = 0`; `S` empty; algebra of the factor | `κ = 0`, bound is Pythagoras; `k = 0`: `(1−κ²)‖V‖² ≤ ‖V‖²`; `1−κ² = (1−γ)(1+γ−2λγ)/(1−γλ)²` | holds | none |
| 1.1 identity of the Conventions | algebra | `N_λ(1−γP) = 1 − γ(1−λ)N_λP`; `b_λ − A_λθ = ΦᵀD(T_λΦθ − Φθ)` | holds | none |
| 1.2 `tdMatrix_quadratic_ge` | three-state chain, full-rank and rank-deficient `Φ`, `x ∈ {−3..3}²`, 9 pairs `(γ, λ)`; `k = 0` | `xᵀA_λx ≥ (1−κ)‖Φx‖²_D` in all 882 cases; `k = 0`: spectrum empty, stability vacuous | holds | none |
| 1.2 off-policy Check | rows `(1/20, 19/20)`, `φ = (1, 2)`, `γ = 9/10` | `Pφ = 39/20`; `A_q = −53/400`; stationary `1711/4000`; `1521/400 > 5/2` | Check true | none |
| 2.1 `linearTD0_ae_tendsto` | recursion re-derived; three negative controls | coefficient `2α²B⁴(1+γ)²`; `−2α(1−γ)‖Φe‖²_D`; `A₀ = diag(0, 1−γ)` singular for `d = (0,1)` | holds; controls true | none |
| 2.2 `linearTD0_average_weightedSq_le` | README example `T = 256`; `γ = 0`, `T = 64`; rows `(0,1),(1/2,1/2)`, `γ = 3/4`, `T = 1024` (exact moments) | `A₀ = ((3/10,2/15),(2/15,4/15))`, `θ⋆ = (8/7,−11/7)`, `σ² = 32/49`; means `0.2189 ≤ 0.6173`, `0.3075 ≤ 0.6738`, `0.2144 ≤ 0.9236` | holds; one-step inequality at every step | none |
| 2.2 `linearTD0_integral_sq_tendsto` | threshold; `B = 0` | `2α²B²(1+γ)² ≤ α(1−γ)` iff `α ≤ (1−γ)/(2B²(1+γ)²)`; `u_{t+1}−ε ≤ (1−cα)(u_t−ε)` | holds | none |
| 2.3 CLT | sign of the supplier's form; tabular `γ = 0`; `α = c/(t+1)`; summable steps | `ξ_t = (A_t−A₀)e_t − ζ_t`; covariance `diag(Var/d s)`; ratio `→ 1/c ≠ 0`; summable `α` gives `α_t → positive limit` | holds | none |
| 3.1 `ae_frequently_eq_of_explore` | index of `π.next n`; absorbing chain; `c = 0`; uniform policy | `next n` acts at time `n+1` on `(history ≤ n, state)`; `j`-th visit gets `≥ c/j`; state `0` visited once | holds; controls true | none |
| 3.1 Q-learning consequence | hypotheses of MarkovDecisionProcesses 6.3 one by one | `α ∈ [0,1]`; `Σα² ≤ π²/6`; `{α ≠ 0} = {ω t = (s,a)}`; `C = rewardBound²` | applies | none |
| 4.1 `lipschitzSmoothWith_objective_softmax` | `V''` expansion; logistic bandit; `A` empty; Mei (248) | `8γ²+10γ(1−γ)+3(1−γ)² = γ²+4γ+3 ≤ 8`; `2·√3/18 = 1/(3√3)`; source has the same four terms | holds | none |
| 4.2 `objective_sub_le_softmaxAscent` | constants; `γ = 0`, one state; Mei's indexing | `κ = ηc_t²(1−γ)²/(2|S|‖·‖²) ≤ (1−γ)⁵/16`; `1/κ = 16|S|‖·‖²/(c_t²(1−γ)⁵)`; bandit `16/(c_t² t)`; `δ_{t−1} ≤ 1/(κt)` | holds; agrees with Mei (334) | none |
| Copied definitions (7) | text comparison with the owners on main | `IsPositivelyStable`, `averagedIterate`, `LipschitzSmoothWith`, `gradientStep`, `gradientDescent`, `softmax`, `detPolicy`: bodies identical | verbatim | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | StochasticApproximationAveraging 1.1 (`IsPositivelyStable`) | yes, on main | yes | definition only |
| 2.3 | StochasticApproximationAveraging 1.1 (`IsAdmissibleStepSize`, decreasing clause) | yes, on main | yes | second disjunct: positive, `→ 0`, `(γ_t − γ_{t+1})/γ_t = o(γ_t)` |
| 2.3 | StochasticApproximationAveraging 2.1 (`tendstoInMeasure_sqrt_smul_averagedIterate_sub_add`) | yes, on main | yes | hypotheses listed in the contract match the declaration; sign `+A⁻¹ t^(−1/2) Σ ξ` |
| 3.1 (consequence) | MarkovDecisionProcesses 6.3 (`qLearning_ae_tendsto`) | yes, on main | yes | step sizes random and adapted there, as used |
| 4.1 | PolicyGradientMethods 3.1 (`softmax`, `fderiv_objective_softmax`) | yes, on main | yes | differentiability at every `θ` |
| 4.1 | FirstOrderOptimization, Conventions (`LipschitzSmoothWith`) | yes, on main | yes | two-sided remainder, `K/2` |
| 4.2 | FirstOrderOptimization 1.1 (sufficient decrease) | yes, on main | yes | for every `η` |
| 4.2 | FirstOrderOptimization Layer 2 (`gradientStep`, `gradientDescent`) | yes, on main | yes | definitions |
| 4.2 | PolicyGradientMethods 3.1 (`softmaxGrad`) | yes, on main | yes | see N01 |
| 4.2 | PolicyGradientMethods 3.2 (`detPolicy`, `lojasiewicz_softmax`) | yes, on main | yes | `[Nonempty S]`, `μ, ρ ≥ 0`, constant `C`; see N01 |

- Earlier remarks: C01 repaired ("step (4) of the route, with `κ` formed with their `c`, gives `δ_{t−1} ≤ 1/(κ t)`", with the line `1/δ_0 ≥ κ` added); C02 repaired ("a second-moment bound deduced from the first-moment bound of their Lemma 5"); N01 repaired (no pull-request number left).
- Source locators checked against the text: 14 in Tsitsiklis–Van Roy (pp. 679–686), 9 in Bhandari–Russo–Singal v1, 13 in Mei et al. v3, all at the stated place; the 6 into Singh et al. are under "Not verifiable".
- Library declarations opened at the pins: 40 (every name under "From Mathlib" and "From Tau Ceti"); all exist in the files named, with the hypotheses the contracts list.
- Cross-roadmap citations resolved: 10 in the table above, plus MarkovDecisionProcesses 1.2, 6.2, 6.4, StochasticApproximationAveraging 1.2, 3.1 and its scope remark, StatisticalLearningTheory "Beyond this roadmap"; all on main.
- Dependency check: `depcheck: 29 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line. All automatic checks pass; nothing outside the folder changes.
- Elaboration of `Suggested.lean`: 10 `sorry` warnings and nothing else. `#check`-level reading of the 24 elaborated types against the README: no hypothesis lost (the binders dropped on three definitions are instances their types do not use).
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on the 10 theorems: none closes. Headline theorems (1.1 ×2, 1.2, 2.1, 2.2 ×2, 2.3, 3.1, 4.1, 4.2): all stated.
- Pull-request text against the head: counts (10 theorems, 14 definitions, 7 copied), imports and the four suppliers agree.

Downstream use: projected Bellman equation (1.1), 6 clauses: stochastic `P` → hypotheses `hP`, `hP1`; stationary `d > 0` → `hd`, `hdP` (Conventions: Tau Ceti `existsUnique_invariant_probability`); `A_λ`, `b_λ` → `tdMatrix`, `tdVector`; `V` → `Ring.inverse (1 − γP) *ᵥ r` (Tau Ceti `coe_value_eq_policyValue`); norm → `weightedSq`; factor → explicit.
Downstream use: central limit theorem for averaged TD(0) (2.3), 6 clauses: sample → `IsIIDTransitionSample`; iterates → `linearTD0`; average → `averagedIterate`; steps → three explicit hypotheses; `Σ⋆` → `TauCeti.covMatrix`; limit → Mathlib `multivariateGaussian`, `TendstoInDistribution`.
Downstream use: rate of softmax policy gradient (4.2), 6 clauses: MDP and values → `TauCeti.MDP`, `objective`, `policyQ`, `policyValue`, `visitation`; policy class → `softmax`; comparison policy → `detPolicy d` with the greedy hypothesis; iterates → `gradientDescent`; `c_t` → `Finset.inf'` over `range t`; `t ≥ 1` → `ht`.

Overlap check: read MarkovDecisionProcesses, PolicyGradientMethods, StochasticApproximationAveraging, ZeroSumStochasticGames, MartingaleCentralLimitTheorem, StatisticalLearningTheory; nothing shared (PolicyGradientMethods leaves the softmax gradient-ascent rate out of scope, StochasticApproximationAveraging leaves multiplicative noise out, MarkovDecisionProcesses leaves function approximation out, StatisticalLearningTheory lists linear temporal differences only under "Beyond this roadmap"). The pinned Tau Ceti has none of the ten targets.

Source independence: 9 passages compared with 4 sources, none shared; largest share Tsitsiklis–Van Roy, about 14 of about 42 locators; contents compared with Tsitsiklis–Van Roy (Sections I–XI): independent. The published text of Singh et al. could not be read; the comparison used its preprint.

Research link: Layers 1–2 state and sharpen results of Tsitsiklis–Van Roy 1997 and Bhandari–Russo–Singal 2018 on linear temporal-difference learning; Layer 3 the exploration lemma of Singh–Jaakkola–Littman–Szepesvári 2000; Layer 4 Lemma 7 and Theorem 4 of Mei–Xiao–Szepesvári–Schuurmans 2020. Rests on the README's citations and the texts read.

## Not verifiable

- 3.1, the locators "Appendix B, Lemmas 3 and 4, pp. 302–303; B.1–B.2, pp. 303–304; p. 290" of Singh–Jaakkola–Littman–Szepesvári: the published article is paywalled; the copy read is the 1998 preprint on a coauthor's page, which supports the content (communicating MDPs, the `c/i` bound per visit, `ε`-greedy and Boltzmann exploration) as Appendix A, with another numbering.
- 1.1, the formula of footnote 1 of Tsitsiklis–Van Roy: the text extraction keeps only glyph codes there; the footnote's place (p. 679) and its attribution are confirmed, and the formula's equality with `(1 − κ_λ²)^(−1/2)` was checked by algebra against the README's transcription.
- Polyak–Juditsky 1992, Bradtke–Barto 1996 and Agarwal et al. 2021 were not opened; the README cites them for attribution only and says so.

## Source issues

- **Gap** in Bhandari–Russo–Singal, arXiv:1806.02450v1, at (15), p. 14: the source says a second-moment bound on the update follows by squaring the first-moment bound of Lemma 5; it should be proved directly, with a pointwise feature bound and second-moment `σ²`; affects the proof.
- **Misprint** in Bhandari–Russo–Singal, arXiv:1806.02450v1, at Theorem 2(a), p. 14: the source says the averaged iterate runs over indices `1` to `T`; it should be `0` to `T − 1`, as in its Section 6.1 and the proof on p. 15; affects nothing.

## For the human reviewers

- **Licence / not tested.** The locators of 3.1 point into the published Machine Learning article of Singh et al. ("author's PDF, whose header prints volume 39", README References), which was not readable; only the 1998 preprint was read.
