# Review of DenseEigenvalueAlgorithms (pull request #10469 at 631ae56)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 276 changed lines since `93b9b6d`. The changed passages (§§2.1–2.3, the Summary, the scope and supplier lists, and the eleven declarations taken out of `Suggested.lean`) were read against the README at the merge base and against the pinned Tau Ceti. The library claims are all true and removing the proved signatures from `Suggested.lean` is right, but the README now replaces the statements of §2.1 and §2.3 by lists of declaration names and hands their ownership to the library, which destroys the roadmap's record of what it asked for: one finding (P1). There are four small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P1) — §2.1 and §2.3 lose their statements: nine completed items are reduced to declaration names, and the Summary and the scope section no longer count them as the roadmap's own

A roadmap on `main` is also the record of what the library was asked to prove, and the status page reads Layer 2 from it. An item that the library has since proved stays in its layer with its full statement and names the declaration that realises it; it is not replaced by the name. At the merge base §2.1 states seven results with their hypotheses and conclusions (singular values of a rectangular diagonal, the decomposition, uniqueness of the diagonal for `d` nonnegative and decreasing on the first `min m n` indices, Gram eigenvalues for `i < n` and `i < m` with the zero padding, rank, `‖A‖_F² = σ₀² + ⋯ + σ_{min m n − 1}²`, the Hermitian case as multisets) and the two definitions; §2.3 states column and row deletion as two items. At this head §2.1 (lines 177–188) reads "`Matrix.singularValues_rectDiagonal` for sorted nonnegative diagonal entries, … for the decomposition, and … for uniqueness of the diagonal", and §2.3 (lines 231–234) opens "Use Tau Ceti's …". A reader can no longer tell from the README what uniqueness means, on which index range the Gram identity holds, or what the Frobenius identity is; the Checks below still refer to "the uniqueness headline", which is no longer there. The locators were merged as well: `[TB, Theorem 5.4, p. 34]` for the Gram eigenvalues and the restriction "for `m ≥ n`" on `[D, Theorem 3.2, p. 109]` are gone. The same change removes the singular value decomposition from the Summary's list (line 9), changes "It owns … the rectangular singular value decomposition with the facts of §§2.1–2.2 in matrix form, interlacing of singular values" to ownership of §2.2 alone (line 584), and lists §§2.1 and 2.3 under "Inputs, not restated" (line 596). These declarations are the library's realisation of this roadmap's own items, not a supplier's work.

The smallest change: restore each item of §2.1 and §2.3 under its section with its statement and locator as at the merge base, and after each add a line naming what realises it, for example `` *In Tau Ceti:* `Matrix.exists_unitary_conjTranspose_mul_eq_singularValueDiagonal`. `` (the eleven names the head already lists are correct at the pin). The routes may shrink to a sentence; the remark of §2.3 that the library's theorems take any embedding of the retained indices can stay beside the statement. Restore the Summary bullet and the ownership sentence, and take §§2.1 and 2.3 out of "Inputs, not restated". `Suggested.lean` stays as it is at this head: a statement the pin proves is not restated there with `sorry`, and the `#check` lines are the right form.

## C01 — §2.2 no longer lists §2.1 among its needs, though its eigenvector item is stated for a singular value decomposition

The item "Eigenvectors of the dilation" (line 215) starts from "`Uᴴ A V = Σ` is a singular value decomposition", the notion §2.1 fixes (`Σ` the rectangular diagonal of the singular values), but the `*Needs:*` line of §2.2 (line 226) now names only the Gram identity and the operator dilation, and the sentence on dependencies inside the layers (line 61) dropped "§2.2 and §2.3 use §2.1". Add "2.1" back to the line, or name `Matrix.singularValueDiagonal` there.

## C02 — The supplier contracts still list inputs that no section uses any more

"From RandomMatrices" (line 674) still lists §1.2, Cauchy interlacing, while the `*Needs:*` line of §2.3, the scope list and the Summary no longer mention RandomMatrices; "From Mathlib" (line 633) still lists `LinearMap.sq_singularValues_fin` and `LinearMap.card_support_singularValues`, whose only uses were the routes of §2.1, and whose `#check` lines were removed although the module docstring of `Suggested.lean` says those lines pin every declaration the contracts name. Either keep the one-sentence routes in §2.1 and §2.3 that use them (with R01 restored) or remove the three entries.

## C03 — The description does not say that a headline leaves the Summary and that a supplier is dropped

