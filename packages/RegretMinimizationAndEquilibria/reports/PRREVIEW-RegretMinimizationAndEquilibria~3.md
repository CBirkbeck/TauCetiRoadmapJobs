# Review of RegretMinimizationAndEquilibria (pull request #8020 at 29c6cc1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 63 changed lines since `d6212b7`. The change adds one section, 2.3, at the end of Layer 2, and its two theorems to `Suggested.lean`. Both statements are true at the stated generality. I recomputed the Hedge bound and the rows-against-best-responses bound on instances, checked that the route goes through, and confirmed that the hypothesis `ε ≤ 1` is needed (the bound fails at `ε = 6`). The file elaborates with `sorry` as its only warning, and the consumer's use in ArithmeticTensorProductFormulaPartVI 2.5 meets every hypothesis. There is no finding. Three small corrections and three format notes do not block: one records the new consumer, one (untouched text) concerns the README's claim that no roadmap uses this one, and one credits Freund and Schapire 1999 for the method. Nothing is left for a human to decide.

## C01 — The list of downstream consumers does not record ArithmeticTensorProductFormulaPartVI, which this change makes a consumer of 2.3

A reader of "Downstream consumers" (line 745) cannot learn that 2.3 was written for ArithmeticTensorProductFormulaPartVI 2.5. That section applies 2.3 at `ε = 1` to build its deck of mixers and compares the result with the additive bound of 1.2 (its README, 2.5 and the supplier contract under `### From TauCetiRoadmap.RegretMinimizationAndEquilibria`). The rules for a supplier addition allow a new line in that list. One possibility: "ArithmeticTensorProductFormulaPartVI 2.5 applies 2.3 at `ε = 1` for its deck of mixers and compares it with the additive bound of 1.2."

## C02 — Untouched text: README, Summary (line 53) and Downstream consumers (line 747): "No roadmap uses the results here" and "No roadmap on main consumes these targets" are already false on `main`

Several roadmaps on `main` cite this one on their *Needs:* lines:

- OnlineConvexOptimization 3.2 uses 1.1 and 1.2 (`hedge`);
- PolicyGradientMethods 4.3 uses 1.2;
- PotentialGamesAndPriceOfAnarchy 3.2 uses 3.2;
- ApproximateNashEquilibria 1.2 uses 3.1;
- FairDivision uses 1.1.

After this merge, ArithmeticTensorProductFormulaPartVI 2.5 uses 2.3. A supplier addition may not change these old lines, so a separate pull request would replace both sentences with the list of consumers.

## C03 — 2.3 is marked "Proved here" with no source, although Freund and Schapire 1999, which the README already cites for 2.2, gives its method

In Freund and Schapire 1999, Section 5 runs multiplicative weights against an opponent that plays pure best responses. Section 6.1 shows that the average of those best responses is a sparse approximate maxmin strategy, with additive error. Section 2.3 is that argument written with gains and a multiplicative error. Elsewhere in the roadmap the method is credited this way (1.2, 2.2). The section could close with "(Freund and Schapire 1999, Sections 5 and 6.1, for play against best responses, with an additive error; the multiplicative bound and its constants are proved here.)" 2.2 already gives that locator, so the supplier-addition rule allows it.

## N01 — Layer 2's Dependencies (line 399) names only 2.1 and 2.2; "2.3 uses 1.1 and 1.2." appended to its last line would complete it.

## N02 — The Check "The bound `ε ≤ 1` is used" tests the inequality the proof uses, not the theorem. A negative control for the theorem itself:

- Take `n = 2`, `R = 1` and `ε = 6`, with `u 0 = (1/2, 0)` and then `(0, 1)`, `(1, 0)` alternately.
- After `T = 10` rounds the second action has total `5`.
- The right side is `7 · 0.6768 + (log 2)/6 ≈ 4.853`, below `5`, so the bound fails.

## N03 — Untouched text: README 4.4, lines 706–707: the closing parenthesis says "proved here" twice.

## Previous findings

