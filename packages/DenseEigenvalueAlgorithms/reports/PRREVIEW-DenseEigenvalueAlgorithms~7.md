# Review of DenseEigenvalueAlgorithms (pull request #10469 at ed0c81b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 140 changed lines since `93b9b6d`. The changed passages (the two `*In Tau Ceti:*` lines of §2.1 and §2.3, the sentence added to the opening, and the eleven declarations taken out of `Suggested.lean`) were read against the README at the merge base and against the pinned Tau Ceti, and the finding of the previous review is repaired: every statement of §§2.1 and 2.3 stands as on `main`, and the eleven library declarations named after them exist at the pin and state what the items state. No finding remains; there are three small corrections and no format note, none blocking, and nothing is left for a human to decide.

## C01 — The module docstring of `Suggested.lean` still says its `#check` lines pin the declarations of the README's routes and supplier contracts, but eight of those pins were removed

A reader of the file expects every library name of the README's routes to be checked at its end. The docstring (line 39) says "The `#check` lines at the end of the file pin the Mathlib and Tau Ceti declarations that the README names in its routes and supplier contracts", and the README still names, in the routes of §2.1 and under "From Mathlib" and "From Tau Ceti", `LinearMap.sq_singularValues_fin`, `LinearMap.card_support_singularValues`, `LinearMap.exists_linearIsometryEquiv_eq_comp_toLin_comp`, `Matrix.rank_eq_finrank_range_toEuclideanLin`, `Matrix.exists_unitary_mul_diagonal_mul_unitary`, `Matrix.singularValues_toEuclideanLin_of_unitary_mul_diagonal_mul_unitary`, `Matrix.exists_unitary_mul_mul_unitary_iff_singularValues_eq` and `TauCeti.UnitarilyInvariantSeminorm.frobenius_apply_eq_sqrt_sum_sq_singularValues`; their `#check` lines are gone at this head. All eight resolve at the pin (checked in a scratch file, with the imports `TauCeti.Analysis.Matrix.SingularValues`, `TauCeti.Analysis.Matrix.EuclideanLin` and `TauCeti.Analysis.InnerProductSpace.UnitarilyInvariantSeminorm.Frobenius.Basic`), so nothing is false in the README. Either put the eight lines back, or let the docstring say that the lines pin the declarations that realise §§2.1 and 2.3 and the inputs of the remaining statements.

## C02 — The title describes an earlier head, and the description does not mention the removed pins

The title reads "use Tau Ceti's matrix singular value decomposition in DenseEigenvalueAlgorithms 2.1 and 2.3", but at this head no statement or route of §2.1 or §2.3 uses the new declarations: the sections keep their text and gain a line naming what realises them. A title that fits: "doc: name the Tau Ceti declarations that prove DenseEigenvalueAlgorithms 2.1 and 2.3". The description's sentence on `Suggested.lean` would also say that eight `#check` lines of supplier declarations and three imports were replaced (C01).

## C03 — Untouched text: `Suggested.lean` (the proof of `IsRealSchurForm.charpoly_eq_prod`, line 108, and the `#check` line 471) uses a deprecated Mathlib name

`Matrix.BlockTriangular.charpoly` is deprecated at the pin in favour of `Matrix.BlockTriangular.charpoly_eq`, so elaboration prints two warnings besides `sorry`; the README names the old declaration in its scope list and under "From Mathlib". These lines are as on `main`. For a separate pull request: use the new name in the four places.

## Verified sound

Earlier findings at this head: R01 (statements of §§2.1 and 2.3 reduced to names) repaired: the README diff against the merge base is additions only, the seven items and two definitions of §2.1 and the two items of §2.3 stand with their locators ("`Uᴴ A V = rectDiagonal d` with `U`, `V` unitary and `d` nonnegative and decreasing on the first `min m n` indices"), the Summary bullet and the ownership sentence are as on `main`. C01 (needs of §2.2) repaired: "*Needs:* 2.1; Mathlib `Matrix.fromBlocks` …". C02 (unused supplier entries) repaired: the routes that use them are back. C03 (description) partly: rewritten for this head, see C02 above. C04 not repaired, untouched text (C03 above). N01 repaired: the needs lines are as on `main`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.1 decomposition and uniqueness against `Matrix.exists_unitary_conjTranspose_mul_eq_singularValueDiagonal`, `Matrix.singularValues_eq_of_conjTranspose_mul_eq_rectDiagonal` | `diag(1, 2)`, `U = V = I`; `diag(−1, 0)`; `m = 0` | `d = (1, 2)` not decreasing, `σ = (2, 1)`; `d₀ < 0`, `σ = (1, 0)`: both excluded by `hd`, `hanti`; `min m n = 0`: range empty | library signature is the README item, hypothesis for hypothesis | none |
| §2.1 Gram eigenvalues against `Matrix.sq_singularValues_eq_eigenvalues₀` | `A = [[1, 0, 1]]` | `σ² = (2, 0, 0)`; `Aᴴ A` eigenvalues `2, 0, 0`; `A Aᴴ = [2]`; index type `Fin (card (Fin n))` is `Fin n` | both conjuncts hold, padding included | none |
| §2.1 rank and Frobenius against `Matrix.rank_eq_card_support_singularValues`, `Matrix.frobenius_norm_sq_eq_sum_sq_singularValues` | `[[1, 2], [2, 4], [0, 0]]` | rank `1`, one nonzero `σ`; `1 + 4 + 4 + 16 = 25 = 5² + 0²`; `range (min (card m) (card n)) = range 2` | hold | none |
| §2.1 Hermitian case against `Matrix.IsHermitian.singularValues_eq_abs_eigenvalues₀` | `diag(1, −3)` | `σ = (3, 1)`; `|λ|` in the order of `λ`: `(1, 3)`; multisets equal, sequences not | multiset form, as the item says | none |
| §2.2 dilation spectrum (`charpoly_fromBlocks_zero_conjTranspose`; only its section variables changed) | `A = [[1, 2], [0, 0]]`; `n = 0` | charpoly `X²(X² − 5) = (X − √5)(X + √5)(X − 0)(X + 0)`; empty product `1` | holds; elaborated type as on `main` (`n` is the only variable it mentions) | none |
| §2.3 column deletion against `Matrix.singularValues_submatrix_interlace` | `[[1, 1, 0], [0, 1, 1]]` minus column `0`, minus column `1`; `p = n` | `σ(A) = (√3, 1, 0)`; `σ(Â) = (1.618, 0.618)`: `1 ≤ 1.618 ≤ 1.732`, `0 ≤ 0.618 ≤ 1`; `(1, 1)`: `1 ≤ 1 ≤ 1.732`, `0 ≤ 1 ≤ 1`; `card (Fin (n+1)) − card (Fin n) = 1`; difference `0` gives `σᵢ ≤ σᵢ ≤ σᵢ` | "one deletion is the case of cardinality difference `1`" is right | none |
| §2.3 row deletion against `Matrix.singularValues_submatrix_rows_interlace` | `diag(3, 4)` minus row 2 | `σ(Â) = (3, 0)`, `σ(A) = (4, 3, 0)`: `3 ≤ 3 ≤ 4`, `0 ≤ 0 ≤ 3` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | MatrixFactorizationsAndSparseElimination §1.1 | yes, on main | yes: the spectral norm is the largest singular value | cited in the Frobenius item's prose; text as on `main` |
| 2.3 | RandomMatrices §1.2 | yes, on main | yes: "Prove the min–max form and Cauchy interlacing, with its principal-minor corollaries" | needs line as on `main` |

