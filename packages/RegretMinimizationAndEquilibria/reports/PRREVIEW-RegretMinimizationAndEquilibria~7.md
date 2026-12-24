# Review of RegretMinimizationAndEquilibria (pull request #8020 at e79641c)
**Verdict:** accepted

**Summary.** An incremental re-review of 5 changed lines since `29c6cc1`: accepted, with no finding. The two repairs are correct: 2.3 now credits Freund and Schapire 1999, Sections 5 and 6.1, which I read again at that locator, and the list of downstream consumers records ArithmeticTensorProductFormulaPartVI 2.5, whose use of 2.3 at `ε = 1` I recomputed. The pull request's title and description agree with this head. Two small corrections and three format notes are carried and do not block; nothing is left for a human to decide.

## C01 — Untouched text: README, Summary (line 53) and Downstream consumers (line 748): "No roadmap uses the results here" and "No roadmap on main consumes these targets" are false on `main`

On `main` these *Needs:* lines cite this roadmap: ApproximateNashEquilibria, twice (3.1: `IsNash`, `exists_isNash`), FairDivision (1.1, `simplex`), OnlineConvexOptimization (Conventions and 1.1), PotentialGamesAndPriceOfAnarchy (Conventions and 3.2). The sentence this change appends at line 751 now names a sixth use directly under the second of them. A supplier addition may not alter these old sentences; a separate pull request would replace both with the list of consumers.

## C02 — Another open pull request adds a different section under the same id 2.3

Pull request #8033 (ArithmeticTensorProductFormulaPartIV) adds "2.3 Balanced splits by multiplicative weights" at the same place, and the two heads conflict in this folder's `README.md` and `Suggested.lean`. The description orders them (this pull request first in the folder), so the second to merge renumbers its addition and its citations; nothing changes here.

## N01 — Layer 2's Dependencies paragraph (line 400) names 2.1 and 2.2 only; a sentence "2.3 uses 1.1 and 1.2." appended at its end would complete it.

## N02 — The Check "The bound `ε ≤ 1` is used" tests the inequality inside the route, not the theorem

A negative control on the statement itself would be: `n = 2`, `R = 1`, `ε = 6`, `u 0 = (1/2, 0)`, then `(0, 1)`, `(1, 0)` alternately; after `T = 10` rounds the second action has total `5`, and the right side is `7 · 0.6768 + (log 2)/6 ≈ 4.853`.

## N03 — Untouched text: README 4.4, lines 706–708: the closing parenthesis says "proved here" twice.

## Previous findings

The previous report, of `29c6cc1`, had no finding. Its other remarks:

- C01 — repaired: "ArithmeticTensorProductFormulaPartVI 2.5 applies 2.3 at `ε = 1` for its deck of mixers and compares it with the additive bound of 1.2." (line 751); true against that roadmap's 2.5.
- C02 — not repaired, and not this pull request's to repair: carried as C01.
- C03 — repaired: "(Freund and Schapire 1999, Sections 5 and 6.1, for play against best responses; the multiplicative bound in this form and its constants are proved here.)" (line 377).
- C04 — stands as a fact about the other pull request: carried as C02.
- N01, N02, N03 — not taken up: carried under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.3 rows against best responses, as line 751 cites it (`ε = 1`) | identity `k×k`, `R = 1`, `v = 1/k`, least-weight row each round: `k = 2, 7, 50`, least `N = 2, 14, 196` | max column sums `2, 2, 4` against `3vN = 3, 6, 11.76`; first bound's right side `2.23, 4.46, 8.56` | holds | none |
| same, `ε = 1/4` | identity `7×7`, `N = 218` | max column sum `32` against `(1+2ε)vN = 46.71`; first bound `42.69` | holds | none |
| same, one column | `k = 1`, `N = 1` | sum `1` against `3` | holds | none |
| consumer sentence (line 751) against ArithmeticTensorProductFormulaPartVI 2.5 | `ε = 1`, `R = (k+1)·2^k`, `v = k+1`, at most `2^(n+l) ≤ e^(n+l)` columns | `R/v = 2^k`; `N = (n+l+1)·2^k ≥ (R/v)(n+l) ≥ (R/v) log #columns`; sum `≤ 3Nv` | 2.3's hypotheses hold; the sentence is true, and so is "compares it with the additive bound of 1.2" (that roadmap's 2.5, second paragraph) | none |
| credit in 2.3 (line 377) | FreundSchapire1999 Section 5 (lines 334–364), Section 6.1 (lines 379–393) | Section 5: the learner against an environment maximising its loss each round; Section 6.1: those answers may be pure, so their average is sparse; bounds there additive (`Δ_{T,n}`) | "for play against best responses" supported; the multiplicative form is not in those sections, as the sentence says | none |
| "No roadmap on main consumes these targets" (line 748) | *Needs:* lines on `main` | five lines of four roadmaps cite 1.1, 3.1, 3.2 or Conventions | false on `main`; untouched | C01 |

