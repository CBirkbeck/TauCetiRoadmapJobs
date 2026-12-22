# TARGET-EllipticCurveEnvironments: triage report

Verdict: **design**. Name: EllipticCurveEnvironments. Base: none. This is Part I of a three-part
family; Parts II and III are #42588 and #42589.

## What was read

- The whole filed text, `packages/EllipticCurveEnvironments/filed.md` (138 lines; complete, not
  truncated).
- The full issue texts of the siblings and probable consumers, read only through `gh issue view`
  on the board repository. They were saved to the job's scratch and read as data:
  - #42588 and #42589 (Parts II and III);
  - #42586 and #42587 (LocalDifferentsThroughEmbeddings I–II);
  - #42643–#42647 (EllipticCurveTorsorPoints I–V);
  - #42677–#42680 (AmbientAbelianVarieties I–IV);
  - #42717–#42719 (ArcsAndDiscsOnAmbientAbelianVarieties I–III);
  - #42739–#42741 (SmallSectionsOnAmbientAbelianVarieties I–III);
  - #42327–#42328 (RestrictionToSynchronizedIntervals I–II).
- The board triage files of the open designs that mention environments or this roadmap:
  ActivationOfProjectedProducts, SimultaneousArithmeticRealization, GlobalAndLocalRegisters,
  PressureLawsAndTaggedPacketsPartV, TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions,
  RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStationsPartV.
