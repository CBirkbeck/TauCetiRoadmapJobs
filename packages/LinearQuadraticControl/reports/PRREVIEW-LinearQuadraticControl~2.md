# Review of LinearQuadraticControl (pull request #6218 at 6ddd176)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `a1b4c2c`. The change renames the two regulator costs and the four theorems named after them, and does nothing else. Every changed line was checked: no statement, hypothesis or definition body changes, no occurrence of the old names is left, and no roadmap on main or in an open pull request cites the old names. `Suggested.lean` elaborates with `sorry` as its only warning, and the six renamed signatures agree with the README. The values of the six statements were recomputed, and the Sontag locators of 1.1, 1.2 and 3.2 were checked against the text. Accepted, with no finding and three small corrections that do not block. One is a wrong section number in the description. The other two concern untouched text: the dependency line of 3.1, which the review of the text on main already raised and which is still unrepaired, and the Riccati maps that the pinned Tau Ceti now has. Nothing is left for a human to decide.

## C01 — The description puts the Galerkin cost in §6 of MixedAndNonconformingFiniteElements, but it is in Layer 3 there

The description gives this pointer so that a reader can confirm that `TauCeti.lqCost` is a different object. Followed, it lands in the layer on `H(div)` and mixed methods for diffusion. The sentence reads "the Galerkin linear-quadratic cost of MixedAndNonconformingFiniteElements §6". On main, MixedAndNonconformingFiniteElements defines `lqCost Q q_d α (y, u)` at the head of "Layer 3: linear-quadratic optimal control", and `exists_isMinOn_lqCost` is its 3.1. Its Layer 6 (6.1–6.3) is weak divergence and the mixed method for diffusion. The library file named in the same sentence, `TauCeti/NumericalAnalysis/Galerkin/LinearQuadraticControl.lean`, does define `TauCeti.lqCost` at the pin. A correct version would read "MixedAndNonconformingFiniteElements Layer 3 (§3.1)".

## C02 — Untouched text: the bound in the route of 3.1 needs IterativeMethodsForLinearSystems 1.2, which its dependency lines omit

This is the one correction from the review of this text when it was added, and it is not repaired. It sits in the README in three places: the *Needs:* line of 3.1 (line 364), the Dependencies of Layer 3 (line 409), and the IterativeMethodsForLinearSystems contract ("Used in 2.3, 2.4, 4.2 and 4.3"). An implementer who takes these lines at their word has LinearSystemsAndControl 5.4 but cannot finish the bound. The route bounds the `j`-step cost of a stabilizing feedback `F` by `x₀ᵀ W x₀`, where `W = ∑ₖ ((A + B F)ᵀ)ᵏ (Q + Fᵀ R F) (A + B F)ᵏ`. As stated on main, `stein_eq_iff` (LinearSystemsAndControl 5.4) says only that `Aᵀ P A − P = −Q` holds exactly when `P = ∑' k, (Aᵀ)ᵏ Q Aᵏ`. It asserts neither summability nor `W ⪰ 0`. Unrolling the equation gives `W = ∑_{i<j} (Lᵀ)ⁱ Q' Lⁱ + (Lᵀ)ʲ W Lʲ`, with `L = A + B F` and `Q' = Q + Fᵀ R F`. That `W` dominates the partial sums follows only once `Lʲ → 0`, which is IterativeMethodsForLinearSystems 1.2; 4.3 already lists it for the same step. The repair is to add IterativeMethodsForLinearSystems 1.2 in those three places, in a separate pull request.

## C03 — Untouched text: the pinned Tau Ceti has the five filter maps that `Suggested.lean` copies, together with their positivity and monotonicity

