# Review of LinearQuadraticControl (pull request #6218 at 6ddd176)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `a1b4c2c`. The change renames the two regulator costs and the four theorems named after them (`lqCost` → `lqrCost` throughout) and does nothing else: every changed line was read, no statement, hypothesis or definition body changes, no old name is left in either file, and no roadmap on main or at an open head cites the old names. `Suggested.lean` elaborates with `sorry` as its only warning, the six renamed signatures agree with the README, the six statements were recomputed on exact instances, and the Sontag locators of 1.1, 1.2 and 3.2 were read in the text. Accepted with no finding and three small corrections, none blocking: a wrong section number in the description, and two remarks on untouched text that the previous review already made and that this head (the same head) leaves as they were. Nothing is left for a human to decide.

## C01 — The description places the Galerkin cost in §6 of MixedAndNonconformingFiniteElements; it is in Layer 3 there

A reader who follows the pointer to confirm that `TauCeti.lqCost` is a different object lands in the layer on `H(div)` and mixed methods for diffusion. The sentence is "the Galerkin linear-quadratic cost of MixedAndNonconformingFiniteElements §6". On main that roadmap defines `lqCost Q q_d α (y, u)` at the head of "Layer 3: linear-quadratic optimal control" and states `exists_isMinOn_lqCost` there; its Layer 6 is `H(div)`. The library file named in the same sentence does declare `TauCeti.lqCost` at the pin (`TauCeti/NumericalAnalysis/Galerkin/LinearQuadraticControl.lean`). The right text is "MixedAndNonconformingFiniteElements Layer 3".

## C02 — Untouched text: the bound in the route of 3.1 uses IterativeMethodsForLinearSystems 1.2, which the dependency lines of 3.1 omit

Raised by the previous review and not changed; it is for a separate pull request. The route of 3.1 bounds the `j`-step cost of a stabilizing feedback `F` by `x₀ᵀ W x₀`, with `W` the Stein solution for `L = A + B F` and `Q' = Q + Fᵀ R F`. The `j`-step cost is `x₀ᵀ (W − (Lᵀ)ʲ W Lʲ) x₀`, so the bound needs `W ⪰ 0`. `stein_eq_iff` (LinearSystemsAndControl 5.4, as stated on main) gives the equivalence of the equation with the series formula for Schur stable `A`; positivity of `W`, or domination of the partial sums, is obtained from `Lʲ → 0`, which is IterativeMethodsForLinearSystems 1.2. Section 4.3 lists it for the same step; the *Needs:* line of 3.1 (line 364), the Dependencies of Layer 3 and the sentence "Used in 2.3, 2.4, 4.2 and 4.3" of the IterativeMethodsForLinearSystems contract do not. Adding 1.2 in those three places repairs it.

## C03 — Untouched text: the pinned Tau Ceti has the five filter maps that `Suggested.lean` copies, with their positivity and monotonicity

Raised by the previous review and not changed; it is for a separate pull request. The scope sentence "Neither Mathlib nor Tau Ceti has a Riccati equation of control or filtering, stabilizability or detectability at the pins" and "Nothing from Tau Ceti is used" (line 643) tell an implementer the library has nothing of the recursion. At the pin, `TauCeti/LinearAlgebra/Matrix/Control/Riccati.lean` declares `Matrix.innovationCov`, `Matrix.kalmanGain`, `Matrix.measurementUpdate`, `Matrix.timeUpdate` and `Matrix.riccatiMap`, with `Matrix.PosSemidef.riccatiMap` (KalmanFiltering 1.3) and `Matrix.riccatiMap_sub_posSemidef` (KalmanFiltering 1.4). The algebraic Riccati equation, stabilizability and detectability are absent there. Narrowing the scope sentence to those three and listing the declarations under "From Tau Ceti" would make both sentences true; importing that module in place of the copies in `Suggested.lean` (lines 29–61) is an option.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `lqrCost` (renamed, body unchanged) | scalar `A=B=Q=R=1`, `S=0`, `N=2`, `x₀=1`, `u=0` | cost `1+1+0 = 2`; cost-to-go `P = (3/2, 1, 0)`; iterates `0, 1, 3/2, 8/5, 21/13, 55/34` | agrees with README Checks | none |
| 1.2 `isLeast_lqrCost` | same scalar; 40 random rational `2×2`, `N=3`, indefinite symmetric `Q k`, `R k`, `S`, every `M(k)` positive definite | scalar: feedback cost `3/2 = P(0)`; random: cost `= x₀ᵀP(0)x₀ + ∑ squares` exactly, squares `≥ 0`, feedback cost equals value; 0 mismatches | holds under the stated hypotheses | none |
| 1.2 `lqrCost_eq_iff` | same instances, arbitrary inputs | `K = (−1/2, 0)`; `u=0`: `2 = 3/2 + 1/2`; cost equals value exactly when the square sum is `0`, 40 of 40 | holds, both directions | none |
| 3.2 `lqrCostInf` (renamed, body unchanged) | scalar `A=B=Q=R=1`, feedback `K=−1/φ` | sum of stage costs `1.6180339887` against `φ = 1.6180339887` | agrees with README | none |
| 3.2 `isLeast_lqrCostInf` | scalar; `A=2`, `B=R=1`, `Q=0` | limit `φ` equals feedback cost; map `4P/(1+P)` from `0` stays `0`, cost of `u=0` is `0` | holds | none |
| 3.2 `lqrCostInf_eq_iff` | scalar feedback perturbed by `0.3` at step 1; `A=2`, `Q=0` | perturbed cost `1.8537 > 1.6180`; gain at `P=0` is `0`, only `u=0` costs `0` | holds, both directions | none |
| C02: bound in 3.1 | `stein_eq_iff` read on main | `j`-step cost `= x₀ᵀ(W − (Lᵀ)ʲWLʲ)x₀`; bound needs `W ⪰ 0`, from `Lʲ → 0` | dependency lines incomplete | separate pull request |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | KalmanFiltering 1.1 | yes, on main | yes: `riccatiMap A C Q R P = A (P − P Cᵀ (C P Cᵀ + R)⁻¹ C P) Aᵀ + Q` and the four auxiliary maps | control form uses `Aᵀ`, `Bᵀ` |
| 1.1 | KalmanFiltering 1.3 | yes, on main | yes: positive semidefinite for all `A`, `C` when `P`, `Q`, `R` are | |
| 1.1 | LinearSystemsAndControl 1.3 | yes, on main | yes: `discreteState` with the same recursion for constant coefficients | |
| 1.2 (route) | KalmanFiltering 1.2 | yes, on main | named as the analogous completion of the square, not used as an input | |

