# Review of GeneralizedInversesOfMatrices (pull request #4679 at 3a51f5d)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: a Check in 5.1 displays two Moore–Penrose inverses as `2 × 1` columns when they are `2 × 2` matrices, so the displayed equalities are false as written; the repair is one line. All thirteen stated theorems survived exact recomputation in rational arithmetic and degenerate cases, the file elaborates with `sorry` as the only warning, and no ownership conflict was found. There are three small corrections and three format notes, none blocking. Neither source could be read from a legal place, so no locator was checked against its text; that, the host the book was read from, and the declared agreement of 2.1 and 2.2 with PaperLib are left to the human reviewers.

## R01 (P2) — The second Check of 5.1 gives `A_k⁺` and `A₀⁺` as `2 × 1` columns, but both are `2 × 2` matrices

A reader who turns this Check into a test gets a shape mismatch, and the displayed equality `A_k⁺ = [1; 1/k] / (1 + 1/k²)` is false for the `2 × 2` matrix `A_k = [1 1/k; 0 0]` (README line 521).

Computed with MacDuffee's formula from `A_k = [1; 0] [1 1/k]`: `A_k⁺ = [1 0; 1/k 0] / (1 + 1/k²)`; at `k = 10` this is `[100/101 0; 10/101 0]`. The limit matrix `A₀ = [1 0; 0 0]` has `A₀⁺ = [1 0; 0 0]`, not `[1; 0]`. The rest of the Check is right: the rank is `1` throughout, and the entries of the difference are `−1/(k² + 1)`, `k/(k² + 1)`, `0`, `0`, each at most `1/k` in modulus.

Smallest change: write `A_k⁺ = [1 0; 1/k 0] / (1 + 1/k²) → A₀⁺ = [1 0; 0 0]`.

## C01 — Two lemmas cited as Mathlib's are Tau Ceti's

`Matrix.rank_eq_card_iff_mulVec_injective` and `Matrix.rank_conjTranspose_of_field` are cited as Mathlib declarations in the routes and `*Needs:*` lines of 1.1, 2.2 and 2.3, in the Dependencies of Layers 1 and 2, and under `Mathlib/LinearAlgebra/Matrix/Rank.lean` in the supplier contracts (README lines 93, 106, 155, 194, 202–203, 239, 256, 685–686). The pinned Mathlib has neither name; both are in the pinned Tau Ceti, in `TauCeti/LinearAlgebra/Matrix/Rank.lean` (the first over a commutative semiring with the Orzech property, the second over a field with a star). An implementer who searches Mathlib finds nothing.

Move both to the Tau Ceti entry for that file in the supplier contracts and say "Tau Ceti" where they are used. No route changes: the statements are the ones the routes need.

## C02 — The References call the book's PDF the authors', while the description gives another person's page as the copy read

The References entry for Ben-Israel–Greville says "(authors' PDF)" (README line 731); the pull request's description names the copy that was read, and its address is a personal page of someone who is not an author of the book. A reader is told the locators come from an authors' copy when they do not.

Drop the parenthesis and cite the Springer second edition alone; see also the question below on page numbers.

## C03 — The README names no statement that a later roadmap or theory will use

The Summary and Scope say what Tau Ceti and four roadmaps already have, but not which of the thirteen targets something else is waiting for, so a reader cannot tell what the roadmap exists to supply. The text itself suggests candidates: the `{1}`-inverses that SchurComplementsAndInertia uses inline, and the `pinv` of LowRankRandomizedAndTensorApproximation 2.3, to which the Conventions say every statement here applies. One or two sentences naming the intended consumers, with the target each would use, would settle it.

## N01 — 5.1 carries two instance arguments it does not use

`tendsto_iff_eventually_rank_eq` elaborates with `[DecidableEq m] [DecidableEq n]` from the section variables; neither `Matrix.rank`, the product topology nor `IsMoorePenroseInverse` needs them. Stating 5.1 outside that `variable` line removes them.

## N02 — "Penrose 1956" is cited in 3.3 but has no entry in the References

Line 323 cites it "as cited by Ben-Israel–Greville"; give the paper its entry, or cite the book alone.

## N03 — The Scope does not mention the nearest matrix statement on main

MatrixFactorizationsAndSparseElimination Layer 6 states least-squares solutions for matrices over `ℝ` and `ℂ` (normal equations, existence, the common fitted value) and leaves minimum-norm solutions and the Moore–Penrose inverse out. Nothing is shared with Layer 3 here, which is about the inverses; one clause in the paragraph on roadmaps would say so.

## Questions for the author

