# Review of BallsIntoBinsAndTwoChoices (pull request #3370 at b83b315)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: the Conventions assert `ν_i(t) ≤ μ_i(t)` with no range for `i`, which is false at `i = 0`, an index the route of 4.4 uses. Every stated theorem, route and Check was recomputed and holds, all ten sampled locators were read in the sources and support the statements, and `Suggested.lean` elaborates with `sorry` as the only warning. There is one small correction (the upper half of 1.1 is a case of Bennett's inequality, which a roadmap on main owns and the scope section does not name) and one format note; one question of scope is left to the human reviewers.

## R01 (P2) — The inequality `ν_i(t) ≤ μ_i(t)` of the Conventions is false for `i = 0`

In the item "Heights and counts" of the Conventions (README line 60) the inequality between the number of bins of load at least `i` and the number of balls of height at least `i` is stated for every `i`. For `i = 0` it reads `n ≤ t`: every bin has load at least `0`, so `ν_0(t) = n`, and every placed ball has height at least `0`, so `μ_0(t) = t`. The route of 4.4 does use `i = 0`: its event `F_0` is `ν_0(s_0) ≥ γ_0 = n` at time `s_0 = 0`, where `μ_0(0) = 0 < n = ν_0(0)`. An implementer who states the convention as a lemma for all `i` states something false.

The inequality holds for `i ≥ 1` (each bin of load at least `i ≥ 1` contains the ball that brought it to load `i`, of height `i`), and the routes use it only there (4.3, with `i + 1 ≥ 7`). Write "for `i ≥ 1`, `ν_i(t) ≤ μ_i(t)`".

## C01 — The upper half of 1.1 is the Bernoulli case of Bennett's inequality of EntropyMethodAndProductConcentration, which the scope section does not name

EntropyMethodAndProductConcentration, on main, has in its 1.2 the tail target `P(S ≥ ε) ≤ exp(−(v/b²) h(b ε / v))` for the centred sum `S` of independent variables `Xᵢ ≤ b` with `∑ E Xᵢ² ≤ v`, `h(u) = (1 + u) log(1 + u) − u`. For `N` independent indicators of mean `p`: `b = 1`, `v = N p = μ`, and with `t = μ + ε` the bound is `exp(−(t log(t/μ) − (t − μ))) = (μ/t)^t e^(t − μ)`, the upper bound of 1.1 (at `N = 4`, `p = 1/2`, `t = 4` both give `e²/16`). The lower tail of 1.1 does not follow from it: applied to `−Xᵢ` it gives at best `exp(−ε²/(2μ))`, which is weaker.

The list "Already in the libraries or on main" in Scope and ownership (README lines 481–495) and the paragraph on Tau Ceti's tail bounds (lines 586–590) would mislead a reader into thinking no roadmap states a bound of this shape. Add one item: EntropyMethodAndProductConcentration 1.2 (Bennett's inequality) contains the upper tail of 1.1 for a sum of independent indicators; 1.1 is kept because it is stated on Mathlib's binomial law, for both tails, and the lower tail is not a case of it.

## N01 — A docstring of `Suggested.lean` carries a Mathlib pull-request number

