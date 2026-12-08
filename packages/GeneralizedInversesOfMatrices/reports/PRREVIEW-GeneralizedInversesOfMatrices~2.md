# Review of GeneralizedInversesOfMatrices (pull request #4679 at 1c5deb5)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review, the misprinted Check of 5.1, is repaired and its new values recompute exactly, and the three small corrections and three format notes of that review are all taken up without a new defect. There is one small correction (the new sentence on SchurComplementsAndInertia describes only that roadmap's Layer 3) and no format note; nothing blocks. Neither source could be read from a legal place, so the locators remain unchecked against the texts; that, the copy of the book that was read, and the declared agreement of 2.1 and 2.2 with PaperLib are left to the human reviewers.

## C01 — SchurComplementsAndInertia asks `A G A = A` in its Layer 3 only, not in "its theorems" at large

The new paragraph of the Summary says "SchurComplementsAndInertia states its theorems for a given `G` with `A G A = A`" (README line 53). A reader who looks for where 1.1 would be used finds that Layer 1 of that roadmap does not assume this: its rank formula 1.1 and inertia formula 1.2 assume `A G B = B` (and `C G A = C`), and 1.2 says in so many words that it "does not ask `A G A = A`". The hypothesis `A G A = A` is the standing one of its Layer 3 (Albert's criterion, the shorted matrix, the eigenvalue interlacing), and that is where the existence statement of 1.1 here supplies a `G`.

Smallest change: "Layer 3 of SchurComplementsAndInertia states its theorems for a given `G` with `A G A = A`; 1.1 provides such a `G` for every matrix over a field."

## Previous findings

- R01 — repaired: "`A_k⁺ = [1 0; 1/k 0] / (1 + 1/k²) → A₀⁺ = [1 0; 0 0]` (at `k = 10`, `[100/101 0; 10/101 0]`)"; recomputed, see the table.
- C01 — repaired: all eleven mentions of `Matrix.rank_eq_card_iff_mulVec_injective` and `Matrix.rank_conjTranspose_of_field` now say Tau Ceti, and both stand under `TauCeti/LinearAlgebra/Matrix/Rank.lean` in the supplier contracts with their hypotheses as at the pin.
- C02 — repaired: the References cite "CMS Books in Mathematics, Springer, New York, 2003" with no claim about the copy.
- C03 — repaired: the Summary names LowRankRandomizedAndTensorApproximation 2.3 and 2.4 (through 2.2 with `F = 1`) and SchurComplementsAndInertia (through 1.1); the first is exact, the second is narrowed by C01 above.
- N01 — repaired: 5.1 carries no `DecidableEq` instance; 5.2 carries both in its own signature, and both are needed (see the table).
- N02 — repaired: the References have "R. Penrose, *On best approximate solutions of linear matrix equations*, Proc. Cambridge Philos. Soc. 52 (1956), 17–19", marked as cited through the book.
- N03 — repaired: the Scope says what MatrixFactorizationsAndSparseElimination Layer 6 states and that it leaves out the Moore–Penrose inverse and minimum-norm solutions; both agree with that roadmap on main.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 5.1 `tendsto_iff_eventually_rank_eq`, second Check | `A_k = [1; 0] [1 1/k]`, MacDuffee; `k = 10`; `k → ∞` | `A_k⁺ = [1 0; 1/k 0]/(1 + 1/k²)`; `[100/101 0; 10/101 0]`; differences `−1/(k²+1)`, `k/(k²+1) ≤ 1/k` | Check now true |
| 5.1 signature | elaborated type after the change | no `DecidableEq`; `Fintype m`, `Fintype n`, `RCLike 𝕜`, filter `l`; statement otherwise as before | equals README |
| 5.2 `tendsto_inv_add_smul_mul_and_norm_sub_le` signature | probe with `[DecidableEq n]` only; `A = [2]`, `t = 1/3` | probe fails: no `Norm (Matrix n m 𝕜)`, so `DecidableEq m` is needed; error `1/26 ≤ 1/24 = t ‖X‖³` | holds; both binders needed |
| 2.2 with `F = 1` (cited by the new Summary paragraph) | `Γ = [1 1]`, `F = [1]`, `G = Γ`; general full row rank | `X = Γᴴ (Γ Γᴴ)⁻¹ = [1/2; 1/2]`, `Γ X = [1]`; in general `A X = F P Fᴴ = 1` | both facts follow from 2.2 |
| 1.1 (cited for SchurComplementsAndInertia) | `A = [1 1; 1 1]`, `G = [1 0; 0 0]` | `A G A = A`; `G A G = G`; `rank G = 1 = rank A` | consistent with the rank test |
| LowRankRandomizedAndTensorApproximation 2.1 hypothesis | `A_k = U₁ Σ₁ V₁ᵀ`, `R = Ω₁† V₁ᵀ` | `A_k Ω R = U₁ Σ₁ Ω₁ Ω₁† V₁ᵀ`, equal to `A_k` when `Ω₁ Ω₁† = 1` | the README's "needs" is right |

The rows for the untouched statements stand as in the previous review, of `3a51f5d`.

- Source locators checked against the text: 0; the only changed locator sentence (4.3, Penrose 1955, p. 408) could not be opened.
- Library declarations opened at the pin: `Matrix.rank_eq_card_iff_mulVec_injective` (`TauCeti/LinearAlgebra/Matrix/Rank.lean`, commutative semiring, Orzech property, nontrivial, `Fintype n`) and `Matrix.rank_conjTranspose_of_field` (same file, field with a star); neither name occurs in the pinned Mathlib.
- Cross-roadmap citations resolved on main: LowRankRandomizedAndTensorApproximation 2.1, 2.3, 2.4 (3 of 3 say what the README says); MatrixFactorizationsAndSparseElimination Layer 6 (6.1, 6.2 and its scope list: as described); SchurComplementsAndInertia (Layer 3 as described, Layers 1 and 2 not: C01).
- Automatic checks: all passed, run again on this head. Elaboration of `Suggested.lean`: 13 `sorry` warnings and nothing else. Elaborated types of the two Layer 5 theorems compared with the README: equal.
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. The new paragraph names two roadmaps as users of this one, not as suppliers.
- No file is changed outside the folder; no layer is added, removed or reordered.
- The pull request's title and description were read against this head: no sentence is contradicted (the description already gives the copy of the book as not the authors' and the 1956 note as cited through the book).
- Overlap check: read RegularizationOfLinearIllPosedProblems, SchurComplementsAndInertia, OperatorTheory/PolarDecomposition (main), ReducibleNonnegativeMatrices, NoncentralQuadraticFormsAndGeneralizedCochran (open), and MatrixFactorizationsAndSparseElimination, LowRankRandomizedAndTensorApproximation; nothing shared. Least-squares solutions of a matrix system: MatrixFactorizationsAndSparseElimination Layer 6; the inverses that produce them: this roadmap.

