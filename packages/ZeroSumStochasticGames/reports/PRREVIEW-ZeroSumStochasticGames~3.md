# Review of ZeroSumStochasticGames (pull request #3424 at ed64b7d)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the two small corrections with it. The Layer 2 example now gives the sup-norm error of value iteration at `k = 2` as `0.5 = γ² ‖v⋆‖`, which was recomputed exactly at all three states, and the docstring of `Matrix.payoff` no longer refers to a Mathlib declaration the pin lacks. There is no finding and no small correction, and one format note (an over-long docstring line). The Szepesvári–Littman report remains unread, as before, and is left to the human reviewers.

## N01 — One docstring line of `Suggested.lean` is 144 characters long and names the supplier twice

The docstring of `Matrix.payoff` (`Suggested.lean`, line 48) runs to 144 characters and says "RegretMinimizationAndEquilibria 2.1" twice in one sentence pair. Would read as: "The expected payoff `x ⬝ᵥ (M *ᵥ y)` with general index types. (Copied from RegretMinimizationAndEquilibria 2.1, with its name and orientation; there it is declared in the root namespace, here in this roadmap's namespace.)", wrapped at 100 characters.

## Previous findings

- R01 — repaired: "At `k = 2` the error is `0.354` at the non-absorbing state and `1/2` at the absorbing state paying `1` (where `T^k 0 = 2(1 − γ^k)`), so `‖T² 0 − v⋆‖ = 0.5 = γ² ‖v⋆‖`".
- C01 — repaired: the description now says "`Matrix.payoff` keeps the supplier's body but is declared in this roadmap's namespace, so the two Lean files share no declaration name".
- C02 — repaired: "with the name and orientation that RegretMinimizationAndEquilibria 2.1 gives it, and general index types"; the line is now over-long (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 2 Examples (bound of 2.2 on Renault's Example 1, `γ = 1/2`) | three states, `k = 1, 2, 3`; fixed point | absorbing-1: `T^k 0 = 1, 3/2, 7/4 = 2(1 − γ^k)`, errors `1, 1/2, 1/4 = γ^k · 2`; non-absorbing: `1/2`, `9/11`, `v⋆ = 4 − 2√2 ≈ 1.17157`, error `0.35339`; absorbing-0: `0` | sup norm at `k = 2` is `0.5 = γ² ‖v⋆‖`; holds | none |
| Layer 2 Examples, `T² 0 = 9/11` | matrix after one step, `T 0 = (1/2, 1, 0)` | entries `[[0 + 1/4, 1 + 1/2], [1 + 1/2, 0]]`; value `(−9/4)/(−11/4) = 9/11` | holds | none |
| 2.2 Check, Renault's formula at `γ = 1/2` | `λ = 1/2` | `1/((1 − γ)(1 + √(1 − γ))) = 2/(1.70711) = 1.17157 = 4 − 2√2`; `x² − 8x + 8` at that root: `0` to 1e-15 | agrees with the example | none |
| 1.2 `Matrix.payoff` (docstring changed) | elaborated type; supplier's declaration on main | `{ι κ} [Fintype ι] [Fintype κ] : Matrix ι κ ℝ → (ι → ℝ) → (κ → ℝ) → ℝ`, body `x ⬝ᵥ (M *ᵥ y)`; supplier: `_root_.Matrix.payoff`, same body, README §2.1 | docstring true at the pin | N01 |

The rows of the previous review, of `9914d6d`, stand for the untouched statements.

- Source locators checked against the text: 1 (Renault's Example 1, Renault2019 lines 70–82, pp. 2–3: one non-absorbing state, absorbing payoffs `1` and `0`); the formula `v_λ = 1/(1 + √λ)` at Renault2019 line 188. No locator was added or changed.
- Library declarations opened at the pin: a search of the pinned Mathlib for a matrix-game payoff finds none, as the repaired docstring now implies.
- Cross-roadmap citations resolved: RegretMinimizationAndEquilibria 2.1 on main (`_root_.Matrix.payoff`, `Suggested.lean` line 184; heading "2.1 The minimax theorem for matrix games").
- Dependency check: `depcheck: 37 roadmaps, 287 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: 9 `sorry` warnings, nothing else. The diff changes no statement; the elaborated type of `Matrix.payoff` is as in the README.
- No file changed outside the folder; no layer added, removed or reordered; the title and description agree with this head.
- Overlap check: read MarkovDecisionProcesses, RegretMinimizationAndEquilibria, PolicyGradientMethods, CooperativeGames (main), ExtensiveFormGames, RepeatedGamesAndBargaining, FictitiousPlay, ApproximateNashEquilibria, ReinforcementLearningConvergence (open) as in the previous reviews; nothing shared, and the change adds no object.

Source independence: changed passages only; 2 passages compared with 1 source (Renault 2019), none shared; largest share Renault 2019, 11 of 17 locators; arrangement not compared again (no layer added, removed or reordered). Szepesvári–Littman 1996 could not be read.

Research link: Shapley's 1953 theorem on discounted stochastic games and Blackwell–Ferguson's 1968 Big Match strategy, the base of the Bewley–Kohlberg limit theory and the Mertens–Neyman 1981 uniform value (Renault 2019, Theorems 1.5 and 1.10); rests on the README's Scope and Renault2019 lines 276, 465.

## Not verifiable

- Szepesvári–Littman 1996 (Brown CS-96-11): no legal copy was found in the earlier reviews; its six locators (2.1, 2.2, 3.2, 4.1, 4.2, 5.1) are untouched by this change and remain unverified.
- The outside Lean developments named in the Scope and the description were not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Szepesvári–Littman 1996, a technical report cited for 6 of 17 locators (2.1, 2.2, 3.2, 4.1, 4.2, 5.1), could not be read legally; wording and locators were not checked against it.
- **Scope.** The two sources with locators are an arXiv tutorial (Renault 2019) and a technical report; the refereed primary papers (Shapley 1953, Blackwell–Ferguson 1968, Condon 1992) are listed in the README's References without locators.
- **Licence.** The README's Scope credits an outside Lean library, `elazarg/GameTheory` (Apache-2.0), for the facts of 2.1 and 2.2 and says its own definitions have another shape; the repository was not opened, so the Lean was not compared with it.