The description says "The roadmap now names these declarations as inputs". A reader should also learn that the singular value decomposition bullet is removed from the Summary's headline list, that ownership of §§2.1 and 2.3 moves from the roadmap to the library in the scope section, and that RandomMatrices §1.2 is no longer cited by §2.3. After the repair of R01 the right text would be: "§2.1 and §2.3 keep their statements and now name the Tau Ceti declarations that prove them; their eleven signatures leave `Suggested.lean`; §2.3 no longer needs RandomMatrices §1.2."

## C04 — Untouched text: `Suggested.lean` (the proof of `IsRealSchurForm.charpoly_eq_prod` and the last block of `#check` lines) uses a deprecated Mathlib name

`Matrix.BlockTriangular.charpoly` is deprecated at the pin in favour of `Matrix.BlockTriangular.charpoly_eq`, so elaboration prints two warnings besides `sorry` (lines 105 and 468); the README names the old declaration in its scope list and under "From Mathlib". Both lines are as on `main`. For a separate pull request: use the new name in the four places.

## N01 — The `*Needs:*` lines of §2.1 and §2.3 name files, not declarations

Lines 204–205 and 244 cite `TauCeti/Analysis/Matrix/SingularValues/Decomposition.lean` and three other files. A needs line that names the declarations (as §2.2 does) tells an implementer what is used; the file belongs in the supplier contracts.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.1 decomposition and uniqueness, as the pinned `Matrix.exists_unitary_conjTranspose_mul_eq_singularValueDiagonal`, `Matrix.singularValues_eq_of_conjTranspose_mul_eq_rectDiagonal` | `diag(1, 2)` with `U = V = I`; `m = 0` | `d = (1, 2)` not decreasing, `σ = (2, 1)`: hypothesis excludes it; `min m n = 0`: index range empty | library statement equals the merge-base statement | R01 (statement to restore) |
| §2.1 Gram eigenvalues, `Matrix.sq_singularValues_eq_eigenvalues₀` | `A = [[1, 0, 1]]` (`1 × 3`) | `σ² = (2, 0, 0)`; `Aᴴ A` eigenvalues `2, 0, 0`; `A Aᴴ = [2]` | holds on both index ranges, padding included | R01 |
| §2.1 rank and Frobenius, `Matrix.rank_eq_card_support_singularValues`, `Matrix.frobenius_norm_sq_eq_sum_sq_singularValues` | `[[1, 2], [2, 4], [0, 0]]` | rank `1`, one nonzero `σ`; `1 + 4 + 4 + 16 = 25 = 5² + 0²`, sum over `range (min 3 2)` | holds | R01 |
| §2.1 Hermitian case, `Matrix.IsHermitian.singularValues_eq_abs_eigenvalues₀` | `diag(1, −3)` | `σ = (3, 1)`; `|λ|` in decreasing order of `λ`: `(1, 3)`; multisets `{1, 3}` equal, sequences differ | multiset form is the right one | R01 |
| §2.2 dilation spectrum (`charpoly_fromBlocks_zero_conjTranspose`), new input the Gram identity | `A = [[1, 2], [0, 0]]`; `n = 0`; `x = 1` | charpoly `X²(X² − 5)` = `(X − √5)(X + √5)(X − 0)(X + 0)`; empty product `1` = charpoly of the empty matrix; `det(I − H) = −4 = (1 − 5)(1 − 0)` | holds; the second conjunct of the Gram identity gives the eigenvalues of `A Aᴴ` used by the route | none |
| §2.2 route, Schur complement | block `[[xI, −Aᴴ], [−A, xI]]`, `x ≠ 0` | `xⁿ · det(xI − A Aᴴ / x) = det(x² I − A Aᴴ)` | holds | none |
| §2.3 one deletion from the embedding form, `Matrix.singularValues_submatrix_interlace` | `diag(3, 4)` minus column 2; `p = n` (no deletion) | `σ(Â) = (3, 0)`, `σ(A) = (4, 3, 0)`: `3 ≤ 3 ≤ 4`, `0 ≤ 0 ≤ 3`; difference `card n − card p = 1`, and `0` gives `σᵢ ≤ σᵢ ≤ σᵢ` | "the cardinality difference is 1" is correct; no junk from the subtraction since `card p ≤ card n` | R01 (two items to restore) |
| §2.3 row deletion, `Matrix.singularValues_submatrix_rows_interlace` | `[[1, 1, 0], [0, 1, 1]]` minus row 2 | `σ(Â) = (√2, 0)`, `σ(A) = (√3, 1, 0)`: `1 ≤ √2 ≤ √3`, `0 ≤ 0 ≤ 1` | holds | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | MatrixFactorizationsAndSparseElimination §1.1 | yes, on main | yes: the spectral norm is the largest singular value | cited in prose, not on the needs line; unchanged in substance |

