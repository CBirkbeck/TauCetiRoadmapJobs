# Review of RegretMinimizationAndEquilibria (pull request #8020 at 29c6cc1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 63 changed lines since `d6212b7`. The change adds one section, 2.3 (multiplicative weights against best responses), at the end of Layer 2, with its two theorems in `Suggested.lean`; both statements are true as written, in the README and in Lean. I rederived the potential argument, simulated both bounds, confirmed that `ε ≤ 1` is needed, and checked that the file elaborates with `sorry` as its only warning and that ArithmeticTensorProductFormulaPartVI 2.5 meets every hypothesis of 2.3. There is no finding; four small corrections and three format notes do not block. Nothing is left for a human to decide.

## C01 — The list of downstream consumers does not record ArithmeticTensorProductFormulaPartVI, which this change makes a consumer of 2.3

A reader of "Downstream consumers" (line 745) cannot learn which roadmap 2.3 serves. ArithmeticTensorProductFormulaPartVI 2.5 applies 2.3 at `ε = 1` for its deck of mixers and compares it with the additive bound of 1.2 (its 2.5, its *Needs:* line and its supplier contract for this roadmap). A supplier addition may add one line to that list, for instance: "ArithmeticTensorProductFormulaPartVI 2.5 applies 2.3 at `ε = 1` for its deck of mixers and compares it with the additive bound of 1.2."

## C02 — Untouched text: README, Summary (line 53) and Downstream consumers (line 747): "No roadmap uses the results here" and "No roadmap on main consumes these targets" are false on `main`

