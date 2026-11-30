# Review of KalmanLQGAndSeparation (pull request #3303 at 39fd190)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: a Check of 2.2 gives the pathwise cost "of every policy" by a formula that omits the input term, which is false for every policy with a nonzero input. All eight theorems, the definitions, the other Checks, the source locators and the supplier citations were recomputed or read and hold as stated. There is one small correction (the institution of the Le Ny course) and three format notes; the human reviewers are asked about the weight carried by unpublished course notes.

## R01 (P2) — The Check of 2.2 on the sign of `Qc` states the pathwise cost of every policy by a formula that holds only for the zero input

In the Check "Positive semidefiniteness of `Qc` cannot be dropped" (README lines 355–358) the text says the optimal value `3` is "the mean of the pathwise cost `−x(0)² + 2 (x(0) + w(0))²` of every policy". With `B = 0` the state does not depend on the policy, but the input is still charged: `Rc = 1`, so the pathwise cost of a policy is `−x(0)² + u(0)² + 2 (x(0) + w(0))²`, with mean `3 + E[u(0)²]`. A reader who takes the sentence at its word concludes that every policy has the same cost in this example, which contradicts 2.2 itself (`M(0) = 1`, `K(0) = 0`, so the excess term is `E[u(0)²]`).

The counterexample itself is sound for the zero policy: there the mean of the cost is `−1 + 2·2 = 3`, the right side of 2.2 is `ofReal 3 + 0`, and the left side is the integral of the positive part of a variable that is negative with positive probability, so it exceeds `3`. The smallest change is to replace "of every policy" by "of the zero policy `u(0) = 0`" (the next sentence, on `S`, then reads correctly for the same policy).

## C01 — The References place Le Ny's course at Polytechnique Montréal; the course page places it at the University of Pennsylvania

The entry reads "lecture notes for the course *Dynamic programming and stochastic control*, Polytechnique Montréal, fall 2009", and the description repeats it. The course page that links the notes gives the instructor a upenn.edu address as a postdoctoral researcher and a Penn lecture room (Towne 305); the notes are only hosted on the author's present Polytechnique Montréal page. A reader looking the course up under Polytechnique Montréal will not find it. Would read correctly as "University of Pennsylvania, fall 2009; posted on the author's page at Polytechnique Montréal", and it would help to name the file (the notes of the lecture on the linear-quadratic-Gaussian problem, pages numbered 55–64).

## N01 — The duality convention holds for `j ≤ N` only

"`P(N − j)` is the predicted covariance at time `j` of the model with transition `A(N−1−j)ᵀ` …" (Conventions, Duality): for `j > N` the subtraction is truncated and the two sides part. Add "for `j ≤ N`".

## N02 — Anderson–Moore is listed in the References and cited nowhere in the layers

Either drop the entry or cite it where it is used.

## N03 — Two route steps re-derive what a supplier or the library states