- Library declarations opened at the pin (Tau Ceti `9843f4f`): 11, all present with the statements the README attributes to them: `Matrix.rectDiagonal`, `Matrix.singularValueDiagonal`, `Matrix.singularValues_rectDiagonal`, `Matrix.exists_unitary_conjTranspose_mul_eq_singularValueDiagonal`, `Matrix.singularValues_eq_of_conjTranspose_mul_eq_rectDiagonal` (`TauCeti/Analysis/Matrix/SingularValues/Decomposition.lean`), `Matrix.sq_singularValues_eq_eigenvalues₀` (`TauCeti/Analysis/Matrix/Eigenvalues/Gram.lean`), the rank, Frobenius and Hermitian theorems (`TauCeti/Analysis/Matrix/SingularValues.lean`), the two interlacing theorems (`TauCeti/Analysis/Matrix/SingularValues/Interlacing.lean`); they are stated over arbitrary finite index types, more generally than the removed signatures.
- Record against the merge base: 6 layers and all section ids kept; §2.1 seven items and two definitions, §2.3 two items reduced to names (R01); §2.2 statements unchanged.
- Elaboration of `Suggested.lean`: succeeds; 23 `sorry` warnings and 2 deprecation warnings (C04); all 11 new `#check` lines resolve. No sorried theorem was added or changed, so no one-tactic probe was due; no `set_option`, no sorry'd data.
- Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 93b9b6d71320 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprint record: 27 units recorded `editorial`; read for §§2.1–2.3 at both ends: no unit requires more, no hypothesis or conclusion changes, and what §2.2 rested on in §2.1 is the same Gram identity, now cited as the library's; the other 24 change only through the opening material. `editorial` stands.
- Downstream use: dilation spectrum of §2.2, 4 clauses: square `A` over `𝕜` → Mathlib `Matrix`; `[[0, Aᴴ], [A, 0]]` → Mathlib `Matrix.fromBlocks`; characteristic polynomial → Mathlib `Matrix.charpoly`; `σᵢ` → Mathlib `LinearMap.singularValues` of `Matrix.toEuclideanLin A`, tied to `A Aᴴ` by Tau Ceti `Matrix.sq_singularValues_eq_eigenvalues₀`.
- Overlap check: read KrylovSubspaceMethodsAndOptimalRelaxation, MatrixFactorizationsAndSparseElimination, BackwardErrorAnalysisOfMatrixAlgorithms; nothing shared (the first leaves the singular value decomposition to this roadmap; no roadmap on main cites DenseEigenvalueAlgorithms §2.1 or §2.3 on a needs line). The other open pull request that touches this folder merges cleanly with this head.
- Filed text: none found.

Source independence: changed passages only; 4 added passages read (§2.1 list, §2.3 paragraph, Summary bullet, scope entry), 0 compared with a source text since none of HJ, TB, D could be read; the added prose is lists of library declaration names and shares no sentence with a source by construction; arrangement not compared (no layer added, removed or reordered).

Research link: the exact-arithmetic theory of the QR algorithm: convergence of the unshifted iteration, Wilkinson's shift theorem (Parlett 1998, §§8.9–8.10) and the implicit Q theorem, consumed by the backward error analysis and Krylov roadmaps; rests on the README's Summary, Downstream consumers and References.

Scope: mainstream mathematics — the change adds no section, target or source; the headline sources are Horn–Johnson (Cambridge University Press, 1985), Trefethen–Bau (SIAM, 1997), Demmel (SIAM, 1997), Stoer–Bulirsch (Springer, 2002), Parlett (SIAM, 1998), venues as the reference list gives them, not opened; no cited manuscript is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The locators of the changed passages (`[HJ, Theorem 7.3.5, pp. 414–415]`, `[HJ, Theorem 7.3.9, p. 419]`, `[TB, Theorem 4.1, p. 29]`, `[TB, Theorems 5.1, 5.3 and 5.5, pp. 33–34]`, `[TB, (31.2)–(31.3), p. 235]`, `[D, Theorem 3.2, p. 109]`): copyrighted textbooks with no legal open copy and no text in the roadmap's source records; they are the merge base's locators, merged, and were not opened.
- The sampled sections outside Layer 2 (1.1, 3.1–3.3, 4.1–4.3, 5.1–5.4, 6.3) are untouched and unaffected by the change; their locators were not re-read.
- Ownership against open pull requests was checked only through the three closest roadmaps and the one other open pull request that changes this folder.

Automatic checks set aside as false positives: the targeted build: the build succeeds; its two hits are deprecation warnings for the Mathlib name `Matrix.BlockTriangular.charpoly` on lines this pull request does not touch and that `main` has as well, not errors (raised as C04 for a separate pull request).

## Source issues

- none

## For the human reviewers

- none
