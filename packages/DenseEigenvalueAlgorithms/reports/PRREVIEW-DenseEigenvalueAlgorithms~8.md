# Review of DenseEigenvalueAlgorithms (pull request #10469 at ed0c81b)
**Verdict:** accepted

**Summary.** An incremental re-review at an unchanged head: the folder has not changed since the previous review, and this round read the pull request's title and description against the change and against the pinned Tau Ceti. The title now describes the change, the four file links of the description point at the pinned commit and their line ranges contain the eleven declarations named, and the sentences on `Suggested.lean` and on the fingerprint record are true. No finding; three small corrections (two carried over, one for a separate pull request) and no format note, none blocking, and nothing is left for a human to decide.

## C01 — The module docstring of `Suggested.lean` still says its `#check` lines pin the declarations of the README's routes and supplier contracts, but eight of those pins were removed

A reader of the file expects every library name of the README's routes to be checked at its end. The docstring (lines 39–40) says "The `#check` lines at the end of the file pin the Mathlib and Tau Ceti declarations that the README names in its routes and supplier contracts", while the README still names, in the routes of §2.1 (lines 213–222) and under "From Mathlib" and "From Tau Ceti" (lines 699–719), `LinearMap.sq_singularValues_fin`, `LinearMap.card_support_singularValues`, `LinearMap.exists_linearIsometryEquiv_eq_comp_toLin_comp`, `Matrix.rank_eq_finrank_range_toEuclideanLin`, `Matrix.exists_unitary_mul_diagonal_mul_unitary`, `Matrix.singularValues_toEuclideanLin_of_unitary_mul_diagonal_mul_unitary`, `Matrix.exists_unitary_mul_mul_unitary_iff_singularValues_eq` and `TauCeti.UnitarilyInvariantSeminorm.frobenius_apply_eq_sqrt_sum_sq_singularValues`, whose `#check` lines this pull request removed. Nothing in the README is false (the previous review resolved all eight at the pin). Either put the eight lines back, or let the docstring say that the lines pin the declarations that realise §§2.1 and 2.3 and the inputs of the remaining statements.

## C02 — The description does not say that eight `#check` lines of supplier declarations and three imports were replaced

The description's paragraph on `Suggested.lean` says that the definitions and theorems of §§2.1 and 2.3 are removed and that `#check` lines name the library declarations instead. That is true, but the same change also removes the eight `#check` lines listed in C01 and replaces the imports `TauCeti.Analysis.Matrix.SingularValues`, `TauCeti.Analysis.Matrix.EuclideanLin` and `TauCeti.Analysis.InnerProductSpace.UnitarilyInvariantSeminorm.Frobenius.Basic` by `…SingularValues.Decomposition`, `…SingularValues.Interlacing` and `…Eigenvalues.Gram`. One sentence would do: "The `#check` lines of the supplier declarations used by the routes of §2.1 are replaced by these, and the three Tau Ceti imports they needed by the modules of the new declarations."

## C03 — Untouched text: `Suggested.lean` (the proof of `IsRealSchurForm.charpoly_eq_prod`, line 108, and the `#check` line 471) uses a deprecated Mathlib name

`Matrix.BlockTriangular.charpoly` is deprecated at the pin in favour of `Matrix.BlockTriangular.charpoly_eq`, so elaboration prints two warnings besides `sorry`; the README names the old declaration in its scope list and under "From Mathlib". These lines are as on `main`. For a separate pull request: use the new name in the four places.

## Previous findings

The previous report had no finding (R); its three small corrections at this head:

- C01 (docstring on the `#check` lines) — not repaired: "The `#check` lines at the end of the file pin the Mathlib and Tau Ceti declarations that the README names in its routes and supplier contracts." Written again as C01.
- C02 (title and description) — partly repaired: the title is now "doc: name the Tau Ceti declarations that prove DenseEigenvalueAlgorithms 2.1 and 2.3", which fits; the description still omits the removed pins and imports. Written again as C02.
- C03 (deprecated Mathlib name, untouched text) — not repaired, lines as on `main`. Written again as C03.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.3 row deletion, as the description's fourth bullet cites it, against `Matrix.singularValues_submatrix_rows_interlace` (`σ_{i+(card m − card p)}(A) ≤ σᵢ(B) ≤ σᵢ(A)`) | `A = [[1,0],[0,2],[2,0]]` minus its last row; `p = m` | `Aᴴ A = diag(5, 4)`, `σ(A) = (√5, 2, 0)`; `σ(Â) = (2, 1)`: `2 ≤ 2 ≤ 2.236`, `0 ≤ 1 ≤ 2`; shift `3 − 2 = 1`; shift `0` gives `σᵢ ≤ σᵢ ≤ σᵢ` | holds; one deletion is the case of difference `1`, as the README's record line says | none |
| §2.1 Gram identities, as the description's second bullet cites them ("both"), against `Matrix.sq_singularValues_eq_eigenvalues₀` | the same `A` (`3 × 2`) | `σ² = (5, 4, 0)`; `Aᴴ A`: `5, 4`; `A Aᴴ = [[1,0,2],[0,4,0],[2,0,4]]`: trace `9`, det `0`, eigenvalues `5, 4, 0` | one declaration carries both conjuncts, padding included | none |