The docstring of `maxSubsetSum` (`Suggested.lean` line 115) reads "Local copy of the shape of Mathlib PR #41898". It is the docstring of the definition copied from MeansMajorizationAndDiscreteInequalities; here "Copy of `maxSubsetSum` of MeansMajorizationAndDiscreteInequalities, Layer 4.1: the largest sum of `i` coordinates of `a`" would say where the definition comes from without the number.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `binomial_chernoff` | `N=4,p=1/2,t=4`; `μ=0,t=0`; `μ=0,t>0`; `t=0<μ`; `N=1,p=1/2,t=−1` | `1/16 ≤ e²/16`; `1 ≤ 1`; `0 ≤ 0`; `(1−p)^N ≤ e^(−μ)`; rpow `(−1/2)^(−1) = −2`, bound `< 0` | holds; `0 ≤ t` needed | none |
| 1.1 consequences | `t = eμ`; `t = μ/2`; derivative in `μ` | `e^(−μ)`; `exp(−μ(1−log 2)/2)`, `0.153 > 0.125`; `t/μ − 1 ≥ 0` on `(0,t]` | hold | none |
| 1.2 `card_adapted_le_binomial` | `α` empty `N ≥ 1`; `N = 0`; non-adapted `Y 0 = Y 1 = (ω0 = ω1)`; `N=3,p=1/3` | `0 ≤ 0`; indicator of `k = 0` both sides; `1/2 > 1/4`; equality | holds; adaptedness needed | none |
| 1.2 route | recursion `g_(j−1)(c) = p g_j(c+1) + (1−p) g_j(c)`; `q ≤ p` | average `q g_j(c+1) + (1−q) g_j(c) ≤ g_(j−1)(c)` since `g_j` nondecreasing | holds | none |
| 2.1 `lintegral_load_le_poisson` | `m=1`, `f = 1_{e_j}`; `m=0,n=1,f=1`; `n=0` | `1/n` against `e^(−1)/n`, ratio `e = e√1`; `1 > 0`; `0 ≤ …` | holds; `m ≥ 1` needed | none |
| 2.1 Stirling step | `stirlingSeq m ≤ stirlingSeq 1 = e/√2` | `m! ≤ e√m (m/e)^m`, equality at `m = 1` | holds | none |
| 2.2 `maxLoad_tails` | `m=n=4,k=3` (Lean evaluation: 52 of 256); `m=n=k=0`; `m=0,n=1,k=1`; `k=0`; `n=0,m ≥ 1` | `13/64 ≤ 4/6`; `1 > 0`; `1 > 0`; `1 ≤ n`; `0 ≤ …` | holds; both hypotheses needed | none |
| 2.3 `tendsto_maxLoad_log_div_log_log` | upper `k = ⌈(1+ε)L⌉`; lower `k = ⌊(1−ε)L⌋+1`; `ε ≥ 1` | `log(n/k!) ≤ log n (1 − (1+ε)(1−δ_n)) → −∞`; `k! ≤ n^(1−ε/2)`, bound `e√n exp(−n^(ε/2)/e) → 0`; lower event certain | holds | none |
| 3.1 `tendsto_forall_le_load` | `r=1`: `n=2,N=3`; `n=3,N=5` (Lean evaluation: 150 of 243); `n=3,N=4`; `r=0` | `3/4`; `50/81`; `36/81`; limit `1` against `exp(−e^(−x))` | holds; `r ≥ 1` needed | none |
| 3.1 route | `S_k` limit; bins with at most `r − 2` balls | `(1/k!)(n (N/n)^(r−1) e^(−N/n)/(r−1)!)^k → λ^k/k!`; order `(log n)^(i−r+1) → 0` | holds | none |
| 4.1 `weaklyMajorizes_add_single` | `(0,1),(1,0)` unsorted; `(2,1,1) ≺_w (3,1,0)` plus `e_2`; case `u_(j−1) = u_i` | `2 > 1`; sums `2,4,5` against `3,4,5`; `v_(j−1) = … = v_i = u_i` forced | holds; sortedness needed | none |
| 4.2 `greedy_maxLoad_tail_le` | `n=d=m=2` (Lean evaluation: 4 of 16); `d=0`; `n=0`; `d=1` | greedy `1/4` against `3/4`; no rule; `0 ≤ 0`; equality | holds; greedy needed | none |
| 4.3 `greedy_maxLoad_upper` | `d=1`; `n=3,d=2` (Lean evaluation: 360 and 9 of 729); recursion `y_i = e^(1/(d−1)) β_(i+6)/n` | fails for `d=1` by 2.3; `40/81, 40/81, 1/81`; `y_(i+1) = y_i^d`, `y_0 ≤ 1/2`, so `β_(i+6) ≤ n 2^(−d^i)` | holds; `d ≥ 2` needed | none |
| 4.3 route constants | `i*`; third step; final sum | `i* ≤ log log n/log d + 6.53`; `n^(4 − 6 log 3) = n^(−2.59)`; `(i*−5)/n² + (6 log n)^d/n^(d−1) ≤ (6^d+10)(log n)^d/n` | holds | none |
| 4.4 `greedy_maxLoad_lower` | `d=0`; `d=1`; `n=3` windows; recursion | no rule; threshold `−C`, event empty; `s_2 = s_3 = 2`; `log₂(n/γ_i) ≤ 5 d^i`, `(5/7) log 2 = 0.495 < 1/2`, `γ_(i+1) ≤ γ_i/2` | holds | none |
| Conventions, heights and counts | `i = 0`, `t < n` | `ν_0(t) = n`, `μ_0(t) = t` | false at `i = 0` | R01 |
| 1.1 against Bennett (main) | `b=1`, `v=μ`, `t=μ+ε`; `N=4,p=1/2,t=4` | `exp(−μ h(ε/μ)) = (μ/t)^t e^(t−μ)`; `e²/16` both | upper half is a case | C01 |