- Library declarations opened at the pin (Tau Ceti `9843f4f`): 11, each compared with its README item: five in `TauCeti/Analysis/Matrix/SingularValues/Decomposition.lean`, one in `TauCeti/Analysis/Matrix/Eigenvalues/Gram.lean`, three in `TauCeti/Analysis/Matrix/SingularValues.lean`, two in `TauCeti/Analysis/Matrix/SingularValues/Interlacing.lean`; the last six are stated over arbitrary finite index types and specialise to the items. Eight further supplier declarations resolved by `#check` (C01).
- Record against the merge base: 6 layers and all section ids kept; no item, Check or locator removed; README diff is 16 added lines and one sentence reflowed.
- Elaboration of `Suggested.lean`: succeeds; 23 `sorry` warnings and 2 deprecation warnings (C03); the 11 new `#check` lines resolve. No sorried theorem was added or changed, so no one-tactic probe was due; no `set_option`, no sorry'd data.
- Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 93b9b6d71320 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprint record: 27 units recorded `editorial`. §§2.1 and 2.3 gain a record line and lose their restated signatures; §2.2 changes only by the section's `variable` line; the other 24 change through the sentence added to the opening. No hypothesis or conclusion changes anywhere: `editorial` stands.
- Downstream use: not repeated (review of a change; the statements the roadmap is for are untouched). Headlines of §§2.1 and 2.3 are proved at the pin and rightly not restated with `sorry`.
- Overlap check: read KrylovSubspaceMethodsAndOptimalRelaxation, MatrixFactorizationsAndSparseElimination, BackwardErrorAnalysisOfMatrixAlgorithms; nothing shared. The other open pull request that touches this folder merges cleanly with this head.
- Filed text: none found.

Source independence: changed passages only; 3 added passages read (the two record lines, the sentence of the opening), 0 compared with a source text since none of HJ, TB, D could be read; the added prose is library declaration names and file names; arrangement not compared (no layer added, removed or reordered).

Research link: the exact-arithmetic theory of the QR algorithm: convergence of the unshifted iteration, Wilkinson's shift theorem (Parlett 1998, §§8.9–8.10) and the implicit Q theorem, consumed by the backward error analysis and Krylov roadmaps; rests on the README's Summary, Downstream consumers and References.

Scope: mainstream mathematics — the change adds no section, target or source; the headline sources are Horn–Johnson (Cambridge University Press, 1985), Trefethen–Bau (SIAM, 1997), Demmel (SIAM, 1997), Stoer–Bulirsch (Springer, 2002), Parlett (SIAM, 1998), venues as the reference list gives them, not opened; no cited manuscript is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The locators of the sampled sections that the change touches (§2.3: `[HJ, Theorem 7.3.9, p. 419]`; §2.2: `[TB, (31.2)–(31.3), p. 235]`) and those of §2.1: copyrighted textbooks with no legal open copy and no text in the roadmap's source records; they are the locators of `main`, unchanged, and were not opened.
- The sampled sections outside Layer 2 (1.1, 1.2, 3.1–3.3, 4.1–4.3, 5.1, 5.3, 5.4, 6.1, 6.3) are untouched and unaffected by the change; their locators were not re-read.
- Ownership against open pull requests was checked only through the three closest roadmaps and the one other open pull request that changes this folder.

Automatic checks set aside as false positives: the targeted build: the build succeeds; its two hits are deprecation warnings for the Mathlib name `Matrix.BlockTriangular.charpoly` on lines this pull request does not touch and that `main` has as well, not errors (raised as C03 for a separate pull request).

## Source issues

- none

## For the human reviewers

- none
