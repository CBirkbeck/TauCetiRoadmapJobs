# Review of MatrixFactorizationsAndSparseElimination (pull request #3235 at dfcf482)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 70 lines changed since `2d712c5`, and no finding was raised. The previous review had no findings; its three small corrections and four format notes are all repaired, each repair was recomputed or checked against the pinned libraries, and no repair introduced a new problem. `Suggested.lean` elaborates with 43 `sorry` warnings and no error, and the pull request's description agrees with this head. There are no small corrections and no format notes. The two source claims the change sharpens (Higham's Theorem 9.8 in the 1996 edition, and the form in which the survey of Davis, Rajamanickam and Sid-Lakhdar states Liu's theorem) could not be read from a legal copy and are left to the human reviewers, as before.

## Previous findings

The previous report (of `2d712c5`) had no findings (no R-numbered remark). Its small corrections and format notes, for the record:

- C01 — repaired: `isEigenvalueEnumeration_eigenvalues₀` is now proved in `Suggested.lean` (lines 162–169) from `Matrix.IsHermitian.roots_charpoly_eq_eigenvalues₀` and `Fin.univ_val_map`; README §1.2 calls it "a proved Check"; the docstring counts eight proved declarations.
- C02 — repaired: §1.1 Check now reads "both sides of the headline are the junk value `0` … the headline keeps `IsUnit A`, as the Conventions ask of every statement about `κ`".
- C03 — repaired: the scope section now leaves "least squares for bounded operators between Hilbert spaces and the generalized inverse as a partial map" to RegularizationOfLinearIllPosedProblems §2.1 and says what this roadmap owns.
- N01 — repaired: "The identity matrix of order `2` separates the spectral norm `1` from the Frobenius norm `√2`".
- N02 — repaired: §1.2 names `Matrix.charpoly_toLin'` as the step from the operator's characteristic polynomial to the matrix's; the name is pinned by `#check` and listed in the supplier contracts.
- N03 — repaired: the docstring of `growthFactor` now says the junk value at `A = 0` is one "which the equalities about it exclude and the upper bounds tolerate".
- N04 — repaired: the supplier contracts have a subsection "From EigenvalueAndSingularValueInequalities" (Conventions as input, Layer 7 as boundary).
- The two questions to the author were answered in the text: §4.4 now gives the edition and page of [H, Theorem 9.8], and §7.3 now says the survey states Liu's theorem for the edges of `G` and that the filled-graph form here is stronger. Neither answer could be checked against the texts (below).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.2 `isEigenvalueEnumeration_eigenvalues₀` (now proved) | `[[2,i],[−i,2]]`; `n = 0`; elaboration | roots of `X² − 4X + 3` are `{3, 1}` = decreasing eigenvalues; both multisets empty at `n = 0`; proof elaborates without `sorry` | true |
| 1.2 operator form with `Matrix.charpoly_toLin'` | pinned statement; main's Conventions of EigenvalueAndSingularValueInequalities | `(toLin' A).charpoly = A.charpoly`; that roadmap asks `Multiset.map α univ.val = T.charpoly.roots`; `Fin.univ_val_map` turns it into `List.ofFn α` | true |
| 1.1 Check on `κ` at singular matrices | `diag(1, 0)`; a singular matrix of order `n + 1` | `κ = ‖A‖·‖Ring.inverse A‖ = 1·0 = 0`; `σ₀/σ₁ = 1/0 = 0`; in general `σₙ = 0` since rank `< n + 1`, so `0 = σ₀/0 = 0` | true |
| 1.1 Check separating the norms | `I₂`; `[[1,1],[1,1]]`; `[[3,0],[4,0]]` | spectral 1, Frobenius `√2`; largest entry 1, spectral 2; spectral 5, row-sum 4, Frobenius 5, entry 4 | true |
| 4.1 docstring of `growthFactor` | `A = 0`; equalities at `n = 0` | bounds: `x/0 = 0 ≤ 2^(n−1)` and `≤ 2`; the two equalities carry `0 < n`, and Wilkinson's matrix and a positive definite matrix of positive order are nonzero | true |
| 7.3 Liu's theorem, filled-graph form against the form for `G` | graph on `0,1,2` with edges `{0,1}`, `{0,2}` | eliminating `0` fills `{1,2}`; parents `0 → 1 → 2`; `2` is an ancestor of `0` (edge of `G`) and of `1` (fill edge only) | true; the filled form covers an edge the `G` form does not |
| 6.1 scope line on the operator form | RegularizationOfLinearIllPosedProblems §2.1 at its open head | that section defines least-squares solutions for an operator `K` and proves `x` is one exactly when `K* K x = K* y`; first equivalence of 6.1 is its matrix case | citation resolves |

The rows for the untouched statements stand as in the previous review, of `2d712c5`.

- Source locators checked against the text: 0 of the 2 the change touches ([H, Theorem 9.8, p. 181]; [DRS, §4.1, p. 397]); no legal copy could be read.
- Library declarations opened at the pin: `Matrix.IsHermitian.roots_charpoly_eq_eigenvalues₀` (`Mathlib/Analysis/Matrix/Spectrum.lean:168`), `Matrix.charpoly_toLin'` (`Mathlib/LinearAlgebra/Charpoly/ToMatrix.lean:91`), `TauCeti.conditionNumber` (`TauCeti/Analysis/Normed/Ring/StableSequence.lean:55`); the two new `#check` lines elaborate.
- Cross-roadmap citations resolved: EigenvalueAndSingularValueInequalities, Conventions (main, README lines 91–92) and Layer 7; RegularizationOfLinearIllPosedProblems §2.1 (open head).
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no upward or cyclic edge. No file changed outside the roadmap folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/MatrixFactorizationsAndSparseElimination/Suggested.lean` gives 43 `sorry` warnings and no error; no `set_option`, no sorried data. The one statement the diff touches kept its signature and lost only its `sorry`.
- Pull-request text: 43 headlines with 43 `sorry`, eight proved Checks, the supplier list with EigenvalueAndSingularValueInequalities, and RegularizationOfLinearIllPosedProblems §2.1 as a scope boundary all agree with this head.
- Padding: the diff adds no sorried statement; the previously near-trivial target is now a proved Check, as the previous review suggested.

Overlap check: read RegularSplittingsAndMMatrices, ConditioningAndPerturbation, RegularizationOfLinearIllPosedProblems (open), EigenvalueAndSingularValueInequalities, IterativeMethodsForLinearSystems, PerfectAndChordalGraphs (main), as in the previous review; the change adds one shared object's boundary: least squares for operators is owned by RegularizationOfLinearIllPosedProblems §2.1, the matrix form with projector, rank and QR statements by this roadmap; eigenvalue enumeration of operators by EigenvalueAndSingularValueInequalities; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, because neither text the changed passages cite could be read; largest share TB, 16 of 64 locators, as in the previous review; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layer 7 states the fill-path lemma of Rose, Tarjan and Lueker and the elimination-tree results that the survey of Davis, Rajamanickam and Sid-Lakhdar (2016) is cited for; Layers 2–5 are the exact statements that the README's downstream consumers (backward error analysis after Higham, 1996) add rounding to. Rests on the README alone.

## Not verifiable

- [H] Higham 1996, Theorem 9.8, p. 181: the new clause of §4.4 (that this edition's statement omits nonsingularity and defines dominance by weak inequalities) was not checked; the book is not openly readable.
- [DRS] Davis, Rajamanickam, Sid-Lakhdar 2016, §4.1, p. 397: the new sentence of §7.3 (that the survey states the ancestor property for the edges of `G`, after Liu 1990) was not checked; the journal page is not in a readable licence class and no other legal copy was found.
- The other locators stand unverified as in the previous review, for the same reason.

Automatic checks set aside as false positives: the report that two theorems have one statement (the two spectral-radius bounds are textually equal but stand under different scoped norms, the spectral norm and the `ℓ∞` operator norm); the report of a section header with no declaration under it (the closing header introduces the `#check` lines that pin library names).

## Source issues

- none

## For the human reviewers

- **Not tested.** None of the seven cited texts was readable; wording, arrangement and all 64 locators are unchecked, including the two sharpened here ([H, Theorem 9.8, p. 181], README §4.4; [DRS, §4.1, p. 397], README §7.3). TB has the largest share (16 of 64).
- **Licence.** README "Prior formalization" says parts are proved in the author's own lean-NASC (Apache-2.0, commit 8efdbf7, `NASC/DirectMethods.lean`); that repository was not opened, so adaptation of `Suggested.lean` from it was not compared.
- **Scope.** The sources are five textbooks or monographs and one survey (`README.md` References); no research article is cited. The subject is classical numerical linear algebra and sparse direct methods.
- **Scope.** Several Checks report machine searches (20,000 random runs, 80,294 matrices, 30,000 reorderings; README §§3.1, 4.4, 7.3). Whether such Checks belong in a README is yours to decide.
