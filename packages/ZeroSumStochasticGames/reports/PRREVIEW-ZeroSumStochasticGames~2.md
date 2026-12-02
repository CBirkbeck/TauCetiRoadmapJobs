# Review of ZeroSumStochasticGames (pull request #3424 at 9914d6d)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: the new worked example of Layer 2 gives the sup-norm error of value iteration at `k = 2` as `0.354`, which is the error at one state only; the norm is `0.5`, and the bound of 2.2 holds there with equality. The other repairs are correct: the Big Match and matching-pennies examples were recomputed exactly and agree, and the Lean file elaborates with `sorry` as its only warning. There are two small corrections (the description still calls the twelve copies token-identical; a docstring speaks of a Mathlib payoff the pin does not have) and no format note. The Szepesvári–Littman report remains unread, as before, and is left to the human reviewers.

## R01 (P2) — In the Examples of Layer 2, `‖T² 0 − v⋆‖` is `0.5`, not `0.354`

The last sentence of the example (README lines 220–221) says: "The bound `‖T^k 0 − v⋆‖ ≤ γ^k ‖v⋆‖` from 2.2 reads `0.354 ≤ 0.5` at `k = 2`." The norm is the sup norm over the three states (Conventions), and the same paragraph places `‖v⋆‖ = 2` at the absorbing state paying `1`. At that state `T v = 1 + γ v`, so `T 0 = 1`, `T² 0 = 3/2`, and the error is `2 − 3/2 = 1/2`. At the non-absorbing state the error is `4 − 2√2 − 9/11 ≈ 0.3534`, and at the absorbing state paying `0` it is `0`. So `‖T² 0 − v⋆‖ = 0.5`: the left side printed is the error at one state, and a reader who uses the example to test an implementation of the norm or of the bound gets a different number. The other values of the paragraph are right: `T 0 = 1/2`, `T² 0 = 9/11` (the value of `[[1/4, 3/2], [3/2, 0]]` is `(9/4)/(11/4)`), and the fixed point solves `x = 8/(8 − x)`, that is `x² − 8x + 8 = 0`, with root `4 − 2√2` in `[0, 2]`.

The smallest change: "At `k = 2` the error is `0.354` at the non-absorbing state and `1/2` at the absorbing state paying `1`, so `‖T² 0 − v⋆‖ = 0.5 = γ² ‖v⋆‖`: the bound of 2.2 holds with equality." (It is an equality for every `k`: at that state `T^k 0 = 2(1 − γ^k)`.)

## C01 — The description still says the twelve copied definitions are token-identical to the suppliers

The description says the review "checked that the twelve copied definitions and the copied bound are token-identical to the two suppliers on main", and lists `Matrix.payoff` among the 12 definitions "copied verbatim". At this head the copy of `Matrix.payoff` (`Suggested.lean`, lines 47–50) is declared in this roadmap's namespace with a docstring of its own, while the supplier declares `_root_.Matrix.payoff`; the body is the same. Would read correctly as: "eleven copied definitions and the copied bound are token-identical; `Matrix.payoff` has the supplier's body and is declared in this roadmap's namespace, so the two Lean files share no declaration name".

## C02 — The docstring of `Matrix.payoff` refers to a Mathlib payoff that the pinned Mathlib does not have

The docstring (`Suggested.lean`, line 47) now says "in the shape of Mathlib's matrix-game payoff". A search of the pinned Mathlib for a matrix-game payoff finds none; the supplier's module docstring says its name and orientation are those of a proposal to Mathlib, made so that a later Mathlib declaration can take its place. A reader who looks for the library declaration finds nothing. "With the name and orientation RegretMinimizationAndEquilibria 2.1 gives it, and general index types" says what is true at the pin.

## Previous findings

