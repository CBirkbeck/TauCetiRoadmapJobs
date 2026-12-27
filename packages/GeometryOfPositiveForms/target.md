Verdict: design
Name: GeometryOfPositiveForms
Base: none
Owner: none

## Scope

This is a new roadmap and Part I of a two-part family. Part II is its own board target,
`TARGET-GeometryOfPositiveFormsPartII` (#45758). It will become the Part II roadmap on this base. It
is not merged into this job: it plans other theorems (rigidity of shear-invariant pseudodistances on
a four-parameter space, a lower bound for a Moreau envelope on priced spaces). It imports from this
part only the conventions with (N1) and §3(c)(i), (ii), (iii), (v). The filed text
(`packages/GeometryOfPositiveForms/filed.md`) is the specification. The report
(`reports/TARGET-GeometryOfPositiveForms.md`) records the searches and the checks of the filed
mathematics.

The roadmap owns general mathematics in four layers, as filed and named by their mathematics:

- **Layer 1, near-standard points (§1).** The ultrafilter 𝔘(x) of a point of a nonstandard
  extension, monads, near-standard points and standard parts in an arbitrary topological space, the
  compactness implication, and the pseudometric criteria. Every statement is for **every**
  nonstandard extension in the sense of NonstandardExtensionsAndTransfer §1.14, ultrapowers along
  any ultrafilter included.
- **Layer 2, the cone (§§2–5).** On the real symmetric positive definite matrices P(n) with the
  affine-invariant distance d and the geodesics c_t, for every real t, this layer adds the
  following: the Loewner order and its reversal by inversion (§2); rank-one flows as unit-speed
  geodesic lines, and the coordinates h(a, b, θ) of P(2) with their distance bounds (§3); midpoints
  with a prescribed diagonal block (§4); and the comparison theorem on the sublevel sets of p ↦ p(x)
  (§5, first headline).
- **Layer 3, products (§6).** W(n) = ℝ² × P(n) and V(n) = P(2) × P(n), with their metric, the
  maps κ_θ, π and σ, the value N_x, the flow Φ, the trace functional Q, diagonal points, the
  comparison theorem on W(n), and near-standard points.
- **Layer 4, frames (§§7–9).** Lebesgue volume on GL_n(ℝ) invariant under |det| = 1 and a Borel
  strict fundamental domain for the right action of GL_n(ℤ) inside the reduced set (§7). The volume
  of that domain in the band 1/2 ≤ |det| ≤ 2 is finite, and the minima bounds hold off a set of
  proportion 2·256^(−d) (§8). The rounding lemma and the finite lists of frames nearly permuted
  modulo GL_n(ℤ) by every a with |det a| = 1 come last (§9, second headline).

The dependencies force this order, and the design keeps it. §1 is used only in §6. §§4 and 5 use
§§2–3. §6 uses §§1, 3, 5. §§7–9 use nothing of §§1–6. The layers are named by their mathematics,
never by the source's chapters.

### Corrections and conventions (binding on the design)

- **C1, ids.** The section ids are the filed § numbers (§1–§10) and the filed clause letters.
  Consumers on the board already cite them: SimultaneousTranslatedFlagsPartII cites §§8, 9(b), (c);
  SimultaneousTranslatedFlagsPartV cites §§1(d), 6(a), (c), (d), (g); CalibrationOfShiftedHeight
  cites the conventions with (K2), §1, §3(c) and §6; FrobeniusShearsOnGridsPartV cites §1, (K2)
  and (K3). Freeze them. New clauses take the next free letter.
- **C2, the real cone in the libraries.** The pinned Tau Ceti states the weighted geometric mean in
  an abstract setting: an ordered star ring with a continuous functional calculus over ℝ. These
  definitions apply to `Matrix n n ℝ` under `open scoped MatrixOrder` directly, for any `Fintype n`:
  `TauCeti.wgm` (Analysis/SpecialFunctions/ContinuousFunctionalCalculus/OperatorMean.lean) and
  `Matrix.riemDist` (Analysis/Matrix/AffineInvariantDistance.lean, over any `RCLike 𝕜`). So
  c_t(p, q) is `TauCeti.wgm t p q` and d(p, q) is `Matrix.riemDist p q`, with no restriction
  needed. Several laws of the conventions are already library theorems valid for real matrices:
  - the exchange `TauCeti.wgm_symm`;
  - congruence `TauCeti.wgm_star_left_conjugate`;
  - inversion `TauCeti.wgm_ringInverse_ringInverse`;
  - the determinant `Matrix.PosDef.det_wgm`;
  - the commuting case `Matrix.PosDef.wgm_eq_rpow_mul_rpow`;
  - the endpoints `TauCeti.wgm_zero`, `TauCeti.wgm_one` and `TauCeti.wgm_self`;
  - for d: `Matrix.riemDist_conjTranspose_mul_mul`, `Matrix.riemDist_inv`, `Matrix.riemDist_comm`,
    `Matrix.riemDist_self` and `Matrix.riemDist_sq_eq_sum_roots`.

  The design cites these by name and does not re-derive them from (N1). The theorems of
  OperatorMonotoneFunctionsAndMatrixMeans are stated for `Matrix (Fin n) (Fin n) ℂ`. Those that
  are not library declarations need the restriction the filing writes out: real to complex by
  `Matrix.map` along `ℝ → ℂ`, and `Fintype n` to `Fin n` by `Fintype.equivFin`. These are the
  triangle inequality and definiteness of 7.2, the geodesic identity and its uniqueness (7.2), the
  semiparallelogram law (7.3) and the inverse law of 1.2. The restriction is written once, in the
  conventions (it is (K1)), and §2(b) uses it.
- **C3, (C) and the library's convexity.** Condition (C) of §5(c) is convexity along the segments
  t ↦ c_t(p, q), t ∈ [0, 1]. `TauCeti.ConvexAlongGeodesics 0` (Analysis/GradientFlow/GeodesicConvex.lean)
  quantifies over every geodesic segment of a pseudometric space and takes values in `EReal`. The
  two agree on P(n) only because geodesic segments of P(n) are unique. That is the uniqueness
  clause of OperatorMonotoneFunctionsAndMatrixMeans 7.2, restricted to real matrices (C2). The
  design states (C) as filed and gives the identification with that route. It is a comparison and
  no headline depends on it.
- **C4, the constants of §9(b) are owned here.** radius(d), bins(d) and length(d) are the
  constants of the headline §9(c), and this roadmap defines them in §9(b).
  RestrictionToSynchronizedIntervalsPartII (board design #43244) restates the same three integers
  from the same Lean file (Frames/Size) in its §3(e) and bounds them there. That entry is a
  comparison here, not a supplier: a general theorem must not import a constant from the
  collection's universe. RestrictionToSynchronizedIntervalsPartII cites nothing of this roadmap, so
  either direction is acyclic. Its design should import the three integers from §9(b) (note for
  that design).
- **C5, the collection's universe is a comparison.** HyperfiniteLengthCategories §§4(e), 5, 6(a),
  7(a), (c) and HyperfiniteLengthCategoriesPartII §1(a) give the Lean's own model of §§1 and 6(g).
  They enter as Compare lines only, not as suppliers. §1 is stated for every nonstandard extension.
  NonstandardExtensionsAndTransfer (Downstream consumers) records that HyperfiniteLengthCategories'
  universe is a nonstandard extension in the sense of its §1.14(d). So consumers working in that
  universe apply §1 and §6(g) through §1.14(d). The same holds for ValuationsOfOrderedFields
  §2.3(d), which is a comparison only. The supplier for "finite" and "infinitesimal" is
  ValuationsOfOrderedFields §1.2 with NonstandardExtensionsAndTransfer §5.10(a), §5.15.
- **C6, the ultrapower reading of §1.** For the ultrapower along U, 𝔘([f]) is the image
  ultrafilter of U under f. So "near a" is convergence of f to a along U (Mathlib `Ultrafilter.map`,
  `Filter.Tendsto`). The design records this as a Check or Compare line. It shows that §1(a) is
  the abstract form of a Mathlib fact.
- **C7, statement-less items.** §8(a)–(c) and (f) carry no statement: they are "located, not
  restated". The routes of §8(d), (e) go through §8(g) and Siegel's theorem, not through them. The
  design turns them into a Compare line for the Lean's elementary route (row expansions, counting,
  Fatou) and gives them no status. §10 has no status either. It becomes the README's section on
  downstream consumers.
- **C8, the letter d.** In Layers 2–3, d is the distance. In Layer 4, d = |n|, as in the Lean's
  constants. Layer 4 uses nothing of Layers 1–3, so the clash is local, but the conventions must say
  so.
- **C9, comparisons that are not suppliers.**
  - ManifoldOptimization O0.3 (open draft pull request #1506, not in the merge order) builds P(n)
    as a Riemannian manifold. It identifies its Riemannian distance with the closed form and its
    midpoint with A # B. It is a comparison for the conventions and for A1(i).
  - CATZeroSpaces §6.3 (the complex cone is complete and CAT(0)) is a comparison.
  - RealSemisimpleLieGroups §§5.2, 5.5 is a comparison: (N1) is "two points lie in a common maximal
    flat" for GL_n(ℝ)/O(n).
  - Tau Ceti's `TauCeti.PosDefMatrix` (Cholesky files) is another carrier of positive definite
    matrices. The design chooses one carrier for P(n), for instance the subtype
    `{p : Matrix n n ℝ // p.PosDef}`, and names the others as comparisons.

## Final targets

Notation as filed. For a finite type n, P(n) is the set of real symmetric positive definite n × n
matrices, and p(x) = xᵀpx for x ∈ ℝⁿ. c_t(p, q) = p^(1/2)(p^(−1/2) q p^(−1/2))^t p^(1/2) is
`TauCeti.wgm t p q`. ‖·‖ is the Frobenius norm.

1. **Comparison on sublevel sets** (filed §5(c), first headline; the Lean's SPD/Horo `horo_le`).
   Let n be a finite type, possibly empty, and x ∈ ℝⁿ, possibly 0. Let f : P(n) → ℝ satisfy two
   conditions. (C): for all p, q ∈ P(n) and t ∈ [0, 1], f(c_t(p, q)) ≤ (1 − t)·f(p) + t·f(q).
   (B): for every real R there is K with f(p) ≤ K for every p ∈ P(n) with p(x) ≤ R. Then
   q(x) ≤ p(x) implies f(q) ≤ f(p). Hence f(p) depends only on p(x) and is nondecreasing in it,
   and for x = 0, f is constant. Both hypotheses are needed (filed Checks (1), (2)).

2. **Lists of frames** (filed §9(c), second headline; the Lean's Frames/Ensemble `exists_ensemble`).
   Put radius(d) = (8d⁴)^⌈log₂ d⌉·2048·(2d + 6), bins(d) = 2·radius(d)·256^d + 1,
   length(d) = (bins(d)^(d²))²·256^d, ε(d) = 256^(−d) and tol(d) = d·ε(d)·(1 + radius(d)²). Call
   g ∈ GL_n(ℝ) bounded if ‖g‖ ≤ radius(d), ‖g⁻¹‖ ≤ radius(d) and 1/2 ≤ |det g| ≤ 2.
   For every nonempty finite type n, with d = |n| and L = length(d), there are bounded frames
   f_1, …, f_L ∈ GL_n(ℝ), repetitions allowed, with the following property. For every
   a ∈ GL_n(ℝ) with |det a| = 1 there are a permutation σ of {1, …, L} and a set
   Y ⊆ {1, …, L} with |Y| ≥ (1 − 5ε(d))·L. For each k ∈ Y there is u ∈ GL_n(ℤ) with:
   - ‖a·f_k − f_σ(k)·u‖ ≤ ‖a‖·tol(d) and ‖u‖ ≤ ‖a‖·radius(d)²;
   - ‖a⁻¹·f_σ(k) − f_k·u⁻¹‖ ≤ ‖a⁻¹‖·tol(d) and ‖u⁻¹‖ ≤ ‖a⁻¹‖·radius(d)².

   No bound on the size of a is assumed. The constants are part of the statement. In particular,
   tol(d) → 0 as d → ∞ rests on β(d) = d^(O(log d)) from A2.

3. **General form of target 1** (principle 3; filed §5(c) at its natural generality). The filed
   statement is for one base field, ℝ. The same theorem holds for every `RCLike 𝕜`. Take Hermitian
   positive definite matrices over 𝕜, the value p(x) = x*px for x ∈ 𝕜ⁿ, and
   c_t(p, q) = `TauCeti.wgm t p q`, which is defined over every `RCLike 𝕜` (C2). The hypotheses (C)
   and (B) and the conclusion are as in target 1. Target 1 is the case 𝕜 = ℝ and stays a final
   target as filed. The route is the filed one, with three changes. The frame of (N1) uses a
   unitary k. The flow of §3(b) is p + ((e^t − 1)/p(x))·(px)(px)*. §2(e) uses the Hermitian form of
   Cauchy–Schwarz, with |β|² for β = p(x, y)/p(x). The design may write §§2, 3(a), (b), 4 and 5
   over `RCLike 𝕜` once, and get the filed real statements as the case 𝕜 = ℝ. §3(c) and §6 are
   real by nature (θ is a real shear) and stay real. For 𝕜 = ℂ the theorems of
   OperatorMonotoneFunctionsAndMatrixMeans apply without restriction.

`Suggested.lean` states targets 1–3, each with `sorry`. It needs only simple definitions with
bodies: the subtype P(n), the value, and the natural-number functions radius, bins and length. It
imports the Mathlib matrix, order and norm modules, and Tau Ceti's OperatorMean module. The
design may add the other filed theorems as named statements if they cost little: §4(b) midpoints,
§6(d) comparison on W(n), §7(d) the strict fundamental domain, §8(e) finiteness and the minima
bounds. The additions A1 and A2 belong to their suppliers' additions, not to this file.

## Suppliers

The filing asks two suppliers for additions, A1 and A2. Each was searched for, by object, in the
supplier's text, in the other roadmaps and in both pinned libraries (report, "Additions"). Neither
is stated anywhere. Each is recorded whole as an addition, with the partial statements that exist
cited inside its route.

**On main.**

- **OperatorMonotoneFunctionsAndMatrixMeans**: 1.2 (the inverse is operator monotone; Tau Ceti
  `TauCeti.isOperatorMonotoneOn_neg_inv_Ioi`, Mathlib `CStarAlgebra.inv_le_inv` and
  `CStarAlgebra.inv_le_inv_iff`), for §2(b) by restriction. 6.1–6.2 (definition, exchange,
  inversion, congruence, determinant), most of which are library declarations for real matrices
  (C2). 7.1 (δ and its invariances), 7.2 (metric, geodesic and its uniqueness, and the exponential
  metric increasing inequality ‖log A − log B‖_F ≤ δ(A, B)) and 7.3 (semiparallelogram law), for
  (K1), the laws of c_t and C3. All are by restriction to real matrices (C2).
  - **Addition A1** (filed under §3, "Needs"). A new section in that roadmap's Layer 7, for
    instance 7.5. Its id is chosen at the port. On positive definite Hermitian matrices of every
    size:
    - (i) δ induces the entrywise topology;
    - (ii) closed δ-bounded sets are compact;
    - (iii) (A, B, t) ↦ A #ₜ B is jointly continuous for all real t.

    What exists: one inequality of (i) is the exponential metric increasing clause of 7.2. The
    routes of 7.3 (continuity in t alone) and 7.4 (compactness of closed δ-balls, continuity of δ on
    sets with eigenvalues in a compact interval) use the other clauses without stating them.
    Neither library has a continuity statement for `Matrix.riemDist` or `TauCeti.wgm`. The filed
    route of A1 cites 7.2, 7.3 and 6.2 and is complete. Here (K2) is A1 at real matrices.
- **LatticePackingsAndPerfectForms**: 1.1 (the minimum over nonzero integer vectors), 1.7
  (Minkowski's bound) and 1.9 (Minkowski reduction).
  - **Addition A2** (filed under §7, "Needs"). A new section next to 1.9, for instance 1.9a. Its id
    is chosen at the port. For d ≥ 1 and every real positive definite form A in d variables there
    is u ∈ GL_d(ℤ) with min(A⁻¹)·tr(uᵀAu) ≤ β(d) and min(A)·tr((uᵀAu)⁻¹) ≤ β(d), where
    β(d) = (8d⁴)^⌈log₂ d⌉. This is a simultaneous reduction of a basis and its dual.

    What exists: 1.9 gives a reduced form with diagonal and coordinate bounds. With
    GeometryOfNumbersAndQuadraticArithmetic 4.4.13 (λ_i(L)·λ_(n+1−i)(L*) ≤ n), it yields bounds
    of the same shape for one u. Their constant, however, has size (d!)^(O(d)), not d^(O(log d)).
    With that constant tol(d) of target 2 does not tend to 0, and the constants of target 2 change.
    So the whole of A2 is the addition, with 1.7 and 1.9 cited in its route. Seysen's theorem is
    the comparison (Sources).
- **SuccessiveMinima** Layer 1 (μ_1 of §7 is Tau Ceti's `ZLattice.successiveMin` at index 0, for
  the closed unit ball).
- **AdelicAlgebraicGroups** §3.4: the Borel–Harish-Chandra criterion, `Reduction.arithmetic_finite_volume_iff`,
  for SL_n over ℚ, which has no nontrivial rational character. It gives the finite covolume of
  SL_n(ℤ) in SL_n(ℝ), for §8(g).
- **ProbabilisticAndMetricNumberTheory** §4.9a: the topology of a lattice quotient and
  `lattice_invariant_probability_unique` (uniqueness of the invariant probability, and
  0 < λ(F) < ∞ for every Borel fundamental domain F), for §8(g). §4.9b (Mahler's criterion) is a
  comparison only.
- **GeometryOfNumbersAndQuadraticArithmetic** §4.6.1: Siegel's mean value theorem,
  `siegel_mean_value_nonneg`, for §8(d), at the indicator of an open ball. 4.4.13 is a comparison
  for A2.
- **Comparisons only:** CATZeroSpaces §6.3; RealSemisimpleLieGroups §§5.2, 5.5 (C9).

**Open roadmap pull requests, earlier in the merge order.**

- **NonstandardExtensionsAndTransfer** (open pull request #8484; merge order 528):
  - §1.14(a): transfer, the bijection *(A × B) → *A × *B, and ext(*S) = *S;
  - §1.14(c), (d): ultrapowers and elementary substructures are extensions;
  - §5.10(a) and §5.15: the standard part on *ℝ in every extension.

  It owns no monads and no near-standard points of topological spaces (searched; its "Not treated
  here" list and its Layer 5 stop at *ℝ). So §1 is new.
- **ValuationsOfOrderedFields** (open pull request #8690; merge order 526): §1.2 (finite elements,
  infinitesimals, the standard part st and st(x) = sup{r : f(r) < x}).
- **Comparisons only** (C5): HyperfiniteLengthCategories (merge order 529);
  HyperfiniteLengthCategoriesPartII §1(a) (merge order 527); ValuationsOfOrderedFields §2.3(d).

**Mathlib (pinned).** Every name the filing gives was found:
- `Matrix.le_iff` (Analysis/Matrix/Order.lean, for any `RCLike 𝕜`);
- `Matrix.fromBlocks_eq_of_invertible₁₁` and `Matrix.det_one_add_mul_comm` (LinearAlgebra/Matrix/SchurComplement.lean);
- `isCompact_iff_ultrafilter_le_nhds`;
- `ArchimedeanClass.mk_sub_stdPart_pos` and `ArchimedeanClass.stdPart_eq_sSup` (Algebra/Order/Ring/StandardPart.lean);
- `CStarAlgebra.inv_le_inv` and `CStarAlgebra.inv_le_inv_iff`;
- `reflection_sub` (Analysis/InnerProductSpace/Projection/Reflection.lean);
- `Real.map_matrix_volume_pi_eq_smul_volume_pi`;
- `MeasureTheory.IsFundamentalDomain.mk'`, `MeasureTheory.IsFundamentalDomain.measure_eq` and `MeasureTheory.IsFundamentalDomain.measure_set_eq`;
- `MeasureTheory.Measure.isMulLeftInvariant_eq_smul`;
- `MeasureTheory.lintegral_liminf_le`;
- `Equiv.Perm.exists_extending_pair`;
- for C6: `Ultrafilter.map` and `Filter.Germ`.

**Tau Ceti (pinned).**
- `TauCeti.wgm` with the laws listed in C2;
- `Matrix.riemDist` and `Matrix.riemDist_sq_eq_sum_roots`;
- `TauCeti.isOperatorMonotoneOn_neg_inv_Ioi`;
- `TauCeti.ConvexAlongGeodesics` (C3);
- `Subgroup.exists_isFundamentalDomain_op` (MeasureTheory/Group/ProperlyDiscontinuous.lean): a
  measurable fundamental domain up to null sets for a discrete subgroup, where §7(d) needs a
  strict one inside the reduced set;
- `ZLattice.successiveMin`.

Neither library has a covolume statement for SL_n(ℤ) beyond SL₂, a strict fundamental domain for
GL_n(ℤ), the Loewner inverse law for real matrices, a triangle inequality for `Matrix.riemDist`, or
any continuity of `Matrix.riemDist` or `TauCeti.wgm`.

## Consumers

On the board (statements cite this entry by section):

- SimultaneousTranslatedFlagsPartII (#46360): §§8, 9(b), (c), the lists of frames.
- SimultaneousTranslatedFlagsPartV (#46648): §§1(d), 6(a), (c), (d), (g).
- SimultaneousTranslatedFlagsPartVI (#46808).
- FrobeniusShearsOnGrids (#46661): the conventions.
- FrobeniusShearsOnGridsPartIII (#46995): §3(c), the binary coordinates.
- FrobeniusShearsOnGridsPartV (#47241): §1, flats, geodesics, (K2) and (K3).
- CalibrationOfShiftedHeight (#46787): the conventions with (K2), §1, §3(c) and §6.
- CalibrationOfShiftedHeightPartII (#47029): §6, W(n), diagonality and Q.
- GeometryOfPositiveFormsPartII (#45758): the conventions with (N1), §3(c)(i), (ii), (iii), (v).

Through these, the open roadmaps ZerosOfEllipticLFunctions and RankAndOrderOfVanishing consume it.

## Sources

- **OAI26BSD**: OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math at commit
  25d68c0, Apache-2.0, author-page, certified). §4.6.3 and Theorem 4.63 "Integer frames", p. 198,
  clause (2) only. It is a comparison for §9(d) and never a route input. The filed comparison
  agrees with the printed statement: 2^(m³) frames in SL_m(ℝ) of polynomial size; a of size at
  most H^0.01; u integral of determinant one; root mean square of the operator norms at most
  H^(−0.1).
- **OAI26lib**: the formal library of the same repository, lean/OAI/NumberTheory/RankCircuits
  (author-page, certified). The files are listed in the manifest. The roadmap cites it by path and
  declaration name, never by line. The filed line numbers of the headlines and of A2 were checked
  against the files: SPD/Horo `ray_le`, `exists_expand`, `horo_le`; Frames/Ensemble `Bounded`,
  `slack`, `Follows`, `Ensemble`, `exists_ensemble`; Frames/Basis `basis_spd`, `basis`;
  Frames/Size `radius`, `bins`, `length`; NSA/Near `near_of_compact`. Each statement agrees with
  the filed one.
- **Sey93**: M. Seysen, *Simultaneous reduction of a lattice basis and its reciprocal basis*,
  Combinatorica 13 (1993), 363–376, DOI 10.1007/BF01202355 (paywalled; uncertified). It is the
  manuscript's [41], a comparison for A2 only.
- No text is requested (no `needs-references.toml`). A textbook locator for §1 (monads,
  near-standard points, Robinson's characterization of compactness) would be welcome, but §1's
  routes are complete without one (report, "Sources").

## Risks

- **R1, Layer 4 rests on two large unbuilt theorems.** §8(d) uses Siegel's mean value theorem
  (GeometryOfNumbersAndQuadraticArithmetic §4.6.1). §8(g) uses the Borel–Harish-Chandra criterion
  (AdelicAlgebraicGroups §3.4). Both are specified roadmap statements with no proof in either
  library. The roadmap may cite them, but target 2 is only as close to a build as they are. The
  Lean's own route is elementary: row expansions, counting and a Fatou step (§8(a)–(c), (f), C7).
  It avoids both theorems. If the design wants target 2 within reach sooner, it can restate that
  route as a second route and keep the filed one. That is the design's choice. The filing does not
  restate it.
- **R2, A2 is the largest piece of new mathematics.** Its route is a recursive split of the form
  into halves. It chooses a splitting with a nearly minimal first-block determinant, a rounding
  step with |1 + v·t| ≤ 1/2, and a Frobenius estimate of the block shear. The filing claims it
  complete (T1). The design must check each inequality. In particular it must check that the
  infimum in step (2) is positive by step (1), and that the depth ⌈log₂ d⌉ and the factor 8d⁴ per
  level give β(d). A2 and A1 land in roadmaps on main at the port. Until then this roadmap's
  routes cite them as additions written here.
- **R3, restriction between ℝ and ℂ.** The facts of OperatorMonotoneFunctionsAndMatrixMeans that
  are not library declarations are stated over ℂ and `Fin n`. The restriction (C2) is routine but
  must be written once and correctly: positive semidefiniteness, inverses and spectra agree across
  the cast. Target 3 removes this step for 𝕜 = ℂ, not for ℝ.
- **R4, ids and open pull requests.** NonstandardExtensionsAndTransfer and
  ValuationsOfOrderedFields are open pull requests. A renumbering there moves this roadmap's
  citations of §1.14, §5.10, §5.15 and §1.2. Consumers already cite this roadmap's ids (C1), so
  they must not move.
- **R5, duplicate constants.** RestrictionToSynchronizedIntervalsPartII §3(e) defines the same
  three integers (C4). If that design merges first with its own definitions, the two must be
  reconciled by citation, never by a second definition.
- **R6, carrier choice.** Tau Ceti's `TauCeti.PosDefMatrix` and ManifoldOptimization's P(n)
  synonym (draft) are two other carriers (C9). The design's choice should make
  `TauCeti.wgm` and `Matrix.riemDist` usable without coercion lemmas at every step.
