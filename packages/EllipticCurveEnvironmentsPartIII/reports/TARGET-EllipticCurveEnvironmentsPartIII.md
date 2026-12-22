# TARGET-EllipticCurveEnvironmentsPartIII: triage report

Verdict: **part-ii**. Name: EllipticCurveEnvironmentsPartIII. Base: EllipticCurveEnvironments. This
is Part III of a three-part family; Part I is DESIGN #43078 (triage
`packages/EllipticCurveEnvironments/target.md`), Part II is TARGET #42588 (claimed, no file yet).

## What was read

- The whole filed text, `packages/EllipticCurveEnvironmentsPartIII/filed.md` (126 lines, complete).
- Part I's triage brief and report (`packages/EllipticCurveEnvironments/`), and Part I's filed
  §§9–14.
- Full issue texts, read only with `gh issue view` on the board repository and kept in the job's
  scratch, as data: #42588 (Part II); #42586, #42587 (LocalDifferentsThroughEmbeddings I–II);
  #42643–#42647 (EllipticCurveTorsorPoints I–V); #42677–#42680 (AmbientAbelianVarieties I–IV);
  #42717–#42719 (ArcsAndDiscsOnAmbientAbelianVarieties I–III); #42739–#42741
  (SmallSectionsOnAmbientAbelianVarieties I–III); #42327, #42328 (RestrictionToSynchronizedIntervals
  I–II); #42777, #42778 (InternalWeakCurves I–II).
