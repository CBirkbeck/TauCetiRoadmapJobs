Verdict: design
Name: QuaternionicHermitianMatrices
Base: none
Owner: none

## Scope

This is Part I of a new family. The filing plans six parts. Part II (`QuaternionicHermitianMatricesPartII`) is filed on the board as TARGET-QuaternionicHermitianMatricesPartII (#45770). Parts III–VI are not filed yet. No roadmap on main, no open roadmap pull request and no board package owns the object of this part. That object is the matrices over the quaternions ℍ with finite support, on index sets that may be infinite, with their trace inner product. So this part is a new roadmap, not a Part II of anything.

**What the roadmap owns** (filed §§1–5):

- **The carrier and its algebra.** Mat(ι, κ) is the set of functions ι × κ → ℍ that vanish outside a finite rectangle. The part owns:
  - the predicates "rows in s", "columns in t" and "supported on s";
  - the product (a finite sum), the identity for finite ι, the adjoint and the real trace tr A = Σ Re A_ii;
  - associativity, the adjoint rules, the non-unital ring (unital for finite ι), and the cyclic rule tr(AB) = tr(BA) for rectangular A, B (filed §1).
- **The finite-block calculus** (filed §2): ℝ-linearity; the coordinate bijection with Mathlib's `Matrix` for finite index sets, with real dimension 4·|ι|·|κ|; partial identities 1_s; selection matrices S_f and restriction matrices P_s; 1 × 1 scalars [q]; matrix units E_ij(q) and unit rows and columns; masks of rows and columns, A^s and A_t, for arbitrary subsets.
- **The analysis** (filed §3):
  - the Frobenius inner product and norm on every Mat(ι, κ), and the adjointness rules;
  - trace bounds, and the norms of E_ij(q), e_i, 1_s and 1;
  - ‖AB‖ ≤ ‖A‖·‖B‖ for arbitrary index sets, the non-unital normed ring with isometric adjoint, and the normed ℝ-algebra for finite ι;
  - continuity of product, entries, adjoint and (A, B) ↦ tr(AB) on every index set, with the trace continuous only for finite ι or on a fixed finite support;
  - closedness of the support conditions, properness for finite index sets, and the isometry of a finite block with Mat(s, t).
- **Scalars and entries** (filed §4):
  - the units i, j, k and component facts on ℍ;
  - the division subrings of ℍ closed under conjugation, with the examples ℝ, ℂ, ℚ, ℍ_s, ℍ_ℚ and ℚ(i), and membership criteria;
  - matrices over a ring T pushed into ℍ by a ring map (T = ℤ, ℚ, ℝ, ℂ);
  - the real projection Re and the complex projection π(q) = Re q + q_i·I, entrywise, and their product rules when one factor is real or complex;
  - "entries in K" for a set K ⊂ ℍ, and its closure rules.
- **Rank definitions** (filed §5):
  - the row and column maps and spaces (real subspaces), and row and column containment;
  - the rank (the ℍ-dimension of the row space, a left ℍ-space), and full row and full column rank;
  - the pseudo-inverse predicate, the chosen pseudo-inverse with default 0, and the row and column projectors;
  - the two statements (a) and (b): full rank is injectivity, and the adjoint exchanges full row rank and full column rank.

**What it does not own:**

- **Part II.** Hermitian matrices, congruence, order, positivity, inverses and determinants belong to Part II.
- **Rank theory beyond the definitions.** Equality of the row and column dimensions, existence of a pseudo-inverse and rank inequalities are not stated in this part (filed §5). The filing leaves them to later parts.
- **The finite-size Frobenius facts.** Mathlib and the Tau Ceti library hold these. They are cited, never restated (filed §3, Remark).
- **The completion.** The ℓ² completion of Mat(ι, κ) is BanachSpaceTheory §5.1. It is compared in a Check only.
- **Generalized inverses over a semiring with a star.** These are the proposed roadmap GeneralizedInversesOfMatrices (open pull request #4679), compared only.
- **Herm_n(ℍ) as a Jordan algebra.** This is EuclideanJordanAlgebras §0.2, a comparison for Part II, not for this part.

**Generality the design must keep.** The roadmap develops a general library. Index types must be universe-polymorphic: the source's restriction to the lowest universe is an artefact of its Lean. Where a statement does not use ℍ, the design states it over a general coefficient ring. The filed "Generality of §§1 and 2" paragraph already asserts this but marks it as outside the source's Lean. Final targets G1–G3 below make it a statement of the roadmap. The following stay at ℍ:

- the identity ⟨A, B⟩ = tr(AB*);
- §4;
- the rank over ℍ.

**Organisation.** This is left to the design, from the dependencies. The ℍ-only facts of §4(a)–(c) need none of §§1–3 and can sit at the bottom. §§1–2 need no norm, §3 needs §§1–2, and §5 needs §§1–3.

## Final targets

Filed targets. These stay final targets as filed. Here A ∈ Mat(ι, κ), B ∈ Mat(κ, γ), and ι, κ, γ are arbitrary index types unless said otherwise.

- **(A) The normed structure** (filed §3(a), (e), (f)).
  - ⟨A, B⟩ := tr(AB*) = Σ_{i,j} ⟨A_ij, B_ij⟩_ℍ is a real inner product on Mat(ι, κ), where ⟨p, q⟩_ℍ = Re(p·q̄) is Mathlib's inner product on ℍ.
  - The induced norm satisfies ‖AB‖ ≤ ‖A‖·‖B‖.
  - Mat(ι, ι) is therefore a non-unital normed ring on which the adjoint is an isometry (a normed star group).
  - For finite ι, Mat(ι, ι) is a normed ring and a normed ℝ-algebra, with ‖1‖ = √|ι|, so it carries no `NormOneClass` unless |ι| = 1.
  - Source declarations: `QMat.norm_mul_le` and the instances `NonUnitalNormedRing`, `NormedRing`, `NormedAlgebra ℝ` and `NormedStarGroup` in RADCOM/QMat/Analysis.lean.
- **(B) Finite blocks** (filed §3(i)). Let s ⊂ ι and t ⊂ κ be finite. Let Mat_(s,t)(ι, κ) be the real subspace of matrices with rows in s and columns in t.
  - B ↦ P_s*·B·P_t is a linear isometry of Mat(s, t) onto Mat_(s,t)(ι, κ), with inverse A ↦ P_s·A·P_t*.
  - The subspace is finite-dimensional, with real dimension 4·|s|·|t|.
  - Source declarations: `supportedEquiv`, `finrank_supported`.
- **(C) The complex projection on products** (filed §4(g)). Let κ be finite, and let π be applied entrywise into ordinary complex matrices.
  - If all entries of A lie in ℂ ⊂ ℍ, or all entries of B do, then π(AB) = π(A)·π(B).
  - Likewise Re(AB) = (Re A)·(Re B) when one factor has all its entries real.
  - Source declarations: `complex_mul_of_left/right`, `real_mul_of_left/right` in RADCOM/QMat/Complex.lean.
  - For arbitrary κ the same identity holds entry by entry, as finite sums (filed §4, Check).

The other numbered statements of §§1–5 are part of the scope above. They are not headlines.

General final targets, beside the filed ones. Each one contains the corresponding filed target as the case R = ℍ or E = ℍ.

- **(G1) Algebra and trace over a ring** (filed §1, generality paragraph).
  - For any ring R (non-unital, or a semiring, where that suffices), the finitely supported matrices over R on arbitrary index types are closed under the product. The product is associative and bilinear. The square ones form a non-unital ring, unital for finite index types.
  - For a star ring R, the adjoint satisfies (AB)* = B*A*.
  - Let τ : R → M be additive into an additive commutative group with τ(pq) = τ(qp). Then tr_τ(AB) = tr_τ(BA) for A on ι × κ and B on κ × ι. The case R = ℍ, τ = Re is filed §1(f).
- **(G2) The Frobenius inequality over a seminormed ring** (filed §3(e)).
  - For any non-unital seminormed ring R, the norm ‖A‖ = (Σ‖A_ij‖²)^{1/2} on finitely supported matrices over arbitrary index types satisfies ‖AB‖ ≤ ‖A‖·‖B‖. The square matrices form a non-unital seminormed ring (normed if R is normed), and the adjoint is an isometry when the star of R is.
  - For entries in a real inner product space E, Σ⟨A_ij, B_ij⟩ is an inner product inducing that norm.
  - This extends Tau Ceti's `Matrix.frobenius_norm_mul_le` from finite to arbitrary index types. The route is entrywise Cauchy–Schwarz, which needs no inner product on R.
- **(G3) Finite blocks for any entries** (filed §3(i)).
  - Let E be a seminormed real vector space. The finitely supported E-valued matrices on ι × κ that vanish outside s × t are linearly isometric, by extension by zero, to Mathlib's `Matrix s t E` with the Frobenius norm.
  - For finite-dimensional E the real dimension is dim_ℝ E·|s|·|t|.

(C) stays at ℍ ⊃ ℂ. The same argument works in a quaternion algebra ℍ[R, c₁, 0, c₃] over its subalgebra spanned by 1 and i, but no consumer needs that form. The design may state it that way if it costs nothing.

## Suppliers

No roadmap is a route input. All routes run on Mathlib and the Tau Ceti library. The filing asks no supplier for an addition.

**Mathlib** (each declaration found at the pin):

- `Mathlib/Analysis/Quaternion.lean`: `Quaternion.inner_def`, the instance `InnerProductSpace ℝ ℍ`, `Quaternion.norm_star`, `Quaternion.ofComplex` (an ℝ-algebra map ℂ → ℍ), the `coeComplex_*` lemmas and `Quaternion.linearIsometryEquivTuple`.
- `Mathlib/Algebra/QuaternionBasis.lean`: `QuaternionAlgebra.Basis.self`.
- `Mathlib/Algebra/Field/Subfield/Defs.lean`: `Subfield K` for any `DivisionRing K`. So the division subrings of §4(b) are Mathlib's `Subfield ℍ`.
- `Finsupp`, `Finsupp.single`.
- `Matrix.submatrix`, `Matrix.single`, `Matrix.map_mul`, `RingHom.mapMatrix`.
- `Mathlib/Analysis/Matrix/Normed.lean`: `Matrix.frobeniusNormedAddCommGroup`, `Matrix.frobenius_norm_def`, `Matrix.norm_apply_le_frobenius_norm`, `Matrix.frobenius_norm_conjTranspose` and `Matrix.frobenius_nnNorm_one`. Mathlib's own `Matrix.frobenius_norm_mul` is for `RCLike` entries only and does not cover ℍ.
- `Mathlib/LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank` (any semiring, any index types) and `Matrix.finrank_span_range_col`.
- `Mathlib/LinearAlgebra/Matrix/ToLin.lean`: `Matrix.vecMulLinear`, `range_vecMulLinear` and `Matrix.vecMul_injective_iff`.
- `Module.finrank_mul_finrank`, `NormOneClass`, `IsSimpleRing.matrix` and `FiniteDimensional.proper`.

**Tau Ceti library** (each found at the pin):

- `TauCeti/Analysis/Matrix/Frobenius.lean`:
  - `Matrix.frobenius_norm_mul_le`: rectangular, over any `NonUnitalSeminormedRing`, finite index types;
  - `Matrix.frobeniusInnerProductSpace` and `Matrix.frobenius_inner_def`: entries in any inner product space;
  - `Matrix.norm_trace_mul_le_frobenius_norm_mul`.
- `TauCeti/Algebra/Quaternion/ReducedTrace.lean`: `QuaternionAlgebra.reducedTrace_mul_comm`.
- `TauCeti/Algebra/CentralSimple/ReducedTrace.lean`: `TauCeti.Algebra.reducedTrace`, `reducedTrace_mul_comm`, `trace_mulLeft_eq_deg_mul_reducedTrace` and `reducedTrace_quaternionAlgebra`.
- `TauCeti/Algebra/Quaternion/AlgEquiv.lean`: `QuaternionAlgebra.trace_mulLeft`. It gives twice the reduced trace, which is 4·Re q on ℍ.
- `TauCeti/Algebra/Quaternion/CentralSimple.lean`: the `Algebra.IsCentral` instances for quaternion algebras.
- `TauCeti/Algebra/Quaternion/ComplexMatrix.lean`: `Quaternion.toComplexMatrix`, a ⋆-algebra map ℍ → M₂(ℂ). It is the route of §4(e).
- `TauCeti/Analysis/InnerProductSpace/MoorePenrose.lean`: `LinearMap.IsMoorePenroseInverse` and `LinearMap.IsMoorePenroseInverse.unique`. Uniqueness needs a normed inner product space and no finite dimension, so it applies to the column spaces of §3 (filed §5, Remark 3).

**Roadmaps cited for comparison only** (none is a route input):

- QuaternionicAnalysis §1.1 and §3.1 (main; merge order 256). §3.1's first complex coordinate is π.
- BanachSpaceTheory §5.1 (main): the finitely supported vectors of ℓ²(S) over ℝ are not complete for infinite S. It is used in the §3 Check.
- EuclideanJordanAlgebras §0.2 (main).
- GeometryOfNumbersAndQuadraticArithmetic §2.8 (main; merge order 72).
- GeneralAlgebraicKTheory §10.1 (main; merge order 28).
- GeneralizedInversesOfMatrices, Conventions (open pull request #4679, not in the merge order). It can only be a comparison until it merges.

## Consumers

- **QuaternionicHermitianMatricesPartII** (board target #45770). It builds on all five sections: Hermitian matrices of finite support, congruence, order and positivity, supports and restrictions, the trace inner product, inverses, and the real determinant compared with the complex one. Its triage should make it a Part II of this roadmap. It must come after this one in the merge order.
- **Parts III–VI of the family** (not yet filed): coloured Hermitian matrices and widths; primitive vectors, integral frames and the block calculus; graded ranks and determinants of block matrices; regions of Hermitian matrices and their capacity.
- **Further away**: the collection's roadmaps on line bundles on products of elliptic curves and on objects indexed by Hermitian matrices with their volumes (not yet filed). Their manuscript uses widths x*x of rows over ℚ or a CM field (OAI26RHE Definition 8.4) and quaternionic rows (Lemma 9.16). The end goal named by the filing is RankAndOrderOfVanishing (open pull request #7620; merge order 61).

## Sources

- **OAI26lib.** OpenAI, the formal library of the openai/math repository, folder lean/OAI, at commit 25d68c0. It is Apache-2.0, machine-written and unrefereed. It is read from the authors' repository (licence class author-page; certified).
  - Files restated, in lean/OAI/NumberTheory/BSD/RADCOM: QMat/Defs, QMat/Algebra, QMat/Coords, QMat/Mask, QMat/Analysis, ST/QScalar, ST/QField, QMat/Cast, QMat/Complex, QMat/Entries and QMat/Rank/Defs.
  - All eleven files were read. None contains `sorry`, `admit` or `axiom`.
  - The roadmap cites the files by path and declaration name, never by line.
- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, preprint, December 19, 2026 edition, from the same repository (author-page; certified).
  - Definition 8.4 (p. 819) and Lemma 9.16 (pp. 895–896) are used for comparison only, in the closing paragraph. Printed pages equal page positions.
- **Libraries.** Mathlib and the Tau Ceti library at the pins of the roadmap repository.
- **Nothing else.** No book or paper is needed: the routes are elementary and written in the filing. Nothing is requested in `needs-references.toml`.

Both keys are recorded in `packages/QuaternionicHermitianMatrices/sources.toml`, reusing the board's keys for these works. `sources check` reports 0 problems.

## Risks

- **The carrier and its instances.**
  - Mathlib has no type of finitely supported matrices on infinite index types. Its matrix norms are scoped, non-global instances on `Matrix`, and `Finsupp` carries no norm.
  - The design must choose a carrier that does not collide with Mathlib's instances. Candidates: a structure over `Matrix ι κ R` (as the source does), a subtype, or `Finsupp (ι × κ) R`.
  - It must also give the coordinate bijection with `Matrix` for finite index types (filed §2(a)).
  - A careless choice creates norm or inner-product diamonds on finite index types.
- **`Suggested.lean` without sorry'd data.**
  - Headline (A) is about instances: an inner product space and a non-unital normed ring.
  - `Suggested.lean` may not hold sorry'd data. So it should either define the norm and inner product explicitly with complete instance proofs (the routes are a few lines each), or state (A) as theorems about explicitly defined functions.
  - The carrier, product, adjoint and trace must be real definitions in either case.
- **Rank as ⌊d/4⌋.**
  - The source defines the rank as ⌊(real dimension of the row space)/4⌋. This hides the fact that the dimension is divisible by 4.
  - The filed 5.3 argues the ℍ-dimension through a left ℍ-module structure on Row(ι), which is not Mathlib's, and `Module.finrank_mul_finrank`.
  - The design should either define the rank as the ℍ-dimension and prove d = 4·rank, or state that theorem beside the source's definition. Otherwise Part II and later parts inherit an awkward definition.
- **Pseudo-inverse with a default.** The chosen pseudo-inverse (filed 5.6) defaults to 0, and existence is not proved in this part. The row and column projectors are therefore meaningful only once a later part proves existence. The design should say so and should not build statements on them here.
- **Library claims checked by reading only.** Every library declaration was checked by reading its source at the pin. None was checked by elaboration: no Lean command was available to this job. The design should `#check` each one before relying on it.
- **Source quality.** The source library is machine-written and unrefereed. Every statement checked here was correct, including:
  - Remark 2's 2 × 2 example;
  - the general product formula for π;
  - the discontinuity of the trace;
  - the claims of the generality paragraph.

  None depends on anything far above the library.
