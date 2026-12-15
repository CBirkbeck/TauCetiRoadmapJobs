# Review of KalmanLQGAndSeparation (pull request #3303 at e330608)

**Verdict:** accepted

**Summary.** Accepted: no finding. The move from copied definitions to the pinned Tau Ceti model and filter changed no statement; the eight theorems were re-derived against the elaborated signatures, every number in the Checks was recomputed in exact arithmetic, and every locator in Le Ny's notes and in Sontag was read at its place. The small correction and the format note of the previous review are both repaired. There are two format notes, neither blocking; the weight of unpublished course notes among the sources is left to the human reviewers.

## N01 — The needs line of 3.2 lists two items its route does not use

The route of 3.2 (lines 511–527) uses LinearQuadraticControl 1.1 and 4.3, the two Tau Ceti lemmas, continuity of the inverse and the Cesàro lemma; it refers to 3.1 only for how the transposed data are read. Its needs line (line 529) also lists §3.1 and LinearQuadraticControl §4.1, so an implementer of the limit appears to wait on the stability theorem. Would read more exactly without those two items.

## N02 — The docstring of `innovation` ends with a sentence about a later change

In `Suggested.lean`, line 41, "To be replaced by KalmanFiltering's declaration" describes what will happen to the file, not the mathematics; the preceding sentence already says the definition is KalmanFiltering 4.1 on the library's model.

## Previous findings

The previous review (of `10b16af`) had no finding.