- Do the page numbers given for Ben-Israel–Greville (for example Theorem 2 on p. 45, Ex. 22 on pp. 160–161, Ch. 6 §6 on pp. 238–240) agree with the Springer 2003 printing, or are they the pages of the PDF that was read? I could not open either text, so I could not compare.
- 4.3 says that Penrose 1955, p. 408, uses the characteristic polynomial "in the same way". I recall the linear dependence of the powers of `Aᴴ A` in the proof of Theorem 1, pp. 406–407, and could not open the paper to see what p. 408 has. Is the page right?

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| `IsMoorePenroseInverse` | `A = 0` (`2 × 3`), `X = 0`; `A = [1 0; 0 0]`, `X = 1` | first: all four fields proved in Lean; second: `X A X = A ≠ 1`, refuted in Lean | determines the object |
| `index` | `0₂`, `1₂`, `[0 1; 0 0]`, `[1 1; 0 0]`, `J₃`, `[2 1 0; 0 0 1; 0 0 0]` | `1, 0, 2, 1, 3, 2`; set upward closed, so `index ≤ l ⇔ rank Aˡ = rank Aˡ⁺¹` | agrees with Conventions |
| 1.1 `exists_reflexive_and_rank_test` | 1500 rational `A` of sizes ≤ 3, ranks 0–3, `X = A⁺ + W − A⁺AWAA⁺`; `A = 0` | `X A X = X ⇔ rank X = rank A`: 0 mismatches; `A = 0`: only `X = 0` | holds |
| 1.2 `solvable_iff_and_general_solution` | 600 rational triples, `C` in and out of range; `A = 0` | criterion against rank of the vectorised system: 0 mismatches; formula solves in every solvable case | holds |
| 2.1 `existsUnique_isMoorePenroseInverse` | `[1 0]`, `[1 1]`, `[1 i]`, `0 × n` | `[1; 0]`, `[1/2; 1/2]`, `[1/2; −i/2]` with `X A = [1/2 i/2; −i/2 1/2]`; uniqueness chain rederived | holds |
| 2.2 `isMoorePenroseInverse_of_eq_mul` | `[1;1][1 1]`; `F = [1 0]`, `G = [1; 0]`; 4500 random products | `[1 1; 1 1]/4`; rank-deficient case gives `0 ≠ [1]`; four equations: 0 failures | holds; hypotheses needed |
| 2.3 `eq_mul_iff_of_isMoorePenroseInverse` | 1500 rational pairs incl. `B = 1`, `B = Aᵀ C`; `A = [1 0]`, `B = [1; 1]` | 1249 with `Z = Y X`, 251 without, 0 mismatches; check: `Z = [1]`, `Y X = [1/2]`, `[1; 0] ≠ [1; 1]` | holds, both directions |
| 3.1 `forall_norm_sub_le_iff` | `A = 0`; `A = [1; 0]`, `X = [1 c]`, `b = (0, 1)` | `c = 1`: residual `√2 > 1`; `c = 0`: `A X` Hermitian | holds |
| 3.2 `forall_norm_le_of_apply_eq_iff` | `A = [1 0]`, `X = [1; c]`, `x = (1, 0)` | `c = 1`: solution `(1, 1)`, norm `√2 > 1` | holds |
| 3.3 `isMoorePenroseInverse_iff_forall` | `A = [1 1]`, `b = 2`; `A = 0` | least-squares set `(2 − y, y)`, shortest `(1, 1) = A⁺ b`; `A = 0`: `X b = 0` forced | holds |
| 4.1 `exists_groupInverse_iff_and_unique` | 206 rational matrices up to `4 × 4`, nilpotent ones included | `rank A² = rank A` in 175, not in 31; equals "Drazin inverse solves (1)": 0 mismatches | holds |
| 4.2 `exists_groupInverse_iff_isUnit_and_eq` | same set, factorization from the reduced echelon form; `k` empty | `G F` invertible ⇔ group inverse exists; `F (G F)⁻² G` equals the Drazin polynomial: 0 mismatches | holds |
| 4.3 `exists_drazinInverse` | same set, `l = 0..5` | `X = A^ℓ q(A)^(ℓ+1)` solves ⇔ `index A ≤ l`: 0 mismatches; `[2 1 0; 0 0 1; 0 0 0]`: `X = [1/2 1/4 1/8; 0; 0]` | holds |
| 5.1 `tendsto_iff_eventually_rank_eq` | `diag(1, 1/k)`; `[1 1/k; 0 0]` at `k = 10`; `l = ⊥` | `diag(1, k)` diverges; `[100/101 0; 10/101 0]`, README shows a `2 × 1` column | statement holds; Check misprinted (R01) |
| 5.2 `tendsto_inv_add_smul_mul_and_norm_sub_le` | `A = [s]`, `s = 2`, `t = 1/3`; `A = 0`; `t < 0` | error `1/26 = t/(s(s² + t))`, bound `1/24`; ratio `s²/(s² + t) → 1` | holds; constant sharp |

