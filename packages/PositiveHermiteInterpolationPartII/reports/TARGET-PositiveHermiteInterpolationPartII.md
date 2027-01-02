# Triage report: TARGET-PositiveHermiteInterpolationPartII (board issue #50372)

**Verdict: `part-ii` on PositiveHermiteInterpolation.** The name is kept as filed. The brief is
`packages/PositiveHermiteInterpolationPartII/target.md`.

## Why this verdict

- **The base.** The filing is the second half of a two-part family.
  - Its Part I, PositiveHermiteInterpolation (board #50371), was triaged in parallel by another
    worker. That triage merged as `design` on the board (pull request #50406, read at the board's
    main: `packages/PositiveHermiteInterpolation/target.md`).
  - The base owns 𝓔_a, logarithmic sparsity, the corkscrew condition and matching (its 1.1–1.4).
    Its Boundaries give Theorem 6.4 and all its machinery to this part.
  - This filing cites the base ("PH §k(x)") about forty times and restates none of it.
  - So this target continues the base in the same direction: it states the theorem in the base's
    vocabulary and proves it.
- **Not a merge.** The base is the only open board entry with these objects, and it is a supplier,
  not an overlap. No other open target or design treats Blaschke products of imaginary nodes,
  contour isolation of clusters, Rademacher majorants or positive interpolation (see "Board").
- **Not a duplicate.** Nothing on main, at an open roadmap head, in a board package or at the pins
  owns the theorem or its steps (see "Searches").

## Board (consolidation)

- I read all open board issues: 1184 issues, of which 268 are `[Target]`/`[Design]` entries,
  written to scratch.
  - `PositiveHermiteInterpolationPartII` appears only in #50372 itself.
  - `PositiveHermiteInterpolation` appears only in #50371 and #50372.
  - No consumer of this part is filed.
- I grepped the same bodies for `corkscrew|positive interpolation|positive Hermite|logarithmically
  sparse`.
  - It matched #50370, #50371, #50372 and #50379.
  - #50370 and #50379 (PlacedFormatsAndFrequencyMeasures I/II) cite other parts of the A0
    manuscript (its Section 3, for example lines 472–475 and Definition 3.12) through the
    manuscript's title. They share no object with this target.
- I read the ArtinHolomorphyAndDedekindConjecture targets #37798–#37800 (Artin L-functions, the
  nearest topic). They contain no Hermite, corkscrew or positive-interpolation text and come from
  another development.
- Interpolation-named entries (InterpolationByReferenceFlags*, LiftedTorsionGridInterpolation*,
  RadialInterpolationAndSimplexCohomology) treat unrelated objects.

## Searches (ownership and duplication)

All `roadmaps grep` runs cover main and every open roadmap head.
- `corkscrew|positive interpolation|positive hermite|logarithmically sparse` (case-insensitive).
  Only hit: ComputationalNumberTheory README line 2652 ("positive Hermite pivots", lattice bases).
  Unrelated.
- Strip Paley–Wiener and exponential decay from holomorphy in a strip, for the addition. Only
  TemperedDistributionsHomogeneousAndPrincipalValue §4.3 (README line 526): the L² Paley–Wiener
  theorem for a strip, `memLp_exp_mul_fourier_iff`. It has no pointwise derivative bounds and no
  e^{b|x|} weight, so it is a comparison.
- `Hermite('s)? (integral|contour) formula|…interpolation error…contour…`. Only
  RungePhenomenonAndLebesgueConstants README line 299, the polynomial Cauchy-kernel case, §3.1.
- `prod…cosh|cosh…(rademacher|random sign)`. No Rademacher-series moment generating function
  anywhere. The four hits are unrelated: BallQuotients, ConstructiveFieldTheoryPhi4,
  SmallRamification (the Euler sine product), SpecialFunctionsSU11.
- `submultiplicative weight…convol|weighted Young` and `Beurling (algebra|weight)|w(x+y) ≤ w(x)w(y)`:
  no match.