The rows of the previous review for the untouched statements stand as in the previous review, of `29c6cc1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 (this roadmap) | no other roadmap; its own 1.1, 1.2 | yes | yes | unchanged since `29c6cc1` |
| ArithmeticTensorProductFormulaPartVI 2.5 | RegretMinimizationAndEquilibria §2.3 | yes | yes | rows against best responses at `ε = 1` |
| ArithmeticTensorProductFormulaPartVI 2.5 | RegretMinimizationAndEquilibria §1.2 | yes | yes | comparison only |

- Source locators checked against the text: 1 (FreundSchapire1999, Sections 5 and 6.1; the copy is headed "Games and Economic Behavior, 29:79-103, 1999"). Of the seeded sample only 2.3 lies in the change. The locator is the one 2.2 already gives (line 340), and the work is in the References.
- Library declarations opened at the pin: none new; the change touches no Lean statement and names no declaration.
- Cross-roadmap citations resolved: 3 (table), at this pull request's own head of ArithmeticTensorProductFormulaPartVI.
- Change since `29c6cc1`: 4 README lines inserted, 1 replaced; `Suggested.lean` and `metadata.toml` unchanged. Nothing changes outside this folder and the pull request's own new folder. No layer, item or id removed or renumbered against the merge base; no fingerprint of an existing unit changes.
- Automatic checks: all passed in the worker's run. Dependency check, my run: `depcheck: 121 roadmaps, 552 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01`. No supplier gap.
- Elaboration of `Suggested.lean`: 31 `sorry` warnings and nothing else.
- Pull request text against this head: the title names the roadmap the pull request adds; the paragraph on the supplier addition (one section 2.3 at the end of Layer 2, two declarations appended, one sentence in the list of downstream consumers, nothing else in the folder; the other pull request's 2.3 and the order) is true at this head, and no change of this folder is left unstated.
- Filed text: none found.

Overlap check: read ApproximateNashEquilibria, PotentialGamesAndPriceOfAnarchy, OnlineConvexOptimization (main), ZeroSumStochasticGames, KakutaniFixedPointAndContinuousGames, VariationalInequalities (open); nothing shared, as in the previous review; the change adds no object.

Source independence: changed passages only; 2 passages (the credit in 2.3, the consumer sentence) compared with 1 source (FreundSchapire1999, Sections 5 and 6.1), none shared. Largest share of locators: CesaBianchiLugosi2006, as in the earlier reviews. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: 2.3 is the solution of a matrix game by multiplicative weights against pure best responses (Freund and Schapire 1999, Sections 5–6.1), with multiplicative error. Layers 1–4 state results of Blackwell 1956, Hart and Mas-Colell 2000, Blum and Mansour 2007 and Zinkevich et al. 2007. Rests on the README and FreundSchapire1999 as read.

Scope: mainstream mathematics — the change adds 2.3, multiplicative weights against best responses. Freund and Schapire, Games Econom. Behav. 29 (1999), Theorem 1 and Sections 5–6.1, state the method (loss form, additive error); venue read on the author copy's first page. The roadmap's other sources are refereed (earlier review).

## Filed text

Filed text: none found.

## Not verifiable

- The published pagination of Freund and Schapire 1999: the copy read is the authors' version, read by OCR, so only its section numbers were used; the README cites sections only.

## Source issues

- none

## For the human reviewers

- none
