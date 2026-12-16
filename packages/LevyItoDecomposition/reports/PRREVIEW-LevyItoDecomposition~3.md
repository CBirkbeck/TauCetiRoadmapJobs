# Review of LevyItoDecomposition (pull request #6323 at f1f7ab3)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 14 lines changed since `e88245d`, and the change is correct. The one small correction of the previous review (Checks stating as identities what holds only almost surely) is repaired by a new convention, and the two reworded passages (step 2 of the route of 4.1, the negative control of 5.3) were recomputed and are true. There is no finding, no small correction and no format note. One point remains for the human reviewers, carried from the previous review: the README's account of external Lean developments was checked for one repository only.

## Previous findings

- No finding (R01, …) was open: the previous review accepted `e88245d` with one small correction.
- C01 — repaired: Conventions now say "an identity between random measures or processes, or a statement about their paths, made in a Check or a route holds almost surely", which covers the Checks of 4.1 and 4.2; the Check of 3.2 keeps its named outcome `ω₀`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, the almost-sure default | Check of 3.2 on `Ω = {ω₀, ω₁}`; Checks of 4.1 (Poisson, Brownian), 4.2 (`ν = δ_1`, `ν = 0`) | `M^n_1(ω₀) = ∑_{k ≤ n} 1/k ≠ 0` stays a claim about `ω₀`; `M_t = X_t − t`, `L = 0`, `Y_t = N((0,t] × ℝ)`, `Y = B` hold a.s. for all `t` | consistent; no Check contradicted | none |
| 4.1 route, step 2 ("On every path") | a càdlàg path with jumps `2, 1, 1/2, 1/3`; `n = 0, 1` | `S_0 = ∅`: `M^0` no jumps, `L` jump `2`, `G^0` jumps `1, 1/2, 1/3 ≤ 1`; `S_1 = (1/2, 1]`: `M^1` jump `1`, `G^1` jumps `1/2, 1/3 ≤ 1/2` | true pathwise: finitely many jumps above `1/(n+1)` on `(0, t]`, compensator `t ∫_{S_n} r dν` continuous | none |
| 4.1 Check, the convention | Poisson rate `1`, split at `≤ 1` and at `< 1` | `(1, 0, δ_1)`; `M_t = X_t − t`, `L = 0`, `G_t = t = bt` a.s.; other split: `M = 0`, `L = X`, `G = 0 ≠ t` | holds | none |
| 5.3 negative control | `X_t = P_t + t`, `P` Poisson rate `1` | `ψ(u) = iu + e^{iu} − 1 = 2iu + (e^{iu} − 1 − iu)`: triplet `(2, 0, δ_1)`; jump integral `P_t` a.s.; `X_t − P_t = t`; `∫_{|x| ≤ 1} x dδ_1 = 1 ≠ 2` | both sides of the iff false | none |
| 5.3 first Check (beside it) | Poisson rate `1` | `b = 1 = ∫_{|x| ≤ 1} x dδ_1`, `ν` finite, `σ² = 0`; `X_t = N((0,t] × ℝ)` a.s. | both sides true | none |

The rows for the untouched statements stand as in the previous review, of `e88245d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | LevyProcesses §1.2 | yes, on main | yes: `charFun μ_t u = exp(t ψ(u))` for a triplet of `X_1` | *Needs:* line unchanged |
| 4.1 | LevyProcesses §2.2 | yes, on main | yes: `ν = 0`, `σ² > 0` gives `((X_t − bt)/σ)_t` Brownian | |
| 4.1 | ShotNoiseAndCampbellTheorem §1.5 | yes, on main | yes: characteristic functional for `∫ min(|f|, 1) dΛ < ∞` | |

Section 5.3 and the Conventions cite no other roadmap.

- Changed passages read in full: 3 (the new convention, step 2 of the route of 4.1, the negative control of 5.3), and every Check and route sentence with "almost surely", "every path" or `ω₀` read against the new convention.
- Source locators: none added or changed by the diff; none re-read this round. The seeded sample falls in the changed passages only at 4.1 and 5.3, whose statements and locators are unchanged.
- Cross-roadmap citations resolved again on main: 3 (table above).
- Dependency check: `depcheck: 35 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; the only note is the bare `import Mathlib`, which is not a remark. Against the merge base the pull request changes three files, all in `TauCetiRoadmap/LevyItoDecomposition/`.
- Elaboration of `TauCetiRoadmap/LevyItoDecomposition/Suggested.lean`: 12 `sorry` warnings, no error. The file is unchanged since `e88245d`, so the `#check` comparison and the one-tactic probe of the previous review stand and were not re-run.
- Pull request text: title and description read against this head; no sentence is contradicted (the Check of 4.1 still detects the other truncation; the twelve targets and six definitions are unchanged), and the change adds or removes no section, declaration or supplier.

Overlap check: read LevyProcesses, StableSupremumLadder, SpectrallyPositiveLevyProcesses, SkorokhodSpace, ShotNoiseAndCampbellTheorem (scope as in the previous review; this round the cited sections of LevyProcesses and ShotNoiseAndCampbellTheorem were opened again); the jump measure of a path is shared with StableSupremumLadder §1.2, its owner, and is cited; nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 3 passages, none taken from a source (a convention of the roadmap's own, a rewording of its own route step, a Check on an explicit process); not set beside the source texts this round. As in the previous review: largest share Schilling, 11 of 15 locators; contents compared with Schilling Chapters 7–9: independent. No layer added, removed or reordered.

Research link: The targets are the Lévy–Itô decomposition as in Schilling (2016), Theorem 9.12, and Bretagnolle (1973, tr. Ouwehand), Theorem 3.12; §5.1 supplies the sum-of-jumps representation that StableHeightProcess §1.3 works around. Rests on the README's References and Consumers paragraph and the two texts read in the previous review.

## Not verifiable

- The "Prior formalization" paragraph of Scope for google-deepmind/formal-papers and formal-papers-2024: not opened (unchanged text; as in the previous review).
- "No public Lean development proves the decomposition of a given Lévy process" (Scope): a claim about all public repositories; not checkable.

## Source issues

- none

## For the human reviewers

- Licence: the README (Scope, "Prior formalization") names three public Lean repositories with related statements (Apache-2.0, Apache-2.0, MIT) and the description says nothing is copied; `Suggested.lean` was compared with none of their files beyond the previous review's reading of `LevyJumpPath.lean`.