- C01 (the description placed Le Ny's course at Polytechnique Montréal) — repaired: the description now reads "(University of Pennsylvania, 2009; posted on the author's page at Polytechnique Montréal)", as the References do.
- N01 (two route steps re-derived what a supplier or the library states) — repaired: the route of 3.2 now has "for `k ≤ N` (LinearQuadraticControl 1.1)" (line 512), and the route of 1.4 cites `TauCeti.Probability.map_affine_multivariateGaussian` "with the identity matrix" (line 210); the sentence that nothing from Tau Ceti is used is gone, and the contracts list the four Tau Ceti files used.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | KalmanFiltering 1.1, 2.1–2.3 | yes, on main | yes | same fields and recursions as the pinned `TauCeti.StateSpaceModel`, `predMean`, `IsLinearGaussianModel` |
| Conventions | LinearSystemsAndControl 5.1 | yes, on main | yes | `IsSchurStable`, same body |
| 1.2 | KalmanFiltering §4.1 | yes | yes | `innovation`, body identical to the copy |
| 1.2 (consequence) | KalmanFiltering 4.2 | yes | yes | Gaussian model, every `R k` positive definite: the standing hypotheses here |
| 1.4 | KalmanFiltering §3.1 | yes | yes | conditional law `N(filtMean, filtCov)`; same hypotheses as 1.4 |
| 2.1 | LinearQuadraticControl §1.1 (and 1.2 in the comparison) | yes | yes | `valueMatrix`, `lqrGain`; 1.2 assumes `M(k)` positive definite, as the text says |
| 2.2 | LinearQuadraticControl §1.1 | yes | yes | both positivity bullets, for `k < N` |
| 2.2 | KalmanFiltering §3.1 | yes | yes | its bullet: the filtering error has law `N(0, filtCov M k)` |
| 3.1 | LinearQuadraticControl §2.1, §4.1 (5.1 in the comparison) | yes | yes | 4.1: `R` positive definite, `(A, C)` detectable, `P` positive semidefinite solution; 5.1 does assume `(A, C)` detectable |
| 3.2 | LinearQuadraticControl §1.1, §4.3 (§4.1 listed) | yes | yes | iterate formula for `k ≤ N`; convergence from every positive semidefinite start |

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 controlled system, filter with inputs | scalar `A=B=C=1`, `u(0)=y(0)²`, `x0=1,w0=1,v0=0,v1=−1`; `B=0` | `y(0)=1`, `u(0)=1`, state `3`, observation `2`; `B=0`: recursion is that of `predMean` | holds; prefix stable since the update touches entry `k+1` only | none |
| 1.2 `ctrlFiltError_eq` | same scalar data; filter without input term | uncontrolled means `1/2, 4/5`, errors `1/2, 6/5`; with inputs `3/2, 9/5`, error `6/5`; innovations `1/2 = 1/2`; without input `7/5`, error `8/5` | both identities hold; no covariance hypothesis used | none |
| 1.3 `comap_ctrlObsWindow_eq` | `B=0`; Bernstein-set policy, `A=0`, `B=C=1` | `ctrlObs 1 = 1_V(v0)+v1`; event `{≥1}` has section `V` at `v1=1/2`, not Borel; `(y0,y1)=(v0,v1)` | holds for measurable policies; fails without | none |
| 1.4 `condDistrib_ctrlState` | scalar, `k=1`, `u(0)=y(0)²`; `A=C=0,B=1` with indicator of `V` | mean `(t0+3(t1−t0²))/5+t0² = t0/5+2t0²/5+3t1/5`, variance `3/5`; second: kernel `N(1_V(t0),1)`, `filtCov=1` | holds; Lean mean reads `t` and `policyInputs` below `k` only | none |
| 2.1 `lqrCost_noise_eq` | six Checks; 200 random symmetric indefinite instances, `n≤3`, `N≤3`, exact | `5=5`; junk `3≠1`; `R=−2`: `7=7`; asymmetric `R`: `1≠3/5`; `S`: `0≠2/3`; `Q`: `0≠1/2`; random: all equal | holds under symmetry and invertibility; each hypothesis needed | none |
| 2.2 `lqgCost_eq` | scalar `N=1,2`; singular `Rc`; `R=0` on `ℝ²`; `Qc=−1`; `S=−1/2`; Bernstein policy | values `1`, `11/4`; `u=0`: `3=11/4+1/4`; CE input `1+1/8+13/8`; `3/4<1`; `1/2<1`; `3`, then `0`; left `<1=` right | holds; each hypothesis needed as stated | none |
| 2.3 `isLeast_lqgCost` | scalar `N=2`; `N=0`; state-fed regulator | CE input `−y(0)/4`, `u(1)=0`, cost `11/4`; `N=0`: set is the single value; state feedback `5/2<11/4` but not a policy | holds; `cePredMean` equals `inputPredMean` along its own inputs | none |
| 3.1 `isSchurStable_lqgClosedLoop` | scalar `A=2`; `Cq=0`; `G=0`; 2×2 with `Rc=diag(1,0)` and its transpose | `P=2+√5`, both factors `(3−√5)/2`; eigenvalue `2` twice; `P` fixed, `M=[[2,−1],[−1,1]]`, `A+BK` trace `−3`, det `0`; transposed: trace `−3`, det `0` | holds; `A+LC' = (1−K_f C)A` with `C'=CA`, `L=−K_f` | none |
| 3.2 `tendsto_lqgOptimalValue_div` | scalar unit data; `Cq=0`; `G=0`; `P₀=−1/φ`; `S=−1/φ`; `P₂=[[33,−15],[−15,9]]` and transpose | `φ+1/φ=√5`; `0` vs `3+9(1+√5)/4`; covariances `2,8/3,32/11→3`; `φ−φ=0`; `−1/φ+1/φ=0`; `P₂` fixed, `KᵀMK=diag(16,0)`; updates `diag(8,0)` vs `0` | holds; each hypothesis needed | none |
| Duality convention | `j=0,1,N` | `P(N)=S`; one Riccati step with data of time `N−1`; indices `N−1−i`, `i<N` | holds for `j ≤ N` | none |

Downstream use: separation theorem (2.3, the statement the overview and the title name), 7 clauses: model and filter → Tau Ceti `StateSpaceModel`, `IsLinearGaussianModel`; policy and controlled system → 1.1; filter with inputs → 1.1; cost and value → 2.2; regulator matrices and gains → LinearQuadraticControl 1.1 (copied); positivity hypotheses → signature; certainty-equivalent policy → 2.3. Stated in `Suggested.lean`; elaborates.
Downstream use: stationary closed loop (3.1), 5 clauses: Schur stability, stabilizability, detectability → LinearQuadraticControl 2.1 (copied); Riccati fixed points → `Matrix.riccatiMap`; gains → `lqrGain`, `Matrix.kalmanGain`; closed-loop matrix → `observerClosedLoop`; stabilizing property → LinearQuadraticControl 4.1. Stated; elaborates.