The rows of the previous review for the other statements stand as in the previous review, of `ed0c81b`: no statement changed.

- Title and description against the head: 4 links opened at the pinned Tau Ceti commit `9843f4f` (the commit of the links is the pin of the manifest). `Decomposition.lean` lines 60–185 hold `rectDiagonal` (60), `singularValueDiagonal` (106), `singularValues_rectDiagonal` (135), the decomposition (157) and the uniqueness statement (180); `Gram.lean` 54–58 holds `sq_singularValues_eq_eigenvalues₀`; `SingularValues.lean` 379–414 holds rank (379), Frobenius (402) and the Hermitian case (411); `Interlacing.lean` 105–142 holds the row (105) and column (138) statements. Eleven declarations named, eleven found.
- Description against the change: "The statements stay as they are" (README diff is additions and one reflowed sentence); eleven declarations removed from `Suggested.lean` and eleven `#check` lines added; one sentence added to the opening; no heading, layer or supplier roadmap added or removed. Omission: C02.
- Elaboration of `Suggested.lean`: succeeds, 23 `sorry` warnings, 2 deprecation warnings (C03), no error; no `set_option`, no sorry'd data. No sorried theorem changed since the previous review, so no one-tactic probe was due.
- Dependency check: `depcheck: 157 roadmaps, 1083 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 93b9b6d71320 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprint record: 27 units, all recorded and read as `editorial`; no hypothesis or conclusion changes (§§2.1 and 2.3 gain a record line and lose restated signatures, §2.2 changes by its `variable` line only, the rest through the sentence of the opening): `editorial` stands, and the description's "it is editorial" is right.
- Supplier citations of changed sections: none changed since the previous review; its table (§2.1 → MatrixFactorizationsAndSparseElimination §1.1, §2.3 → RandomMatrices §1.2) stands. `metadata.toml` has `core = true` (`math.NA`).
- Overlap check: read KrylovSubspaceMethodsAndOptimalRelaxation, MatrixFactorizationsAndSparseElimination, BackwardErrorAnalysisOfMatrixAlgorithms; nothing shared. The one other open pull request that touches this folder merges cleanly with this head.
- Filed text: none found.

Source independence: changed passages only; no passage changed since the previous review, so none compared; the pull request's added prose is library declaration names and file names; arrangement not compared (no layer added, removed or reordered).

Research link: the exact-arithmetic theory of the QR algorithm: convergence of the unshifted iteration, Wilkinson's shift theorem (Parlett 1998, §§8.9–8.10) and the implicit Q theorem, consumed by the backward error analysis and Krylov roadmaps; rests on the README's Summary, Downstream consumers and References.

Scope: mainstream mathematics — the change adds no section, target or source; the headline sources are Horn–Johnson (Cambridge University Press, 1985), Trefethen–Bau (SIAM, 1997), Demmel (SIAM, 1997), Stoer–Bulirsch (Springer, 2002), Parlett (SIAM, 1998), venues as the reference list gives them, not opened; no cited manuscript is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The description's last sentence, that the build and the fingerprint, goals and section checks pass in the linked run: the run exists and concluded with success, but it ran on a commit of another repository and could not be tied to this head. The build, the dependency check, the section check and the fingerprint check were run on this head here and pass.
- The source locators of the sampled sections: no text changed since the previous review and no source text is recorded for the roadmap; they are the locators of `main` and were not re-read.

Automatic checks set aside as false positives: the targeted build: the build succeeds; its two hits are deprecation warnings for the Mathlib name `Matrix.BlockTriangular.charpoly` on lines this pull request does not touch and that `main` has as well, not errors (C03, for a separate pull request).

## Source issues

- none

## For the human reviewers

- none
