# Review of ZeroSumStochasticGames (pull request #3424 at f214e57)

**Verdict:** accepted

**Summary.** Accepted: no stated result fails. Every target was recomputed in its degenerate cases, the Big Match bound was checked exactly against all fixed and all adaptive opponents for `M ≤ 5`, `T ≤ 12`, and the file elaborates with its five `sorry` targets as the only warnings. The Szepesvári–Littman report, unread in the earlier rounds, was read on an author's page and its six citations hold at the cited pages. There are two small corrections (the route of 3.2 now re-derives the matrix minimax theorem that RegretMinimizationAndEquilibria 2.1 states; 2.1, 2.2 and 4.2 are called "not a target" although no library has them) and one format note, none blocking. The choice of main sources is left to the human reviewers.

## C01 — The route of 3.2 proves again the minimax theorem for matrix games that RegretMinimizationAndEquilibria 2.1 states

The existence half of the route of 3.2 (line 310 on) takes `Sion.exists_isSaddlePointOn` on the two simplices, extracts `a`, `b` with `payoff M x' b ≤ payoff M a b ≤ payoff M a y'`, and shows `Val M = payoff M a b`. These are exactly `Matrix.exists_mixedNash` and the last clause of `Matrix.iSup_iInf_payoff_eq` of RegretMinimizationAndEquilibria 2.1 on main, whose own route is the same application of Sion's theorem, and its `simplex` has the same body as `TauCeti.simplex`. An implementer following both roadmaps proves the theorem twice, and the Scope sentence "Taken from other roadmaps on main, and not restated" no longer describes 3.2. The previous head cited `Matrix.exists_mixedNash` here.

The smallest change: in the route, replace the derivation by "RegretMinimizationAndEquilibria 2.1 gives `a`, `b` with … and `Val M = payoff M a b`", and list 2.1 in the *Needs:* line of 3.2 and in the supplier contracts. If the derivation from Mathlib is kept on purpose (so that 3.2 does not wait for 2.1), would the Scope say so in one clause, and say that the two derivations are the same statement.

## C02 — Sections 2.1, 2.2 and 4.2 are called "not a target", but they are statements about this roadmap's own definitions that no library contains

Line 158 says of 2.1 "This is a consequence of Tau Ceti and Mathlib and not a target; proved in `Suggested.lean`", and 2.2, 4.2 and the Scope say the same. The statements are about `shapleyOperator`, `discountedValue` and `toMDP`, which exist only in this roadmap; the pinned Tau Ceti and Mathlib have neither the definitions nor the theorems (searched: no matrix-game value, no Shapley operator at the pin). The targets 3.2 and 5.1 list 2.1 and 2.2 in their *Needs:* lines, so the finished library must contain them, and a reader who takes "not a target" literally would leave Layer 2 out. The proofs themselves are sound: they elaborate with no `sorry`.

The smallest change: write "proved in `Suggested.lean` from Tau Ceti and Mathlib; the target is this statement in the library, with that proof" in the three sections, the Scope and the three docstrings.

## N01 — The References date the Szepesvári–Littman report 1996; the page numbers cited are those of the revision dated November 25, 1997

The copy on Szepesvári's own page carries that date on its title page, and all cited pages (5, 15, 20, 21, 33–34, 38) agree with it. Would the reference entry add "revised November 1997".

## Previous findings

The previous review (of `ed64b7d`) had no finding and no small correction. Its format note N01 (an over-long docstring line of `Matrix.payoff`) is repaired: no line of `Suggested.lean` exceeds 100 characters.

