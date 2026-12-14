# Review of LinearQuadraticControl (pull request #6218 at 6ddd176)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the previous review of this same head, so this round read the title and description against the head and against what they cite. Accepted with no finding. There are four small corrections, none blocking: two sentences of the description have been overtaken (the library theorem is now renamed on Tau Ceti main, and KalmanLQGAndSeparation's open head now uses the new name), and two remarks on untouched text are carried from the previous review for a separate pull request. Nothing is left for a human to decide.

## C01 — The description says the library still has `TauCeti.isLeast_lqCost` and that the renaming pull request is not open; Tau Ceti main now has `TauCeti.isLeast_lqrCost`

A reader of the section on the order of merging concludes that one of the six names will disagree with the library after this merges. The sentences are "that is a follow-up Tau Ceti PR, to be opened after TauCetiProject/TauCeti#59633 merges (it is not open yet). Until it lands, the library has `TauCeti.isLeast_lqCost`", and the table row "`TauCeti.isLeast_lqCost`, to be renamed `TauCeti.isLeast_lqrCost`". The row is right at the commit it names (`36c3a6a`, where `Regulator.lean` declares `isLeast_lqCost`), but Tau Ceti main now declares `theorem isLeast_lqrCost` in `TauCeti/LinearAlgebra/Matrix/Control/Regulator.lean`, by the commit "rename isLeast_lqCost to isLeast_lqrCost (#60096)", and no `isLeast_lqCost` remains in that file. The right text: "the library theorem has since been renamed (TauCetiProject/TauCeti#60096), so all six names agree with Tau Ceti main once this merges"; the sentence in "Why" that #59633 "does not rename it, because the name is pinned here; this PR moves the pin" would then say that the rename has landed.

## C02 — The description says KalmanLQGAndSeparation names a target `lqCost_noise_eq`; at its open head the target is `lqrCost_noise_eq`

The sentence "Open PR #3303 (KalmanLQGAndSeparation) names a new target `lqCost_noise_eq`" sends a reader to look for a clash that is no longer there: at that pull request's head the README (the target in its section on the cost with noise, line 258) and `Suggested.lean` (line 219) both read `lqrCost_noise_eq`, and `lqCost` no longer occurs in its folder. The right text: "Open PR #3303 (KalmanLQGAndSeparation) has renamed its target to `lqrCost_noise_eq`; nothing remains to align."

## C03 — Untouched text: the bound in the route of 3.1 uses IterativeMethodsForLinearSystems 1.2, which the dependency lines of 3.1 omit

Carried from the previous review, unchanged; for a separate pull request. The route of 3.1 bounds the `j`-step cost of a stabilizing feedback by `x₀ᵀ W x₀` with `W` the Stein solution; the `j`-step cost is `x₀ᵀ (W − (Lᵀ)ʲ W Lʲ) x₀`, so the bound needs `W ⪰ 0`, which comes from `Lʲ → 0` (IterativeMethodsForLinearSystems 1.2). Section 4.3 lists it for the same step; the *Needs:* line of 3.1 (line 364), the Dependencies of Layer 3 and the sentence "Used in 2.3, 2.4, 4.2 and 4.3" of the IterativeMethodsForLinearSystems contract do not. Adding 1.2 in those three places repairs it.

## C04 — Untouched text: the pinned Tau Ceti has the five filter maps that `Suggested.lean` copies

Carried from the previous review, unchanged; for a separate pull request. "Nothing from Tau Ceti is used" (line 643) and the scope sentence that Tau Ceti has no Riccati equation tell an implementer the library has nothing of the recursion. At the pin, `TauCeti/LinearAlgebra/Matrix/Control/Riccati.lean` declares `Matrix.innovationCov`, `Matrix.kalmanGain`, `Matrix.measurementUpdate`, `Matrix.timeUpdate` and `Matrix.riccatiMap`, with `Matrix.PosSemidef.riccatiMap` and `Matrix.riccatiMap_sub_posSemidef`. Narrowing the scope sentence to the algebraic Riccati equation, stabilizability and detectability, and listing these declarations under "From Tau Ceti", would make both sentences true; importing that module in place of the copies in `Suggested.lean` (lines 29–61) is an option.

## Previous findings

The previous review had no finding; its three small corrections:

