# Review of MinimalRealizationsOfLinearSystems (pull request #7019 at 635f4b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `cb36662`. Accepted with no finding: the folder is the same as at the head the previous review read, and the rewritten first Check of 2.2 is true (recomputed by hand: for `0, 1, 0, …` and `N = 1` the Hankel matrix is `[0]`, the shifted one is `[1]`, and the only `A` through `Fin 0` gives `O A R = 0`). There is one small correction, on the pull request's description, which no longer lists the folders this head changes, and one format note on untouched text carried over from the previous review; neither blocks, and nothing is left for a human to decide.

## C01 — The description lists PolynomialsOverFiniteFields as changed and SolvingPolynomialEquationsByRadicals as left out; at this head it is the other way round

A reader of the description expects a correction to PolynomialsOverFiniteFields 3.3 and none to SolvingPolynomialEquationsByRadicals. Against the merge base `cb36662` the head changes fifteen roadmap folders: the fourteen of the table's first rows and SolvingPolynomialEquationsByRadicals (its README and `Suggested.lean`: two Tau Ceti theorems cited as `Polynomial.natCard_gal_dvd_factorial_natDegree` and `Polynomial.isSolvable_gal_of_natDegree_le_four` instead of under `TauCeti.`). PolynomialsOverFiniteFields is not changed: its README at the head still names `Polynomial.dickson_one_eval₂_add` at lines 405 and 802.

The smallest repair is in the description: replace the PolynomialsOverFiniteFields row of the table with a row for SolvingPolynomialEquationsByRadicals saying what the head does there, drop the first bullet of "Left out, on purpose" ("`SolvingPolynomialEquationsByRadicals`: its text is carried into other roadmaps …"), drop PolynomialsOverFiniteFields from the "Shared folders" list when that block is next generated, and say "The `Suggested.lean` edits" of two folders as the head has them (GraphDirectedSystemsAndSchiefsTheorem and SolvingPolynomialEquationsByRadicals). The row for this roadmap is accurate and needs no change.

## N01 — Untouched text: `Suggested.lean`, module docstring: nothing says where the proofs of the two proved theorems are to go

Carried over from the previous two reviews, not repaired and outside the change. `existsUnique_similarity` and `eq_of_forall_lt_add` carry full proofs in a file of `sorry` targets; the docstring and the README (2.3, 3.1) call them "not targets" but do not say whether the proofs are meant to move into the library. One sentence would tell an implementer what to do with them. The description leaves this to the maintainers, which is a fair place for it.

## Verified sound

Previous review (accepted at 56298b1, no findings): its only remark, N01, lies in untouched text and is carried over above. The folder at 635f4b1 is identical to the folder at 56298b1 (the one new commit changes SolvingPolynomialEquationsByRadicals only).

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed Check of 2.2 (`Fintype.card n ≤ N` needed) | `A = [[0,1],[0,0]]`, `B = (0,1)ᵀ`, `C = (1,0)`; `N = 1` | `CB = 0`, `AB = (1,0)ᵀ`, `CAB = 1`, `A² = 0`: sequence `0,1,0,…`; `H₁,₁ = [0]`, rank `0`; `H⁺ = [1]`; `O` is `1 × 0`, `R` is `0 × 1`: `O A R = [0] ≠ [1]` | true; `card n = 2 > 1 = N` | none |
| 2.2 as stated in Lean, on that instance | the signature of `existsUnique_mul_mul_eq_blockHankel_succ` | conclusion is `(∃! A, …) ∧ ∀ A, …`; with `r = 0` the first conjunct fails, the second holds vacuously | the Check names the right clause ("no `A` exists") | none |
| Same sequence, control `N = 2 = card n` | `O = H`, `R = I₂` | `H = [[0,1],[1,0]]`, rank `2`; `H⁺ = [[1,0],[0,0]]`; `A = H⁻¹H⁺ = [[0,0],[1,0]]`, `B = (1,0)ᵀ`, `C = (0,1)`: `CB = 0`, `CAB = 1`, `A² = 0` | agrees with 2.2 | none |
| Empty-triple clause of the Check | state type `Fin 0` | `C Aᵏ B` is the `1 × 1` zero matrix for all `k`; `s₁ = 1` | "realizes `0`, not `s`" is true | none |
| Second Check of 2.2 (rank hypothesis, untouched, same statement) | `M = 0`, `N = 1`, `r = 1`, `O = R = 0` | `O A R = 0 = H⁺` for every `A`; `rank H = 0 ≠ 1` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 (changed Check) | no other roadmap | — | — | its *Needs* line cites 1.1, 2.1, Tau Ceti and Mathlib only |
| 2.1 (untouched; used by the route of 2.2) | LinearSystemsAndControl 1.6 | yes, on main (`### 1.6 The Kalman controllability decomposition`) | yes | unchanged since the previous round |