## Citations of other roadmaps in the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | RegretMinimizationAndEquilibria 2.1 (`Matrix.payoff`, `Matrix.iSup_iInf_payoff_eq`) | yes, on main | yes | same body `x ⬝ᵥ (M *ᵥ y)`; its `simplex` is the range of `StdSimplex` weights, as `TauCeti.simplex` |
| 2.1 | RegretMinimizationAndEquilibria 2.1 (`Matrix.payoff`) | yes, on main | yes | definition only |
| 5.1 | MarkovDecisionProcesses 6.2 (`IsAsyncSA`, `weightedMaxNorm`, `ae_tendsto_asyncSA`) | yes, on main | yes | hypothesis `‖F x − x⋆‖_ξ ≤ β ‖x − x⋆‖_ξ`, `β < 1`; variance bound `A + B max ‖x s‖²` covers `2C + 8γ²‖q t‖²` |
| 5.1 | MarkovDecisionProcesses 6.3 (hypotheses of tabular Q-learning) | yes, on main | yes | the twelve hypotheses of `qLearning_ae_tendsto` agree one by one with those of `minimaxQ_ae_tendsto`, `S × A` replaced by `S × (A × B)` |
| Scope | RegretMinimizationAndEquilibria 2.1; MarkovDecisionProcesses 6.2 | yes | yes | see C01 for 3.2 |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 games, strategies, payoffs | `γ = 0`; `N = 0`; kernel types against `TauCeti.HistoryPolicy` | `next n : Kernel ((Π _ : Iic n, S × (A × B)) × S) C` on both sides; `finiteReturn_zero` gives `g s` | holds | none |
| 1.2 `matrixValue`, `IsRowOptimal`, Shapley operator | `[[1,−1],[−1,1]]`; `[[2,0],[0,1]]`; empty `ι` | values `0`, `2/3` with `(1/3, 2/3)` giving `2/3` on both columns; empty supremum `0` in `ℝ` | holds | none |
| 2.1 order properties | one state, one action; `γ = 0`; proof elaborated | `T v − T w = γ(v − w)`; `T(v + c) = γ(v + c)` at `reward = 0`; no `sorry` | holds | C02 |
| 2.2 contraction, fixed point, bound | one state `reward = r`; Example 1 at `γ = 1/2`; `γ = 1` | `r/(1−γ)`; `2/(1+√(1/2)) = 4 − 2√2`; `T^k 0 = k` diverges; proof elaborated | holds | C02 |
| 3.1 finite horizon | `N = 0`; `N = 2`, `γ = 1` on Example 1; `γ > 1`; index of `v n = V_{N−n}` in the residual decomposition | `g s` both sides; matrix `[[1/2,2],[2,0]]`, value `8/7`, `T` with probability `4/7`; `Σ_{n<N} γ^n + γ^N g`; residual `aux(V_{N−n−1}) − V_{N−n}` | holds | none |
| 3.2 Shapley's theorem | direction of Mathlib's saddle point with `X = simplex B`; tail `γ^N R/(1−γ) + γ^N‖v⋆‖`; Big Match at `γ < 1` | `f b̂ y ≤ f x â` reads `payoff M y b̂ ≤ payoff M â x`; both rows and both columns give `1/(2(1−γ))` at `p = (1−γ)/(2−γ)` | holds | C01 |
| 4.1 turn-based | state depending on neither action; matching pennies | matrix `M a b = c a`, `Val = max c`; pennies fails both disjuncts of `IsTurnBased` | holds | none |
| 4.2 one-player | one state; proof elaborated | `T v = max_a reward a + γ v`; no `sorry` | holds | C02 |
| 5.1 minimax Q-learning | noise moments; pure maximin on matching pennies, `γ = 1/2` | `E[(a+b)²] ≤ 2C + 2·4γ²‖q‖²`; fixed point `−1/(1−γ) = −2` against `0` | holds | none |
| 6.1 Big Match | all `2^T` sequences and adaptive opponents, `M ≤ 5`, `T ≤ 12`; `T = 1`; `M = 2` | least totals `1/9`, `4/9`, `10/9`, `28/9` at `T = 1, 2, 4, 10`; bounds `−2/3`, `−1/3`, `1/3`, `7/3`; never violated | holds | none |
| 6.1 Lemma 1.9 identities | `K ≥ 1`, `K = 0` | `p + (1−p) f(K−1) = (K²+K)/(2(K+1)²) = f(K)`; `(1−p) f(K+1) = f(K)`; `K = 0`: `1` and `0` | holds | none |
| 6.1 second claim | `u(0,r) = r/2`, `u(1,r) = r`, `u(2,r) = 0` | from state `0`: `1/2 + (r−1)/2` for `B`, `1/2 + ((r−1) + 0)/2` for `T` | holds | none |