- Source locators checked against the text: 15 (Le Ny 12: Lemma 5.2.1 and its proof p. 57, (5.21) p. 62, remark 2 p. 63, pp. 58–59, (5.16) p. 59, pp. 55–59, p. 59, p. 60, p. 64 three times; Sontag 3: Theorem 32 p. 324, proof and conjugation p. 325). All agree.
- Library declarations opened at the pin: `TauCeti/Probability/KalmanFilter/Recursion.lean`, `GaussianModel.lean`, `TauCeti/LinearAlgebra/Matrix/Control/Riccati.lean`, `TauCeti/Probability/Distributions/Gaussian/Affine.lean` read; all 27 Mathlib and 4 Tau Ceti names of the contracts resolved by `#check` or in their files. Neither library has Schur stability, a regulator gain, a controlled system or an observer.
- Cross-roadmap citations resolved: 10 rows above, all on main; the five copied LinearQuadraticControl definitions and `innovation` have the bodies of their owners.
- Dependency check: `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 8 warnings, all `sorry`; three imports; no `set_option`; the elaborated types of the 27 declarations were compared with the README (binders reported as dropped are instance arguments the definitions do not need).
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `aesop`, `exact?`) on a copy: none of the 8 theorems closes.
- Automatic checks: all passed. No file outside the roadmap folder is changed against the base.
- Pull request text against the head: title, counts (8 theorems, 6 copied and 13 new definitions, two Mathlib imports and one Tau Ceti import), suppliers and boundaries agree.

Overlap check: read LinearQuadraticControl (main and its open revision), KalmanFiltering, LinearSystemsAndControl (main), MinimalRealizationsOfLinearSystems, StationaryTimeSeriesAndLinearPrediction, BayesianInverseProblemsAndGaussianPriors (open); nothing shared. The three roadmaps on main each list LQG, the separation principle, known inputs or observers as not treated.

Source independence: 9 passages compared with 2 sources, none shared; largest share Le Ny 2009, 12 of 15 locators; contents compared with Le Ny 2009 §5.2: independent (the notes run cost recursion, error lemma, minimization, separation, filter, steady state; here the filter with inputs precedes the cost, the pathwise identity and 3.1 are not in the notes).

Research link: the finite-horizon LQG separation theorem and the steady-state LQG controller, as in Bertsekas, *Dynamic Programming and Optimal Control* Vol. I (through Le Ny 2009, §5.2) and the observer-based stabilizer of Sontag 1998, Theorem 32; rests on the README's references and the two texts read.

## Not verifiable

- The course page of Le Ny's notes (institution and term) was not opened; the section itself was read.
- Bertsekas, *Dynamic Programming and Optimal Control*, Vol. I: cited through Le Ny only; no legal copy; no locator of the README depends on it.
- The public Lean repositories named under "Related formal work" were not opened in this round.

## Source issues

- **Misprint** in Le Ny 2009 at §5.2, p. 64: the source says the infinite-horizon average cost is the limit of the expected sum of the stage costs; it should be the limit of that sum divided by `N`; affects nothing.
- **Misprint** in Le Ny 2009 at proof of Lemma 5.2.1, p. 57: the source says the uncontrolled observation is the controlled one minus a sum of transition matrices times `C B_l u_l`; it should be `C_k` applied to the sum of transition matrices times `B_l u_l`; affects nothing.
- **Misprint** in Le Ny 2009 at equations (5.15) and (5.16), p. 59: the source says the process-noise sum over `j` has summand indexed by `k`; it should be indexed by `j`; affects nothing.
- **Misprint** in Sontag 1998 at proof of Theorem 32, p. 325: the source says the detectability just proved is what asymptotic controllability of the linear system means; it should be asymptotic observability; affects nothing.

## For the human reviewers

- **Scope.** 12 of the 15 source locators are to unpublished course notes (Le Ny 2009, on the author's page); the refereed text they follow (Bertsekas) was not read by the author or by the reviews. Sontag 1998 supports only the block structure in 3.1.
- **Licence.** The Le Ny notes carry no stated licence; the README uses locators and its own wording only.
- **Not tested.** Reuse against the public Lean repositories named in the README's "Related formal work" was not checked in this round; an earlier round compared one file (ArviFoxy/Unisono) and found no matching name or statement.