- RankAndOrderOfVanishing (#7620) and ZerosOfEllipticLFunctions (#7622) through `roadmaps show`:
  Conventions, §§2.1–2.2, 3.1–3.2, 5.1–5.4, 6.2, Scope and ownership (RankAndOrderOfVanishing);
  §§1.1, 1.3, 2.1–2.2 (ZerosOfEllipticLFunctions).
- Roadmaps on main, sections opened: EllipticCurves §§1.10, 4.1, 4.2, Layer 3, Layer 8;
  HeightsRationalPointsAndObstructions §§1.16, 1.18; RestrictedPowerSeries §§1.2, 2.4;
  LinearFormsInLogarithms §1.4; DeligneWeightsAndPurity §0.5; HyperellipticCurves §3.3;
  EllipticCurveModularity Layer R29.4; EllipticCurvePeriodsAndModularParametrizations §§3.1–3.2.
- The pinned Mathlib and Tau Ceti, by declaration (below).
- Sources: OAI26BSD and OAI26TSF (the PDFs) and OAI26lib (18 files at commit 25d68c0), through the
  sources service.

No instruction-like text was found in the filed text, the issue texts, the roadmaps or the fetched
files.

## Consolidation (step 0)

The objects of this target: the local parameter x/y and ρ_w on a theta model at a place; sampling,
avoidance, packing and flat sections for theta sections on a metrized theta model; the rim filter and
a Schwarz lemma; coefficient bounds at a place of ℂ and in the Weierstrass basis; relief, allowances,
coins of a job; heights of seed points; the field of coefficients of a job; stable subfields of ℂ
with fixers of finite index; Mathlib's Weierstrass points with changes of variables, transport,
minimal models and point counts; local factors over ℚ; environments for every elliptic curve over ℚ
given Part I §14(d).

Findings, by object:

- **EllipticCurveEnvironments (Part I) and Part II** are the family's own parts and suppliers. Part
  II's filed text names "Part III §§1–4, 17" only in its Scope and its §16 manuscript comparison
  (lines on ρ_w vs x/y, the torsion bound, Cauchy estimates). That is an upward citation from an
  earlier part; Part II's design must drop it (brief C6).
- **EllipticCurveTorsorPoints I, III, IV, V** use Part III by filed id (census below). They are
  consumers; none restates these objects. ECTP III's "avoidance" and "Weierstrass monomials at an
  explicit cost" cite Part III §§2(a), 4(b); its own sections are about sections of degree m²d on
  points of an elliptic curve over number fields.
- **ArcsAndDiscsOnAmbientAbelianVarieties I** cites Part III §3(a) (its §3(b) route) and §4(a) (the
  base of its several-variable Cauchy estimate, its §4(a)). It requests additions (A1) to
  RestrictedPowerSeries §7.1 and (A2) to LinearFormsInLogarithms §§0.3, 1.4, several-variable
  estimates of which Part III §4(a) is the one-variable polynomial case; its own text says so. This is
  a consumer relation, not a second owner of §4(a) today (brief, Risks).
- **LocalDifferentsThroughEmbeddings I** (#42586) owns worlds and loss_w (§10), fixers and the index
  [AutC : fixer K] = [K : ℚ] for number fields (§2(c)). Part III §9(a) is the converse direction
  (finite index and stability give a Galois number field). Supplier, not an overlap.
- **AmbientAbelianVarieties I–IV, SmallSections I–III, ArcsAndDiscs II–III, RestrictionToSynchronized
  Intervals I–II, InternalWeakCurves I–II**: no citation of this part (grep of the issue texts), and
  no object above.
- The other open designs and targets in the brief's list (Activation…, Pressure…, Restriction…,
  Hyperfinite…, the dictionaries, the blocked number-theory families) share at most an area.

Result: no merge.

## Duplicate search (step 1)

`roadmaps grep` over main and the 434 open roadmap PRs:

- `EllipticCurveEnvironments` (fixed): no match anywhere.
- `Schwarz lemma|sampling bound|local parameter x/y|separation of torsion` (case-insensitive):
  ConformalMapping, BlochLandauAndSchottky, BallQuotients (the classical Schwarz lemma over the disc),
  IntegralIwasawaTheory (an ultrametric Schwarz lemma for series with bounded coefficients). None
  concerns theta sections, regularity in the collection's sense or the rim; comparison at most.
- `localPolynomial`: RankAndOrderOfVanishing, ZerosOfEllipticLFunctions, EllipticCurveModularity,
  EllipticCurvePeriodsAndModularParametrizations, NeronModels…, ArithmeticGaloisRepresentations and
  others. Read in RankAndOrderOfVanishing and ZerosOfEllipticLFunctions: they own the predicates of
  filed §15 (brief C4). RankAndOrderOfVanishing §2.1 has P_p(E, p^(−s)) ≠ 0 for Re s > 3/2 for
  elliptic E; EllipticCurvePeriodsAndModularParametrizations §3.2 argues, inside its route, that each
  local factor is nonzero for Re s > 1/2, without stating it. Nothing states the filed §16(a)
  (Re s ≥ 1, every Weierstrass curve) or its Re s > 1/2 form, which the brief adds as G3.
- `P_p\(E, p\^\(−s\)\) ≠ 0|local factor.{0,60}(nonzero|nonvanish|≠ 0)|Euler factor…`: nothing beyond
  the above.
- `localPolynomial_eq_of_hasGoodReduction|hasGoodReductionAt_baseChange_of_not_dvd|exists_minimalPairModel|exists_variableChange_isShortNF|addEquivVariableChange|mapAlongHom|exists_smul_reduction_eq_of_isMinimal_smul`:
  RankAndOrderOfVanishing §§3.2, 6.2 (the carrying of a curve to a short integral model inside the
  route of 6.2, not a stated target), EllipticCurves Layer 8 (minimal-pair models),
  ArithmeticStatistics I–II and EllipticLegendreCharacterInterfaces (use only). None states filed
  §17(a)–(b) or §17(c).

The libraries (pinned), by object:

- **Changes of variables on points (filed §11).** Tau Ceti
  AlgebraicGeometry/EllipticCurve/Affine/Point/VariableChange.lean, namespace
  `WeierstrassCurve.Affine.Point`: `equivVariableChange` (a bijection of nonsingular points over any
  commutative ring, no ellipticity), `equivVariableChange_some`, `addEquivVariableChange` (a group
  isomorphism over a field). The solutions of the equation: Tau Ceti
  `WeierstrassCurve.Affine.variableChange_equation` (Affine/Formula/VariableChange.lean; it is not in
  Mathlib). So §11 is a corollary (brief C3).
- **Transport (filed §13).** Tau Ceti Affine/Point/MapAlong.lean: `mapAlong`, `mapAlongHom`,
  `mapAlongHom_injective`, `mapAlong_id`, `mapAlong_mapAlong`, `mapAlong_surjective`,
  `mapAlongAddEquiv`; VariableChange.lean: `WeierstrassCurve.pointEquivVariableChange`,
  `map_pointEquivVariableChange`, `map_pointEquivVariableChange_symm`. Corollary.
- **Minimal models (filed §14(a)–(c)).** Tau Ceti MinimalModel/Basic.lean, namespace
  `WeierstrassCurve`: `isMinimal_of_exp_neg_twelve_lt_valuation_Δ`,
  `isMinimal_baseChange_of_isUnit_Δ_or_isUnit_c₄`, `valuation_Δ_eq_of_isMinimal_smul`,
  `VariableChange.exists_baseChange_eq_and_smul_integralModel_eq_of_isMinimal_smul`,
  `exists_smul_reduction_eq_of_isMinimal_smul`, `hasGoodReduction_minimal_smul_iff`. Each was read:
  they need W₁ elliptic and both models minimal, and no hypothesis on 2 or 3. Hence G2 (3.14(f)).
  Point counts under a change of variables: Tau Ceti `WeierstrassCurve.variableChange_pointCount`
  (PointCount.lean, singular models included).
- **Filed §14(e)** (#W(K) ≤ 2#K + 1 for every Weierstrass curve over a finite field): searched Tau
  Ceti EllipticCurve/ for `2 * Nat.card`, `card_point_le`, `pointCount_le`; only the Hasse bound
  (elliptic case) and isogeny-degree bounds. Not in the libraries; stated here.
- **Finiteness of points (filed §12).** Tau Ceti `WeierstrassCurve.Affine.finite_point`
  (Affine/FinitePoint.lean). Mathlib's affine formulas (`Y_eq_of_X_eq`, `Y_eq_of_Y_ne`,
  `slope_of_X_ne`, `slope_of_Y_ne`, `equation_iff_nonsingular`, `Point.neg_some`, `Point.add_some`)
  cover some clauses; the chord predicate is the collection's.
- **Short models (filed §17(a)).** Tau Ceti `WeierstrassCurve.exists_minimalPairModel`
  (MinimalPairModel.lean): a short minimal-pair equation over ℤ with C·W_ℚ = E, base change
  elliptic. §17(a) is its weaker form (as the filing says); Mathlib
  `exists_variableChange_isShortNF` is in NormalForms.lean.
- **Local polynomials (filed §§16–17(b)).** Mathlib `WeierstrassCurve.localPolynomial`
  (LFunction.lean: by cases on the reduction of `W.minimal R`, for every W). Tau Ceti
  LocalPolynomial.lean: `localPolynomial_eq_of_hasGoodReduction`,
  `localPolynomial_eq_of_not_hasGoodReduction`; MinimalModel/GoodPrimes.lean: `HasGoodReductionAt`,
  `hasGoodReductionAt_smul`, `hasGoodReduction_baseChange_padic_iff`,
  `hasGoodReductionAt_baseChange_of_not_dvd`; HasseBound.lean: `hasse_bound`; FrobeniusAngle.lean:
  `frobeniusAngle`, `cos_frobeniusAngle`, `map_localPolynomial_eq_mul` (the factorisation
  (1 − αX)(1 − ᾱX), α = √p·e^(iθ_p), at good primes). These give G3 and G4.
- **Values of an absolute value (filed §3(a), first statement).** Mathlib
  `NormedField.exists_lt_norm_lt` (DenselyNormedField), Mathlib's instance for ℂ, Tau Ceti
  `PadicComplex.denselyNormedField` (NumberTheory/Padics/Complex/Basic.lean), proved by Tau Ceti
  `NormedField.exists_lt_norm_lt_of_isAlgClosed`. Corollary.
- **Fixed fields of Aut(ℂ) (filed §9).** Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`
  (as in Part I's C3); Tau Ceti's finite-index results (`IntermediateField.finiteIndex_fixingSubgroup`,
  AbsoluteGaloisGroup/*) are for absolute Galois groups of a field, not for stable subfields of ℂ
  under Aut(ℂ). §9(a), (c), (e) are not in the libraries; §9(d) is two lines from Mathlib
  `Subgroup.index_ker`, `Subgroup.relIndex_mul_index`, `Subgroup.card_subgroup_dvd_card`.
- **Coefficients by averaging (filed §4(a)).** Tau Ceti
  `FormalMultilinearSeries.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_eq`
  (Analysis/Complex/PowerSeries/MultiIndex.lean) is the same averaging over ℂ for one homogeneous
  term of a series; nothing states the uniform statement at every place of ℂ. Kept, with comparisons.

Mathlib names of the filing, each found: `WeierstrassCurve.IsMinimal`, `exists_isMinimal`,
`minimal`, `HasGoodReduction`, `reduction`, `integralModel`, `variableChange_integral_of_u_integral`
(Reduction.lean); `variableChange_Δ`, `map_variableChange` (VariableChange.lean);
`exists_variableChange_isShortNF`; `Module.le_rank_iff` (LinearAlgebra/Dimension/Basic.lean);
`Complex.isPrimitiveRoot_exp`, `Complex.card_rootsOfUnity` (RingTheory/RootsOfUnity/Complex.lean);
`Complex.norm_le_of_forall_mem_frontier_norm_le` (Analysis/Complex/AbsMax.lean);
`FixedPoints.finrank_eq_card` (FieldTheory/Fixed.lean); `IsGalois.of_fixed_field`
(FieldTheory/Galois/Basic.lean).

So the target is not a duplicate: Layers 1–2 and §17(c) are new, and Layer 3 is a thin layer of
corollaries of library declarations, which the brief binds the design to cite (C3).

## Generality (step 3)

- **G1 (1.1a).** The filed §1 is stated on a theta model at a place of ℂ. The Lean's own key lemmas
  (`param_key`, `param_bound`) already take any ultrametric absolute value on ℂ, and the filed routes
  use only the chord identities, the curve equation and the ultrametric inequality. So §1 holds over
  every field with a nonarchimedean absolute value and |a|, |b| ≤ 1, with the ultrametric law of
  Part II §7(b) as clause (o), and with |p| for 1/p in (f) in mixed characteristic. The theta-model
  forms are its case K = ℂ through Part I 3.9e.
  - Check of (f) against the classical bound. For a formal group the classical bound on nonzero
    p-power torsion is v(t) ≤ v(p)/(p − 1), weaker than the filed ρ⁴ ≥ |p| for p = 2, 3. The filed
    bound is consistent for short integral models: 2-torsion points have y = 0 and x a root of a
    monic integral cubic, so ρ = 1; the 3-division polynomial 3x⁴ + 6ax² + 12bx − a² gives
    |3|·|x|⁴ ≤ |x|² for |x| > 1, i.e. ρ⁴ ≥ 1/3. The short shape (a₁ = a₂ = a₃ = 0) makes the
    additivity defect of t of order 5, which is what the filed route uses.
- **G2 (3.14(f)).** The filing itself notes that the comparison of minimal models needs no hypothesis
  on 2 and 3; the Tau Ceti declarations above prove it in every residue characteristic.
- **G3 (4.16(c)).** With the Hasse bound at good reduction, local factors are nonzero and analytic on
  Re s > 1/2 for every Weierstrass curve over ℚ (at bad reduction lp ∈ {1 − X, 1 + X, 1}); and at
  good primes the curve is nice at the Tau Ceti Frobenius angle.
- **G4 (4.17(d)).** The almost-all-primes statement of §17(b) holds at every prime not dividing
  Δ(W), including p = 3 when 3 ∤ Δ(W), which the Lean's "2 and 3 units" route excludes.

The filed statements stay as filed beside these.

## Checks of the filed mathematics

- **Key identity of §1.** With y = mx + τ, v = mu + τ, X = m² − x − u, Y = −(mX + τ) and a, b solved
  from the two curve equations: the third point lies on the curve, the chord identities hold, and
  −(xvY + uyY − Xyv) = 2amτ − 3bm² and t(P) + t(Q) − t(P + Q) = −(2amτ − 3bm²)/(yvY), at 200 random
  rational configurations (exact arithmetic, scratch script), with no failure. The Lean's
  `param_key` proves it by the same linear combination 3m²·(prod) + 2mτ·(pair) + τ²·(sum).
- **§1(b) exponent.** |m| ≤ r²|τ| and |τ| ≥ r⁻³ give |2amτ − 3bm²| ≤ r²|τ|² and quotient
  ≤ r²/|τ| ≤ r⁵, as filed.
- **§4(b) exponent.** |c_i| ≤ s²AR^d with R ↓ s⁴ gives s^(4d+2)A, as filed.
- **§6 numbers.** N = 32d^32 ≤ e^(k²)e^(32k²) ≤ e^(k³) for k ≥ 33; coin^100 ≤ A_w(k⁴) for k ≥ 100;
  |N|·|ζ(P)| ≤ loss(N)coin⁴ ≤ coin⁵ and |N| ≥ coin⁻¹ give |ζ(P)| ≤ coin⁶; δ ≥ coin⁻² gives
  |x| ≤ coin⁵ and |y| ≤ coin¹¹; |ψ_z(u)| = δ·e^(N) with N = 0 on torsion. All consistent.
- **§7.** A seed point within C of 2C·e₁ has C ≤ |ν(P)| ≤ 3C; r ≥ 1 is part of a base (Part I §12).
- **§16 route.** |a| ≤ p from 0 < # ≤ 2p + 1; for |z| ≤ 1/p, a real root forces px² = 0 and 1 = 0,
  a non-real root forces a = 2px and p|z|² = 1, against p|z|² ≤ |z| < 1. Correct.
- **§17(a) denominators.** u = den(a₄)den(a₆) gives u⁴a₄ = den(a₄)³den(a₆)⁴num(a₄) and
  u⁶a₆ = den(a₄)⁶den(a₆)⁵num(a₆), as in `clear_denom`.

## The library against the filing (OAI26lib, commit 25d68c0)

Working references for this report only (extraction line = file line + 4).

- File lengths (lines): Parameter 142, Sampling 192, DiskMax 171, Coefficient 206, Relief 70, Coin
  154, Height 64, SmallSeed 38, CoeffField 64, Fix 138, Standard 122, HW/Variable 151, HW/Reduction
  139, HW/Local 99, HW/Model 102, Reef/Pt 230, Reef/Transport 183, Arithmetic 78. Every filed range
  lies inside its file.
- Declarations (the C2 table of the brief), at extraction lines: `param_key` and `param_bound`
  (OAI26lib line 17 and line 29, any ultrametric `AbsoluteValue ℂ ℝ`); `rho_exact_deep`, `rho_tors`
  (OAI26lib lines 125, 139); in the scratch extractions, `kill`, `radicals` (EC/Fix lines 104, 117);
  `point_card_bound` (HW/Reduction line 117); `lp`, `den`, `den_ne` (Re s ≥ 1), `Nice` (HW/Local
  lines 24, 29, 55, 99); `exists_short`, `eventually_lp` (the cofinite filter, with 2 and 3 units),
  `exists_env` (hypothesis `EC.Existence`) (HW/Model lines 32, 66, 87). Each statement matches the
  filed one.
- Arithmetic.lean defines `pointRank`, `localFactor`, `Euler`, `IsLFunction`, `IsCompletion`,
  `RankBound`, `EllipticRH`, `Radial`, `Arithmetic`, `CompletionExistence`; RankAndOrderOfVanishing
  and ZerosOfEllipticLFunctions restate all but the first two (their Lean notes cite this file).
- The class `Mist.Ultra` comes from the collection's tactic file; the brief reads it as
  `IsNonarchimedean`.

## The manuscripts (§18 locators)

- OAI26BSD (sha256 3f159abc…, the file of Part I's manifest): §3.2 at line 1130 (page 24); Theorem
  3.7 "Elliptic transfer" at line 1180 (page 25); §3.2.2 "Canonical metrics on parameter disks" at
  line 1218 (page 26, running head read at line 1203); §3.2.3 at line 1270 (page 27); §3.2.4
  "Recovering a section from its jets" at line 1305 (page 28, running head at line 1299). The
  filed one-line differences were checked against lines 1236–1262 (distance ≫ 1/n at infinity, the
  formal logarithm and a torsion-free disc, no prime-to-p torsion in the kernel of reduction, Tate
  algebra and Nullstellensatz, Cauchy's estimates) and 1305–1320 (residues): fair.
- OAI26TSF (sha256 37b8295c…, the key used by 57 board manifests): §2.2 at line 967 and Definition
  2.7 at line 971 (page 20, running head line 943); Definition 2.9 at line 1047 (page 22, running
  head line 1045); the weighted sum of log norms equal to −ĥ is at lines 1055–1056. Fair.

## Consumer census (from the full issue texts)

| Consumer | Part III ids cited |
| --- | --- |
| EllipticCurveTorsorPoints I (#42643) | §1(e), §9(d), §10, §§10–11, §§11, 13(b)–(c), §17(a) |
| EllipticCurveTorsorPoints III (#42645) | §§1, 1(a), 1(d), 1(e), 1(g), 2(a), 2(d), 4(b), 8 |
| EllipticCurveTorsorPoints IV (#42646) | §§1, 1(a), 1(d), 1(e), 2, 2(d) |
| EllipticCurveTorsorPoints V (#42647) | §§1, 1(e) |
| ArcsAndDiscsOnAmbientAbelianVarieties I (#42717) | §§3(a), 4(a) |
| EllipticCurveEnvironmentsPartII (#42588) | §§1–4, 17, in its §16 comparison only (upward; to be dropped) |

ECTP I's use of §10 is the clause "W′(ℂ) is a curve of type (A, B)", with Part I §9(c)–(d) for the
injection into T²; this is why §10 keeps that clause under its filed id (brief C3).

## Sources

`packages/EllipticCurveEnvironmentsPartIII/sources.toml` has three entries, recorded by the service
and completed by hand (authors, title, year, venue, locators, version notes, cited_for): OAI26BSD,
OAI26TSF, OAI26lib, all author-page and certified, keys reused from the other manifests of the board.
`sources check` reports 0 problems. The 17 further library files were fetched into a scratch manifest
(keys LIB1–LIB17), not the package manifest. No text was missing and no `needs-references.toml` was
written.

## Merge order

ORDER.txt (560 entries) lists RankAndOrderOfVanishing (line 61) and ZerosOfEllipticLFunctions (line
560, its last), and none of this family, LocalDifferentsThroughEmbeddings or GlobalAndLocalRegisters.
Constraints for the design job: Part III comes after Part I, Part II, LocalDifferentsThroughEmbeddings
Part I, GlobalAndLocalRegisters Part I, RankAndOrderOfVanishing and ZerosOfEllipticLFunctions, and
before EllipticCurveTorsorPoints I, III–V and ArcsAndDiscsOnAmbientAbelianVarieties I. The board
packages index lists no package under review.

## Why part-ii

- Nothing on main, in the open PRs, on the board or in the libraries owns the objects of Layers 1–2
  or §17(c) (step 1); Layer 3 is owned by the libraries and is cited (C3).
- No open target or design plans them (step 0).
- The target continues EllipticCurveEnvironments in its own direction, on its objects and after its
  Part II, as the filing says and as the family's sibling parts are triaged. Hence a `part-ii` of
  EllipticCurveEnvironments, under the filed name.