Source independence: changed passages only; 0 passages compared with 0 sources, because neither Ben-Israel–Greville nor Penrose 1955 could be read from a legal place; largest share Ben-Israel–Greville, 16 of 21 locators; its table of contents was not opened; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: the headline targets are the theorems of Penrose (1955) and of the monograph of Ben-Israel and Greville (2003), by the README's References; the README now names the roadmaps LowRankRandomizedAndTensorApproximation 2.3–2.4 and SchurComplementsAndInertia as users, and no current research that uses the targets. Rests on the README.

## Not verifiable

- The rewritten sentence of 4.3, that Penrose 1955, p. 408, allows the characteristic polynomial for the polynomial in `Aᴴ A` of the existence proof: the sources service found no legal copy of the paper.
- Every locator into Ben-Israel–Greville and Penrose 1955, and Penrose 1956 (cited through the book), as in the previous review.
- The bibliographic data of Penrose 1956 (volume 52, pages 17–19) were not checked against the journal.
- The declarations credited to PaperLib, numlib-auto, NLAlib and leandlra: those repositories were not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** The description says Ben-Israel–Greville was read from a PDF of the 2003 printing on a personal university page of a person who is not an author. The README no longer describes the copy.
- **Licence.** README lines 673–674 state that 2.1 and 2.2 agree with PaperLib's statements up to variable names (google-deepmind/formal-papers, Apache-2.0); I did not open that repository.
- **Not tested.** Ben-Israel–Greville has 16 of the 21 locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it. Penrose 1955 was not read either.
- **Scope.** The targets are textbook results published between 1955 and 1974 with refereed sources; the README names two roadmaps on main that would use 1.1 and 2.2 (lines 48–54) and no current research.