On `main` these *Needs:* lines cite this roadmap: ApproximateNashEquilibria, twice (this roadmap's 3.1: `IsNash`, `exists_isNash`), FairDivision (1.1, `simplex`), OnlineConvexOptimization (Conventions and 1.1), PotentialGamesAndPriceOfAnarchy (Conventions and 3.2). A supplier addition may not change these old sentences; a separate pull request would replace both with the list of consumers.

## C03 — 2.3 says "Proved here" and names no source, although Freund and Schapire 1999, which the README already cites, gives the method

Freund and Schapire 1999, Section 5, runs multiplicative weights against an environment that answers each play with a best response, and Section 6.1 observes that those answers can be pure, so that their average is a sparse approximate optimal strategy; its Theorem 1 is already a bound with a multiplicative constant, in the loss form with a parameter `β`. Section 2.3 is this argument with gains, the learning rate `ε/R` and explicit constants. The roadmap credits methods this way elsewhere (1.2, 2.2). The section's closing parenthesis could read "(Freund and Schapire 1999, Sections 5 and 6.1, for play against best responses; the multiplicative bound in this form and its constants are proved here.)" The locator is the one 2.2 gives, so the rule on supplier additions allows it.

## C04 — Another open pull request adds a different section under the same id 2.3

Pull request #8033 (ArithmeticTensorProductFormulaPartIV) adds "2.3 Balanced splits by multiplicative weights" at the same place, and the two heads conflict in this folder's `README.md` and `Suggested.lean`. This pull request's description orders them (this one first in the folder), so the second to merge renumbers its addition and its citations; nothing changes here.

## N01 — Layer 2's Dependencies paragraph (line 399) names 2.1 and 2.2 only; a sentence "2.3 uses 1.1 and 1.2." appended at its end would complete it.

## N02 — The Check "The bound `ε ≤ 1` is used" tests the inequality inside the route, not the theorem

A negative control on the statement itself: `n = 2`, `R = 1`, `ε = 6`, `u 0 = (1/2, 0)`, then `(0, 1)`, `(1, 0)` alternately; after `T = 10` rounds the second action has total `5`, and the right side is `7 · 0.6768 + (log 2)/6 ≈ 4.853`.

## N03 — Untouched text: README 4.4, lines 705–707: the closing parenthesis says "proved here" twice.

## Previous findings

The previous review read this same head and accepted it with no finding; its remarks (C01–C03, N01–N03 there) concern text that has not changed, and they are repeated above. C04 is new: the other pull request did not yet appear against this folder.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.3 `hedge_sum_le_mul_add` | 400 runs: `n ∈ {1,2,3,6}`, `R ∈ {1/2,1,4}`, `ε ∈ {0.02,0.3,0.8,1}`, `T ≤ 80`, half the rounds rewarding the least-weighted action | max over runs and `t` of LHS − RHS: `−0.00026` | holds | none |
| same, `ε > 1` | `n = 2`, `R = 1`, `ε = 6`, `u 0 = (1/2,0)`, then `(0,1)`, `(1,0)` alternately, `T = 10` | totals `(4.5, 5)`; Hedge's gain `0.6768`; RHS `4.853 < 5` | fails without `ε ≤ 1`; the hypothesis is present | N02 |
| same, `n = 1` (Check 1) | one action, `p t = 1` | LHS `S`; RHS `(1+ε)S + 0` | true for `S ≥ 0`, which `u ≥ 0` gives | none |
| route: `exp y ≤ 1 + y + y² ≤ 1 + (1+ε)y` on `[0, ε]` (Check 2) | `(ε, y) = (1,1)`, `(2,2)` | `2.718 ≤ 3`; `7.389 > 7` | true for `ε ≤ 1` since `y² ≤ εy`; fails at `ε = 2` as the Check says | none |
| route: one step of the potential | `W_{t+1} = Σ_a e^{ηS a} e^{η u t a}`, `η u t a ∈ [0, ε]`, `p t a = e^{ηS a}/W_t` | `≤ W_t + (1+ε)η Σ_a e^{ηS a} u t a = W_t(1 + (1+ε)η⟨p t,u t⟩)`; then `e^{ηS a} ≤ W_T ≤ n·exp((1+ε)η Σ⟨p,u⟩)` | gives the bound with `log n/η = (R/ε) log n` | none |
| 2.3 `exists_rows_sum_le_of_bestResponse` | `[[2,0],[0,2]]`, `R = 2`, `v = 1`, `ε = 1, 1/2`: least `N = 2, 6` | max column sums `2, 6` against `(1+2ε)vN = 6, 12` | holds | none |
| same | identity `7×7`, `R = 1`, `v = 1/7`, `ε = 1, 1/4`: `N = 14, 218` | max column sums `2, 32` against `6, 46.7` | holds | none |
| same, arithmetic of the route | `R log card κ ≤ ε²vN` | `(R/ε) log card κ ≤ εvN`, so sum `≤ (1+ε)vN + εvN` | `(1+2ε)vN` as stated | none |
| same, `N = 0` and `ι` empty | `Fin 0 → ι` exists; for `N > 0`, `ι` empty | empty sum `0 ≤ 0`; `hbest` false at the uniform `q` | holds; docstring sentence true | none |
| `ε = 1` sentence | `N ≥ max(1, (R/v) log card κ)` | `R log card κ ≤ vN`; sum `≤ 3vN`; average `≤ 3v` | true | none |
| Check 3 | `R/v = 1024`, `card κ = 1023` | `1024·log 1023 = 7096.8`; `1024²·log 1023/8 = 908 393.8`; from 1.2: `R√(log n/(2T)) ≤ 2v` | as stated | none |
| Check 4, one column | `κ` a singleton | row with `M i 0 ≤ v` taken `N` times: sum `≤ vN` | true | none |
| consumer, ArithmeticTensorProductFormulaPartVI 2.5 | `ε = 1`, `R = (k+1)2^k`, `v = k+1`, at most `e^{n+l}` columns | `R/v = 2^k`; `N = (n+l+1)2^k ≥ (R/v)(n+l)` | 2.3's hypotheses hold | none |
| "No roadmap uses the results here" (lines 53, 747) | *Needs:* lines on `main` | four roadmaps cite 1.1, 3.1, 3.2 or Conventions | false on `main` | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 (this roadmap) | no other roadmap; its own 1.1, 1.2; Mathlib `Real.abs_exp_sub_one_sub_id_le`, `Real.add_one_le_exp` | yes | yes | both in `Mathlib/Analysis/Complex/Exponential.lean`; the first is `|exp x − 1 − x| ≤ x²` for `|x| ≤ 1` |
| ArithmeticTensorProductFormulaPartVI 2.5 | RegretMinimizationAndEquilibria §2.3 | yes | yes | rows against best responses at `ε = 1` |
| ArithmeticTensorProductFormulaPartVI 2.5 | RegretMinimizationAndEquilibria §1.2 | yes | yes | comparison only, `hedge_regret_le_sqrt` with `Δ = R` |

- Source locators checked against the text: FreundSchapire1999 (author copy headed "Games and Economic Behavior, 29:79-103, 1999"; OCR), Theorem 1 (lines 119–127), Section 5 (lines 334–364), Section 6.1 (lines 379–393). Of the seeded sample only 2.3 lies in the change, and it carries no locator (C03).
- Library declarations opened at the pin: 2 (the Mathlib lemmas above). A word search of the pinned Mathlib and Tau Ceti for Hedge and multiplicative weights finds no such bound.
- Cross-roadmap citations resolved: 3 (table). Roadmap search, open heads and `main`: no other statement of a multiplicative Hedge bound or of rows against best responses.
- Diff against the merge base: 39 README lines and 24 Lean lines inserted, nothing removed; no layer, item or id removed, retitled or renumbered; `metadata.toml` unchanged (`math.OC`, no `core` key, as for game theory). Nothing changes outside this folder and the pull request's own new folder.
- Automatic checks: all passed in the worker's run. Dependency check, my run: `depcheck: 119 roadmaps, 535 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01`. No supplier gap, no fingerprint change.
- Elaboration of `Suggested.lean`: 31 `sorry` warnings and nothing else. The new declarations carry all binders in their own signatures and match the README's generality (`ι` any type of rows, `κ` finite nonempty). One-tactic probe (`simp`, `rfl`, `positivity`, `simp_all`, `aesop`) closes neither.
- Pull request text against this head: the paragraph on the supplier addition (one section at the end of Layer 2, two declarations, nothing else in the folder) is true.
- Filed text: none found.

Downstream use: ArithmeticTensorProductFormulaPartVI 2.5's deck from rows against best responses, 6 clauses: entries in `[0, R]` → 2.3 `hM`; finite nonempty columns → `[Fintype κ] [Nonempty κ]` (the consumer treats `n + l = 0` apart); a good row against every `q` → `hbest` with 1.1's `simplex`; the size of `N` → `hNv`; the rows → `∃ i : Fin N → ι`; the multiplicative bound behind it → `hedge_sum_le_mul_add` with 1.2's `hedge`.

Overlap check: read ApproximateNashEquilibria, PotentialGamesAndPriceOfAnarchy, OnlineConvexOptimization (main), ZeroSumStochasticGames, KakutaniFixedPointAndContinuousGames, VariationalInequalities (open); nothing shared: none states a multiplicative-weights bound, and ApproximateNashEquilibria's sampling theorem is additive and not by best responses.

Source independence: changed passages only; 6 passages (the two statements, the route, the Checks, two docstrings) compared with 1 source (FreundSchapire1999, Theorem 1, Sections 5 and 6.1), none shared: the source uses losses, a parameter `β` and relative entropy, 2.3 gains, `η = ε/R` and the potential `W_t`. Largest share of locators: CesaBianchiLugosi2006, as in the earlier reviews. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: 2.3 is the solution of a matrix game by multiplicative weights against pure best responses (Freund and Schapire 1999, Sections 5–6.1), with multiplicative error. Layers 1–4 state results of Blackwell 1956, Hart and Mas-Colell 2000, Blum and Mansour 2007 and Zinkevich et al. 2007. Rests on the README and FreundSchapire1999 as read.

Scope: mainstream mathematics — the change adds 2.3, multiplicative weights against best responses. Freund and Schapire, Games Econom. Behav. 29 (1999), Theorem 1 and Sections 5–6.1, state the method (loss form, additive error); venue read on the author copy's first page. The roadmap's other sources are refereed (earlier review).

## Filed text

Filed text: none found.

## Not verifiable

- The published pagination of Freund and Schapire 1999: the copy read is the authors' version (19 pages, read by OCR), so only its theorem and section numbers were used.
- CesaBianchiLugosi2006 and the other sources of the untouched sections: none is cited in the changed text, and none was read again.

## Source issues

- none

## For the human reviewers

- none