- C01 — repaired: `def Matrix.payoff` inside `namespace TauCetiRoadmap.ZeroSumStochasticGames`; its elaborated name is `TauCetiRoadmap.ZeroSumStochasticGames.Matrix.payoff`, and the three uses read `Matrix.payoff M x y`. The description was not updated (C01 above).
- C02 — repaired: "exact identities for `K ≥ 1`; at `K = 0`, `p = 1`, the mean is `1` after `L` and `0 = f(0)` after `R`".
- C03 — repaired: `LipschitzWith.of_dist_le_mul`, `Mathlib/Topology/MetricSpace/Lipschitz.lean` (line 49 at the pin).
- N01 — repaired: the pull-request number is gone from the docstring; the new wording names a Mathlib object the pin lacks (C02 above).
- N02 — partly repaired: Layers 5 and 6 now give values, all correct, and the page is "p. 2–3"; the Layer 2 example gives values, one of them wrong (R01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 2 Examples (2.2 on Example 1, `γ = 1/2`) | three states, `k = 1, 2`; fixed point | non-absorbing: `1/2`, `9/11`, `v⋆ = 4 − 2√2 ≈ 1.1716`; absorbing-1: `1`, `3/2`, `v⋆ = 2`; errors `0.3534`, `0.5`, `0`; bound `0.5` | norm is `0.5`, README says `0.354` | R01 |
| Layer 5 Examples (5.1, matching pennies) | one state, any `γ < 1` | value of `[[1+γv, −1+γv], [−1+γv, 1+γv]]` is `γv`; `v = γv` gives `0`; `Q⋆ = reward + γ·0` | holds | none |
| Layer 6 Examples (6.1, `M = 2`) | all `2^T` sequences, `T = 1, 2, 4, 10`, exact rationals | minima `1/9` (`L`), `4/9` (`LL`), `10/9` (`LLRL`, tied with `LLRR`), `28/9` (`LLRL…`, tail free after absorption); bounds `−2/3, −1/3, 1/3, 7/3` | holds | none |
| 6.1 route, Lemma 1.9 step | `K = 0`; `K = 1` | `K = 0`: `p = 1`, mean `1` after `L`, `0` after `R`, `f(0) = 0`; `K = 1`: `1/4 + 3/4·0 = 1/4 = f(1)` | holds | none |
| 1.2 `matrixValue`, `IsRowOptimal`, `IsColOptimal` | elaborated types after the renaming; `rfl` probe on `matrixValue !![0] = 0` | types unchanged (`[Fintype ι] [Fintype κ]`, `Matrix ι κ ℝ → ℝ`); `rfl` fails | holds | none |
| Layer 1 Examples locator | Renault's Example 1 | begins Renault2019 line 70 (p. 2), continues past the page break at line 73 (p. 3) | holds | none |

The rows of the previous review, of `43450dd`, stand for the untouched statements.

- Source locators checked against the text: 1 changed locator (Renault 2019, p. 2–3; Renault2019 lines 70–73). The Szepesvári–Littman locators are untouched and remain unverified.
- Library declarations opened at the pin: `LipschitzWith.of_dist_le_mul` (`Mathlib/Topology/MetricSpace/Lipschitz.lean`, line 49); search of the pinned Mathlib and Tau Ceti for a matrix-game payoff: none.
- Cross-roadmap citations resolved: `Matrix.payoff` at RegretMinimizationAndEquilibria 2.1 on main (`_root_.Matrix.payoff`, same body).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: 9 `sorry` warnings, nothing else. `#check @name` on the 4 declarations the diff touches: types as in the README.
- No file changed outside the folder; no layer added, removed or reordered.
- Overlap check: read MarkovDecisionProcesses, RegretMinimizationAndEquilibria, PolicyGradientMethods, CooperativeGames (main), ExtensiveFormGames, RepeatedGamesAndBargaining, FictitiousPlay, ApproximateNashEquilibria, ReinforcementLearningConvergence (open) as in the previous review; nothing shared, and the change adds no object. The renaming removes the one declaration name this file shared with RegretMinimizationAndEquilibria.

Source independence: changed passages only; 5 passages compared with 1 source (Renault 2019), none shared; largest share Renault 2019, 11 of 17 locators; arrangement not compared again (no layer added, removed or reordered). Szepesvári–Littman 1996 could not be read.

Research link: Shapley's 1953 theorem on discounted stochastic games and Blackwell–Ferguson's 1968 Big Match strategy, the base of the Bewley–Kohlberg limit theory and the Mertens–Neyman 1981 uniform value (Renault 2019, Theorems 1.5 and 1.10); rests on the README's Scope and Renault2019 lines 276, 465.

## Not verifiable

- Szepesvári–Littman 1996 (Brown CS-96-11): no legal copy was found in the previous review; its six locators (2.1, 2.2, 3.2, 4.1, 4.2, 5.1) are untouched by this change and remain unverified.
- The outside Lean developments named in the Scope and the description were not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Szepesvári–Littman 1996, a technical report cited for 6 of 17 locators (2.1, 2.2, 3.2, 4.1, 4.2, 5.1), could not be read legally; wording and locators were not checked against it.
- **Scope.** The two sources with locators are an arXiv tutorial (Renault 2019) and a technical report; the refereed primary papers (Shapley 1953, Blackwell–Ferguson 1968, Condon 1992) are listed in the README's References without locators.
- **Licence.** The README's Scope credits an outside Lean library, `elazarg/GameTheory` (Apache-2.0), for the facts of 2.1 and 2.2 and says its own definitions have another shape; the repository was not opened, so the Lean was not compared with it.