- **Source locators:** none in the changed lines; the seeded sample (1.1–3.4) lies outside the change and was not re-read (see Not verifiable).
- **Library declarations opened at the Tau Ceti pin (inputs of the route of 2.2):** `Matrix.exists_unit_eq_mul_of_rank_factorization` (`TauCeti/LinearAlgebra/Matrix/Rank/Factorization.lean`), `Matrix.isControllable_units_conj_iff` (`TauCeti/LinearAlgebra/Matrix/Control/Feedback.lean`), `Matrix.isObservable_iff_isControllable_transpose` (`TauCeti/LinearAlgebra/Matrix/Control/Observability.lean`): 3 of 3 present.
- **Record:** the README at `cb36662` against the head: the same 3 layers and 10 sections, ids and subjects unchanged; no heading or Lean declaration added, removed or restated. Outside the folder the pull request changes only the fourteen folders named as its own.
- **Elaboration:** `Suggested.lean` gives 8 `sorry` warnings, one per target (lines 63, 75, 89, 101, 116, 246, 256, 269), and nothing else. The file is unchanged since the previous round, whose comparison of the 14 elaborated types with the README stands (the three definitions that drop `[Fintype m]`, `[Fintype p]` do not use them).
- **Dependency check:** `depcheck: 40 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Automatic checks:** all passed at this head.
- **One-tactic probe:** not rerun, `Suggested.lean` being unchanged; the earlier probe closed none of the 8 targets.
- **Pull request text:** the row for this roadmap matches the diff, and "Nothing here changes what a target states" holds for this folder; the list of folders does not match the head (C01).

Overlap check: read LinearSystemsAndControl (main), LinearQuadraticControl (main), ParametricApproximationAndModelReduction (main); the open ones (KalmanLQGAndSeparation, HiddenStateElimination, MatrixFunctionsAndMatrixEquations) were read in the previous round and the change adds no object. Controllability, observability and the Kalman decomposition are owned by Tau Ceti and LinearSystemsAndControl and cited here; Hankel singular values and balancing by ParametricApproximationAndModelReduction §§5.1–5.3 and excluded here; nothing shared has two owners.

Source independence: changed passages only. 1 passage compared (the first Check of 2.2): it cites no source and is a computation in the roadmap's own words, nothing shared. Largest share Sontag1998, 22 of 24 locators (unchanged). Contents not compared: no layer is added, removed or reordered.

Research link: the headline targets are Kalman's algebraic realization theory: Ho and Kalman's Hankel-matrix construction (1966), Tether and Kalman's partial realization (around 1970) and Kronecker's finite-Hankel-rank theorem, as recorded by De Schutter (2000) and Sontag (1998, §6.9). This rests on the README's references.

Scope: mainstream mathematics — Sontag, *Mathematical Control Theory*, 2nd ed., Springer, Texts in Applied Mathematics 6 (1998), §§6.5–6.7 (venue read from the author's copy in the previous round); De Schutter, J. Comput. Appl. Math. 121 (2000) 331–354 (this round, the DOI resolved to the publisher's page).

## Not verifiable

- The seeded sample's locators (Sontag1998 §§6.5–6.7, DeSchutter2000 §3.3) were not re-read this round: none lies in the changed lines, the folder is unchanged since the last review, and an earlier round verified them.
- The count `381` in the third Check of 2.2 (untouched) was not rerun as written.

## Source issues

- none

## For the human reviewers

- none
