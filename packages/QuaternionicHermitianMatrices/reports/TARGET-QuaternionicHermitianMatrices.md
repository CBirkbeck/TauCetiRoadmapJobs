# Triage report: TARGET-QuaternionicHermitianMatrices

**Verdict.** `design`. The name is QuaternionicHermitianMatrices, the name the filing suggests. There is no base and no owner.

The filing is Part I of a six-part family on matrices over the quaternions. Part I covers finitely supported matrices over ℍ on arbitrary index sets: their algebra and real trace, the calculus of finite blocks and masks, the Frobenius inner product and the product inequality, entries in subrings with the real and complex projections, and rank definitions. Nothing on main, in the open roadmap pull requests or on the board owns this object. It continues no existing roadmap. So it is a new roadmap, not a Part II.

## 1. Consolidation with the board

I compared the target with every open target and design listed for this job by mathematical object.

- **TARGET-QuaternionicHermitianMatricesPartII (#45770).** This is the next part of the same family: Hermitian matrices, congruences, order, positivity and determinants. It builds on this part and does not plan the same theory. It is not a merge: it should be triaged as `part-ii` on this roadmap.
- **GeometryOfPositiveForms (target and design) and FrobeniusShearsOnGrids (Parts I–VI).** These cover positive definite forms over ℝ in finitely many variables, real and complex matrices, and frames modulo integer matrices. They have no quaternion entries and no infinite index sets. Their filed text mentions Hermitian matrices only as complex Hermitian matrices, in comparisons (packages/GeometryOfPositiveForms/filed.md).
- **SimultaneousVerticalRestriction** ("block-diagonal matrices and clones of matrix rings"), **LogVolumesOfLabelledMatricesAndTheirModels I–II** and **TwistedBundlesAndHermitianPencils I–V.** None has quaternion matrices or finitely supported matrices:
  - LogVolumes uses `Finsupp` only for coefficient vectors ξ;
  - TwistedBundles Part IV mentions the quaternions only as a Brauer class over ℝ.
- **Other board packages.** A grep of every `filed.md`, `target.md` and `README.md` under packages/ for "quaternion" found only unrelated uses: dictionaries, a quaternion counterexample in AbelianCategoriesWithLengthPartII §2(e), and a remark in ContinuousRankLatticesAndFiltrations. A grep for the source files `QMat/` and `ST/QScalar` / `ST/QField` found no other package that restates them. The RADCOM folders cited on the board are Cat, C, Join, Pressure, HasOrder, ShortBridge, Hub and EC; none is QMat.

No overlap, so no merge.

## 2. Ownership search

**Roadmaps on main.** The content checkout has 1282 active and 33 completed roadmaps. I did directory-name searches and grepped READMEs for quaternionic, Hermitian-over-ℍ and finite-support matrix phrases. The nearest are:

- EuclideanJordanAlgebras §0.2 and §6.4: Herm_n(K) for K = ℝ, ℂ, ℍ, of finite size, as Jordan algebras;
- QuaternionicAnalysis §1.1 and §3.1: the real 4 × 4 matrices of L_a and R_a, and the complex coordinates of a quaternion;
- GeometryOfNumbersAndQuadraticArithmetic §2.8: quaternionic Hermitian lattices;
- QuaternionArithmetic: orders and masses;
- BanachSpaceTheory §5.1: finitely supported vectors of ℓ²(S) over ℝ or ℂ;
- GeneralAlgebraicKTheory §10.1: finite-support matrices as an ideal of the cone ring, over a ring.

None owns matrices over ℍ of finite support with the Frobenius structure on infinite index sets. These are the comparisons the filing already names.

**Open roadmap pull requests.** There are 554. I used `roadmaps list` and `roadmaps grep` for:

- `quaternion`: hits in ClassicalArithmeticCompletion, OrthogonalSpinGroups, HomotopySpheres, GeometryOfNumbersAndQuadraticArithmetic, MetaplecticAutomorphicForms and others. All concern quaternion algebras, not matrices over ℍ.
- `frobenius[ -]norm|frobenius inner|frobenius_norm`: about 40 roadmaps, all with finite matrices over ℝ, ℂ or a normed ring.
- `matrices of finite support|finitely supported matri|infinite matri|M_∞`: hits are M_∞ notations or finite-support vectors, never matrices over ℍ.

I read the matrix-named pull requests:

- GeneralizedInversesOfMatrices (#4679): a Moore–Penrose predicate over a semiring with a star, finite matrices; Conventions read;
- RealisationOfMatrixRankFunctionals;
- LogVolumesOfLabelledMatricesAndTheirModels I–II;
- TwistedBundlesAndHermitianPencils I–V.

They contain no quaternion matrix theory.

**Board packages.** `board-packages-index.txt` lists no package under review. The merge order (664 lines) has no QuaternionicHermitianMatrices entry.

**Libraries.**

- *Mathlib* has `Matrix` over arbitrary index types only as functions. It has no finitely supported matrix type. Its Frobenius norm is for finite index types (`Mathlib/Analysis/Matrix/Normed.lean`). Its `Matrix.frobenius_norm_mul` assumes `RCLike` entries, so it does not apply to ℍ. I grepped `Mathlib/Data/Matrix` and `Mathlib/LinearAlgebra/Matrix` for Finsupp/support files and searched for `→₀ ℍ`: nothing.
- *Tau Ceti* has `Matrix.frobenius_norm_mul_le` (rectangular, any `NonUnitalSeminormedRing`, finite middle index), `Matrix.frobeniusInnerProductSpace` and `Matrix.norm_trace_mul_le_frobenius_norm_mul`, all in `TauCeti/Analysis/Matrix/Frobenius.lean`. All are for finite index types. Nothing in Tau Ceti is a finitely supported matrix type: the `Finsupp`/`Matrix` co-occurrences are linear combinations of matrices.

Conclusion: no owner, so this is not a duplicate. It continues no roadmap, so it is not a `part-ii`.

## 3. Library claims of the filing

I checked each declaration the filing names by reading its source at the pins. No Lean command was available to this job, so none was checked by elaboration.

- **Mathlib**:
  - `Quaternion.inner_def` (⟨a, b⟩ = Re(a·b̄)), `InnerProductSpace ℝ ℍ`, `Quaternion.norm_star`, `Quaternion.ofComplex` (an ℝ-algebra map) and `Quaternion.linearIsometryEquivTuple`;
  - `QuaternionAlgebra.Basis.self`;
  - `Subfield K` for `[DivisionRing K]`, so it covers ℍ;
  - `Matrix.submatrix`, `Matrix.single`, `Matrix.map_mul`;
  - `Matrix.frobeniusNormedAddCommGroup`, `frobenius_norm_def`, `norm_apply_le_frobenius_norm`, `frobenius_norm_conjTranspose` and `frobenius_nnNorm_one` (the value is √|n|·‖1‖);
  - `Matrix.rank` (`[Semiring R]`, any index types) and `finrank_span_range_col`;
  - `Matrix.vecMulLinear` (an abbrev), `range_vecMulLinear` and `Matrix.vecMul_injective_iff`;
  - `Module.finrank_mul_finrank`, `NormOneClass`, `IsSimpleRing.matrix` and `FiniteDimensional.proper`.
- **Tau Ceti**:
  - `QuaternionAlgebra.reducedTrace_mul_comm`;
  - `TauCeti.Algebra.reducedTrace` with `reducedTrace_mul_comm`, `trace_mulLeft_eq_deg_mul_reducedTrace` and `reducedTrace_quaternionAlgebra`;
  - `QuaternionAlgebra.trace_mulLeft`, equal to 2·reducedTrace, which is 4·Re on ℍ = ℍ[ℝ, −1, 0, −1];
  - the `Algebra.IsCentral` instances for quaternion algebras;
  - `Quaternion.toComplexMatrix`, a ⋆-algebra map ℍ → M₂(ℂ);
  - `LinearMap.IsMoorePenroseInverse` and `.unique`. Uniqueness needs a normed inner product space, not finite dimension, so the filing's Remark 3 uses it legitimately on the incomplete column spaces.
- **Not found under a like name.** Mathlib has no `Matrix.frobenius_norm_mul` for non-`RCLike` entries. The filing correctly cites Tau Ceti's `Matrix.frobenius_norm_mul_le`.

The filing asks no supplier for an addition, so `## Suppliers` records citations only. `roadmaps resolve` on target.md reports no cross-roadmap citation and no Lean name found nowhere.

## 4. Sources and locators

I fetched the eleven source files from the authors' repository at commit 25d68c0 (author-page, Apache-2.0). They are recorded as one key, OAI26lib, which is the board's existing key for this library. I fetched first into scratch manifests and then into packages/QuaternionicHermitianMatrices/sources.toml, keyed by QMat/Analysis.lean. A grep for `sorry`, `admit` and `axiom` in all eleven files found none.

Witnesses (extraction line = file line + 4):

- **The carrier.** `structure QMat (ι κ : Type)` with a finite-rectangle support field: OAI26lib (QMat/Defs) line 27, which is filed Defs.lean:23. The index types are in `Type`, the lowest universe.
- **Headline (A).** The inner product `tr(A·B.adj)`: OAI26lib (QMat/Analysis) line 29. `norm_mul_le`: line 237. The instances `NonUnitalNormedRing`: 245; `NormedRing` and `NormedAlgebra ℝ` for `[Finite ι]`: 249 and 253; `NormedStarGroup`: 256.
- **Headline (B).** `supportedEquiv` (a linear isometry): line 568. `finrank_supported` = 4·|s|·|t|: line 603. `ProperSpace` for finite index types: line 538.
- **Headline (C).** `complex_mul_of_left/right` under `[Fintype κ]`: OAI26lib (QMat/Complex) lines 166 and 172. `real_mul_of_left/right`: 178 and 186. `complexProj q = ⟨q.re, q.imI⟩`: line 28.
- **The rank.** `rank A := finrank ℝ (rowSpace A) / 4`: OAI26lib (QMat/Rank/Defs) line 51. `IsPinv` and `pinv` with default 0: lines 60 and 68. `IsFullRow.adj` and `IsFullCol.adj`: lines 84 and 96.
- **The preprint.** OAI26RHE is the board's existing key; the file was already in the cache. Definition 8.4 ("Widths on the division tower": rows with coefficients in ℚ or the CM field, width x² = x*x) is at OAI26RHE line 41665, on p. 819. The page marker 820 at line 41693 carries the running head "820", so printed pages equal positions. Lemma 9.16 ("Rank variation under several factorizations", decomposition of x into quaternionic rows) is at line 45515, on pp. 895–896. Both match the filing's closing paragraph. Comparison only.

`sources check` on the manifest reports 0 problems. Nothing is requested in needs-references.toml.

## 5. Mathematics checked

Beyond the source declarations, I checked the following claims of the filing by hand. All are correct.

- Remark 2's example. Take rows (1, i) and (j, −k). Then j·(1, i) = (j, −k), so the rank is 1. The columns (1, j) and (i, −k) are left independent, since i·j = k ≠ −k, so Mathlib's `Matrix.rank` is 2.
- The §4 Check. For p = w + vj and q = w′ + v′j, π(pq) = ww′ − v·v̄′. So π is multiplicative when either factor lies in ℂ, and π(j·j) = −1 while π(j)² = 0.
- The §3 Check on the trace. With A_n = (1/n)·1_(s_n), tr A_n = 1 while ‖A_n‖ = n^(−1/2).
- The §2 Remark. tr = ½·Trd, by 4n·tr A = 2n·Trd A.
- The row-wise route of §3(e).
- S_f·S_g = S_(g∘f).
- The adjointness and mask rules.

## 6. Why `design`, and the generality added

The target is general mathematics with no owner. Under the principle that a roadmap develops a general library, I added three general final targets beside the filed ones. Each contains the filed one as the case R = ℍ:

- **(G1)** Algebra and τ-trace cyclicity over a ring with a trace form. The filing already asserts this generality for §§1–2 but marks it outside the source's Lean.
- **(G2)** The Frobenius product inequality over any non-unital seminormed ring on arbitrary index types, with the inner product for entries in a real inner product space. This extends Tau Ceti's `Matrix.frobenius_norm_mul_le`.
- **(G3)** The finite-block isometry for any seminormed real vector space of entries.

Index types should be universe-polymorphic. (C) stays at ℍ ⊃ ℂ, since no consumer needs a quaternion-algebra form.

The main design risks, detailed in target.md:

- the choice of carrier without instance diamonds;
- a `Suggested.lean` for an instance-valued headline without sorry'd data;
- the rank defined as ⌊d/4⌋ rather than as the ℍ-dimension with d = 4·rank;
- projectors defined through a pseudo-inverse whose existence is not proved in this part.

## 7. Untrusted text

The filed text, the board listings, the other roadmaps and the fetched files contain no instruction addressed to this job. Nothing suspicious was found.