- Downstream use: 2.1 (existence and uniqueness over a star-ordered field), 4 clauses: `Matrix m n K` → Mathlib; star-ordered field → Mathlib classes `StarRing`, `PartialOrder`, `StarOrderedRing`; the four equations → `IsMoorePenroseInverse` of this file; `∃!` → core. Taken from the Summary, since the README names no consumer (C03).
- Downstream use: 4.3 (Drazin inverse), 4 clauses: square matrix over a field → Mathlib; polynomial in `A` → `Polynomial.aeval`; exponent threshold → `index` of this file; the three equations → written out. Elaborates as stated.
- Downstream use: 5.1 (continuity), 4 clauses: filter and convergence → Mathlib `Filter.Tendsto` on the product topology of `Matrix`; the inverses → `IsMoorePenroseInverse` hypotheses; rank → `Matrix.rank`; eventually → `Filter.Eventually`. Elaborates as stated.
- Source locators checked against the text: 0 of 21 in the layers (16 Ben-Israel–Greville, 4 Penrose 1955, 1 Penrose 1956); neither text was readable from a legal place.
- Library declarations opened at the pins: 31 names cited as Mathlib's (29 are there with the stated generality, 2 are Tau Ceti's, C01); 14 Tau Ceti declarations, all present: `TauCeti/LinearAlgebra/Matrix/Rank.lean` 191, 293, 407; `TauCeti/Algebra/Ring/SpectralIdempotent.lean` 58–88; `TauCeti/Analysis/InnerProductSpace/MoorePenrose.lean` 86, 162, 211, 316; `TauCeti/LinearAlgebra/Trace/Idempotent.lean` 176; `TauCeti/Analysis/Matrix/Eigenvalues/Basic.lean` 104; `TauCeti/Analysis/Matrix/CovariancePseudoInverse.lean` 44, 195; `TauCeti/LinearAlgebra/LinearMap/PseudoInverse.lean` 29. No least-squares, Drazin, group-inverse or matrix Moore–Penrose statement exists at either pin.
- Cross-roadmap citations resolved on main: LowRankRandomizedAndTensorApproximation 2.3 (`pinv` on `Fin` indices from `LinearMap.moorePenroseInverse`), GaussianLinearModels 1.1, SchurComplementsAndInertia, RegularizationOfLinearIllPosedProblems Layers 2 and 4 (`isRegularizationScheme_tikhonov`, `norm_tikhonov_sub_le_rpow`), OperatorTheory/PolarDecomposition, LinearSystemsAndControl: 7 of 7 say what the README says.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 13 `sorry` warnings and nothing else. `#check` types of the 15 declarations compared with the README: generality equal throughout; no binder lost; two unused instances in 5.1 (N01).
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy of the file: 0 of 13 theorems closed; nothing is padding.
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line; the README names no roadmap as a supplier.
- Overlap check: read RegularizationOfLinearIllPosedProblems, SchurComplementsAndInertia, OperatorTheory/PolarDecomposition (main), ReducibleNonnegativeMatrices, NoncentralQuadraticFormsAndGeneralizedCochran (open), and MatrixFactorizationsAndSparseElimination, GaussianLinearModels, LowRankRandomizedAndTensorApproximation; nothing shared. Operator Moore–Penrose inverse: Tau Ceti and PolarDecomposition; operator generalized inverse and Tikhonov schemes: RegularizationOfLinearIllPosedProblems; matrix classes, group and Drazin inverses: this roadmap alone. Ownership against the 38 open pull requests with files was checked by search; no other roadmap declares these objects.

Source independence: 0 passages compared with 0 sources, because neither Ben-Israel–Greville nor Penrose 1955 could be read from a legal place; largest share Ben-Israel–Greville, 16 of 21 locators; its table of contents was not opened; by the README's own locators the layers draw on Ch. 1 + Ch. 2 (Layer 1), Ch. 1 + Ch. 4 (Layer 2), Ch. 3 (Layer 3), Ch. 4 (Layer 4), Ch. 6 + Ch. 3 (Layer 5), which is not one to one.

Research link: the headline targets are the theorems of Penrose (1955) and of the monograph of Ben-Israel and Greville (2003), by the README's References; the README names Tau Ceti's operator inverse and the roadmaps LowRankRandomizedAndTensorApproximation and RegularizationOfLinearIllPosedProblems as neighbours, and no current research that uses the targets. Rests on the README.

## Not verifiable

- Every locator into Ben-Israel–Greville (1.1, 1.2, 2.1, 2.2, 2.3, 3.1, 3.2, 3.3, 4.1, 4.2, 4.3, 5.1, 5.2): the publisher's copy is paywalled, and the copy named in the description is on a host the sources service refuses.
- Every locator into Penrose 1955 (1.2, 2.1, 4.3, 5.1): the sources service found no legal copy; the publisher's page is on a host it does not classify.
- Penrose 1956 (3.3): cited through the book, not opened.
- The declarations credited to PaperLib, numlib-auto, NLAlib and leandlra: those repositories were not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** The description says Ben-Israel–Greville was read from a PDF on a personal university page of a person who is not an author; the README's References call it "authors' PDF" (line 731).
- **Licence.** README lines 659–662 state that 2.1 and 2.2 agree with PaperLib's statements up to variable names (google-deepmind/formal-papers, `PaperLib/LinearAlgebra/Matrix/GeneralizedInverse.lean`, Apache-2.0); I did not open that repository.
- **Not tested.** Ben-Israel–Greville has 16 of the 21 locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it. Penrose 1955 was not read either.
- **Scope.** The targets are textbook results published between 1955 and 1974 with refereed sources; the README names no later theory or current research that uses them (C03).