- Source locators checked against the text: 3, all correct. Sontag Exercise 8.2.7 (Sontag1998 line 15768, printed p. 369), Theorem 41 (line 16385, p. 384), Lemma/Exercise 8.4.4 (line 16428, p. 385; controllable, `R` positive definite, `Q` positive semidefinite, feedback `−(R + B′ΠB)⁻¹B′ΠA`, stated without proof as the README says).
- Library declarations opened at the pins: `TauCeti/NumericalAnalysis/Galerkin/LinearQuadraticControl.lean` (`TauCeti.lqCost`, the Galerkin cost); `TauCeti/LinearAlgebra/Matrix/Control/Riccati.lean` (the five maps and the two theorems of C03); `TauCeti/LinearAlgebra/Matrix/Control/DiscreteTime.lean` (`discreteState`). The pin has no `Control/Regulator.lean` and no `lqrCost`.
- Cross-roadmap citations resolved: 4 (table above). Old names: across main and the open heads, `lqCost` outside this folder occurs only as MixedAndNonconformingFiniteElements's Galerkin cost and as KalmanLQGAndSeparation's own `lqCost_noise_eq`; KalmanLQGAndSeparation cites this roadmap by 1.1, 2.1, 4.1, 4.3 and the names `isSchurStable_add_mul_lqrGain`, `tendsto_riccatiMap_iterate`, none renamed.
- The change: identifiers only; 0 residual `lqCost` in README or `Suggested.lean`; 5 layers keep ids and titles; no heading changed; no file outside the folder changed.
- Automatic checks: all passed. Dependency check output: `depcheck: 25 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: 14 `sorry` warnings and nothing else. `#check @name` on the six renamed declarations: types equal the README statements; `lqrCost` and `lqrCostInf` keep `[Fintype n] [Fintype m]` only, which is all their bodies use; the four theorems carry every hypothesis explicitly.
- One-tactic probe: `simp` with `IsLeast`, `lowerBounds` and the cost unfolded leaves the existence and lower-bound goals of `isLeast_lqrCost`; `simp [lqrCostInf]` leaves `lqrCostInf_eq_iff` open. Not padding.
- Pull request text against the head: rename table, line lists and files touched agree with the diff; the statement that #3303 names `lqCost_noise_eq` is right; one slip (C01).

Downstream use: `isLeast_lqrCost`, 6 clauses: time-varying data → binders of 1.2; state → 1.1 `ltvState`; cost → 1.1 `lqrCost`; `P(k)` → 1.1 `valueMatrix` over KalmanFiltering 1.1 `riccatiMap`; symmetry and positive definiteness of `M(k)` → Mathlib `Matrix.IsHermitian`, `Matrix.PosDef`; least value → Mathlib `IsLeast`.

Overlap check: read KalmanLQGAndSeparation, MixedAndNonconformingFiniteElements, KalmanFiltering and LinearSystemsAndControl; nothing shared. KalmanLQGAndSeparation names this roadmap as owner of the deterministic regulator; the Galerkin `lqCost` is a different object, and after the rename the two no longer share a short name.

Source independence: changed passages only: 7 README lines and 12 Lean lines, all identifier renames, compared with 1 source (Sontag 8.2.7, 8.4.4, Theorem 41), none shared; largest share Sontag1998, 11 of 23 locators, unchanged by the diff; arrangement not compared (no layer added, removed or reordered).

Research link: the targets are the discrete-time linear-quadratic regulator, the algebraic Riccati equation and the steady-state filter as in Anderson–Moore (1979, 1989) and Sontag (1998, Lemma/Exercise 8.4.4, Proposition 5.5.6); they are prerequisites of linear-quadratic-Gaussian control, which KalmanLQGAndSeparation builds on them. Rests on the README's references and Sontag as read.

## Not verifiable

- Anderson–Moore, *Optimal Control*, §2.4, pp. 28–32, equations (2.4-11) to (2.4-14), cited in 1.1 and 1.2: no copy in the sources cache and the sources service found no legal source. The change alters only identifiers in those sections.
- The Tau Ceti names the description attributes to Tau Ceti main (`36c3a6a`): the roadmap's pin `f98bd9c` has no `Control/Regulator.lean` or `Control/InfiniteHorizon.lean`. The folder's generated progress report links `TauCeti.isLeast_lqCost` and `TauCeti.lqrCost_eq_iff`, which agrees with the description's table.
- Anderson–Moore, *Optimal Filtering*, locators in 2.1, 2.4, 3.1 and 4.1–5.1: untouched text, not reread.

## Source issues

- none

## For the human reviewers

- none