This concerns three places: the section `KalmanFiltering` of `Suggested.lean` (lines 29–61), the scope sentence "Neither Mathlib nor Tau Ceti has a Riccati equation of control or filtering, stabilizability or detectability at the pins", and "Nothing from Tau Ceti is used". A reader concludes that the library has nothing of the Riccati recursion, and an implementer may restate it. At the pin, `TauCeti/LinearAlgebra/Matrix/Control/Riccati.lean` declares `Matrix.innovationCov`, `Matrix.kalmanGain`, `Matrix.measurementUpdate`, `Matrix.timeUpdate` and `Matrix.riccatiMap`, with the same bodies as the copies. It also has `Matrix.PosSemidef.riccatiMap`, which is KalmanFiltering 1.3, and `Matrix.riccatiMap_sub_posSemidef`, which is the monotonicity of KalmanFiltering 1.4. The algebraic Riccati equation, stabilizability and detectability are indeed absent. A separate pull request could narrow the scope sentence to those three and list the Tau Ceti declarations under "From Tau Ceti". If preferred, it could also import that module in `Suggested.lean` in place of the copies.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `lqrCost` (renamed, body unchanged) | scalar `A=B=Q=R=1`, `S=0`, `N=2`, `x₀=1`, `u=0`; `N=0` | cost `1+1+0 = 2`; at `N=0` cost is `x₀ᵀSx₀` for every `u` (`S=[[1,2],[2,−3]]`, `x₀=(1,1)`: `2`) | agrees with README |
| 1.2 `isLeast_lqrCost` | scalar `N=2`; 37 random `2×2`, `N=3`, indefinite symmetric `Q`, `S`, `M(k)` positive definite; `A=0,B=1,Q=0,R=−1,S=2`; `N=0`; `m` empty | `P(1)=1`, `P(0)=3/2`, feedback cost `3/2`; telescoping error ≤ `1.7e−13`, 0 mismatches; `M(0)=1`, `P(0)=0`; `P(0)=S` | holds under stated hypotheses |
| 1.2 `lqrCost_eq_iff` | same instances | `K(0)=−1/2`, `K(1)=0`; `u=0` costs `2 = 3/2 + (1/2)²·2`; `N=0`, `m` empty: both sides true | holds, both directions |
| 3.2 `lqrCostInf` (renamed, body unchanged) | scalar `A=B=Q=R=1`, feedback input | sum of `ofReal` stage costs `1.618034` | agrees with README |
| 3.2 `isLeast_lqrCostInf` | scalar; `A=2,B=R=1,Q=0`; double integrator, `Q=diag(1,0)`, `x₀=(1,−1/2)` | limit `φ=1.618034` = feedback cost; limit `0`; `x₀ᵀPx₀=1.352126` = feedback cost, DARE residual `9e−16` | holds |
| 3.2 `lqrCostInf_eq_iff` | feedback perturbed at one step | scalar `1.722755 > φ`; `2×2` `1.395433 > 1.352126`; `A=2,Q=0`: `K=0`, only `u=0` costs `0` | holds, both directions |
| C02: bound in 3.1 | `stein_eq_iff` read on main | `iff` with `∑'`; no summability, no `W ⪰ 0`; tail `(Lᵀ)ʲWLʲ → 0` needs `Lʲ → 0` | dependency lines incomplete |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | KalmanFiltering 1.1 | yes, on main | yes: the five maps, same bodies as the copies | copied verbatim |
| 1.1 | KalmanFiltering 1.3 | yes, on main | yes: `riccatiMap A C Q R P` positive semidefinite for every `A`, `C` | used with `(A k)ᵀ`, `(B k)ᵀ` |
| 1.2 (route) | KalmanFiltering 1.2 | yes, on main | named as the analogous completion of the square; not used | rightly absent from *Needs:* |