- Source locators checked against the text: 19 (Azar–Broder–Karlin–Upfal: Lemma 3.1, Theorems 3.2, 3.3, 3.5, 3.7, 1.2, Lemma 3.4, Corollary 3.6, Section 1, with pages 184–189; Erdős–Rényi (2), (7)–(14), pp. 216–217; Mitzenmacher's thesis Theorem 2.11 p. 28, Lemmas 2.13–2.14 pp. 30–31; the survey's Lemmas 2, 3, Theorems 1, 6; Raab–Steger Section 4, (6)).
- Library declarations opened at the pins: 14 of Mathlib (among them `Probability/Distributions/Binomial.lean` lines 83 and 133, `Probability/Moments/Basic.lean` lines 430 and 452, `Analysis/SpecialFunctions/Stirling.lean` lines 64 and 154, `Algebra/Order/Ring/Pow.lean` line 99, `MeasureTheory/Constructions/Pi.lean` line 291) and 4 of Tau Ceti (`Probability/Distributions/Binomial/Basic.lean` line 71, `Probability/Distributions/Multinomial/Poisson.lean` line 93, `multinomialMeasure_singleton`, `Analysis/Convex/Majorization.lean` line 95); all exist with the stated content.
- Cross-roadmap citations resolved on main: 4 (MeansMajorizationAndDiscreteInequalities Layer 4.1, whose two definitions agree with the copies character for character; PoissonApproximation Layer 4; MarkovChainMixing; RandomWalksOnFiniteGroups).
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; the `#check` pass shows no lost binder in 17 declarations; the one-tactic probe closes none of the 10 theorems; the definitions were evaluated on five Checks (table above).
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no change outside the folder.

Overlap check: read ApproximationGuarantees, MeansMajorizationAndDiscreteInequalities, PoissonApproximation (and RuntimeAnalysisOfEvolutionaryAlgorithms, EntropyMethodAndProductConcentration); weak majorization is owned by MeansMajorizationAndDiscreteInequalities and copied; the upper tail of 1.1 is a case of EntropyMethodAndProductConcentration 1.2 (C01); PoissonApproximation 4.3 implies the case `r = 1` of 3.1 but does not state it, so 3.1 is owned here.

Source independence: 14 passages compared with 5 sources, none shared; largest share Azar–Broder–Karlin–Upfal, 9 of 19 locators; contents compared with its Section 3 (Lemma 3.1, Theorems 3.2, 3.3, Lemma 3.4, Theorem 3.5 against 1.2, 4.3, 4.4, 4.1, 4.2): another order, and Layers 2 and 3 come from other sources: independent.

Research link: Layer 4 is the theorem of Azar, Broder, Karlin and Upfal (1999) on greedy `d`-choice allocation, the base of the later work on asymmetric and heavily loaded allocation the README's scope names; Layer 3 is Erdős–Rényi (1961); 2.3 is Raab–Steger (1998). Rests on the README and the sources read.

## Not verifiable

- The paragraph "Prior formalization" (README lines 503–544) and the description's statements about five public Lean repositories at given commits: the repositories were not read.
- The survey of Mitzenmacher, Richa and Sitaraman: the extraction loses the inequality signs, so Lemma 3 was confirmed in its form `(np/t)^t e^(t − np)` and its two cases, not in the direction of each sign.
- Mitzenmacher's thesis is an image scan read by OCR: the factor of Theorem 2.11 reads as `√(2π e m)` within what the recognition allows.

## Source issues

- **Misprint** in Mitzenmacher–Richa–Sitaraman 2001 at Lemma 2 (Section 2.1): the source says each `Y_i` is a function of `X_1, …, X_(i−1)`; it should be a function of `X_1, …, X_i`, as in Lemma 3.1 of Azar–Broder–Karlin–Upfal; affects nothing.
- **Error** in Mitzenmacher 1996 (thesis) at Theorem 2.11, p. 28: the source says the inequality holds for `m` balls with no lower bound on `m`; it should require `m ≥ 1`, since at `m = 0` the right side is `0` and the left side is `f(0, …, 0)`; affects a stated result.
- **Gap** in Azar–Broder–Karlin–Upfal 1999 at Theorem 3.3, pp. 186–187: the source says the windows end at `n(1 − 2^(−i))` and hold `n/2^(i+1)` balls, as if these were integers; it should take integer parts, which leaves at least `n 2^(−i−1) − 1` balls in a window; affects the proof.

## For the human reviewers

- Scope: the headline results are algorithm-analysis probability (SIAM J. Comput. 1999; RANDOM 1998; a 1961 note of Erdős and Rényi). Whether this is within the project's research mathematics is yours to decide.
- Licence: the README's claims about five public Lean repositories (lines 503–544), and that nothing is taken from them, were not checked against those repositories.