- C01 (description placed the Galerkin cost in §6) — repaired: the description now reads "the Galerkin linear-quadratic cost of MixedAndNonconformingFiniteElements Layer 3", which is where main defines it (README line 243, `lqCost` at line 247).
- C02 (dependency lines of 3.1) — not repaired, untouched text: written again as C03.
- C03 (Tau Ceti's filter maps) — not repaired, untouched text: written again as C04.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 `isLeast_lqrCost`, `lqrCost_eq_iff` (cited by the description's table; no statement changed) | scalar `A=B=Q=R=1`, `S=0`, `N=2`, `x₀=1`; scalar `A=2`, `B=R=S=1`, `Q=0`, `N=1`, `x₀=1` | first: `P = (3/2, 1, 0)`, `K = (−1/2, 0)`, feedback cost `1+1/4+1/4 = 3/2`; `u=0` costs `2 = 3/2 + 2·(1/2)²`. Second: `P(0)=2`, `K=−1`, feedback cost `2`; `u=0` costs `4 = 2 + 2·1²` | holds, both directions | none |
| C01: library name | `Regulator.lean` at `36c3a6a` and on Tau Ceti main | `36c3a6a`: `theorem isLeast_lqCost`; main: `theorem isLeast_lqrCost`, old name absent | description overtaken | description sentence |
| C02: KalmanLQGAndSeparation target | its open head | README line 258 and `Suggested.lean` line 219: `lqrCost_noise_eq`; 0 occurrences of `lqCost` | description overtaken | description sentence |

The rows for the untouched statements stand as in the previous review, of `6ddd176`.

No section changed since the previous review, so there is no new supplier citation to tabulate; the previous review's four rows (KalmanFiltering 1.1, 1.3; LinearSystemsAndControl 1.3; KalmanFiltering 1.2) stand.

- Description against the diff: README lines 99, 141, 143, 163, 370, 374, 376 and `Suggested.lean` lines 82, 104, 109, 112, 115, 120, 166, 200, 203, 206, 209, 213 are exactly the 19 changed lines; merge base `a1b4c2c`; 0 residual `lqCost` in either file; `Suggested.lean` imports only Mathlib and opens `namespace TauCetiRoadmap.LinearQuadraticControl`; only the two named files changed, nothing outside the folder.
- Library declarations opened: Tau Ceti main `Control/Regulator.lean` (`lqrCost`, `lqrCost_eq_iff`, `isLeast_lqrCost`) and `Control/InfiniteHorizon.lean` (`lqrCostInf`, `lqrCostInf_eq_iff`, `isLeast_lqrCostInf`): all six names of the description's third column now exist there. The roadmap's pin `f98bd9c` has neither file; its `TauCeti/NumericalAnalysis/Galerkin/LinearQuadraticControl.lean` has the Galerkin `lqCost`.
- Generated files: `STATUS.md` (lines 16, 29) says what the description quotes from it and links `TauCeti.isLeast_lqCost`; the description's statement that these are left alone agrees with the diff.
- Other roadmaps: across main and the open heads, `lqCost` outside this folder is only MixedAndNonconformingFiniteElements's Galerkin cost (main and one open revision of it).
- Automatic checks: all passed. Dependency check: `depcheck: 26 roadmaps, 109 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 14 `sorry` warnings and nothing else.

Overlap check: read KalmanLQGAndSeparation, KalmanFiltering and LinearSystemsAndControl (and MixedAndNonconformingFiniteElements for the name); nothing shared. KalmanLQGAndSeparation names this roadmap as owner of the deterministic regulator.

Source independence: changed passages only: none changed since the previous review, so 0 passages compared; largest share Sontag1998, 11 of 23 locators, as the previous review counted; arrangement not compared (no layer added, removed or reordered).

Research link: the targets are the discrete-time linear-quadratic regulator, the algebraic Riccati equation and the steady-state filter as in Anderson–Moore (1979, 1989) and Sontag (1998, Lemma/Exercise 8.4.4, Proposition 5.5.6); they are prerequisites of linear-quadratic-Gaussian control, which KalmanLQGAndSeparation builds on them. Rests on the README's references and Sontag as read.

## Not verifiable

- Anderson–Moore, *Optimal Control* and *Optimal Filtering* locators: no legal copy available to the previous review; untouched text, not reread this round.
- The description's account of TauCetiProject/TauCetiReviewSite#1312 and of what reviewers of TauCetiProject/TauCeti#59633 asked for, and of which files this repository's continuous integration compiles on a pull request: these lie outside the folder and the pinned libraries and were not read, so the description's sentences about them are neither confirmed nor contradicted.

## Source issues

- none

## For the human reviewers

- none
