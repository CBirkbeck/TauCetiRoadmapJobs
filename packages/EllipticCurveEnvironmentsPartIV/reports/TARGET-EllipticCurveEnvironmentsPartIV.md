# TARGET-EllipticCurveEnvironmentsPartIV: triage report

Verdict: **part-ii**. Name: EllipticCurveEnvironmentsPartIV. Base: EllipticCurveEnvironments.

This is Part IV of the family. Part I's design is accepted (`packages/EllipticCurveEnvironments/design/README.md`).
Parts II and III have triage files and open designs (#43332, #43328). Parts V–VII are targets without
files (#45856–#45858).

## What was read

- The whole filed text, `packages/EllipticCurveEnvironmentsPartIV/filed.md` (127 lines).
- Part I's accepted design README (Conventions, Layers 2–4, ids 1.1–4.14), and the triage files of
  Parts II and III (their C1 ids, Final targets and Suppliers).
- Part II's filed §§3, 14 and Part III's filed §3.
- The triage files of LocalDifferentsThroughEmbeddings, EllipticCurveTorsorPoints,
  EllipticCurveTorsorPointsPartIII, ArcsAndDiscsOnAmbientAbelianVarieties, PreparationAtComplexPlaces
  I–II and AbelianTorsorPointsPartVI.
- Full issue texts, read only with `gh issue view` on the board repository and kept in the job's
  scratch as data:
  - #45856–#45858 (Parts V–VII);
  - #45532, #45533 (EllipticJetMatrixKits I–II);
  - #45534–#45538 (TorsionGridTransferMatrices I–V).
- Roadmaps on main, sections opened:
  - JetSchemesAndArcSpaces §§0.1–0.2;
  - EllipticFunctionsLiouvilleTheory Layer 4 (§§4.1–4.4);
  - ModularForms §10D (including "Elliptic function fields and lattice isogenies");
  - AlgebraicCurves §10.2, and the headings of Layers 3, 5;
  - LinearFormsInLogarithms §§1.1, 1.4; RestrictedPowerSeries headings §§1.1, 2.3, 2.4.
- The pinned Mathlib and Tau Ceti, by declaration (below).
- Sources, through the sources service:
  - OAI26TSF, paper.pdf at commit 25d68c0;
  - OAI26lib, the 21 files of lean/OAI/NumberTheory/ShaFiniteness/Jets restated by the filing, at
    commit 25d68c0. The key file Jet.lean is in the manifest; the other 20 went through a scratch
    manifest, used for checking only.

No instruction-like text was found in the filed text, the issue texts, the roadmaps or the fetched
files.

## Consolidation (step 0)

The objects of this target:
- R[X]/(Xⁿ) with coefficient maps, lift, subst, lower, extend, swap;
- reversed-order Toeplitz matrices of multiplication, flatten/flat;
- thin matrices with a rank bound and a kernel criterion;
- the field FF(E) of germs on T² of elliptic functions on cofinite sets, with orders, values,
  translations and pull-backs, conjugation by AutC, coordinate functions, the parameter x/y, pole
  functions, divisors and L(D);
- the comparison of FF(E) with the function field of W_(a,b);
- Green products at every place of ℂ, and theta sections realizing divisors;
- readings, Taylor readings, moving jets and fields of definition;
- discs of a theta model at every place, with a maximum principle, Cauchy estimates and peeling.

Findings, by object:

- **EllipticJetMatrixKits I, II (#45532, #45533)** and **TorsionGridTransferMatrices I (#45534)** take
  these objects from this part by filed § ("Taken from EllipticCurveEnvironmentsPartIV §§1–5, cited and
  not restated"). They state Taylor packets on torsion grids, transfers and kits, which this part does
  not. They are consumers, not overlaps.
- **PreparationAtComplexPlaces I–II (#45826, #45823)**, **AbelianTorsorPointsPartVI** and
  **EllipticCurveTorsorPointsPartV** restate other files of the same Jets folder: ArchKit, Pool,
  MatrixKit, OnPort and Arena. These are disjoint from the 21 files here. No overlap.
- **EllipticCurveEnvironments Parts II and III** are suppliers.
  - Part III's filed §3 (the rim filter and a Schwarz lemma on discs centred at 0 at standard places
    over primes, for theta sections and elliptic functions) is related to Part IV §5 but is a
    different statement.
  - Part IV §5 works at every place, for every centre, for FF(E), with a maximum principle and Cauchy
    estimates, and it cites Part III §3(a) for the rim's nonemptiness. The brief unifies the two rim
    notions (C6). No merge.
- **Parts V–VII** name Part IV's headlines in their overviews only. They are later parts.
- **ArcsAndDiscsOnAmbientAbelianVarieties I** (Cauchy's estimate at every world for power series in
  coordinates) is a comparison, as the filing says. Different objects.
- **RankTestsAndBlockApproximationPartII** (modules over truncated polynomial rings in several
  variables) and **CrystalsAndSyntomicWindowsPartV** mention truncated polynomial rings for other
  purposes. No overlap.
- `roadmaps grep` on main and on the open heads:
  - "Taylor reading", "moving jet", "peeling bound", "thin of width" and "function field of (the|a)
    theta" have no match;
  - "Green product" matches only Green functions of arithmetic intersection theory (#3027, #6810,
    GrossZagierAndArithmeticHeightsPartII);
  - "Toeplitz matri" matches unrelated analysis (#3353 OscillationMatrices, #6810);
  - "leftMulMatrix" matches unrelated algebra (#2772).
- `roadmaps overlaps EllipticCurveEnvironmentsPartIV`: no roadmap of that name on main or in an open
  pull request. The name is free: it is not among the 156 open roadmap pull requests listed for this
  job, nor on main, nor in the board-packages index (empty), apart from this package folder.

So: no merge, and no duplicate.

## Is it planned already? (step 1)

By object:

- **R[X]/(Xⁿ).** JetSchemesAndArcSpaces §0.1 owns the basis, truncations, the unit test, base change
  and the inverse limit. Mathlib has the AdjoinRoot API. Tau Ceti has
  `AdjoinRoot.mk_X_pow_eq_mk_iff`, `TauCeti.isNilpotent_root_X_pow`,
  `TauCeti.isLocalRing_adjoinRoot_X_pow` (RingTheory/Polynomial/Truncated/Basic.lean) and
  `PowerSeries.jet`, `jetConstantCoeff`, `ker_jet`, `algHomOfDvd_jet`, `map_jet`
  (RingTheory/PowerSeries/Jet.lean). Nobody states the product formula on coefficients, lift, extend,
  swap, the reversed-order matrix scan, toe, flatten or flat. Partially owned: the brief cites the
  owners (C3) and keeps the rest.
- **Toeplitz matrices.** Tau Ceti's Analysis/PositiveDefinite/Toeplitz.lean and Fourier files are
  about positive-definite and Laurent operators: unrelated. Mathlib's `Algebra.leftMulMatrix` and
  `LinearMap.toMatrixAlgEquiv` give regular and scan up to reindexing (C3).
- **Thin matrices.** Tau Ceti `Matrix.rank_le_iff_exists_eq_mul` (LinearAlgebra/Matrix/Rank.lean:906)
  is the rank-factorisation equivalence over a field. The predicate "thin of width m" over any ring,
  the flat bound and the kernel criterion are not stated anywhere.
- **The function field of the theta model.**
  - Not in Tau Ceti. Analysis/SpecialFunctions/Elliptic/Uniformization.lean has
    `PeriodPair.weierstrassCurve` and the point map z ↦ (℘, ℘′/2), but no function-field comparison;
    a grep for FunctionField in that folder finds nothing.
  - EllipticFunctionsLiouvilleTheory §4.4 has the meromorphic functions on ℂ/Λ generated by P, P′.
  - **ModularForms §10D plans, for every lattice, the identification of Λ-periodic meromorphic
    functions with the function field of E_Λ, with orders as valuations and translation and [N]
    matching.** That is the lattice form of (B1)–(B3). It is planned there (prose), not in a library.
  - FF(E) is the collection's own carrier, germs on T² modulo finite sets, and no roadmap states it.
  - So (B1)–(B3) are this part's statements for its own carrier and must cite §10D, not restate it
    (C5). (B4), the Galois action, has no counterpart in §10D.
- **Green products, readings, moving jets, discs, charges and peeling** on a theta model: nowhere.

Not a duplicate.

## New roadmap or Part II? (step 2)

`part-ii` of EllipticCurveEnvironments, as Parts II and III are. It continues the family in the same
direction: tools on the theta model of Parts I–III, which it cites throughout and does not re-plan.

## Generality (step 3)

- **G1: theta data instead of metrized theta models, for 2.2 and 3.4(a)–(c).**
  - In the collection's Lean, `FF` is a subring of germs whose carrier condition is `E.T.Ell s u`
    (FunctionField.lean, `FF.sub`, extraction line 34). A count of field accesses of `E`:
    - FunctionField: 18 × `E.T`; Vanishing: 3 × `E.T`; Pullback: 1 × `E.T`; XY: 24 × `E.T`;
      Moving: 11 × `E.T`; Principal: 7 × `E.T` and 1 × `E.weight_pos` (in the Green statement);
    - RiemannRoch, Read and Taylor have none;
    - Conjugate uses `E.auto`, `E.auto_x` and `E.auto_y`, the model's action; Divisor uses
      `E.delta`, the metric, in `green`.
  - So everything except galois_s, the Green statements and the discs uses only the theta data. Part
    I 3.8 states the chord law for theta data with A, B ∈ ℂ, and 3.9(e)–(f) gives π for complex
    coefficients. The filed statements are the instance at the theta data of E.
  - With Part I 2.4(d), the theta-data form covers every short Weierstrass curve over ℂ.
  - No new id: it is the carrier convention of 2.2.
- The lattice form of the bridge, the general statement for every lattice, is ModularForms §10D:
  cited, not added.
- (B3) for every integer n ≠ 0 follows from the filed clauses (ν and [d]*). It is a Remark (C5).
- §§1, 3, 4(a) and 5 are already at full generality: any commutative ring; every place of ℂ; any
  ℂ-algebra; the nonarchimedean hypothesis where it is needed.

## Checks of the filed text

**Locators.**
- 143 filed declaration locators (File.lean:N with a name) were checked: each name appears at
  extraction line N + 4 of its file, the offset of the service's plain-text extraction.
- The unnamed locators of §2(f) were resolved, by reading the line, to the declarations listed in the
  brief's C2. Examples:
  - Principal.lean:83 is `principal`;
  - RiemannRoch.lean:158 is `rr`;
  - Moving.lean:157 is `addition`;
  - Fiber.lean:53 is `realizes_fiber`.
- No file of the 21 contains `sorry` or an axiom.

**Manuscript locators.** OAI26TSF line 26794 holds §24.1 ("Taylor coefficients on the torsion grid"),
line 26811 Definition 24.1 ("Taylor packet") and line 26835 Lemma 24.3 ("Surjectivity of evaluation on
the torsion grid"). The page markers at lines 26772 and 26823 carry running heads "536" and "537", so
the printed pages are p. 536 (§24.1, Definition 24.1) and p. 537 (Lemma 24.3).

**Mathematics, spot checks.**
- §1(b), toe:
  - The matrix of multiplication by p in the basis ind^(n−1), …, 1 has (i, j) entry
    cf_(rev i − rev j)(p) = cf_(j−i)(p) for i ≤ j.
  - The filed Check (n = 2, p = a + b·ind: rows (a, b), (0, a); regular rows (a, 0), (b, a)) is
    right.
  - Upper triangularity of scan(s) when ind | s(ind) holds, since s(ind^k) ∈ (ind^k) and rev i < rev j
    for j < i.
- §1(c), kernel criterion: dim L(K^κ) ≤ #κ − dim V ≤ m, and the columns lie in the span of a basis of
  the image. Correct, including for infinite-dimensional V, where the hypotheses force #κ ≤ m.
- §5(e), checked with Part II filed §14(c), (e):
  - ρ²|x| ≤ s²δ²|x| ≤ s³ and ρ³|y| ≤ s³·δ³|y| ≤ s⁸.
  - The lower bound for x from 1 ≤ s·δ²·max(1, |x|) ≤ s³ρ²max(1, |x|) with ρ²s⁶⁴ < 1.
  - |x|³ ≤ max(s|y|², s³|x|, s³), with the last two cases excluded since |x| > s⁶¹.
  - The two-sided bound s⁻¹¹ρ ≤ |u| ≤ s¹¹ρ.
- Part II filed §14(c) does give δ = ρ where ρ < 1 at every place over a prime, not only at good
  primes; the third statement of §5(b) needs exactly this.
- §5(f): the charge of a tiny disc is loss_w(2)·s¹²/r ≤ s¹³/r, and the moving bound
  (s¹³·loss_w(2)/r)ⁱ ≤ (s¹⁴/r)ⁱ.
- §5(g): the peeling step f − a − g′·pole_j = f − (g(0) + u·tail_u g)·pole_(j+1) = f − g·pole_(j+1),
  and the constant B·(s¹³/r)·s²⁷ = B·s⁴⁰/r.
- §2(c): pole_3 = x_E·u⁻¹ = y_E, and the alternation pole_(n+1) = u⁻¹·pole_n or x_E·u·pole_n.
- §3 Check: |x(P) − x(Q)| = δ(P − Q)δ(P + Q)/(δ(P)²δ(Q)²) is Part II filed §14(d).
- §2(g), the library side: every declaration of the filed route was found. Two unnamed steps were
  identified: `TauCeti.Place.exists_one_lt_valuation_algebraMap_iff_eq_infinity`
  (Affine/FunctionField/PointPlace.lean:185) and `WeierstrassCurve.Affine.reductionOfDegreeEqOne`
  with `reductionOfDegreeEqOne_genericPoint` (Affine/Point/DegreeOneReduction.lean:391,
  Affine/FunctionField/GenericPoint/Reduction.lean:196). Further facts read:
  - `mulByIntIsogeny` takes `psiFunctionField W n ≠ 0`, supplied by `psiFunctionField_ne_zero` from
    (n : F) ≠ 0, so for every n ≠ 0 over ℂ;
  - `TauCeti.Isogeny.isEquiv_comap_valuation_pointEquivDegreeOnePlace_iff` states n • R = T exactly
    as the filing says;
  - `TauCeti.Place.ofPrime_center` and `CoordinateRing.eq_pointPlace_of_mem_asIdeal` have the filed
    content.

**A never-cite name in the filing (brief C3).**
- The filing cites LinearFormsInLogarithms §§1.1, 1.4: in the archimedean route of §5(c) and in a
  Compare line of §5.
- That name is the third line of the worker's `dropped-names.txt`, so the gate refuses any mention of
  it in the README or Lean.
- §1.1 there is only Mathlib's `Complex.norm_le_of_forall_mem_frontier_norm_le` read along a
  coordinate (read at the content checkout). The one-variable Cauchy inequality is Mathlib's
  `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le` (Analysis/Complex/Liouville.lean:48).
- The brief has the README cite these two declarations and never the roadmap.

**A structural defect, corrected in the brief (C4).**
- Filed §2(f) declares the classical statements "not statements of this part", yet §§2(e), 3(c),
  5(b), 5(g) use them and EllipticJetMatrixKits (F1), (F2), (F8) cite them as "§2(f)".
- The filed route of (g) uses (e) and (f), and (e) uses (f). So (f) must be stated here, as T2
  restatements of the Lean's closed terms. Otherwise the route of (g) must avoid (e)–(f) if (f) is
  derived from (g).

## Suppliers searched (step 5)

- **Mathlib (pinned), all found:**
  - `AdjoinRoot.powerBasis'` (RingTheory/AdjoinRoot.lean);
  - `Algebra.leftMulMatrix`, `LinearMap.toMatrixAlgEquiv` (LinearAlgebra/Matrix/ToLin.lean);
  - `Matrix.rank_mul_le_left` (LinearAlgebra/Matrix/Rank.lean:194);
  - `LinearMap.finrank_range_add_finrank_ker` (LinearAlgebra/FiniteDimensional/Lemmas.lean);
  - `meromorphicOrderAt` (Analysis/Meromorphic/Order.lean);
  - `Complex.norm_le_of_forall_mem_frontier_norm_le` (Analysis/Complex/AbsMax.lean).
- **Tau Ceti (pinned), all found, files as in the brief's C3:**
  - truncated rings and jets: the Truncated/Basic and PowerSeries/Jet declarations;
  - matrices: `Matrix.rank_le_iff_exists_eq_mul`;
  - the elliptic function field: `pointEquivDegreeOnePlace`, `translation` with
    `translation_apply_genericX_some`/`_genericY_some` and `translation_smul_pointEquivDegreeOnePlace`,
    `negFunctionFieldEquiv`, `fieldPullback`, `mulByIntIsogeny`, `map_mulByIntIsogeny_genericPoint`,
    `isEquiv_comap_valuation_pointEquivDegreeOnePlace_iff`, `functionFieldGaloisAction`;
  - generation and places: `CoordinateRing.algHom_injective`, `Place.ofPrime_center`,
    `eq_pointPlace_of_mem_asIdeal`, `Place.degree_eq_one_of_isAlgClosed_of_isFunctionField`;
  - divisors and genus: `Divisor.degree_principal`, `divisorSum_eq_zero_iff`,
    `Divisor.dim_eq_degree_of_genus_eq_one`, `genus_functionField`, `functionFieldLaurentExpansion`;
  - the lattice curve: `PeriodPair.weierstrassCurve`.
- **The filing requests no additions, and none is needed.** The bridge is not an addition to another
  roadmap: its left side is this family's object. Its lattice form is planned in ModularForms §10D.

## Consumer census (from the full issue texts)

- **#45532, EllipticJetMatrixKits I:**
  - "(F1)–(F5) group what this part uses": §2(a), (b), (c), (d), (f); §3(a), (c), (d); §1(a), (b),
    (c); §4(a), (b), (c), (d); §5(a), (c), (d), (e), (f), (g).
  - Needs lines: "(F1)–(F4) (EllipticCurveEnvironmentsPartIV §§1–4)", "(F1)–(F5)
    (EllipticCurveEnvironmentsPartIV §§1–5)", "EllipticCurveEnvironmentsPartIV §§1–2, 4–5".
- **#45533, EllipticJetMatrixKitsPartII:** (F6) §4(b); (F7) §2(b), §5(d); (F8) §2(f), §3(c).
- **#45534, TorsionGridTransferMatrices I:** §1(a), §1(b) ("the jets, as taken").
- **#45535–#45538** cite their own Part IV, not this one: their "Part IV §1(d)", "§2(j)" and "§3(g)"
  are TorsionGridTransferMatrices Part IV.
- **#45856–#45858, Parts V–VII:** "Part IV §5(c), (f), (g)" in the family overview only. No Needs line
  cites Part IV.

## Why the verdict

- The target continues EllipticCurveEnvironments on its own objects, with Parts I–III as suppliers.
  It is consumed by three filed targets by § id.
- No open target or design plans the same objects (no merge).
- No roadmap or library owns them (not a duplicate). The partial owners are cited: JetSchemesAndArcSpaces
  §0.1, the Tau Ceti truncated-ring and elliptic-function-field declarations, and ModularForms §10D
  for the lattice form of the bridge.
- The brief binds the filed ids (C1) and the source citations (C2). It also binds the library
  citations (C3), the statement of §2(f) here (C4), the treatment of the bridge (C5), Part I's
  conventions (C6), the direction of supply (C7), homonyms (C8), statuses (C9) and the acceptance
  test (C10). It adds the theta-data generality G1.