The previous review, of the roadmap's own pull request, accepted it with no finding. N03 repeats its one remaining remark.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.3 `hedge_sum_le_mul_add` | 300 random runs: `n ∈ {1,2,3,5}`, `R ∈ {1/2,1,3}`, `ε ∈ {0.05,0.3,0.7,1}`, `T ≤ 60` | max over runs, actions and `t` of LHS − RHS: `0` (equality only in degenerate runs) | holds | none |
| same, `ε > 1` | `n = 2`, `R = 1`, `u 0 = (1/2,0)`, then `(0,1)`, `(1,0)` alternately, `ε = 6`, `T = 10` | LHS `5`; RHS `7·0.6768 + ln2/6 ≈ 4.853` | fails: `ε ≤ 1` (or some bound) is needed and is present | N02 |
| same, `n = 1` (Check 1) | one action, `p t = 1` | LHS `S`; RHS `(1+ε) S + (R/ε)·0` | holds for `S ≥ 0`; Check true | none |
| route: `exp y ≤ 1 + y + y² ≤ 1 + (1+ε) y` on `[0, ε]` (Check 2) | `(ε,y) = (1,1), (2,2), (1/2,1/2)` | `2.718 ≤ 3`; `7.389 > 7`; `1.6487 ≤ 1.75` | true for `ε ≤ 1`, fails at `ε = 2` as the Check says | none |
| route: `W_{t+1} ≤ W_t (1 + (1+ε)η⟨p t,u t⟩)` | expand `W_{t+1} = Σ_a e^{ηS a} e^{ηu t a}` with `p t a = e^{ηS a}/W_t` | `≤ W_t + (1+ε)η Σ_a e^{ηS a} u t a`, which equals the right side | holds; `y = η u t a ∈ [0, ε]` | none |
| 2.3 `exists_rows_sum_le_of_bestResponse` | `M = [[2,0],[0,2]]`, `R = 2`, `v = 1`, `ε ∈ {1, 1/2, 1/4}`, least `N` = 2, 6, 23; route run | max column sums 2, 6, 24 against `(1+2ε)vN` = 6, 12, 34.5 | holds | none |
| same | identity `5×5`, `R = 1`, `v = 1/5`, `ε ∈ {1, 1/2}`, `N` = 9, 33 | max column sums 2, 7 against 5.4, 13.2 | holds | none |
| same, `N = 0` (docstring) | `hNv` then forces `card κ = 1` | empty sum `0`; RHS `0` | holds; the docstring sentence is true | none |
| same, `ι` empty | uniform `q ∈ simplex κ` has no row | `hbest` false, so vacuous | holds, no junk value | none |
| `ε = 1` sentence | `N ≥ max(1, (R/v) log card κ)` | `R log card κ ≤ vN`, so sum `≤ 3vN` and average `≤ 3v` | true | none |
| Check 3 numbers | `R/v = 1024`, `card κ = 1023` | `1024·ln 1023 = 7096.8`; `1024²·ln 1023/8 = 908 393.8` | as stated (≈ 7097, ≈ 9.08·10⁵) | none |
| Check 4, one column | `κ` a singleton, `q = 1` | `M i ⬝ᵥ q = M i 0 ≤ v`; `N` copies give `≤ Nv ≤ (1+2ε)vN` | true | none |
| consumer's use, ArithmeticTensorProductFormulaPartVI 2.5 | `n = k = 10`, `h = l = 0` | `R/v = 2^10 = 1024`; columns `1023`; `N = 11·1024 = 11264 ≥ 7097` | 2.3's hypotheses hold at `ε = 1` | none |
| "No roadmap uses the results here" (lines 53, 747) | *Needs:* lines on `main` | OnlineConvexOptimization (1.2), PolicyGradientMethods (1.2), PotentialGamesAndPriceOfAnarchy (3.2), ApproximateNashEquilibria (3.1), FairDivision (1.1) | false at the merge base | C01, C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 (this roadmap) | no other roadmap; 1.1, 1.2, Mathlib `Real.abs_exp_sub_one_sub_id_le`, `Real.add_one_le_exp` | yes | yes | both lemmas in `Mathlib/Analysis/Complex/Exponential.lean`, namespace `Real`, checked with `#check` |
| ArithmeticTensorProductFormulaPartVI 2.5 | RegretMinimizationAndEquilibria §2.3 | yes | yes | at `ε = 1`, `v = k+1`, `R = (k+1)2^k`; columns `< e^{n+l}` |
| ArithmeticTensorProductFormulaPartVI 2.5 | RegretMinimizationAndEquilibria §1.2 | yes | yes | comparison only: `v + R√(ln #col/(2T))` is `hedge_regret_le_sqrt` with `Δ = R` |