The route of 3.2 obtains `valueMatrix … N k = (riccatiMap Aᵀ Bᵀ Q R)^[N − k] S` "by induction from the definitions"; LinearQuadraticControl 1.1 proves exactly this bullet and could be cited. The route of 1.4 obtains the translate of a Gaussian from the definition; Tau Ceti has `TauCeti.Probability.map_affine_multivariateGaussian` (`TauCeti/Probability/Distributions/Gaussian/Affine.lean`), which KalmanFiltering 3.1 cites for the same step. Citing it would change "Nothing from Tau Ceti is used" accordingly.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definitions (`ctrlPrefix`, filter with inputs) | scalar `A=B=C=1`, `x0=1,w0=1,v0=0,v1=−1`, `u(0)=y(0)²`; `B=0` | `y(0)=1`, `u(0)=1`, `x(1)=3`, `y(1)=2`; with `B=0` recursion is `predMean` term by term | holds | none |
| 1.2 `ctrlFiltError_eq` | same scalar example; filter without input term | uncontrolled errors `1/2`, `6/5`; controlled pred. mean `3/2`, filt. `9/5`, error `6/5`; innovations `1/2 = 1/2`; without input term `7/5`, error `8/5` | holds | none |
| 1.3 `comap_ctrlObsWindow_eq` | `B=0`; Bernstein-set policy on `ℝ²` | `B=0`: windows equal. Bernstein: `{ctrlObs 1 ≥ 1}` has section `V` at `v1=1/2`, not Borel | holds; measurability needed | none |
| 1.4 `condDistrib_ctrlState` | scalar `k=1`, `u(0)=y(0)²`; `A=C=0,B=1` with indicator of Bernstein set | mean `t0/5+3(t1−t0²)/5+t0² = t0/5+2t0²/5+3t1/5`, variance `3/2−9/10=3/5`; non-measurable case: gain `0`, kernel `N(1_V(t0),1)` not a.e. measurable | holds | none |
| 2.1 `lqCost_noise_eq` | 5 README instances; 200 random 2×2 time-varying instances, `N=3`, symmetric indefinite weights, exact rationals | `(5,5)`; junk inverse `(3,1)`; `R=−2`: `(7,7)`; non-symmetric `R`: `(1,3/5)`; `S`: `(0,2/3)`; `Q`: `(0,1/2)`; random: all equal | holds; each hypothesis needed | none |
| 2.2 `lqgCost_eq`, `lqgOptimalValue` | scalar `N=1,2`; `Rc=diag(1,0)`; `R=0` on `ℝ²`; `Qc=−1`; `S=−1/2`; Bernstein policy; `N=0` | `N=1`: `1`; `N=2`: `3/2+1+1/4=11/4`; zero input `3=11/4+1/4`; CE input `1+1/8+13/8=11/4`; `Rc` case value `1` vs cost `3/4`; `R=0`: `1` vs `1/2`; `Qc=−1`: zero policy mean `3`, lintegral `>3`; `N=0`: `m₀ᵀSm₀+tr(SP₀)` both sides | holds; R01 on the wording of the `Qc` Check | R01 |
| 2.3 `isLeast_lqgCost`, `cePolicy` | scalar `N=2`; state feedback | `cePredMean(k+1)=(A+BK)·filt = A·filt+B(K·filt)`, equals `inputPredMean`; CE input `−y(0)/4`, `u(1)=0`, cost `11/4`; state feedback `5/2`, not a policy | holds | none |
| 3.1 `isSchurStable_lqgClosedLoop` | scalar `A=2`; `Cq=0`; `G=0`; 2×2 with `Rc=diag(1,0)` and its transpose | `T·M·T⁻¹ = [[A+BF,BF],[0,A+LC']]` by hand; `P=2+√5`, `K=−(1+√5)/2`, `Kf=(1+√5)/4`, both factors `(3−√5)/2`; 2×2: `P` fixed, `M=[[2,−1],[−1,1]]`, `A+BK=[[−2,1],[2,−1]]` (eigenvalues `0,−3`); transpose: trace `−3`, det `0` | holds; hypotheses needed | none |
| 3.2 `tendsto_lqgOptimalValue_div` | scalar unit data `N=4000` (two starts); `Cq=0`; `G=0`; `P₀=−1/φ`; `S=−1/φ`; `P₂=[[33,−15],[−15,9]]` | `2.2356`, `2.2412` vs `√5=2.2361`; `Cq=0`: `0` vs `3+9(1+√5)/4=10.281`; `G=0`: `10.275` vs `(3/4)KᵀMK=10.281` and `0`; `P₂` fixed, PSD (det `72`), `KᵀMK(P)=diag(16,0)`; updates `diag(8,0)` and `0` | holds; hypotheses needed | none |
| Headline: error invariance (1.2–1.4) | as above | as above | holds | none |
| Headline: separation theorem (2.2–2.3) | as above | as above | holds | none |
| Headline: stationary controller (3.1–3.2) | as above | as above | holds | none |
| Copied definitions | 13 from KalmanFiltering (main), 5 from LinearQuadraticControl (open head), bodies compared after stripping comments | 18 of 18 identical | verbatim | none |

