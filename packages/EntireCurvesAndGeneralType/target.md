Verdict: design
Name: EntireCurvesAndGeneralType
Base: none
Owner: none

## Scope

This is Part I (§§1–6) of a family of four roadmaps, numbered continuously. Parts II (§§7–11),
III (§§12–16) and IV (§§17–21) are filed as the open targets EntireCurvesAndGeneralTypePartII,
PartIII and PartIV (board issues #37102–#37104). The family restates one theorem of the source
development, with the architecture of its proof.

- **Theorem A.** Let V be a projective variety of dimension n ≥ 1 over a field k, and let
  k → ℂ be an embedding. If the punctured complex cone S(V) carries no entire curve, then the
  function field k(V) is of general type over k.
- **Theorem B.** The same conclusion holds when S(V) is hyperbolic modulo the zero set of a
  homogeneous G ∉ I(V).

Part I owns the frame in which these two statements are made, and the algebraic and analytic
objects that Parts II–IV consume. In mathematical order:

1. **The statement frame (filed §1).**
   - Projective varieties over k given by a homogeneous prime ideal, their function fields and the
     punctured complex cone S(V).
   - Sets without entire curves, chains of holomorphic discs, the chain pseudo-distance, and
     hyperbolicity modulo a set.
   - Pluricanonical forms regular at valuation rings, divisorial valuation rings, general type
     and the Kodaira dimension of a field extension.
   - The theorem that general type means κ = n, and the comparison with sections of
     ω_X^⊗m on a smooth proper model (corrections 6 and 7 below).
2. **Models of a function field (filed §2).** The schemes that realise a model, blow-ups of those
   schemes, and smooth models in characteristic 0.
3. **Calculus on discs (filed §3).** The Levi form, the Green–Jensen and Cauchy–Pompeiu formulas
   on the unit disc, the polydisc sub-mean inequality and normal families, in the forms the
   later parts use. Most of this section already exists in the library or in roadmaps on main
   (correction 1).
4. **Smooth cones (filed §4).** Cones in ℂ^N given by homogeneous equations with independent
   gradients, together with:
   - frames and Gram determinants, and the Fubini–Study length;
   - scale-invariant functions and the energy of discs;
   - curvature fields, the forms ω_(δ,φ) with potentials Φ_(δ,φ), and the Green integral with
     its Jensen identity;
   - uniform charts, extension of functions from immersed discs, and the cone of a smooth model.
5. **Sections of the ample class (filed §5).** Domination at valuation rings, the data
   (ξ, D, l, ζ) of a model, and sections at (E, j). Then: a nonzero section with j < m gives
   general type; the valuative criterion with degree bounds; existence of sections; and the
   count bound.
6. **The branched cover (filed §6).** Branched-cover data, presentations of a function field
   over k(ξ), and framed maps to a cone. Then the bridges between domination at valuation rings
   and bounds on complex points, the density of complex points off a hypersurface, the existence
   of an adapted framed map, and sections from L² bounds.

**Boundaries.**

- Supersolutions, extremal discs and the supersolution bound are Part II.
- The infimum of supersolutions, plurisubharmonic functions in disc and viscosity form, L²
  estimates and functions on the branched cover are Part III.
- The reparametrisation lemma, the transport of derivative bounds, the envelope condition from
  sections, the weight at the threshold and the proofs of Theorems A and B are Part IV.
- The logarithmic variant in the development (AH/LogGeneralType/IsLogGeneralType.lean) is not
  restated.

**Theorems A and B.**

- Part I defines every predicate in the two statements (§1(a)–(c), (e)) and states the theorems
  in its README as the goal of the family.
- Their Lean statements and proofs belong to EntireCurvesAndGeneralTypePartIV §21. That is the
  acceptance test of Part IV, not of Part I: Part I's `Suggested.lean` must not state them as
  `sorry`'d theorems.
- Consumers already cite them in this form: the EffectiveBombieriLangAndLangVojta targets cite
  "Theorems A and B of EntireCurvesAndGeneralType §1, proved in PartIV §21".

**Numbering.**

- Keep the section numbers §§1–6 and every filed clause label, from §1(a) to §6(i). Keep them
  also where the content becomes a library citation, as in §3(a) and §3(c)(i).
- Parts II–IV and the EffectiveBombieriLangAndLangVojta targets cite these labels; the
  Consumers section lists them.
- New items get new labels after the filed ones, such as §1(h) and §1(i). The organisation
  already follows the mathematics (frame, discs and cones, sections and cover). "Step k" of the
  development is a locator only, never the organisation.

### Not owned here, imported by name

- **Mathlib.**
  - Algebra:
    - fields, `IsTranscendenceBasis`, algebraic independence, separable extensions;
    - `Derivation`, `KaehlerDifferential`, exterior powers (`⋀[K]^n`) and `TensorPower`;
    - `ValuationSubring`, with `Subring.eq_iInf_of_isIntegrallyClosedIn` and
      `iInf_valuationSubring_superset` (the integral closure is the intersection of the valuation
      subrings containing it);
    - `MvPolynomial` and `Algebra.Smooth`.
  - Schemes: open immersions, the projective spectrum `AlgebraicGeometry.Proj` with
    `Proj.awayι`, and the valuative criterion `UniversallyClosed.eq_valuativeCriterion`.
  - Analysis:
    - Fréchet derivatives, holomorphic and analytic maps, the Lebesgue integral;
    - `Real.circleAverage` (the circle mean m);
    - `Matrix.gram` with `Matrix.det_gram_ne_zero_iff_linearIndependent` and
      `Matrix.posSemidef_gram`;
    - the implicit function theorem `HasStrictFDerivAt.implicitFunction`.
- **Tau Ceti.**
  - The Levi form `TauCeti.leviForm`. Its diagonal is `TauCeti.leviForm_apply_self`, the
    filed (D²f(v, v) + D²f(iv, iv))/4. Its laws are `TauCeti.toMatrix₂_leviForm`,
    `TauCeti.leviForm_comp_apply`, `TauCeti.leviForm_scalar_comp_apply` and
    `TauCeti.leviForm_norm_sq`. This is AffineMorseLefschetz §1.1, implemented.
  - The Wirtinger derivatives `TauCeti.wirtingerDeriv` (∂) and `TauCeti.conjWirtingerDeriv`
    (∂̄). Their definitions are the filed (Dg·v ∓ i·Dg(iv))/2.
  - The Cauchy–Pompeiu formula `TauCeti.cauchyPompeiu` (GlobalHolomorphicFunctions §6.4).
  - Analyticity of holomorphic maps on finite-dimensional domains,
    `DifferentiableOn.analyticOnNhd_of_finiteDimensional` (consumed by ComplexKahlerGeometry
    §3.1).
  - The ball sub-mean inequality `TauCeti.mul_norm_sq_le_setIntegral_ball`.
  - The one-variable `TauCeti.montel`.
  - The homogeneous Fubini–Study form `TauCeti.fubiniStudyHermitian`.
  - The Gram and determinant calculus:
    - `Matrix.factorial_mul_det_mul_diagonal_mul_conjTranspose`, the sum over all maps of the
      squared minors;
    - `Matrix.det_gram_sum_smul`, the change of family;
    - `Matrix.PosSemidef.det_le_prod_diag`, Hadamard's inequality.
  - Blow-ups: `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, with
    `IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier` (StableReduction
    §4.1).
- **Roadmaps on main.**
  - Resolution of singularities in characteristic 0 (ResolutionOfSingularitiesCharacteristicZero
    §§7.5, 7.8).
  - The Green representation on a disc with Jensen's formula (ComplexHessianEquations §7.1).
  - Montel's theorem in several variables, `montelTheorem` (ComplexComparisonPartII C1.6).
  - Plurisubharmonic functions and weak pseudoconvexity (SingularHermitianMetricsAndL2Methods,
    Conventions and §0.1).
  - The canonical sheaf of a smooth k-scheme and its tensor powers, `canonicalSheaf` and
    `canonicalPower` (EllipticSurfacesAndUniruledness §0.1). These are defined for any field.

### Corrections to the filed text that the design must make

The filed text is mathematically sound. Its Checks and the routes of §1(g), §3(b), §4(a) and
§5(c) were recomputed in this triage (report). The development's files at the pinned commit agree
with the filed statements at every locator checked. But several objects the filed text treats as
new are already in the library. The principles require those to be imported, and some statuses
can be raised.

1. **§3 is mostly library.**
   - Definitions:
     - Lev(f; y; v) is the real part of `TauCeti.leviForm f y v v`, which for C² f is exactly
       the filed quarter-sum;
     - ∂ is `TauCeti.wirtingerDeriv` and ∂̄ is `TauCeti.conjWirtingerDeriv`;
     - m(f) is `Real.circleAverage f 0 1`.
   - §3(a):
     - (i) is `TauCeti.toMatrix₂_leviForm`, the matrix of Wirtinger second derivatives;
     - (ii) is `TauCeti.leviForm_comp_apply`, under the weaker hypothesis that g is complex C²
       at y: no completeness of F and no analyticity is needed;
     - (iii) is `TauCeti.leviForm_scalar_comp_apply`. Tau Ceti's ∂f is `extendRCLike` of Df,
       which is 2∂f, and this accounts for its factor 1/4;
     - (iv) is `TauCeti.leviForm_norm_sq` (the Levi form of ‖·‖² is the inner product), together
       with a one-line computation of ∂(abs(·)²).
     - So §3(a) becomes "in the library": the section names the declarations and states nothing
       new.
   - §3(b):
     - (i) is ComplexHessianEquations §7.1's Jensen formula at the centre of the unit disc, with
       Δ = 4·Lev (T1);
     - (ii) and (iii) are `TauCeti.cauchyPompeiu` on the unit disc applied to z·g and to conj(g)
       (T1).
   - §3(c):
     - (i) is the library theorem above;
     - (iii) is ComplexComparisonPartII C1.6 `montelTheorem`. The filed form, with bounds and
       holomorphy only for all large k on small polydiscs, is a corollary: drop finitely many
       terms and cover compact sets by polydiscs;
     - only (ii), the polydisc sub-mean inequality, is new. Tau Ceti's
       `TauCeti.mul_norm_sq_le_setIntegral_ball` is its Euclidean-ball analogue, and the filed
       outline (iterated one-variable sub-mean value) stands (T2).
2. **Gram determinants and the Fubini–Study length (filed §4).**
   - Gram(B) is det(`Matrix.gram ℂ B`). Mathlib's matrix is the transpose of the filed one,
     with the same determinant.
   - FS(y; V) is π times the real part of `TauCeti.fubiniStudyHermitian ℂ y V V`. Tau Ceti
     normalises with 1/π: H_z(v, w) = (‖z‖²⟪v, w⟫ − ⟪v, z⟫⟪z, w⟫)/(π‖z‖⁴).
   - The FS clauses of §4(a) are Tau Ceti facts:
     - 0 ≤ FS is `re_fubiniStudyHermitian_apply_self_nonneg`;
     - FS(cy; cV + ay) = FS(y; V) is `fubiniStudyHermitian_smul_apply_smul_smul` with
       `fubiniStudyHermitian_apply_add_smul_add_smul`.
   - Lev(log abs(·)²; y; V) = FS(y; V) follows from `TauCeti.leviForm_scalar_comp_apply` and
     `TauCeti.leviForm_norm_sq`.
   - The Gram clauses of §4(a) are library facts:
     - k!·Gram(B) = Σ_α abs(minor_α(B))² is `Matrix.factorial_mul_det_mul_diagonal_mul_conjTranspose`
       with unit weights;
     - Gram ≥ 0, with Gram > 0 exactly for independent families, is Mathlib's;
     - Gram(MB) = abs(det M)²·Gram(B) is `Matrix.det_gram_sum_smul`;
     - the determinant–diagonal inequality in the route is `Matrix.PosSemidef.det_le_prod_diag`.
   - What remains new in §4(a) is the inequality Gram(y, V_1, …, V_k) ≤ abs(y)^(2(k+1))·
     (Σ_j FS(y; V_j)/k)^k. With it, §4(a) becomes T1.
3. **The scheme of a model (filed §2(a)).** Construct it as Mathlib's `Proj` of the graded
   k-algebra B = k[x_0·T, …, x_M·T] ⊆ K[T], graded by degree in T.
   - The degree-zero part of B localised at x_b·T is the chart A_b, and `Proj.awayι` gives the
     open immersions.
   - The x_b·T generate the irrelevant ideal, so the charts cover. The generic point gives η.
   - ι_b(q) lies in the image of ι_c exactly when x_c/x_b ∉ q.
   - This is the filed Remark after §2. It turns the gluing outline into a T1 route.
4. **Blow-ups (filed §2(c)).**
   - State (c) for Tau Ceti's `IdealSheafData.blowup J` of the scheme of §2(a), which has the
     filed universal property.
   - A scheme satisfying the universal property is isomorphic over X to it, so the filed form is
     a corollary.
   - No second blow-up carrier is introduced. The same blow-ups are the ones produced by
     ResolutionOfSingularitiesCharacteristicZero §7.5 in the route of §2(d).
5. **§3(c)(iii) and §2(d) depend on statements that are planned but not yet proved.** Montel in
   several variables is a `sorry`'d target of ComplexComparisonPartII. Resolution is a target of
   ResolutionOfSingularitiesCharacteristicZero. Part I cites both by section and restates
   neither.
6. **Divisorial valuation rings become a definition.** The filed text defines them only in a
   Remark. EffectiveBombieriLangAndLangVojta §1 imports "the divisorial valuation rings for the
   number n" from this roadmap, so the definition must be a numbered item, §1(i).
   - **Definition.** Let O be a valuation ring of K containing k. O is divisorial for n when
     O ≠ K and there are z_1, …, z_(n−1) ∈ O with P(z) a unit of O for every nonzero
     P ∈ k[X_1, …, X_(n−1)].
   - The equivalence "general type ⇔ general type at divisorial rings" for K finitely generated
     of characteristic 0 is owned by EffectiveBombieriLangAndLangVojta §1(b)(i). Here it stays a
     Remark.
7. **The comparison with smooth proper models becomes a theorem, §1(h), of status T2.** The filed
   Remark is the input of EffectiveBombieriLangAndLangVojta §1(b)(i), and a consumer must be able
   to cite a statement. State it at the natural generality.
   - **Setting.** Let char k = 0, and let X be an integral scheme that is smooth of relative
     dimension n and proper over k, with function field K.
   - **Statement.** Restriction to the generic point identifies
     H⁰(X, `canonicalPower` k X m) with R_m(K/k) inside P_m, for every m ≥ 0. Here
     `canonicalPower` is EllipticSurfacesAndUniruledness §0.1's, and P_m is that of §1(d).
   - **Consequence.** κ(K/k) is the classical Kodaira dimension of X.
   - **Route** (the filed outline):
     - Valuative criterion of properness: every valuation ring of K containing k dominates a
       local ring of X, where the canonical sheaf is free on a wedge of differentials of local
       functions.
     - Conversely, an element of R_m is regular at the local rings of the prime divisors.
     - On the normal X it then extends to a global section. This is the extension across
       codimension two of EllipticSurfacesAndUniruledness §1.1.
   - Projectivity is not needed. Existence of such an X for every finitely generated K is
     §2(d).
8. **The valuative criterion with degree bounds (filed §5(d), T3) has a complete route from
   Mathlib.** The design should write it, and raise §5(d) and with it §5(e)(i) to T1.
   - **"If" direction.** Let O be a valuation ring containing k, and choose i_0 with ξ̂_(i_0)
     largest for O.
     - Divide Q(ξ, w) = 0 by ξ̂_(i_0)^(j·deg Q).
     - The degree bounds make every coefficient an element of O. So w/ξ̂_(i_0)^j is integral
       over O, hence lies in O.
   - **"Only if" direction.** Pass to K(T).
     - The subring A = k[T, ξ_1T, …, ξ_nT] is a polynomial ring, graded by T-degree.
     - Every valuation subring V of K(T) containing A meets K in a valuation ring containing k.
       Domination then puts w·T^j in V.
     - By `iInf_valuationSubring_superset`, w·T^j is integral over A.
     - The minimal polynomial of w over k(ξ) gives, after the substitution t ↦ t/T^j, the
       minimal polynomial of w·T^j over Frac(A) = k(ξ)(T). Its coefficients lie in A
       (`minpoly.isIntegrallyClosed_eq_field_fractions'`, A being normal).
     - Taking homogeneous components shows that the coefficient of t^(s−i) lies in A in
       T-degree i·j, which is the degree bound. Monic and irreducible over k(ξ) gives
       irreducible in k[ξ][t].
     - The argument uses no finiteness of K and no hypothesis on k.
   - IntegralClosureOfIdealsAndReductions excludes the valuative criterion from its scope, so
     no other roadmap owns this.
9. **Carriers and conventions.**
   - The development works in `Fin N → ℂ`, with its sup norm (balls are polydiscs), and writes
     abs(v)² and ⟨u, v⟩ as explicit sums.
   - The Tau Ceti Gram and Fubini–Study API needs an inner product space, that is
     `EuclideanSpace ℂ (Fin N)`.
   - The design fixes one convention once, in its Conventions. For example: points and vectors
     live in `EuclideanSpace ℂ (Fin N)`, and the polydisc B(y, s) is written as the set where
     every coordinate of z − y has modulus below s.
   - The chain pseudo-distance of §1(c) is the Kobayashi pseudo-distance of the image of S in
     P^(N−1)(ℂ), lifted to the cone. No roadmap or library declaration owns the Kobayashi
     pseudo-distance: BlochLandauAndSchottky (open pull request) excludes it, and
     BallQuotientsAndComplexHyperbolicLattices leaves hyperbolicity to a future roadmap. So the
     filed definition stands, and a Remark records this reading. The general Kobayashi theory is
     not planned here.

### Comparisons to record as Remarks, not as targets

- HilbertModularSurfaces (Conventions, item 11; Layer 6) writes the Kodaira dimension of a
  surface as κ ∈ {−1, 0, 1, 2},
  with −1 for −∞. Kodaira dimension is a field invariant here, valued in `WithBot ℕ`. Neither
  LogPluricanonicalForms nor EllipticSurfacesAndUniruledness owns a general Kodaira-dimension
  function: both exclude it from their scope.
- MinimalModelProgramDictionary §3.4 (open pull request #6482) defines "log general type over S"
  by the birationality of the map to the Proj of a log canonical ring assumed finitely
  generated. For X smooth projective over k of characteristic 0 and Δ = 0, that notion agrees
  with general type of k(X)/k. Record this as a Remark only.
- LogPluricanonicalForms §2.1 compares, over ℂ, sections of logarithmic pluricanonical sheaves
  with rational pluriforms regular on affine charts. Its empty-boundary case is the complex case
  of §1(h).
- ComplexKahlerGeometry §7.2's Fubini–Study form and ComplexHessianEquations §6.1's Ricci form
  enter the classical reading of §4: K = −Ric(FS|Y) + (n + 1)·FS on tangent vectors. That
  reading stays a Remark, used by no statement.

## Final targets

Notation, conventions and status words (T1, T2, T3) are as filed, with the carriers of
corrections 1–2 and 9. Locators are files of AAC26 at the pinned commit. Paths are relative to
`projects/04-bombieri-lang-heights-hypersurfaces/src/`, with AH = `P/ArithmeticHyperbolicity`.
"Step k" names the k-th field of the structure `BirationalData`
(AH/AnalyticStepProofs/BirationalData.lean). Where a step is an implication between conditions,
the locator names the declaration that holds the statement.

**E1. The statement frame (§1).**

- Definitions.
  - (a) A projective variety V = (M, I) over k:
    - I is a prime ideal of k[X_0, …, X_M], containing the homogeneous components of its
      elements;
    - some X_b ∉ I;
    - its function field k(V) is generated over k by the ratios of the classes of the X_i by the
      classes of those X_j ∉ I;
    - with ι : k → ℂ (an `Algebra k ℂ`), S(V) is the set of nonzero y ∈ ℂ^(M+1) with
      P^ι(y) = 0 for all P ∈ I.
  - (b) No entire curve: every holomorphic f : ℂ → ℂ^N with values in S has pairwise
    proportional values.
  - (c) Chains of discs in S, the pseudo-distance d_S, and hyperbolicity modulo Δ, as filed.
  - (d) P_m = (Λ^n Ω_(K/k))^⊗m, regularity of a form on a subset O ⊆ K, and R_m(K/k).
  - (e) General type in dimension n: forms ω_0 ≠ 0, ω_i = g_i·ω_0 in some R_m, with g
    algebraically independent.
  - (f) κ(K/k), for char k = 0.
  - (i) Divisorial valuation rings for n (correction 6).
- Theorems.
  - (d), its theorem part: for char k = 0, the dξ_i of a transcendence basis form a basis of
    Ω_(K/k). So every P_m is a line, and products of nonzero forms are nonzero.
  - (g) For char k = 0 and n ≥ 1, K/k is of general type exactly when κ(K/k) = n. Every
    witness in (e) has m ≥ 1.
  - (h) The comparison with smooth proper models (correction 7).
- Theorems A and B as in the Scope: stated in the README as the family's goal, with their Lean
  statements and proofs in PartIV §21.
- Checks: those filed (an elliptic curve has κ = 0; a genus-2 curve has κ = 1 with m = 1). For
  (h): ℙ¹ has R_m = 0 for m ≥ 1, matching ω = O(−2), so κ = −∞.
- Status: T1 for (a)–(g) and (i); T2 for (h).
- Locators:
  - P/AbcPolynomialMethod/AbcStatements/ProjVariety.lean: `ProjVariety`,
    `functionFieldInProof`, `IsPointInProof`, `PluriForm`, `IsRegularOn`, `HasTrdeg`,
    `IsDivisorial`, `IndependentRatios`, `IsGeneralType`;
  - P/BombieriLangHeights/GeneralTypeModels/IdealCondition.lean: `HasTrdegPluriFormCondition`,
    general type at all valuation rings;
  - AH/HyperbolicCones/Brody.lean: `NoEntireCurve`;
  - AH/HyperbolicCones/Chain.lean: `Chain`, `HyperbolicModulo`;
  - AH/ModelsAndBlowups/Dominates.lean: `HasTrdegFunctionFieldCondition` (Theorem A) and
    `ModelMvPolynomialCondition` (Theorem B), proved as `integralFilter_3` and `integralFilter`
    in AH/AnalyticStepProofs/IntegralFilter.lean.

**E2. Models and smooth models (§2).**

- Definitions. A model x = (1, x_1, …, x_M) of K over k, its charts A_b, smooth models, and
  "a k-scheme realises x", as filed.
- (a) [step 64] Every model is realised, by Proj (correction 3). T1.
- (b) [step 65] One exponent and one finite family of generators for compatible chart ideals.
  T3. An optional outline is Serre's global generation of J(e) on the scheme of (a).
- (c) [step 66] A nonempty blow-up (Tau Ceti's, correction 4) of a scheme realising a model
  realises a model. T3. The development derives it from (b).
- (d) [step 67] In characteristic 0 every finitely generated K/k has a smooth model. T1 from
  (a), (c), ResolutionOfSingularitiesCharacteristicZero §§7.5 and 7.8, and StableReduction §4.1.
  The filed route is checked against those sections in the report.
- Checks as filed: K = k, and K = k(t) giving ℙ¹.
- Locators:
  - P/AbcPolynomialMethod/AbcStatements/ProjVariety.lean (models, charts);
  - AH/ModelsAndBlowups/Dominates.lean: `SpecCommRingCatCondition`, `ModelSchemeCondition`,
    `ModelIdealCondition_4`, `ModelSchemeCondition_2`, `SmoothModelInProof`;
  - AH/ModelsAndBlowups/HyperbolicFiniteCondition.lean: `ArithmeticHyperbolicCondition_17`,
    `SmoothModelCondition`;
  - AH/StalksLocalRings/ResolutionDenseSmoothLocusOf.lean;
  - R/BlowupsOfSchemes/BlowupSequences/SequenceOfBlowups.lean (the development's resolution
    input).

**E3. Calculus on discs (§3).**

- (a) [step 1] The four Levi-form laws. In the library (correction 1).
- (b) [step 2] Three disc formulas, each T1:
  - (i) m(u) − u(0) = ∫_D G·Lev(u; ·; 1) dA for u that is C² near D̄, with G = (2/π)·log(1/abs z);
  - (ii) ∫_D ∂̄g(z)(1) dA = π·m(z ↦ z·g(z)) for g that is C¹ near D̄;
  - (iii) ∫_D ∂g(z)(1) dA = π·m(z ↦ conj(z)·g(z)).
- (c) [step 3] Three statements on open Ω ⊆ ℂ^n:
  - (i) holomorphic implies analytic: in the library;
  - (ii) the polydisc sub-mean inequality abs(h(y))²·vol(B(y, s)) ≤ ∫_(B(y,s)) abs(h)² dλ, for
    h holomorphic on Ω ⊇ B(y, s): T2;
  - (iii) normal families in the filed eventual form: T1 from ComplexComparisonPartII C1.6.
- Checks as filed: u = abs(z)², g = conj z, g = z.
- Locators: AH/HolomorphicPeakFunctions/Space.lean, with `fderivInProof` (Lev), `endInProof_2`
  and `fderivInProof_2` (∂, ∂̄), and `SpaceContDiffAtCondition`,
  `ClosedBallContDiffAtCondition`, `SpaceIsOpenCondition` (steps 1–3).

**E4. Smooth cones (§4).**

- Definitions, as filed:
  - a cone C of dimension n in ℂ^N: homogeneous G_1, …, G_r with c = N − n − 1 independent
    gradients, and the local ideal condition, at every nonzero common zero;
  - pts, tangent vectors T_y, frames, and F_χ;
  - Gram and FS, with the carriers of correction 2;
  - scale-invariant φ and the energy E(X);
  - curvature fields K: continuous on pts, Hermitian positive semidefinite, K(y)y = 0,
    K(cy) = abs(c)^(−2)·K(y), and the Levi identity for log Gram along analytic frames;
  - Φ_(δ,φ), ω_(δ,φ), and the Green integral I_(δ,φ).
- (a) [step 18] The Gram and FS calculus, including the new inequality of correction 2. T1.
- (b) [step 30] Six statements:
  - (i) the unit slice of pts is compact;
  - (ii) one global family of homogeneous polynomial fields of one degree spans every T_y;
  - (iii) scaling invariance of pts and of T_y;
  - (iv) dim T_y = n + 1 and y ∈ T_y;
  - (v) every frame through y is F_χ(0) of an analytic χ with frames nearby;
  - (vi) local surjectivity of (t, c) ↦ c·χ(t).
  - Status: T2 for (i), (iii), (iv); T3 for (ii), (v), (vi). For (v) and (vi), Mathlib's implicit
    function theorem together with analyticity of holomorphic maps is the expected tool.
- (c) [step 31] Every cone has a curvature field. T2.
- (d) [step 32] Four statements, T2:
  - (i) ω_(δ,φ) is a continuous Hermitian form on pts;
  - (ii) the bounds by FS, and invariance;
  - (iii) Lev of t ↦ Φ_(δ,φ)(X(t), B(t)) is ω_(δ,φ)(X; X′);
  - (iv) the Jensen identity I_(δ,φ)(X) = m(Φ(X, B)) − Φ(X(0), B(0)), for X and B analytic near
    D̄ with frames on D̄.
- (e) [step 47] Uniform charts, uniform in data bounded by T. T3.
- (f) [step 57] Extension of a smooth function of t to a scale-invariant φ along an immersed χ.
  T2.
- (g) [step 68] Every smooth model of K/k, with ι : k → ℂ, has a cone of dimension n whose
  points are the nonzero complex zeros of the homogeneous relations of x. T3.
- Checks as filed: C = ℂ^(n+1) has K = 0, and θ_0 = −(n + 1)·FS.
- Locators:
  - AH/HyperbolicCones/Cone.lean: `Cone`, `cardEqT` (Gram), `measurableEqCons` (FS),
    `ContDiffOnCondition` (scale-invariant), `ballDetIdentity` (energy), `logDetIdentity` (Φ),
    `pts`, `ContinuousOnPtsCondition` (curvature field);
  - AH/HyperbolicCones/Regular.lean: `DepLamAllDepData` (step 18), `ConeIsCompactCondition`
    (step 30), `ConeCondition_2` (step 31), `SpaceContinuousOnCondition` (step 32),
    `EtaleCoordinates` (step 47);
  - AH/PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean (the step implications);
  - AH/HyperbolicCones/Brody.lean: `SpaceAnalyticAtCondition` (step 57);
  - AH/ModelsAndBlowups/Dominates.lean: `ModelHasTrdegCondition` (step 68);
  - AH/LogGeneralType/Field.lean (the construction outlined for (c)).

**E5. Sections of the ample class (§5).**

- Definitions, as filed: domination f ≼ {g_j} at all valuation rings containing k; data
  (ξ, D, l, ζ) for a model; and sections at (E, j), forming H(E, j).
- (a) [step 70] Linear combinations ζ_0, …, ζ_n of the z_i dominate every z_i and have
  transcendental ratios. T3. A possible outline: graded Noether normalisation by linear forms
  over the infinite field k, then integrality turned into domination as in (d).
- (b) [step 71] In characteristic 0 every model has data. T3.
- (c) [step 72] In characteristic 0, data and a nonzero section at ((n + 2)m, j) with j < m give
  general type, with the explicit forms ω_i = s·ξ̂_i·ζ^m·(dξ)^⊗m. T1.
- (d) [step 73] The valuative criterion with degree bounds, for any fields k ⊆ K. T1
  (correction 8).
- (e) [step 74] Existence of sections and the count bound:
  - (i) for every E there are j and a section s ≠ 0 at (E, j): T1 from (d);
  - (ii) if H(E, j) = 0, then independent sections at (E, j + i) number at most
    C·i·(j + i + 1)^(n−1): T2.
- Checks as filed: the plane cubic and the genus-2 curve were recomputed.
- Locators:
  - AH/ModelsAndBlowups/Dominates.lean: `DominatesImpl`, `WittVectorMvPolynomialCondition`
    (sections), `IsTranscendenceBasisConjIdentity` (data), `CharZeroHasTrdegCondition`,
    `CharZeroModelCondition_22`, `CharZeroModelCondition_9`, `AlgebraicIndependentDominates`,
    `CharZeroModelCondition_4`;
  - AH/ModelsAndBlowups/PluriFormPiTensorProduct.lean (route of (c));
  - AH/ModelsAndBlowups/MvPolynomialAeval.lean (top level of (e)(ii));
  - AH/ModelsAndBlowups/HyperbolicFiniteCondition.lean.

**E6. The branched cover (§6).**

- Definitions, as filed:
  - branched-cover data Z = (P, Δ), with Δ = aP + b∂_tP;
  - Z.pts, branches, ρ_a, and S/Δ^e;
  - presentations (t, P, Δ) of K over k(ξ) and their branched cover;
  - framed maps from Z to a cone, and adapted framed maps.
- Statements:
  - (a) [step 23] Z.pts ≠ ∅; local uniqueness of branches; and branches on polydiscs of
    radius ρ_a with the stated bounds. T3.
  - (b) [step 24] The pseudoconvex neighbourhood Ω with the holomorphic root r. T3.
  - (c) [step 75] Presentations exist and represent given elements. T3.
  - (d) [step 76] Derivations along branches. T2.
  - (e) [step 77] Domination gives a bound on Z.pts. T3.
  - (f) [step 78] Density of complex points off a hypersurface. T3. A Remark may phrase it
    through the classical topology on X(ℂ) of ReductiveGroups §3A.5c.
  - (g) [step 79] Bounds with coefficients independent over ι(k) give domination. T3.
  - (h) [step 80] An adapted framed map with h^ι ≠ 0 on Z.pts. T3.
  - (i) [step 82] L² bounds give q independent sections. T2, through (g).
- Checks as filed: n = 0.
- Locators:
  - AH/HyperbolicCones/EqnRoot.lean: `PolynomialMvPolynomialCondition` (step 23);
  - AH/PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean:
    `ArithmeticHyperbolicCondition_4` (step 24);
  - AH/HyperbolicCones/Brody.lean (framed maps);
  - AH/ModelsAndBlowups/Dominates.lean: `AlgebraMapPolynomialCondition`, `SubmonoidCondition_3`,
    `MvPolynomialDerivationCondition`, `MvPolynomialPolynomialCondition_2`,
    `IsDomainFiniteTypeCondition_3`, `MvPolynomialPolynomialCondition_3`, `ModelPairCondition`,
    `PrimeCharPCondition`;
  - AH/ModelsAndBlowups/HyperbolicFiniteCondition.lean;
  - AH/ModelsAndBlowups/MvPolynomial2.lean (top level of (i)).

**Acceptance test.** Part I's `Suggested.lean` should state these headline theorems: §1(g),
§1(h), §2(d), §4(c), §4(d)(iv), §5(c), §5(d), §5(e), §6(h) and §6(i). It gives only the
definitions these need, and imports only the Mathlib and Tau Ceti modules it uses. It states
neither Theorem A nor Theorem B.

## Suppliers

All on main.

- ResolutionOfSingularitiesCharacteristicZero:
  - §7.5: a finite sequence of blow-ups in closed regular centres, isomorphic over the regular
    locus;
  - §7.8: field resolution with smooth source, and density of the smooth locus for generically
    reduced X of finite type.
  - Both are used in §2(d).
- StableReduction §4.1: blow-ups as Tau Ceti's `IdealSheafData.blowup` with their universal
  property. Used in §2(c) and §2(d).
- ComplexHessianEquations §7.1: the Green representation and Jensen's formula on a disc. Used in
  §3(b)(i). §6.1 (the Ricci form) enters the Remark of §4 only.
- GlobalHolomorphicFunctions §6.4: the Cauchy–Pompeiu formula, implemented as
  `TauCeti.cauchyPompeiu`. Used in §3(b)(ii) and (iii).
- ComplexKahlerGeometry:
  - §3.1: analyticity of holomorphic maps of several variables, used in §3(c)(i);
  - §7.2: the Fubini–Study form, for the Remark of §4.
- ComplexComparisonPartII C1.6: `montelTheorem`, used in §3(c)(iii).
- AffineMorseLefschetz §1.1: the Levi form and its laws, implemented as `TauCeti.leviForm`.
  Used in §3(a).
- SingularHermitianMetricsAndL2Methods, Conventions and §0.1: plurisubharmonic functions and weak
  pseudoconvexity, used in §3 and §6(b).
- EllipticSurfacesAndUniruledness:
  - §0.1: `canonicalSheaf` and `canonicalPower` of a smooth k-scheme, used in §1(h);
  - §1.1: extension of sections of locally free sheaves across codimension two, used in the
    route of §1(h).
- For comparison only:
  - LogPluricanonicalForms §2.1;
  - HilbertModularSurfaces (Conventions, item 11; Layer 6);
  - MinimalModelProgramDictionary §3.4 (open pull request #6482);
  - ReductiveGroups §3A.5c.
- No supplier is an open target or design. The merge order holds no entry for this family.

## Consumers

- **EntireCurvesAndGeneralTypePartII (#37102).** §§3–4 throughout, especially:
  - §3(a), §3(b), §3(c)(iii);
  - §4(a), §4(b)(i), §4(b)(iv), §4(d).
- **EntireCurvesAndGeneralTypePartIII (#37103).**
  - §3(a)(i)–(iii), §3(b)(i), §3(c)(ii);
  - §4(b)(ii)–(iii), §4(f);
  - §6(a)(i), §6(a)(iii).
- **EntireCurvesAndGeneralTypePartIV (#37104).**
  - §1(b), §1(c), §1(e); §2(d);
  - §3(a)(ii), §3(c)(i), §3(c)(iii);
  - §4(a), §4(b), §4(c), §4(g); §5 and §5(b);
  - §6(a)(i), §6(a)(iii), §6(e), §6(i).
  - It proves Theorems A and B in §21.
- **EffectiveBombieriLangAndLangVojta (#38169).**
  - Imports §1(d) (P_m, regularity), the divisorial valuation rings (§1(i) here), §1(e) and §2.
  - Its §1(b)(i) builds on the smooth-model comparison §1(h) with §2(d).
  - It cites Theorems A and B through PartIV §21.
- **EffectiveBombieriLangAndLangVojtaPartII, PartIII and PartIV (#38170–#38172).**
  - §1(a), §1(b), §1(c), §1(e) and §2.
  - Theorems A and B through PartIV §21.
  - PartII §8(b) compares its cover with §6 here; it does not import §6.
- **Later roadmaps.**
  - A roadmap on Kobayashi hyperbolicity, such as the "ComplexKahlerGeometry Part II on
    hyperbolicity" that BallQuotientsAndComplexHyperbolicLattices announces, would identify its
    pseudo-distance with §1(c).
  - Any roadmap needing the Kodaira dimension of a function field in characteristic 0.

## Sources

- **AAC26.** The readable edition of the Alpöge–Anonymous–Claude Lean proofs.
  - Where: GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd (2026-12-16),
    folder `projects/04-bombieri-lang-heights-hypersurfaces/src/`.
  - Licence: Apache-2.0. The original release is by Levent Alpöge; the readable edition is by
    Andrew V. Sutherland. Licence class `author-page`, status certified.
  - Read: `AH/ModelsAndBlowups/Dominates.lean` is recorded in `sources.toml`. The other 18 files
    the filed text cites were read through the sources service at the same commit (scratch
    manifests).
  - Integrity: none of the 19 files contains `sorry`, `admit` or an `axiom` declaration.
    Theorems A and B are theorems of the development (`integralFilter_3`, `integralFilter`), so
    each T3 statement here has a sorry-free Lean proof in the development to point to.
  - Cited for: definitions, statements and proof routes in §§1–6.
  - The 19 files:
    - P/AbcPolynomialMethod/AbcStatements/ProjVariety.lean (§§1, 2);
    - P/BombieriLangHeights/GeneralTypeModels/IdealCondition.lean (§1);
    - AH/HyperbolicCones/: Chain.lean (§1), Brody.lean (§§1, 4, 6), Cone.lean and Regular.lean
      (§4), EqnRoot.lean (§6);
    - AH/HolomorphicPeakFunctions/Space.lean (§3);
    - AH/ModelsAndBlowups/: Dominates.lean (§§1, 2, 4, 5, 6), HyperbolicFiniteCondition.lean
      (§§2, 5, 6), PluriFormPiTensorProduct.lean and MvPolynomialAeval.lean (§5),
      MvPolynomial2.lean (§6);
    - AH/AnalyticStepProofs/BirationalData.lean and IntegralFilter.lean (§1, step list);
    - AH/StalksLocalRings/ResolutionDenseSmoothLocusOf.lean (§2);
    - AH/PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean (§§4, 6);
    - AH/LogGeneralType/Field.lean (§4);
    - R/BlowupsOfSchemes/BlowupSequences/SequenceOfBlowups.lean (§2).
- **Other works.** The routes added in corrections 3, 7 and 8 use only Mathlib, Tau Ceti and the
  cited roadmaps. No other work is needed, and nothing was requested in `needs-references.toml`.
  A design that wants a textbook reference for a Remark records it in `sources.toml` first:
  Kobayashi's pseudo-distance for §1(c), or Iitaka's definition of Kodaira dimension for §1(f).

## Risks

- **The family's theorem is a famous open problem in the published literature.**
  - Theorem A is the direction "hyperbolic implies general type" of Lang's conjecture.
  - Its only source is an unrefereed, machine-written Lean development, checked by its authors'
    tooling.
  - Part I alone carries sixteen T3 clauses whose proofs exist only there: §2(b)–(c),
    §4(b)(ii)/(v)/(vi), §4(e), §4(g), §5(a)–(b), and §6(a)–(c) and (e)–(h).
  - Mitigation: the development is sorry-free at the pinned commit. The design must restate each
    T3 clause against the Lean statement at its locator, and not from the filed prose alone.
  - The formalisation of the four parts is the real test.
- **Translation fidelity.** The development states its steps as `Prop`-valued conditions with
  coded names, and many steps are implications between conditions. Two subtleties a careless
  restatement would get wrong:
  - `IsDivisorial` uses natural subtraction n − 1, so for n = 0 it reads "O ≠ K";
  - `HyperbolicModulo` quantifies "chains of length < ε for every ε > 0", which is d_S = 0, not a
    chain of length 0.
- **Size.** Part I has about fifty clauses. The design stays manageable only if §3 and most of
  §4(a) are citations (corrections 1–2) rather than restated lemmas.
- **Supplier status.** Three suppliers are planned or proposed rather than proved:
  - `montelTheorem` is a `sorry`'d target of ComplexComparisonPartII;
  - resolution of singularities (ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.8) is far
    above the current library, and §2(d) depends on it;
  - `canonicalPower` is a definition in EllipticSurfacesAndUniruledness's `Suggested.lean`, not
    yet in Tau Ceti.
  - Part I cites all three by section. It cannot prove §2(d) or §1(h) in Lean before they land.
- **Carriers.** The `Fin N → ℂ` (sup norm) versus `EuclideanSpace ℂ (Fin N)` choice, and Tau
  Ceti's 1/π in the Fubini–Study form (correction 9), must be fixed once in the Conventions.
  Otherwise Parts II–IV inherit two conventions.
- **Consumers cite filed labels.** Renumbering any clause breaks the citations of Parts II–IV and
  of the EffectiveBombieriLangAndLangVojta targets. If the design drops §1(h) back to a Remark,
  EffectiveBombieriLangAndLangVojta §1(b)(i) loses a citable input and must be told.