- Source locators checked against the text: 3 of the changed sections, all correct with their hypotheses. Sontag Exercise 8.2.7 is on p. 369 (Sontag1998 line 15768), Theorem 41 on p. 384 (line 16385) and Lemma/Exercise 8.4.4 on p. 385 (line 16428), with the gain `−(R + B′ΠB)⁻¹B′ΠA`. The 3 Anderson–Moore *Optimal Control* locators could not be read.
- Library declarations checked at the pins: 7 Mathlib names from the *Needs:* lines of 1.1, 1.2 and 3.2, all elaborated by `#check` (`Matrix.PosDef.add_posSemidef`, `Matrix.PosSemidef.conjTranspose_mul_mul_same`, `Matrix.PosDef.isUnit`, `Matrix.transpose_nonsing_inv`, `Matrix.dotProduct_mulVec`, `Matrix.PosDef.dotProduct_mulVec_pos`, `ENNReal.ofReal_sum_of_nonneg`). In Tau Ceti: `TauCeti.lqCost` is the Galerkin cost, the Riccati module declarations are those named in C03, and there are no regulator declarations (no `valueMatrix`, `lqrGain` or `lqrCost`).
- Old names: no roadmap on main and no open head cites `lqCost`, `isLeast_lqCost`, `lqCost_eq_iff`, `lqCostInf`, `isLeast_lqCostInf` or `lqCostInf_eq_iff` of this roadmap. KalmanLQGAndSeparation's own `lqCost_noise_eq` cites only definitions from 1.1 and 2.1, and the theorems 4.1 and 4.3. MixedAndNonconformingFiniteElements's `lqCost` is the Galerkin cost.
- The change: identifiers only, with 0 residual `lqCost` in either file. The 5 layers keep their ids and titles; no heading changed; no file outside the folder changed.
- Automatic checks: all passed. Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: 14 `sorry` warnings and nothing else. The `#check @name` types of the six renamed declarations match the README. `lqrCost` and `lqrCostInf` carry only the instances they use, and no hypothesis is lost.
- One-tactic probe: `simp` with the definitions and `IsLeast` unfolded leaves goals for `isLeast_lqrCost` and `isLeast_lqrCostInf`, so neither is padding.
- Pull request text read against the head: the line lists, the rename table and the files touched agree; there is one slip (C01).

Downstream use: `isLeast_lqrCost`, 6 clauses. Time-varying data `A B Q R S N` → binders of 1.2; state → 1.1 `ltvState`; cost → 1.1 `lqrCost`; `P(k)` → 1.1 `valueMatrix` with KalmanFiltering 1.1 `riccatiMap`; symmetry and positive definiteness of `M(k)` → Mathlib `Matrix.IsHermitian` and `Matrix.PosDef`; least value → Mathlib `IsLeast`.

Overlap check: read KalmanLQGAndSeparation, MinimalRealizationsOfLinearSystems, MetzlerMatricesAndPositiveSystems, RegularSplittingsAndMMatrices, KalmanFiltering and LinearSystemsAndControl; nothing shared. KalmanLQGAndSeparation names this roadmap as the owner of the deterministic regulator and owns its own noisy identity `lqCost_noise_eq`. The rename moves no object between owners.

Source independence: changed passages only, 7 README lines and 12 Lean lines, all renames of identifiers. They were compared with 1 source (Sontag 8.2.7, 8.4.4 and Theorem 41) and share nothing. The largest share is Sontag1998, 11 of 23 locators, unchanged by the diff. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: the targets are the discrete-time regulator, algebraic Riccati and steady-state filter theorems of Kalman, as stated in Anderson–Moore (1979, 1989) and Sontag (1998, Lemma/Exercise 8.4.4, Proposition 5.5.6). They are prerequisites of linear-quadratic-Gaussian control and the separation principle, which KalmanLQGAndSeparation builds on them. This rests on the README's references and on Sontag as read.

## Not verifiable

- Anderson–Moore, *Optimal Control*, §2.4, pp. 28–32, equations (2.4-11) to (2.4-14), cited in 1.1 and 1.2: there is no copy in the sources cache, and the review of the text on main found the scan's host refused by the sources service. This review edits no manifest. The change alters only identifiers in those sections.
- The Tau Ceti names that the description's table attributes to Tau Ceti main (`36c3a6a`): the roadmap's pin `f98bd9c` has no `Control/Regulator.lean` or `Control/InfiniteHorizon.lean`, so they could not be checked there.
- Anderson–Moore, *Optimal Filtering*, locators in 2.1, 2.4, 3.1 and 4.1–5.1: these lie in text the change leaves alone and were not reread in this round.

## Source issues

- none

## For the human reviewers

- none