- Source locators checked against the text: 12 in Le Ny (Lemma 5.2.1 p. 57; proof p. 57; (5.21) p. 62; remark 2 p. 63; pp. 58–59; (5.16) p. 59; p. 64 twice; `P̃` p. 59; optimal input p. 59; "The Separation Principle" p. 60; pp. 55–59), 2 in Sontag (Theorem 32 p. 324; proof with `T` p. 325). All agree.
- Library declarations opened at the pin: 29 Mathlib names of the supplier contracts, all present with the stated content (for instance `Matrix.charpoly_units_conj`, `Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean:291`; `ProbabilityTheory.multivariateGaussian`, `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:166`; `MeasureTheory.lintegral_eq_zero_iff`, `Mathlib/MeasureTheory/Integral/Lebesgue/Basic.lean:351`). Tau Ceti searched for Kalman, Riccati of control, Schur stability, observers: only the geometric-mean Riccati equation `x a⁻¹ x = b`, a different object.
- Cross-roadmap citations resolved: KalmanFiltering 1.1–1.3, 2.1–2.3, 3.1, 4.1, 4.2 with five declaration names (main); LinearQuadraticControl 1.1, 1.2, 2.1, 4.1, 4.3, 5.1 with two declaration names and their hypotheses (open head); LinearSystemsAndControl 5.1 and its scope (main).
- Dependency check: `depcheck: 43 roadmaps, 362 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: `sorry` the only warning; no `set_option`, single `import Mathlib`, no sorry'd data.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `aesop`) on the 8 theorems: none closes.
- Elaborated types of the 39 declarations read against the README: the binders reported as dropped are unused `DecidableEq`, `Fintype` and `MeasurableSpace` instances on definitions that do not need them; no hypothesis is lost.
- Automatic checks: all passed.

Overlap check: read LinearQuadraticControl (open), KalmanFiltering, LinearSystemsAndControl, MarkovDecisionProcesses (main); nothing shared. Each of the first three lists known inputs, the separation principle, observers and output feedback as not treated; a search of all open and merged roadmaps for the controlled system, the filter with inputs, the separation theorem and observer-based closed loops found no other owner.

Source independence: 9 passages compared with 2 sources, none shared; largest share Le Ny 2009, 12 of 14 locators; contents compared with Le Ny §5.2: independent (the notes derive the cost by dynamic programming before the filter; the roadmap's order filter, cost, stationary problem is forced by 2.2 needing 1.4).

Research link: the finite-horizon LQG separation theorem and the steady-state LQG controller, as in Bertsekas, *Dynamic Programming and Optimal Control* Vol. I (through Le Ny 2009, §5.2) and Sontag 1998, Theorem 32; rests on the README's references and the two texts read.

## Not verifiable

- Bertsekas, *Dynamic Programming and Optimal Control*, Vol. I: cited through Le Ny only; no legal copy; no locator of the README depends on it.
- Anderson–Moore, *Optimal Filtering*: listed in the References, no locator; not read.
- The "Related formal work" paragraph: only ArviFoxy/Unisono `ModalControl.lean` was opened (first 100,000 characters; the three named theorems are there as described); the other repositories were not opened.

## Source issues

- **Misprint** in Le Ny 2009 at §5.2, the average-cost display, p. 64: the source says the infinite-horizon average cost is the limit of the expected total cost over `N` steps; it should be that total divided by `N`; affects nothing.
- **Misprint** in Le Ny 2009 at §5.2, equations (5.15) and (5.16), p. 59: the source says the process-noise sum runs over `j` with summand `Tr(P_{k+1} W_k)`; it should be `Tr(P_{j+1} W_j)`; affects nothing.
- **Misprint** in Le Ny 2009 at §5.2, proof of Lemma 5.2.1, p. 57: the source says the uncontrolled observation is `y_k` minus the sum of `Φ(k, l+1) C B_l u_l`; it should be `C_k Φ(k, l+1) B_l u_l`; affects nothing.
- **Misprint** in Le Ny 2009 at §5.2, the sentence after (5.21), p. 62: the source says the time-update step gives the filtered estimate and the measurement-update step the predicted one; it should be the reverse; affects nothing.

## For the human reviewers

- **Scope.** 12 of the 14 source locators are to unpublished course notes (Le Ny 2009, on the author's page); the refereed text they follow (Bertsekas) was not read by the author or by this review. Sontag 1998 supports only the block structure in 3.1.
- **Licence.** The Le Ny notes carry no stated licence; the README uses locators and its own wording only (9 passages compared).
- **Not tested.** Reuse against the public Lean repositories named in the README's "Related formal work" was checked for one file only (ArviFoxy/Unisono); no declaration name or statement here matches it.