- Downstream use: Shapley's theorem (3.2, from the Summary), 7 clauses: game → 1.1 over `TauCeti.MDP`; `γ < 1` → Conventions; discounted value → 1.2, 2.2; behavioural strategies → 1.1; payoff → `TauCeti.MDP.expectedReturn`; optimality in the auxiliary game → 1.2; existence → Mathlib `Sion.exists_isSaddlePointOn` (C01).
- Downstream use: minimax Q-learning (5.1, from the Summary), 5 clauses: sampling hypotheses → MarkovDecisionProcesses 6.3; update with `Val` → 1.2; limit `shapleyQ` → 5.1, 2.2; convergence → MarkovDecisionProcesses 6.2; contraction of `F` → 2.1.
- Downstream use: the Big Match (6.1), 4 clauses: game, strategy `σ_M`, coin → 6.1 definitions; `T`-stage payoff → `TauCeti.MDP.finiteReturn`; the two inequalities → 6.1.
- Source locators checked against the text: 11 of 11 into Renault 2019 (Renault2019 lines 54–65, 70–85, 153–210, 215–222, 238, 276, 366–460, 465) and 6 of 6 into Szepesvári–Littman (lines 153–176, 592, 768–800, 810–842, 1306–1348, 1479–1487 of the copy read).
- Library declarations opened at the pin: 31 by `#check`, all present, among them `TauCeti.MDP.finiteReturn_eq_add_sum_integral` (`TauCeti/Probability/MDP/FiniteHorizon.lean`), `TauCeti.MDP.abs_expectedReturn_sub_finiteReturn_le` (`Return.lean`), `TauCeti.MDP.isGreatest_expectedReturn` (`Evaluation.lean`), `TauCeti.convex_simplex`, `Sion.exists_isSaddlePointOn`, `lp.uniformContinuous_coe`.
- Cross-roadmap citations resolved on main: 5 of 5 (table above).
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: five `sorry` warnings (3.1, 3.2, 4.1, 5.1, 6.1), nothing else. Elaborated types compared with the README for all 32 declarations: the definitions drop `Nonempty` and finiteness binders their bodies do not use; every theorem carries the instances its README statement names.
- One-tactic probe (`simp`, `rfl`, `simp_all`, `norm_num`, `trivial`, `decide`) on the five `sorry` theorems: none closes.
- Outside credits opened: `elazarg/GameTheory` at 8aab006, `Analysis/MatrixValue.lean` and `Analysis/Stochastic/Discounted.lean`: the seven declarations the Scope names are there, and the module text disclaims infinite-history optimality as the Scope says.
- No file changed outside the folder. The title and description agree with this head (5 `sorry` targets, 5 proved theorems, 3 private helpers, 19 definitions, 4 Tau Ceti imports).

Overlap check: read MarkovDecisionProcesses, RegretMinimizationAndEquilibria, ApproximateNashEquilibria, CooperativeGames (main), ExtensiveFormGames, RepeatedGamesAndBargaining, ReinforcementLearningConvergence, FictitiousPlay, InfiniteGamesAndDeterminacy (open); the matrix minimax theorem is owned by RegretMinimizationAndEquilibria 2.1 (C01), nothing else shared. No other roadmap's Lean file declares a name of this one.

Source independence: 17 passages compared with 2 sources, none shared beyond three marked quotations of at most 12 words each; largest share Renault 2019, 11 of 17 citation places; contents compared with Renault 2019 §§1.1–1.4: independent (Layers 2, 4.1 and 5 have no counterpart there, its §1.3.2 and §1.4.2 none here).

Research link: Shapley's 1953 theorem on discounted stochastic games and Blackwell–Ferguson's 1968 Big Match strategy, the base of the Bewley–Kohlberg limit theory and the Mertens–Neyman uniform value (Renault 2019, Theorems 1.5 and 1.10); Littman–Szepesvári's minimax Q-learning (Szepesvári–Littman, §4.2). Rests on the README's Scope and both texts.

## Not verifiable

- The 1996 issue of the Szepesvári–Littman report was not found; the copy read is the revision dated November 25, 1997 on an author's page (N01).
- `facebookresearch/atlas-lean` and `ShangtongZhang/rl-theory-in-lean`, described in the Scope: not opened.
- Shapley 1953, Blackwell–Ferguson 1968, Gillette 1957, Condon 1992, Littman 1994: listed in the References without locators and not opened.

Automatic checks set aside as false positives: the citation resolver lists `Matrix.iSup_iInf_payoff_eq` as found nowhere in the pinned libraries; it is a declaration of RegretMinimizationAndEquilibria's Lean file on main, cited as such.

## Source issues

- **Misprint** in Renault2019 at reference [3], p. 22: the source says Blackwell and Ferguson's paper is in volume 33, pages 882–886, of the Annals of Mathematical Statistics; it should be volume 39 (1968), pages 159–163; affects nothing.
- **Gap** in Renault2019 at Lemma 1.9, proof, p. 10: the source says the induction step after `L` uses the hypothesis for the strategy with parameter `M − 1` and the bound `(M−1)/(2M)`, undefined at `M = 0`; it should be treated apart there, where `T` is played surely and the expectation is `1`; affects nothing.

## For the human reviewers

- **Scope.** The two sources with locators are an arXiv tutorial (Renault 2019) and a technical report (Szepesvári–Littman); the refereed primary papers (Shapley 1953, Blackwell–Ferguson 1968, Condon 1992) are in the References without locators.
- **Licence.** `Suggested.lean` now proves 2.1 and 2.2, facts that `elazarg/GameTheory` (Apache-2.0, commit 8aab006) also proves; the definitions and proofs here have another shape (`TauCeti.simplex`, conditional suprema), and no declaration name or statement coincides.
- **Licence.** The Szepesvári–Littman text was read from a page of Cs. Szepesvári at the University of Alberta, vouched for as an author's page.
