# Review of ZeroSumStochasticGames (pull request #3424 at 43450dd)

**Verdict:** accepted

**Summary.** Accepted: every stated result was recomputed by hand in its degenerate cases and none fails, the Renault locators all hold at the cited places, the Lean file elaborates with `sorry` as its only warning, and no sorried theorem closes under a one-tactic probe. There are three small corrections (a root-level name shared with the supplier's Lean file, an identity in the route of 6.1 that fails at `K = 0`, a wrong file for one Mathlib declaration) and two format notes, none blocking. The Szepesvári–Littman report could not be read legally, so its six locators are unverified; that and the choice of main sources are left to the human reviewers.

## C01 — `Matrix.payoff` is declared in the root namespace, under the same fully qualified name as in RegretMinimizationAndEquilibria's Lean file

The copy in `TauCetiRoadmap/ZeroSumStochasticGames/Suggested.lean` (line 48) is written `def _root_.Matrix.payoff`, exactly as the supplier writes it (`TauCetiRoadmap/RegretMinimizationAndEquilibria/Suggested.lean`, line 184). The other eleven copied declarations sit inside this roadmap's namespace and so have names of their own; this one alone gives two roadmap files the same declaration `Matrix.payoff`, and any file that ever imports both fails with a duplicate declaration. The README is clear that the supplier owns the object, so this is a naming slip and not a second owner.

The smallest change is to drop `_root_.` and keep the copy in this namespace (writing `Matrix.payoff M x y` where the dot notation `M.payoff` no longer resolves), or to write the payoff out as `x ⬝ᵥ (M *ᵥ y)` in `matrixValue`, `IsRowOptimal` and `IsColOptimal`.

## C02 — In the route of 6.1, the identity "after `L` the mean is `p + (1 − p) f(K − 1) = f(K)`" is not an identity at `K = 0`

In the Lemma 1.9 bullet (README line 513–515) the two one-step formulas are called "exact identities; at `K = 0`, `p = 1`". For `K ≥ 1` both are exact: `1/(K+1)² + K(K+2)/(K+1)² · (K−1)/(2K) = K/(2(K+1))` and `K(K+2)/(K+1)² · (K+1)/(2(K+2)) = K/(2(K+1))`. At `K = 0` one has `p = 1`, and after `L` the mean is `1`, while `f(0) = 0`; `f(−1)` is `−1/0`. An implementer who formalises the stated equality for all `K ≥ 0` gets a false goal at `K = 0`. The conclusion (any mixture gives at least `f(K)`) is unaffected.

Would read correctly as: "exact identities for `K ≥ 1`; at `K = 0`, `p = 1`, the mean is `1` after `L` and `0 = f(0)` after `R`".

## C03 — `LipschitzWith.of_dist_le_mul` is not in the file the supplier contracts name

Under "From Mathlib" (README line 633) the declaration is placed in `Mathlib/Topology/EMetricSpace/Lipschitz.lean`. At the pin it is the alias at `Mathlib/Topology/MetricSpace/Lipschitz.lean`, line 49; the `EMetricSpace` file exists but does not contain it. Replace the path.

## N01 — A pull-request number in a docstring

The docstring of `Matrix.payoff` (`Suggested.lean`, line 46) says "Mathlib PR #39393". It is copied from the supplier, but a reader a year on cannot resolve it; "in the shape of Mathlib's matrix-game payoff, with general index types" says the same.

## N02 — Three Examples entries name a computation and give no value; one page number is short by a page

"Value iteration on Renault's Example 1 … for `γ = 1/2`" (Layer 2), "Minimax Q-learning on matching pennies … with visit-count step sizes" (Layer 5) and "The worst sequence of player 2 against `bigMatchStrategy 2` for `T ≤ 10`, computed over all `2^T` deterministic sequences" (Layer 6) state no number, so they test nothing; either give the value (for instance, at `γ = 1/2` and the non-absorbing state, `T 0 = 1/2` and `T² 0 = 9/11`, the value of `[[1/4, 3/2], [3/2, 0]]`) or drop the entry. Renault's Example 1 is cited as "p. 2" (Layer 1, Examples); its matrix and description are on p. 3 (p. 2–3).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 games, strategies, payoffs | `γ = 0`; `N = 0`; history indexing | `0^0 = 1` leaves stage-0 payoff `Σ σ(a)τ(b) r(s,a,b)`; `finiteReturn … 0 g = g s`; `next n` acts at time `n+1` | holds | none |
| 1.2 `matrixValue`, `auxMatrix`, `T` | pennies; `[[2,0],[0,1]]`; empty `ι`; empty `κ` | `0`; `2/3` at `(1/3,2/3)`; `⨆ ∅ = 0`; `⨅ ∅ = 0` so junk `0`, excluded by `Nonempty` in every theorem | holds | none |
| 2.1 monotone, `T(v+c) = Tv + γc`, `γ`-Lipschitz | 1 state 1 action; `γ = 0`; empty `A`; trivial σ-algebra on `S` | `T v = r + γv`; constant; both would give `T(v+c) = Tv`, false, but `[Nonempty A]`, `[MeasurableSingletonClass S]` are in the elaborated type | holds | none |
| 2.2 contraction, fixed point, bound | 1 state 1 action; Example 1; `γ = 1` | `r/(1−γ)`; `v = 1/(2−(1−λ)v)` gives `1/(1+√λ)`, `1/2` at `γ=0`; `T^k 0 = k` | holds | none |
| 3.1 `finiteReturn_guarantee` | `N = 0`; Example 1, `γ=1`, `N=2`; `γ > 1` | `g s` both sides; matrix `[[1/2,2],[2,0]]`, value `8/7`, `p(T) = 4/7`; `Σ γ^n + γ^N g` | holds | none |
| 3.2 `stationary_guarantee` | `γ = 0`; pennies one state; tail | minimax of `reward s`; `v⋆ = 0`, uniform only; error `≤ γ^N (R/(1−γ) + ‖v⋆‖) → 0` | holds | none |
| 4.1 `exists_pure_stationary_optimal` | column-constant `M`; pennies | `Val M = max c`, pure row attains, any column concedes `≤ max c`; not turn-based | holds | none |
| 4.2 Shapley = Bellman | one column; trivial σ-algebra | `Val = max_a c a`; both sides use the same `expect`, equality survives | holds | none |
| 5.1 `minimaxQ_ae_tendsto` | against supplier 6.3; 1 state 1 action; pure maximin | hypotheses token-for-token those of `qLearning_ae_tendsto`; `c/(1−γ)`; noise second moment `≤ 2C + 8γ²‖q‖²`; maximin fixed point `−2 ≠ 0` | holds | none |
| 6.1 `bigMatch_guarantees` | `M=0`; `T=1`; `M=2,T=4`; `T=0`; `K=0`; discounted | bound `0`; `−M²/(2(M+1))`; `1/12`; second claim `0=0`, first needs `T≥1` (present); `L`-step gives `1` not `f(0)`; rows and columns give `1/(2(1−γ))` | holds; route slip | C02 |
| 6.1 definition of `bigMatch`, `rightMinusLeft` | Renault's matrix; sign of `m` | `(T,L)=1*`, `(T,R)=0*`, `(B,L)=0`, `(B,R)=1`; `true = L ↦ −1`, so `m = #R − #L`; junk `m+M+1=0` unreachable at state 0 | holds | none |
| 6.1 stationary strategies fail | `p > 0` against `R` forever | `Σ_n (1−p)^{n+1} = (1−p)/p`, bounded in `T` | holds | none |
| Copied declarations | 13 copies against the two suppliers on main | 13 of 13 identical text; one shares its root name | holds | C01 |

- Source locators checked against the text: 11 of 11 into Renault 2019 (Renault2019 lines 38–65, 70–85, 125–210, 215–222, 238, 276, 366–460, 465); 0 of 6 into Szepesvári–Littman 1996.
- Library declarations opened at the pin: 15 (among them `ContractingWith.tendsto_iterate_fixedPoint` Contracting.lean:302, `fixedPoint_unique'` :259, `ciSup_mono` Indexed.lean:166, `Kernel.prod_apply` Prod.lean:82, `Measure.integral_compProd` IntegralCompProd.lean:467, `integral_traj_partialTraj` Traj.lean:687, `partialTraj_succ_self` PartialTraj.lean:173, `PMF.integral_eq_sum` Integrals.lean:48, `lp.norm_apply_le_norm` lpSpace.lean:600, `Kernel.ofPMF` TauCeti/Probability/Kernel/PMF.lean:44); one path wrong (C03).
- Cross-roadmap citations resolved on main: 9 of 9 (RegretMinimizationAndEquilibria Conventions and 2.1 with `Matrix.exists_mixedNash`, `Matrix.iSup_iInf_payoff_eq`; MarkovDecisionProcesses 1.1, 1.2, 6.2, 6.3 with `abs_expectedReturn_sub_finiteReturn_le`, `contractingWith_bellman`, `bellman_optimalValue`, `IsAsyncSA`, `weightedMaxNorm`, `ae_tendsto_asyncSA`).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both suppliers are on main.
- Automatic checks: all passed. Elaboration: 9 `sorry` warnings, nothing else. `#check @name` types of all 41 declarations compared with the README: every theorem keeps `Nonempty`, `Fintype` and `MeasurableSingletonClass`; binders are dropped only from definitions that do not use them.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`, `simp_all`, `norm_num`, `exact le_rfl`): 0 of 9 sorried theorems close; no padding. Headline theorems: 9 in the README, 9 stated, none through a stand-in.
- Duplication by object: no stochastic game, Shapley operator or matrix-game value as a definition in the pinned Mathlib or Tau Ceti (only Sion's theorem and saddle points); none in another roadmap, open or on main.
- Overlap check: read MarkovDecisionProcesses, RegretMinimizationAndEquilibria, PolicyGradientMethods, CooperativeGames (main), ExtensiveFormGames, RepeatedGamesAndBargaining, FictitiousPlay, ApproximateNashEquilibria, ReinforcementLearningConvergence (open); nothing shared. MarkovDecisionProcesses excludes stochastic games from its scope; FictitiousPlay writes the matrix-game value inline and defines nothing.

Source independence: 16 passages compared with 1 source (Renault 2019), none shared beyond two marked quotations of 5 and 14 words; largest share Renault 2019, 11 of 17 locators; contents compared with Renault 2019 §§1.1–1.4: independent (Layers 2, 4.1 and 5 have no counterpart there, its §1.3.2 and §1.4.2 none here). Szepesvári–Littman 1996 could not be read: its 6 locators and its contents were not compared.

Research link: Shapley's 1953 theorem on discounted stochastic games and Blackwell–Ferguson's 1968 Big Match strategy, the base of the Bewley–Kohlberg limit theory and the Mertens–Neyman 1981 uniform value (Renault 2019, Theorems 1.5 and 1.10); rests on the README's Scope and Renault2019 lines 276, 465.

## Not verifiable

- Szepesvári–Littman 1996 (Brown CS-96-11): no legal copy found (arXiv search refused; the report's institutional landing page is on an unclassified host; an author's page could not be shown to be one). Unverified locators: Appendix B p. 38 and §4.2 p. 21 (2.1); Lemma 5, Theorem 5, Appendix A p. 33–34 (2.2); §4.2 p. 21 Equation (7) (3.2); §1.2 p. 5 with its quoted sentence and the attribution to Condon (4.1, 4.2); §4.1 p. 20, Theorem 3.1 p. 15 (5.1). Each of these results also carries a complete route in the README, which was checked.
- The descriptions of the outside Lean developments in the Scope (`elazarg/GameTheory`, `facebookresearch/atlas-lean`, `ShangtongZhang/rl-theory-in-lean`, with the commits named): the repositories were not opened.
- Shapley 1953, Blackwell–Ferguson 1968, Gillette 1957, Condon 1992, Littman 1994: listed in the References without locators and not opened.

## Source issues

- **Misprint** in Renault2019 at reference [3], bibliography (Renault2019 line 975): the source says the Big Match paper is in Annals of Mathematical Statistics 33, 882–886; it should be volume 39 (1968), pages 159–163, as the README gives; affects nothing.
- **Misprint** in Renault2019 at §1.4.2, p. 11 (Renault2019 line 464): the source says Mertens and Neyman's theorem dates from 1982; it should be 1981, as its own reference [11] gives; affects nothing.
- **Gap** in Renault2019 at Lemma 1.9, proof, p. 10: the source says the step after `L` uses the strategy with parameter `M − 1` and the bound `(M − 1)/(2M)`, undefined at `M = 0`; it should treat `M = 0` apart, where absorption is sure and the expectation is 1; affects nothing.

## For the human reviewers

- **Not tested.** Szepesvári–Littman 1996, a technical report cited for 6 of 17 locators (2.1, 2.2, 3.2, 4.1, 4.2, 5.1), could not be read legally; wording and locators were not checked against it.
- **Scope.** The two sources with locators are an arXiv tutorial (Renault 2019) and a technical report; the refereed primary papers (Shapley 1953, Blackwell–Ferguson 1968, Condon 1992) are listed in the README's References without locators.
- **Licence.** The README's Scope credits an outside Lean library, `elazarg/GameTheory` (Apache-2.0), for the facts of 2.1 and 2.2 and says its own definitions have another shape; the repository was not opened, so the Lean was not compared with it.
