# TARGET-EntireCurvesAndGeneralType: triage report

## Verdict

- Verdict: **design**. The name EntireCurvesAndGeneralType is kept. Base none, owner none.
- The brief is `packages/EntireCurvesAndGeneralType/target.md`.
- The manifest is `packages/EntireCurvesAndGeneralType/sources.toml`: one key, AAC26, certified.
- No text was requested in `needs-references.toml`.

## What I read

- **The full filed text.** The brief truncates the statement, so I read board issue #37101 in
  full, with all six sections, the "Not in this roadmap" list, the sources and the licence. I
  also read the sibling issues #37102–#37104 (Parts II–IV), the four EffectiveBombieriLangAndLangVojta
  targets (#38169–#38172), and EffectiveVojtaInequalities and its Part III (#37967, #37969).
- **Every supplier section the filed text names, on main.**
  - ResolutionOfSingularitiesCharacteristicZero §§7.5 and 7.8: the resolution sequence, the
    field case with smooth source, and density of the smooth locus.
  - StableReduction §4.1: Tau Ceti's `IdealSheafData.blowup` with its universal property.
  - ComplexHessianEquations §7.1: the Green representation and Jensen's formula at the centre.
  - GlobalHolomorphicFunctions §6.4: the full-boundary Cauchy–Pompeiu formula.
  - ComplexKahlerGeometry §3.1 and §7.2.
  - SingularHermitianMetricsAndL2Methods §0.1: plurisubharmonic functions.
  - AffineMorseLefschetz §1.1: the Levi form.
  - LogPluricanonicalForms §2.1.
  - Each section exists and says what the filed text attributes to it.
- **Sections the filed text does not name.**
  - ComplexComparisonPartII C1.6: `montelTheorem` in several variables.
  - EllipticSurfacesAndUniruledness §§0.1 and 1.1: `canonicalSheaf` and `canonicalPower` over any
    field, and extension across codimension two.
  - HilbertModularSurfaces, Conventions item 11.
  - MinimalModelProgramDictionary §3.4 (#6482).
  - BlochLandauAndSchottky (#3335), its scope paragraph.
  - BallQuotientsAndComplexHyperbolicLattices (board package), its consumer notes.
- **The pinned libraries, by declaration.**
  - Tau Ceti:
    - `TauCeti.leviForm` and its laws (`toMatrix₂_leviForm`, `leviForm_comp_apply`,
      `leviForm_scalar_comp_apply`, `leviForm_norm_sq`);
    - `wirtingerDeriv` and `conjWirtingerDeriv`, `cauchyPompeiu`,
      `DifferentiableOn.analyticOnNhd_of_finiteDimensional`, `mul_norm_sq_le_setIntegral_ball`,
      `montel`;
    - `fubiniStudyHermitian`;
    - `Matrix.factorial_mul_det_mul_diagonal_mul_conjTranspose`, `Matrix.det_gram_sum_smul`,
      `Matrix.PosSemidef.det_le_prod_diag`;
    - the blow-up API.
  - Mathlib:
    - `Matrix.gram` and its lemmas, `Real.circleAverage`;
    - `Subring.eq_iInf_of_isIntegrallyClosedIn`, `iInf_valuationSubring_superset`,
      `minpoly.isIntegrallyClosed_eq_field_fractions'`;
    - `AlgebraicGeometry.Proj` with `Proj.awayι`, `UniversallyClosed.eq_valuativeCriterion`,
      `HasStrictFDerivAt.implicitFunction`, and Noether normalisation.
- **The source.** All 19 files of AAC26 that the filed text cites, at commit 91ea0fd. One file
  is recorded in the manifest; the other 18 were read through scratch manifests of the sources
  service.

## Consolidation (step 0)

- **Parts II–IV (#37102–#37104)** are this roadmap's consumers. They are filed as separate
  continuation targets with continuous numbering, and they cite Part I by filed label; the
  Consumers section of the brief lists the labels.
  - Merging them would turn one large plan into a single larger one, against the filer's split.
  - It would also break the direction of supply: Part I supplies, Parts II–IV consume.
  - So there is no merge.
- **EffectiveBombieriLangAndLangVojta, Parts I–IV (#38169–#38172).** These share vocabulary
  (pluricanonical forms at valuation rings, models as tuples, sections), so I compared them by
  object.
  - Their texts import from this target: §1, including "the divisorial valuation rings of its
    Remark", and §2.
  - They cite Theorems A and B through PartIV §21.
  - Their own notions are distinct. General type at divisorial rings, by derivations and by
    discrete valuation rings; logarithmic general type; sites; truncated counts.
  - They are consumers, not overlaps.
  - Their Part II §8(b) states that its cover statement is not among this family's statements.
    I checked the issue text at that point.
  - This target (#37101) was also filed first, so no merge runs in that direction either.
- **EffectiveVojtaInequalities (#37967) and its Part III (#37969).** These use valuation rings in
  their own heights setting. Neither cites this target, and neither defines the objects here.
- **The other open targets and designs** (Artin, Frobenius, Witt, Arakelov, Gaussian geometries)
  share no object with this target.

## Ownership (step 1)

I searched with `roadmaps grep` over main and every open head. The deduplicated hits are kept in
scratch.

- **Entire curves, Brody and Kobayashi hyperbolicity.**
  - Patterns: "Kobayashi", "Brody", "entire curve", "hyperbolic modulo", "reparametri[sz]ation
    lemma", "Green–Griffiths", "Lang's conjecture".
  - Only BlochLandauAndSchottky mentions Kobayashi hyperbolicity, and only to exclude it.
  - BallQuotientsAndComplexHyperbolicLattices leaves hyperbolicity to a future roadmap.
  - No roadmap owns the chain pseudo-distance or hyperbolicity modulo a set.
- **General type and Kodaira dimension.**
  - Patterns: "Kodaira dimension", "kodairaDimension", "IsGeneralType", "of general type",
    "iitaka", "pluricanonical".
  - LogPluricanonicalForms excludes "a general Kodaira-dimension function" from its scope.
  - EllipticSurfacesAndUniruledness lists the Kodaira dimension under "Not owned here".
  - HilbertModularSurfaces has κ ∈ {−1, 0, 1, 2} for its surfaces only.
  - MinimalModelProgramDictionary §3.4 defines log general type through a log canonical ring
    assumed finitely generated.
  - No roadmap defines general type or Kodaira dimension of a function field.
  - The EffectiveBombieriLangAndLangVojta issue reports the same finding ("a search of the tree
    found no definition of general type").
- **Smooth cones, curvature fields, branched-cover data, models of function fields.**
  - Patterns: "Gram determinant", "Fubini.Study", "branched cover", "analytic cover", "smooth
    model", "function field of general type".
  - No owner.
  - The Fubini–Study form exists as Tau Ceti `fubiniStudyHermitian`, and Gram matrices as
    Mathlib `Matrix.gram`. Both are carriers to import, not duplicates of the target.
- **The valuative criterion with degree bounds (§5(d)).** "valuative criterion" hits only the
  scheme and adic-space criteria. IntegralClosureOfIdealsAndReductions excludes the criterion
  for ideals, as the filed text says.
- **Density of complex points off a hypersurface (§6(f)).** No owner. ReductiveGroups §3A.5c
  owns the classical topology on X(ℂ), which a Remark may use.
- So the target is not a duplicate. What the library already has is handled as corrections:
  imports, not a second copy.

## New roadmap or Part II (step 2)

- No existing roadmap is continued in the same direction. The target opens a new family.
- Verdict: `design`.

## Generality (step 3)

- **Theorems A and B.** These are stated for every field k with an embedding into ℂ, and every
  projective variety of positive dimension. That is the natural generality, so nothing changes.
- **§3(a)(ii).** Tau Ceti's `leviForm_comp_apply` is more general than the filed clause: it needs
  only g complex C² at y, with no completeness of F and no analyticity. The brief uses the
  library form.
- **The smooth-model comparison.** I promote it from a Remark to §1(h), at the generality of
  integral X, smooth and proper over k of characteristic 0. Projectivity, as in the filed
  Remark, is not needed: the valuative criterion of properness and normality suffice.
- **§5(d).** It holds for all fields k ⊆ K with no finiteness hypothesis, as filed. My route
  (correction 8) needs none either.
- **§3(b).** The unit-disc formulas are the development's special forms. The general disc
  statements are the suppliers' (ComplexHessianEquations §7.1 for any disc, and Tau Ceti's
  Cauchy–Pompeiu for any region with a boundary cycle).

## The mathematics I checked

- **Filed §1.**
  - The Checks: an elliptic curve has κ = 0; a genus-2 curve has R_1 of dimension 2 and a ratio
    of degree 2.
  - The route of (g): an element in every valuation ring containing k is integral over k, by
    `iInf_valuationSubring_superset`, so m ≥ 1. Conversely, ω_0 = ∏β_i and ω_i = α_i∏_(l≠i)β_l.
  - The hyperbolic length: log((1 + abs a)/(1 − abs a)) = ∫_0^(abs a) 2/(1 − r²) dr, the metric
    4abs(dz)²/(1 − abs(z)²)² having curvature −1.
- **Filed §3(b), recomputed with Tau Ceti's conventions.**
  - The (ii) check: ∂̄ conj(z) = 1, both sides equal π.
  - The (iii) check: ∂z = 1, both sides equal π.
  - The route of (ii): put f = z·g and ξ = 0 in `TauCeti.cauchyPompeiu`; then f(0) = 0 and
    ∂̄f = z·∂̄g.
  - The (i) check: G = (2/π)·log(1/abs z) against ComplexHessianEquations §7.1's
    (2π)⁻¹·log(ρ/abs(w − c))·Δv, with Δ = 4·Lev; the check value is 1.
- **Filed §4(a).**
  - k!·Gram is the sum of squared minors over all maps: this is Tau Ceti's lemma with unit
    weights.
  - Gram(y, V) = abs(y)²·Gram(πV) ≤ abs(y)²·∏abs(πV_j)² ≤ abs(y)²·(Σabs(πV_j)²/k)^k, with
    abs(πV_j)² = abs(y)²·FS(y; V_j). For k = 1 this gives Gram(y, V) = abs(y)⁴·FS(y; V).
  - Tau Ceti's FS has 1/π. Its kernel and invariance lemmas give the FS clauses.
- **Filed §4, Remarks.** K + FS lies in the class of K_Y + (n + 2)L, and θ_0 = −(n + 1)·FS on
  ℂ^(n+1) (the Ricci form of Fubini–Study is (n + 1)·FS).
- **Filed §5.**
  - The route of (c), line by line. ω_i = c_i·η^⊗m with c_i = s·x_b^((n+2)m)·ξ̂_i/ξ̂_(i_0)^m.
    The section condition gives c_i ∈ (ξ̂_(i′)/ξ̂_(i_0))^j·(ξ̂_i/ξ̂_(i_0))·ξ̂_(i_0)^(j+1−m)·O ⊆ O,
    since j + 1 ≤ m.
  - The Checks: on the plane cubic, H(3m, j) ≅ H⁰(3(j − m)L), and dim H(3m, m − 1 + i) is 1, then
    9(i − 1), within C = 9. On the genus-2 curve, the degree is 2j − 3d(m − j), and j = m − 1
    gives nonzero sections once 2(m − 1) − 3d ≥ 2.
  - The degenerate cases of (d), j = 0 or n = 0.
- **§5(d), both directions (correction 8).** The "only if" direction passes to K(T) and the
  polynomial ring A = k[T, ξT]. It uses `iInf_valuationSubring_superset` and the minimal
  polynomial over the normal A. Taking homogeneous components in T gives the degree bounds.
  This needs no infinite field: I avoided the scaling trick because k may be finite.
- **§2(a) through `Proj`.** The degree-zero localisation of k[x·T] at x_b·T is k[x_i/x_b] = A_b.
  The overlap condition becomes x_c·T ∉ the corresponding homogeneous prime.

## Source checks

AAC26 is the readable edition, commit 91ea0fd. The witnesses below are lines of the worker's
extractions, each file's extraction having 4 header lines, so extraction line = file line + 4.

- **Statements.**
  - `AH/ModelsAndBlowups/Dominates.lean`, AAC26 lines 22–29: Theorem A
    `HasTrdegFunctionFieldCondition` and Theorem B `ModelMvPolynomialCondition`, as filed. Here k
    is an `Algebra k ℂ`, and 0 < n.
  - `AH/AnalyticStepProofs/IntegralFilter.lean`, extraction lines 185–187: they are proved as the
    theorems `integralFilter_3` and `integralFilter` from `integralInProof_4`
    (BirationalData.lean, extraction lines 99–100).
  - `BirationalData.lean`, extraction lines 12–97: the structure lists the 85 steps. Filed step
    numbers match the field order, which I checked for steps 1–3, 18, 23–24, 30–32, 47, 57,
    64–68, 70–80 and 82.
  - Many steps are implications between conditions, declared in
    AH/PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean (extraction lines 33, 40,
    53, 55, 77) and AH/ModelsAndBlowups/HyperbolicFiniteCondition.lean (extraction lines 11–37).
    The brief cites the declarations that hold the statements.
- **Definitions, at the filed locators.**
  - `ProjVariety.lean`, extraction lines 14–36 and 93–117: variety, function field, points,
    pluriforms, regularity, `IsDivisorial` (with n − 1 natural subtraction) and `IsGeneralType`
    (the divisorial form).
  - `IdealCondition.lean`, extraction lines 24–27: `HasTrdegPluriFormCondition`, general type at
    all valuation rings.
  - `Chain.lean`, extraction lines 15–22: `Chain` and `HyperbolicModulo` (chains of length < ε
    for every ε).
  - `Brody.lean`, extraction lines 45–46: `NoEntireCurve`.
  - `Space.lean`, extraction lines 14–40: the Levi form as the quarter-sum, ∂ and ∂̄ as filed,
    and `Space n = Fin n → ℂ`.
  - `Cone.lean`, extraction lines 18–39 and 55–67: the cone, Gram, FS, scale-invariance, energy,
    Φ and the curvature field, all as filed.
- **Integrity.** None of the 19 files contains `sorry`, `admit` or an `axiom` declaration (grep
  of each extraction).
- **Suspicious text.** None was found in the issue, the pull requests or the fetched files.

## Corrections made in the brief

The brief gives the full list, as nine numbered corrections. In short:

1. §3 is mostly library or supplier content. The design names the declarations, and only the
   polydisc sub-mean inequality §3(c)(ii) is new.
2. Gram and FS are Mathlib's `Matrix.gram` and Tau Ceti's `fubiniStudyHermitian`. Most of
   §4(a) is library content, and §4(a) becomes T1.
3. §2(a) goes through Mathlib's `Proj` (T1).
4. §2(c) is stated for Tau Ceti's blow-up.
5. Montel and resolution are cited by section; they are planned but not yet proved.
6. Divisorial valuation rings become a definition, §1(i), because EffectiveBombieriLangAndLangVojta
   imports them.
7. The smooth-model comparison becomes §1(h), at T2.
8. §5(d) gets a complete route from Mathlib (T1), and §5(e)(i) with it.
9. One carrier convention, and a Remark that §1(c) is the lifted Kobayashi pseudo-distance.

Two structural points:

- **Theorems A and B.** Part I defines their predicates and states them in prose. Their Lean
  statements are Part IV's acceptance test, not Part I's, because Part I cannot prove them.
- **Labels.** The filed labels are kept, because the siblings and EffectiveBombieriLangAndLangVojta
  cite them.

## Open points for the design

- Raising §2(b) to T2 through Serre's global generation is optional, and so is the outline of
  §5(a) through graded Noether normalisation.
- The design must decide whether §6(f) is phrased through ReductiveGroups §3A.5c's classical
  topology. A Remark is enough.
- If a Remark cites a textbook (Kobayashi's pseudo-distance, Iitaka's Kodaira dimension), the
  design must record it in `sources.toml` before citing it.