- RankAndOrderOfVanishing (open PR #7620), through `roadmaps show`: its §§5.3–5.4.
- The pinned Mathlib and Tau Ceti, by declaration (below).
- Sources: OAI26BSD (the PDF) and OAI26lib (22 files at commit 25d68c0), through the sources
  service.

No instruction-like text was found in the filed text, the sibling issues or the fetched files that
were read.

## Consolidation (step 0)

Every open target and design in the brief's list was compared by object. The objects of this
target are:

- the torus (ℝ/ℤ)² with a Hamel phase and the Fourier pairing of its grids;
- theta data (τ, s, γ) and the theta sections S(d, z) on ℝ²;
- theta models of y² = x³ + ax + b with an action of Aut(ℂ);
- metrized theta models;
- bases (seed points, ν, ℓ, ρ, 𝔅, C), adequate fields, environments, jobs and matching;
- the existence statement.

Findings:

- **EllipticCurveEnvironmentsPartII and PartIII** (#42588, #42589) are this family's own later
  parts. Part II cites "Part I §§1–11 (cited, not restated)". Part III takes §14(d) as a
  hypothesis in its §17(c). These are not overlaps: they are the parts, and they consume this one.
- **LocalDifferentsThroughEmbeddings I** (#42586) owns places of number fields, heights, product
  formulas, worlds and adelic sums. It cites "EllipticCurveEnvironments §11(a)" for worlds (its
  Owned elsewhere, and its §10 Needs). It cites the remark of §13(a) as statement 2 of its §8. It is
  a consumer, and it does not plan our objects.
- **EllipticCurveTorsorPoints I–V** (#42643–#42647) use metrized theta models, the torus, theta
  sections and theta models (ids listed in target.md, Consumers). They are consumers.
- **ArcsAndDiscsOnAmbientAbelianVarieties I** (#42717) cites §11(a) four times. It is a consumer.
- **RestrictionToSynchronizedIntervals II** (#42328) cites "ECE §1(b), §12, §§12–13, §13(a)–(d)".
  It is a consumer.
- **AmbientAbelianVarieties I–IV** and **SmallSectionsOnAmbientAbelianVarieties I–III** treat
  projective sets over ℂ, abelian varieties, heights and ramification tools. None names theta data
  on ℝ² or environments; they share only an area.
- **ActivationOfProjectedProducts Part I** §1(a) has an "environment", but it is another object: a
  symbol space with colours, roots and names by level (its target.md, "What Part I owns", Layer 1).
  SimultaneousFeasibilityOfPricesPartIV uses that one.
- **SimultaneousArithmeticRealization** has an environment (d, s, zmin, M, ε), which is also
  different.
- **TentSums...** places "its environments and cell tests" (of the rank argument) under
  RankAndOrderOfVanishingForRationalEllipticCurves. That package's README and target.md contain
  neither "environment" nor "theta model" (grep), so nothing is owned there.

Result: no merge. The homonym "environment" is recorded in C6.

## Duplicate search (step 1)

`roadmaps grep` (main and every open roadmap PR) gave these results:

- **"theta model"**: three unrelated hits (ExceptionalThetaCorrespondencesForG2, the theta
  correspondence; QSeriesPartitionsAndMockModularForms; the giant PRs #7284).
- **"metri[sz]ed theta"**: only ArakelovGeometryAndAbelianHeightsPartII/Suggested.lean line 42,
  "metrized theta and relative admissible-bundle carriers", Faltings-height carriers, another
  object.
- **"theta section"**: ComplexKahlerGeometry (theta sections of positive torus line bundles),
  ScatteringDiagrams, GeometricQuantization, EllipticCohomology and ArakelovGeometryAndAbelianHeights.
  None has a gauge, a Hamel phase or the collection's frame.
- **"theta data"**: AutomorphicPadicLFunctionsPartII ("integral theta data" of another kind).
- **"seed point"**: AutomorphicCongruences and OrdinaryAutomorphicFormsAndModularityLiftingPartII
  (seed points of eigenvarieties).
- **"Hamel"**: BanachSpaceTheory, FlatLevelSetsInPhaseTransitions, OperatorAlgebraDynamics,
  UnboundedOperators and LieGroups. All are Hamel bases in functional analysis; none is a phase on
  ℝ².
- **"EllipticCurveEnvironments"**: no match. `roadmaps overlaps EllipticCurveEnvironments`
  reports no roadmap of that name.
- **"Frobenius angle"**: CurvesOverFiniteFields §1.7 (frobeniusAngles of a Weil polynomial), an
  optional comparison for §14(a).
- **"quadratic twist"**: ArithmeticStatisticsPartI §0.5 (squareclass twists of short curves), an
  optional comparison for the §14 remark.

The general theory under §§5–7 is planned elsewhere (G1). This is not a duplicate: those roadmaps
plan classical theta functions of a lattice, while this one states the collection's normalisation
on ℝ², which its consumers use.

- **ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology** §1.1 (Appell–Humbert data,
  theta spaces, twisted translations), §1.2 (Frobenius' dimension formula) and §1.3.
- **ShortGRH/ThetaFunctionsAndUnitsOfCMLattices** §1.1 (theta functions of degree m on a lattice,
  with ε the sign of 2Λ), §1.2 (the reduced theta function), §1.5 (sections: degree 0 constant,
  division along simple zeros of translates of θ, spanning).
- Tau Ceti implements both:
  - Analysis/Complex/AppellHumbert: `TauCeti.AppellHumbertData`,
    `TauCeti.AppellHumbertData.thetaSpace`,
    `TauCeti.AppellHumbertData.exists_mul_eq_of_mem_thetaSpace` (Proportional.lean),
    `ZLattice.appellHumbertData` (ComplexLattice.lean) and
    `ZLattice.finrank_thetaSpace_nsmul_appellHumbertData` (LatticeSigma.lean: dim Th_m = m);
  - Analysis/SpecialFunctions/Elliptic/Weierstrass: `PeriodPair.reducedSigma` and
    `PeriodPair.reducedSigma_mem_thetaSpace_sigmaSignData` (ReducedSigma.lean),
    `PeriodPair.translatedTheta` and
    `PeriodPair.exists_mul_translatedTheta_eq_of_mem_thetaSpace` (TranslatedTheta/).

## Check of G1 (the comparison S(d, z) ≅ an Appell–Humbert theta space)

This was computed by hand from the filed definitions (§5), with the frame at the origin
F(y) = C_(d,z)(0, y) = q(y, y)^d·Φ(z, y)·φ(z, y) (Φ(0, ·) = 1) and g(t) = f(κ⁻¹t)/F(κ⁻¹t).

1. **The multiplier.**
   - q(y + l, y + l) = q(y, y)·q(l, l)·q(y, l)q(l, y), and q(l, y)q(y, l) = Φ(l, y)λ(l, y) =
     φ(l, y)λ(l, y).
   - q(l, l) = exp(πi·v(l)c(l)), since area(l, l) = 0 and γ(0, 0) = 1.
   - λ(l, y) = e(v(l)·t/s).
   - Φ(z, l) = exp(πi(2·area(z, l) − area(βz, l))) and φ(z, l) = exp(πi·area(βz, l)), so
     Φ(z, l)φ(z, l) = e(area(z, l)), independent of β.
   - With f(y + l) = ε(l)^d φ(l, y)^d f(y), the φ(l, y)^d cancel. This gives
     g(t + κ(l)) = ε(l)^d·e(−area(z, l))·e(−d·v(l)·(t/s + c(l)/2))·g(t).
   - For d = 1, z = 0 and l = (1, 0), (0, 1), this is θ(w + 1) = −θ(w) and
     θ(w + τ) = −e(−τ/2 − w)θ(w) (filed §4(a)), as it must be.
2. **Holomorphy.**
   - C_(d,z)(0, x + y)/C_(d,z)(x, y) = (q(x, x)·λ(x, y))^d·Φ(z, x)φ(z, x).
   - λ(x, y) = e(v(x)·t/s) is entire and without zeros in t = κ(y).
   - So f is holomorphic at x for (d, z) if and only if g is analytic at κ(x).
3. **The Appell–Humbert datum.**
   - The factor is χ(l)·exp(B(u, t) + B(u, u)/2), with u = κ(l),
     B_d(u, t) = −2πi·d·(Im(u/s)/Im τ)·(t/s) and χ(l) = ε(l)^d·e(−area(z, l)) (unitary).
   - B_d is real-linear in u and complex-linear in t, and Re B_d(u, t) = 2πd·Im(u/s)Im(t/s)/Im τ
     is symmetric.
   - B_d = d·πH_T(t, u) − πd·ut/(s²·Im τ), with H_T(t, u) = t·ū/(|s|²·Im τ), the Hermitian form of
     Λ_T (covolume |s|²·Im τ).
   - The Riemann form is E(κl, κm) = −d·area(l, m) = d·E_std(κl, κm). Tau Ceti's E_std(u, v) is
     Im(u·v̄)/A, and E_std(c(l), c(m)) = −area(l, m)·(Im τ)/A.
   - Tau Ceti's positivity is E(iu, u) > 0 (`riemannForm_appellHumbertData_I_mul_self_pos`), so the
     datum is positive for d ≥ 1.
   - The semicharacter law holds: ε(l + m)/(ε(l)ε(m)) = φ(l, m), and φ(l, m)^d =
     (−1)^(d·area(l, m)) = exp(πi·E(l, m)).

## Suppliers checked (step 5)

All on content main at b9dd876d8:

- **SpecialFunctionsTheta**: §§1.1 (definitions and Fourier series), 1.2, 1.3, 1.5 (order N with
  characteristics), 4.1 (triple product) and 4.2 (products, zeros). Tau Ceti carries
  `TauCeti.jacobiThetaOne` (JacobiTheta/Basic.lean), with `jacobiThetaOne_neg`,
  `jacobiThetaOne_eq_qTheta_mul_tprod`, `jacobiThetaOne_eq_zero_iff` and
  `jacobiThetaOne_add_lattice`.
- **SpecialFunctionsLame §5.1** (Hermite's product). Its σ-form uses σ′/σ = ζ and the oddness of ζ
  through Tau Ceti `PeriodPair.weierstrassZeta_neg` (TauCetiRoadmap/SpecialFunctionsLame/README.md lines 714–722). So the
  filed "oddness of the lattice ζ" is that declaration (C3).
- **EllipticFunctionsLiouvilleTheory** §§2.1, 3.1, 3.2 and 4.3. §4.3 states `weierstrassP_add` and
  `derivWeierstrassP_add` under ℘(z) ≠ ℘(w).
- **ModularForms §10D**: the lattice–modular comparison and the uniformisation, as the filing says.
- **ModularCurvesPartII**:
  - §1.1: W_L with a₄ = −g₂/4, a₆ = −g₃/4 and Δ = g₂³ − 27g₃² ≠ 0;
  - §1.3: homotheties;
  - §1.4a: σ, η and the sign (−1)^(a+b+ab);
  - §1.5: e_N((aω₁+bω₂)/N, (cω₁+dω₂)/N) = exp(−2πi(ad − bc)/N) for Im(ω₂/ω₁) > 0.
  - With (ω₁, ω₂) = (1, τ) and P = [(i/n, j/n)] ↦ (i + jτ)/n, Q ↦ (k + lτ)/n, this gives
    e((jk − il)/n). That equals the filed χ_n formula, which itself follows from
    χ_n(P, Q) = exp(2πi·n·area(Q̃, P̃)) with area((k/n, l/n), (i/n, j/n)) = (kj − li)/n². The
    filed Check χ₃([(1/3, 0)], [(0, 1/3)]) = exp(−2πi/3) agrees.
- **EllipticCurves Layer 3**, "the Hasse bound (AEC V.1)". Tau Ceti has `WeierstrassCurve.hasse_bound`,
  `WeierstrassCurve.abs_frobeniusTrace_le_two_mul_sqrt_card` and
  `WeierstrassCurve.frobeniusTrace_eq_card_point`.
- **DeligneWeightsAndPurity §0.5** ((i)–(ii) as on main). The items (v)–(vii) are the additions of
  the GlobalAndLocalRegisters Part I triage (its C5; labels fixed). For this roadmap:
  - `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, for every perfect subfield K of an
    algebraically closed Ω, gives §12's x(P) ∈ ℚ and §13(d)'s fixed-field clause;
  - `TauCeti.IsAlgClosed.exists_ringEquiv_extend` (countable K) gives the extensions;
  - only #ℂ_p = 𝔠 (item (v)) is a real dependency.
- **HeightsRationalPointsAndObstructions** §§0.19, 0.23 and 0.24 exist (comparison only).
- **The filed §4(b), (d)** are now Tau Ceti declarations:
  - `PeriodPair.weierstrassPointEquiv` (ℂ/Λ ≃+ E_Λ(ℂ));
  - `PeriodPair.weierstrassP_eq_weierstrassP_iff` and `PeriodPair.derivWeierstrassP_eq_zero_iff`;
  - `PeriodPair.deriv_derivWeierstrassP` (℘″ = 6℘² − g₂/2);
  - `PeriodPair.weierstrassP_smul`, `derivWeierstrassP_smul`, `g₂_smul` and `g₃_smul`
    (UpperHalfPlane/PeriodPair.lean);
  - `PeriodPair.exists_g₂_g₃_eq` (LatticeClassification.lean: a³ − 27b² ≠ 0 gives a period pair
    with g₂ = a, g₃ = b).
- **Mathlib**:
  - `AddChar.sum_eq_ite`, `Module.Projective.exists_dual_eq_one`,
    `Ideal.card_inertia_eq_ramificationIdxIn`, `Normal.algHomEquivAut`,
    `Complex.differentiableOn_dslope` and `ZMod.toAddCircle` all exist;
  - `PeriodPair` (Analysis/SpecialFunctions/Elliptic/Weierstrass.lean) has `weierstrassP_coe`,
    `derivWeierstrassP_coe` and `derivWeierstrassP_sq`;
  - `PadicComplex` (NumberTheory/Padics/Complex.lean).

### The addition to EllipticFunctionsLiouvilleTheory §4.3 (C5)

The search was by object, in the pinned Tau Ceti, Analysis/SpecialFunctions/Elliptic:

- **Off the tangent case.** `PeriodPair.weierstrassZeta_add` (Weierstrass/Addition.lean) states
  ζ(u + v) = ζ(u) + ζ(v) + (℘′(u) − ℘′(v))/(2(℘(u) − ℘(v))) for u, v ∉ Λ with ℘(u) ≠ ℘(v).
  Together with `weierstrassP_add` and `derivWeierstrassP_add` (AdditionTheorem.lean), this is
  the first three filed identities with m = 2(ζ(z + w) − ζ(z) − ζ(w)). They are cited.
- **The tangent case z − w ∈ Λ.**
  - No declaration states the ζ-slope there.
  - `weierstrassPoint_add` covers the doubling only with Mathlib's slope.
  - `weierstrassSigma_two_mul` with `logDeriv_weierstrassSigma` (Weierstrass/Sigma.lean) gives
    2ζ(2z) = ℘″(z)/℘′(z) + 4ζ(z), a possible route.
  - No duplication formula for ℘ or ζ exists (grep `two_mul|double|dup` on the ℘, ζ and ℘′ names
    in Tau Ceti and Mathlib: none).
- **The fourth identity** (℘″). Only the half-period case exists,
  `PeriodPair.deriv_derivWeierstrassP_eq_mul` (Weierstrass/HalfPeriod.lean).

So the addition is the tangent case of the three identities and the fourth identity, and the rest
is cited. The filed route was checked:

- differentiating the first identity in z with ζ′ = −℘ (`hasDerivAt_weierstrassZeta`) gives the
  fourth identity;
- in the tangent case w = z + λ, the quasi-period cancels and m = 2(ζ(2z) − 2ζ(z)).

### Other filed checks redone

- **The §9(a) identity**, −16(4a³ + 27b²) = d²·16((3x)² − 4d) + (2y)²·4(−4(3x)³ − 27y² + 18(3x)d)
  on the curve (d = 3x² + a), holds at 50 random rational points.
- **The §9(b) chord identities** (m(y + v) = x² + xu + u² + a, xu + uX + Xx = a − 2m(y − mx),
  xuX = (y − mx)² − b) hold at 50 random rational configurations (exact rational arithmetic, in
  scratch).
- **ε** on (1, 0), (0, 1) and (1, 1) is −1. φ((1, 0), (0, 1/2)) = exp(πi/2) = i. 32d⁷ < d⁸ for
  d ≥ 100.
- **The §13(a) remark** was checked as an argument for Galois K. For K = ℚ(∛2), Aut(K/ℚ) = 1, so
  the collection's condition holds at every p, while 3 ramifies (disc = −108). Hence the hypothesis
  "Galois" is needed (C7, Risks).

## The library against the filing (OAI26lib, commit 25d68c0)

These are working references for this report only. The cached extraction has a 4-line header, so
file line = extraction line − 4.

- **Atlas.lean** (the key file):
  - `World` (OAI26lib Atlas line 16–22): `inf (g : ℂ ≃+* ℂ)` or `fin (g : ℂ ≃+* Cp p)`, with
    `World.v`;
  - `shortCurve` and `curveTrace` (24–27): p + 1 − Nat.card of Mathlib's `toAffine.Point` mod p;
  - `Model` (32–40): g₂(τ) = −4as⁴, g₃(τ) = −4bs⁶, disc, `auto : (ℂ ≃+* ℂ) → Pt ≃+ Pt`, with
    x and y laws;
  - `Model.Good` (42–43): p ≥ 5, p ∤ 4a³ + 27b²;
  - `Geo` (49–63): the metric, quadratic law, Cgeo, coeff, x_metric, arch_upper and arch_lower,
    x_exact;
  - `Base` (67–100): every field of filed §12, `dense` and `sep` included;
  - `level` and `height` (108–111); `fullLevel` = 32(ℓ^k)^32 (115–116);
  - `UnramifiedAt` (119–121); `Adequate` (124–134); `Env` (137–139); `Job` with d, mainN, fullN,
    main, full, Test, b, K, read, Gal (142–197);
  - `Model.θ` (202–203), `flip` (210–211) with `IsSquare` in ZMod (so 0 counts as a square),
    `angle` (214–215), `Untwisted` (217), `Matches` (221–224), `Admissible` (228–229);
  - `Existence` (232–235).
  - Every clause of filed §§10(c), 11–14 matches.
- **Theta.lean**: `Theta` (OAI26lib Theta line 17–21, gauge a `Bichar Pt ℂ`), `coord` and `chart`
  (30–54), `q` (67–69, through `bar`), `lin` (83–84), `frame` (89–90), `frame_period`
  (Φ(l, ·) = phase, line 97), `sigma` (105–106) and `psi` (108–109). This is filed §5.
- **Phase.lean**:
  - `Hamel` (OAI26lib Phase line 26–29): an additive proj, identity on ℤ², torsion values;
  - `hamel_exists` uses `Module.Projective.exists_dual_eq_one` (line 31–32);
  - `bar := hamel_exists.some.proj` (line 55): global choice (G3, C8);
  - `phase` (96–97) and `chi n` (165–166) = phase^(2n), with the arguments swapped as filed.
- **Section.lean**: `space` at line 264 (file line 260), as filed.
- **Existence.lean**: `theorem existence : Existence` at line 107 (file line 103), as filed. Its
  proof uses `Existence.positive` and `rank_zero`, through `Model.env` (line 45) of the imported
  EC/BuildEnv. This is the unplanned route (Risks).
- **Analytic/HW.lean**: `arithmetic_of_window (hp : PNT.Effective) (hec : EC.Existence) ...` at
  lines 37–53 (file 33–49), as filed.
- **Place.lean**: lines 15–21 (file 11–17) are `Cp`, `Arch`, `FinEmb` and `FinPlace`, the places
  of a field K. The places of ℂ themselves are `World` in Atlas.lean, which the filed §11 Source
  line also names.
- **Every filed line range lies inside its file.** The file lengths are: Torus 265, Bichar 162,
  Phase 204, Theta 170, Section 301, Sigma 169, Division 109, Factor 193, Coord 197, Curve 262,
  Model 176, Job 297, Atlas 233, Existence 115, Extend 117, Place 19, HW 51, TR/Theta 622,
  TR/Weierstrass 540, TR/Fay 369, TR/Upper 359.

## The manuscript (OAI26BSD), locators of §15

The PDF (sha256 3f159abc…, the same file as in the RankAndOrderOfVanishingForRationalEllipticCurves
manifest) has printed page = page position. The running heads were read at OAI26BSD line 1154
(p. 25), 1495 (p. 32) and 1700 (p. 36).

The printed numbers agree with the filing:

- §3.2, line 1130 (p. 24);
- Definition 3.4, line 1155; Definition 3.5, line 1165; Definition 3.6, line 1174; Theorem 3.7
  "Elliptic transfer", line 1180 (all p. 25);
- §3.3, line 1438 (p. 30);
- §3.3.1 "Approximating an orthonormal basis by division points", line 1448; §3.3.1.1, line 1457;
  Definition 3.8, line 1461 (p. 31);
- Definition 3.9, line 1501; Definition 3.10, line 1525; Lemma 3.11, line 1534 (p. 32);
- §3.3.1.5, line 1701 (p. 36), whose orthonormalisation is display (3.5), lines 1719–1733;
- Definition 3.15, line 1793 (p. 37).

The filed §15 lines are fair one-line differences. The filing's "lines of build/main.tex" must not
reach the README (C2).

## Sources

The service recorded two entries in `packages/EllipticCurveEnvironments/sources.toml`, OAI26BSD
and OAI26lib, both author-page and certified. Their locators, version notes and cited_for were
completed by hand. `sources check` reports 0 problems. The 21 further library files were fetched
into scratch manifests (keys LIB1–LIB21) and are not in the package manifest. No text was missing,
and no `needs-references.toml` was written.

## Merge order

ORDER.txt (553 entries) lists neither this roadmap nor GlobalAndLocalRegisters nor
LocalDifferentsThroughEmbeddings. The design job places them. The constraints are:

- GlobalAndLocalRegisters Part I comes before this roadmap;
- this roadmap comes before LocalDifferentsThroughEmbeddings I, Parts II–III,
  EllipticCurveTorsorPoints, ArcsAndDiscsOnAmbientAbelianVarieties I and
  RestrictionToSynchronizedIntervals II.

RankAndOrderOfVanishing is an open roadmap PR and is earlier. It does not cite this roadmap.

## Why design

- No roadmap, open PR, board package or library owns these objects (step 1).
- No open target or design plans them (step 0).
- No existing roadmap is continued in its own direction. The suppliers (theta functions, elliptic
  functions, uniformisation, Appell–Humbert theory) are cited, not extended.

This is therefore a new roadmap, the first of a three-part family, under the filed name.