- Source locators checked against the text: FreundSchapire1999 (author copy, header "Games and Economic Behavior, 29:79-103, 1999"), Theorem 1 and Corollary 3 (lines 119–178), Section 5 (lines 334–364), Sections 6.1–6.3 (lines 365–496). 2.3 carries no locator. Scope tests on the change: the method is in this refereed source; no cited author matches the pull request's author.
- Library declarations opened at the pin: `Real.abs_exp_sub_one_sub_id_le` and `Real.add_one_le_exp` (`Mathlib/Analysis/Complex/Exponential.lean`). Pinned Mathlib and Tau Ceti have no multiplicative-weights or best-response bound (searched by word).
- Diff against the merge base: a pure insertion of 39 README lines and 24 Lean lines; no layer, item or id is removed, retitled or renumbered.
- Automatic checks: all passed in the worker's run. My run of the gate passes every check but the one for changes outside the folder (set aside below). Dependency check: `depcheck: 84 roadmaps, 329 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against d6212b789d01`. No supplier gap.
- Elaboration of `Suggested.lean`: exit 0, 31 `sorry` warnings and nothing else. `#check @` on both new declarations shows every binder explicit and matching the README. The one-tactic probe (`simp`, `rfl`, `positivity`, `simp_all`, `aesop`) closes neither.
- Numerical simulation: 300 runs of the first bound with `ε ≤ 1`, plus the route for the second on two games (table).
- Pull request text read against this head. Its line on the supplier addition ("new sections at the end of a layer … nothing else in those folders changes") is true of this folder.
- Filed text: none found.

Downstream use: ArithmeticTensorProductFormulaPartVI 2.5's deck from rows against best responses at `ε = 1`, 6 clauses: entries in `[0, R]` → 2.3 `hM`; finite nonempty columns → `[Fintype κ] [Nonempty κ]` (the consumer treats `n + l = 0` apart); a good row against every `q` → `hbest` with 1.1's `simplex`; the size of `N` → `hNv`; the rows → `∃ i : Fin N → ι`; the multiplicative bound → `hedge_sum_le_mul_add` with 1.2's `hedge`.

Overlap check: read ApproximateNashEquilibria, PotentialGamesAndPriceOfAnarchy, OnlineConvexOptimization (main), ZeroSumStochasticGames, VariationalInequalities (open). ApproximateNashEquilibria 3.1 owns the additive sampling theorem for `k`-uniform strategies (Lipton and Young). 2.3 is the multiplicative, best-response form and is not that statement. OnlineConvexOptimization owns FTRL and mirror descent and cites 1.2 for Hedge. Neither of the other three states a multiplicative-weights bound. Nothing is shared.

Source independence: changed passages only. 6 passages (2.3's two statements, its route, its Checks, two docstrings) compared with 1 source (FreundSchapire1999, Theorem 1 and Sections 5–6.1); none shared. The source works with losses, a parameter `β` and relative entropy; 2.3 uses gains, `η = ε/R` and the potential `W_t`. Largest share: CesaBianchiLugosi2006, as in the earlier review. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: 2.3 is the multiplicative-weights solution of a matrix game against pure best responses (Freund and Schapire 1999, Sections 5–6.1), with multiplicative error. Layers 1–4 state results of Blackwell 1956, Hart and Mas-Colell 2000, Blum and Mansour 2007 and Zinkevich et al. 2007. Rests on the README and FreundSchapire1999 as read.

Scope: mainstream mathematics — the change adds 2.3, multiplicative weights against best responses. Freund and Schapire, Games Econom. Behav. 29 (1999), Theorem 1 and Sections 5–6.1, state the method (loss form, additive error); venue read on the author copy's first page. The roadmap's other sources are refereed (earlier review).

## Filed text

Filed text: none found.

## Not verifiable

- Arora, Hazan and Kale 2012 (Theory of Computing 8): I recall it as stating the gain form of the first bound, but the sources service has no licence class for the journal's host, so it was not read. Nothing in this report rests on it.
- CesaBianchiLugosi2006 and the other unreadable sources of the earlier reviews: none is in the changed text.

Automatic checks set aside as false positives: in my own run only, the check that a pull request changes nothing outside the roadmap under review, which matters because an unannounced edit to another roadmap would merge unreviewed. It counted the three files of ArithmeticTensorProductFormulaPartVI, the pull request's own new roadmap folder, as such an edit; nothing outside the two folders changed.

## Source issues

- none

## For the human reviewers

- none