- `README.md` files on main containing "Hermite" together with "contour" or "Cauchy integral":
  GlobalHolomorphicFunctions (finite jets by CRT), BanachAlgebras (jets), DiophantineApproximation
  (Hermite integrals), EllipticFunctionsLiouvilleTheory (Hermite's decomposition). None has the
  contour formula.
- Pinned Tau Ceti:
  - no Hermite contour formula: `Analysis/Complex/Runge/Interpolation.lean` is Runge approximation
    with jets, and `Analysis/Analytic/HermiteInterpolation.lean` is the finite analytic quotient;
  - no infinite Rademacher series moment generating function: the Rademacher folder has the single
    law's mgf and finite-sum moments;
  - no inverse two-sided transform with derivative bounds: see A1 below;
  - no function-against-measure two-sided convolution theorem: `TauCeti.hasMellin_mellinConv` is
    for two functions, `integral_cpow_neg_mconv` for measures on [0, ∞).

## Suppliers (read on main)

Line numbers below are lines of each README on main.
- **MellinTransformOnWeightedSpaces.**
  - §3.2 (line 323) states transform-side inversion on a strip: line independence, and an absolutely
    convergent transform equal to F. It gives no derivative bounds.
  - **§1.2's Needs line (line 175) cites ProbabilisticAndMetricNumberTheoryPartII §2.5.** So MTWS
    comes after PMNT II, and the filed addition to PMNT II §2.5, whose route calls its identity an
    instance of MTWS §3.2, would point upward (brief C3).
  - MTWS Layer 3 has 3.1 and 3.2 only, so 3.3 is free.
- **ProbabilisticAndMetricNumberTheoryPartII §2.5** (line 553): splitting, zero extension,
  holomorphy on strips, the Mellin adapter and translation. No inversion. ORDER.txt line 115.
- **DiracScatteringAndNonlinearFourierTransform §7.1** (line 1619): b_λ = (z − λ)/(z − conj λ), the
  normalised product with ε_n = |ζ_n² + 1|/(ζ_n² + 1), and the Blaschke condition. This is the same
  normalisation as Tau Ceti's `upperHalfPlaneBlaschkeFactor`. ORDER.txt line 119.
- **ConformalMappingPartII §§3.1–3.2** (lines 410, 428): finite disc products. Comparison.
- **RungePhenomenonAndLebesgueConstants §3.1** (line 294): `X_sub_C_mul_interpolate_inv_sub`, simple
  nodes. It is now Tau Ceti `Lagrange.X_sub_C_mul_interpolate_inv_sub`. Comparison.
- **ArithmeticInterpolationDeterminants §1.1** (line 408): the Hermite jet map. Comparison.
- **SeriesOfIndependentRandomVariables §3.4** (line 294): Σ a_i ε_i converges a.s. iff Σ a_i² < ∞.
  Tau Ceti proves it as `TauCeti.Probability.ae_exists_tendsto_sum_mul_rademacher_iff`
  (`Probability/IndependentSeries/RandomSigns.lean`).
- All seven suppliers are on main. None has an open pull request that changes it (checked against
  the open-pull-request index).

### The addition A1, clause by clause

- **Filed.** An addition to PMNT II §2.5: for F holomorphic on |Re z| < b with uniform decay and
  finite A_k, g = F^∨ is C^k with e^{b|x|}|g^{(l)}| ≤ A_k/(2π), and ∫ e^{zx}g = F.
- **Cited, (i).** Line independence and the transform identity are MTWS §3.2, through the Mellin
  adapter of PMNT II §2.5 (f̂(z) = mellin(f ∘ log)(z), so g(x) = mellinInv σ F (e^x)). The hypotheses
  of MTWS §3.2 are the k = 0 part of A1's.
- **Cited, (ii).** The order-0 bound is `TauCeti.norm_mellinInv_le` (`Analysis/MellinInversion.lean`
  line 224).
- **New, (iii).** C^k regularity, the derivative formula and the weighted bound for l ≥ 1.
- **Searched** for (iii):
  - Mathlib `Real.contDiff_fourier` and `Real.iteratedDeriv_fourier` (tools only);
  - Tau Ceti `Analysis/MellinInversion.lean` (all theorems listed) and `Analysis/LaplaceTransform/`
    (Bromwich, Fourier, Uniqueness, and the rest of the 40 files by name);
  - Tau Ceti `Analysis/MellinTransform/` and `Analysis/PositiveDefinite/Strip.lean`;
  - MTWS §§2.1–2.2 (derivative rules on the function side, not regularity of the inverse);
  - TDHPV §4.3.
- **Home.** MTWS Layer 3, new 3.3 (recommended), or PMNT II §2.5 with MTWS named nowhere in the unit
  (fallback).

## Library check (pins of `lake-manifest.json`)

- **Filed Tau Ceti names.** All present; file and line at the pin:
  - `UpperHalfPlane/BlaschkeProduct.lean`: 80 (upperHalfPlaneBlaschkeFactor), 283
    (upperHalfPlaneBlaschkeProduct), 373 (hasProdLocallyUniformlyOn_upperHalfPlaneBlaschkeProduct),
    398 (analyticOrderAt_upperHalfPlaneBlaschkeProduct);
  - `Contour/Residue/Rectangle.lean` 73 and `Complex/ParametricIntegralHolomorphy.lean` 124;
  - `LinearAlgebra/HermiteInterpolation.lean` 931;
  - `Analysis/MellinInversion.lean` 224, 289, 737;
  - `Probability/IndependentSeries/TwoSeries.lean` 100;
  - `Rademacher/Basic.lean` 51, 106 and `Rademacher/SecondMoment.lean` 37;
  - `Conformal/BlaschkeProduct.lean` 104, 216;
  - `Analytic/HermiteInterpolation.lean` 41 and `LinearAlgebra/Lagrange.lean` 654.
- **Filed Mathlib names.** All present. `lintegral_liminf_le` is at `Lebesgue/Add.lean` 235,
  `TendstoLocallyUniformlyOn.differentiableOn` at `Complex/LocallyUniformLimit.lean` 135, and
  `hasDerivAt_integral_of_dominated_loc_of_deriv_le` at `Calculus/ParametricIntegral.lean` 569.
- **Found and recommended (brief C4, C5).**
  - Contour cycles: `TauCeti.Contour.Cycle` (a free abelian group of absolutely continuous closed
    curves, `Contour/Cycle/Basic.lean` 232), with `TauCeti.Contour.Cycle.cauchyIntegralFormula_nullHomologous`
    (`Cycle/Residue.lean` 151), `TauCeti.Contour.Cycle.homologyCauchyTheorem` (`Cycle/HomologyCauchy.lean`
    265) and `TauCeti.Contour.Cycle.differentiableOn_integral_div_sub` (same file, 229).
  - Piecewise C¹ curves: `TauCeti.IsPiecewiseC1On.absolutelyContinuousOnInterval`.
  - Blaschke products: `TauCeti.differentiableOn_upperHalfPlaneBlaschkeProduct` (388) and
    `TauCeti.hasProd_upperHalfPlaneBlaschkeProduct`.
  - Probability: `TauCeti.Probability.mgf_rademacherMeasure` (`Rademacher/Basic.lean` 481).
- **Base names used in the base's triage.** `Seminorm.weightedSup` and `TauCeti.HasLaplace` were
  checked present as well.

## Manuscript (OAI26AHPI, extraction of the PDF at 0364b3e)

- **Printed page = page position.** Running heads: "22 Artin holomorphy…" at line 1171, "…23" at
  line 1222, "24…" at line 1272, "…25" at line 1333. Section 6 starts at line 1180 (p. 22); the
  table of contents is at line 161.
- **Witnesses.**
  - Definitions 6.1–6.3 at lines 1193, 1202, 1215 (J finite nonempty at line 1192; E closed and
    C ≥ 1 at line 1215).
  - Theorem 6.4 at line 1223, (6.3) at line 1227, (6.4) at line 1234. Constants C_j depend on δ
    (lines 1235–1236).
  - Corollary 6.5 at line 1247; Lemma 6.7 at line 1284; (6.5) at line 1325.
  - Lemma 6.8 at line 1338; Definition 6.9 at line 1355; (6.6) at line 1360; Lemma 6.10 at
    line 1361; (6.7) at line 1364.
  - Lemma 6.11 at line 1403; proof of Theorem 6.4 at line 1473; Remark 6.12 at line 1499.
- **A0 is narrower than the filing** (finite J, closed E, C ≥ 1, discrete symmetric Γ, unspecified
  δ-dependence). The filing's generalisations match the library's statement
  (P1/Padding.lean positive_hermite_interpolation, OAI26AHPIlib line 169 of that file's extraction).

## Locator check (OAI26AHPIlib at a2bbc6f; extraction line = file line + 4)

- **Same blobs.** `gh api` contents of BSD/P1/Interpolation at 0364b3e and a2bbc6f give identical
  blob shas for all ten entries.
- **Filed line → declaration.** The first number is the filed file line, then the extraction line in
  brackets:
  - Blaschke.lean: :20–43 → iy … product (24–47); :199 → summable (203).
  - Cluster.lean: :24 → analyticAt_rect (28); :84 → LogSparse variables (88); :128 → box (132);
    :194 → gaussianCost (198); :267 → cluster_analytic (271).
  - Contours.lean: :21 → Boxes (25); :253 → choose_boxes (257); :258 → the explicit M (262).
  - Inversion.lean: :22 → StripGaussian (26); :41 → estimate (45); :192 → decay (196).
  - Rademacher.lean: :31 → exists_family (35); :154 → CoinLaw (158); :170 → front_exp (174).
  - CoinLaw/Average.lean: :25 → phi (29); :97 → average (101).
  - Majorant.lean: :17 → Majorant (21); :223 → majorize (227).
  - Packets.lean: :26 → V (30); :187 → scale (191).
  - Step.lean: :21 → Kept (25); :36 → Step (40); :294 → one_step (298); :312 → contracting (316).
  - Vertical.lean: :19 → rectIntegral (23); :177 → tendsto_rectIntegral (181).
  - Padding.lean: :23 → cost (27); :114 → Interpolant (118); :130 → padding (134);
    :165 → positive_hermite_interpolation (169).
- **No gaps.** None of the eleven files contains `sorry`, `axiom` or `admit` (grep count 0 each).

## Mathematics (rechecked by hand)

- **§1(b).** |z − iy + R|² = |z − iy|² + R(R + 2 Re z), since Re(z − iy) = Re z. The numerator of
  β_y − 1 is −R(z + R/2). The poles sit at iy − R, on Re z = −R < −(b + 2).
- **§4(b).** |z| ≤ W(t)e^{b+s} and (l + 1)s − s²/2 ≤ (l + 1)²/2 give the e^{kb+(k+1)²/2}W(t)^k N
  bound.
- **§5(b), (d).** cos(y·π/(2y)) = 0 gives zeros of order m(y) at ±iy (m even).
- **§6(a).** On ∂Q_n, Im z ∈ [n, n + 3/2], so W(n) ≤ 2(2 + |z|). With base 1.1(d) at b = a/2 this
  gives the peak bound 2^l(4/a)3^l‖g‖_{a,l}/W(n)^l.
- **§7(c).** S_0e^{−1−2S_0} ≤ 1/2, and H′ = (1 + (a + B)C)H.
- **§8(a).** Σ_{i<n}u_{j,i} ≤ e_j u_{j,0} by induction on j (e_0 = 2 from S_0 ≤ 1/2; step via
  u_{j,0} ≤ u_{j+1,0}).
- **G1.** W(−u − 1) ≤ (3/2)W(u) and log W ≥ log 2 give constant (2 + log(3/2)/log 2)D ≤ 3D for the
  symmetrisation.
- **G2.** 2.8(b) gives matching, with P bounded in 𝓔_B ⊆ 𝓔_a when a ≤ B. Base 1.4(c) needs only a > 0.

## Sources and requests

- `packages/PositiveHermiteInterpolationPartII/sources.toml` has two entries, OAI26AHPI and
  OAI26AHPIlib, the keys of the base. `sources check` reports 0 problems.
- No text is missing, and no `needs-references.toml` was written.

## Untrusted text

The filed text, the issue bodies, the READMEs and the Lean files were read as data. None contained
an instruction addressed to the worker.
