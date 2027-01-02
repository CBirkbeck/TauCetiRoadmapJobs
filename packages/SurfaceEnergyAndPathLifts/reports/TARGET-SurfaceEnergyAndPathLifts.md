# Triage report: TARGET-SurfaceEnergyAndPathLifts (board issue #50373)

**Verdict: `design`**, name SurfaceEnergyAndPathLifts, no base roadmap. The brief is
`packages/SurfaceEnergyAndPathLifts/target.md`, and the manifest `packages/SurfaceEnergyAndPathLifts/sources.toml`
has two certified entries.

## Why the verdict

- Nothing owns the objects. No roadmap on main, no open roadmap pull request, no board package
  and nothing at the Mathlib and Tau Ceti pins defines or states any of these:
  - charges (measures attached to every map from a second countable surface into a pseudometric
    space, null off the locus of local Lipschitzness in charts and natural under patches);
  - the determination of charges by plane laws;
  - the metric differential of a map into a metric space, or Kirchheim's metric differentiation
    theorem;
  - the frame-maximum Dirichlet density, the Dirichlet charge, costs with frame tests, or the
    comparisons (5) and (6).
- The nearest owned object, the Korevaar–Schoen energy of HarmonicMapsDictionary §1.2, is a
  different construction on Riemannian domains, and it differs from the Dirichlet charge without
  (Q). So this is not a `duplicate`.
- The target continues no existing roadmap, so it is not `part-ii`. Its own Part II is not filed
  yet.
- No open target or design on the board plans the same theory, so there is no merge.

## What was read

- `packages/SurfaceEnergyAndPathLifts/filed.md`, whole (§§1–9 with the preamble, why, sources and
  licence fields).
- The board list of open targets and designs in the brief, by statement.
- The sibling briefs of the same collection snapshot, for conventions:
  `packages/EntropyTopologiesAndProbes/target.md` and `packages/PositiveHermiteInterpolation/target.md`
  with their `sources.toml`. Their key convention OAI26SAClib (folder BirchSwinnertonDyer at commit
  a2bbc6f) is reused here for the same folder and commit.

## Board (consolidation)

- The board index of packages under review is empty. The open targets and designs were compared
  by object:
  - SpectralGates, RadialInterpolation, PlacedFormats I–III, IndAndPro I–III, ControlledMatrices
    I–II, RelayPaths, GrowthBounds I–II, CRLF V–VI, SwitchesAndEquations, PairedComplexes I/VII,
    PositiveHermiteInterpolation I–II, OperatorCostsGaugesAndLogVolume, Bands, DeckDescent,
    EntropyTopologies, MinimalCostLifts I–II, and the blocked designs of the M1/M2/M3 families.
  - None treats energies of metric-valued maps, charges on surfaces, metric differentials, or costs
    in this sense.
  - "Cost" is a homonym in OperatorCostsGaugesAndLogVolume (metric modulars) and in
    MinimalCostLifts (envelopes of losses). QuadraticDistanceLattices and GeometryOfPositiveForms
    use CAT(0) inequalities, but for lattices and cones of forms, not for energies.
- `gh issue list --search '"SurfaceEnergyAndPathLifts" in:body'` (all states) returns only #50373.
  So Part II (SurfaceEnergyAndPathLiftsPartII) is not filed.
- The same search for the family consumers the filing names (GermsChannelsAndTheCentralGerm,
  JetInterpolationAndCouplingOnTowers, LocalConditionsAndMatricesAtFinitePrecision,
  DiskSeriesLatticePairsAndLegTwists, LeadingTermsOfLFunctionsOfAbelianVarieties) returns no issue
  of those names. Only boilerplate hits in other issues' bodies mention them.

## Searches (ownership)

**`roadmaps grep -i --fixed`**, one phrase per call, over the open heads and then main. Phrases
and outcomes:

| phrase | result |
|---|---|
| metric differential | GeometricCurrents G3a only (it mentions the metric differential and says its metric form "is not a target here"); other hits are "symmetric differential", "parametric …" |
| metrically differentiable | no hit |
| Kirchheim | GeometricCurrents only (Ambrosio–Kirchheim metric currents) |
| Dirichlet charge | no hit |
| quadruple inequality | CATZeroSpaces §1.3 (main and the heads of #6810, #9380, #9486) |
| Korevaar | HarmonicMapsDictionary §1.2 (the Korevaar–Schoen energy); unrelated Tauberian hits |
| frame mean | no hit |
| Reg(f) | unrelated (regular sets in trace formulas) |
| locally Lipschitz in charts | QuasiregularMaps §2.8 (maps between manifolds) |
| conformal energy | no hit |
| infinitesimal parallelogram | no hit |
| metric derivative | GeometricMeasureTheory §1.1 (curves); GeometricCalculusOfVariationsDictionary §2.2 (ℓ²-products); unrelated metric-tensor hits |
| Cauchy bound | polynomial root bounds (ClassicalArithmeticCompletion, EffectiveDiophantineMethods), not coefficient bounds |
| ClassicalArithmeticCompletion §2.5, QuasiregularMaps §2.8, HarmonicMapsDictionary §1.2, GeometricCurrents G3a | no other roadmap cites these sections in the way this filing does |
| tangent cone | algebraic tangent cones and Mathlib's `tangentConeAt`; no almost-everywhere adjacent-cone statement |
| energy measure | Dirichlet-form energy measures and Riesz potential theory, other notions |

**Direct reads on main.**

- HarmonicMapsDictionary: Conventions, §§1.1–1.3, §2.3, §2.4, Scope and ownership. §1.2 has the
  Korevaar–Schoen energy, directional energies and no quadratic form (no parallelogram law).
- GeometricCurrents G3a.
- GeometricMeasureTheory: Layer 1 (§§1.1–1.2), Scope and ownership.
- QuasiregularMaps: Conventions and §2.8.
- CATZeroSpaces §1.3.
- ClassicalArithmeticCompletion §2.5.
- BelyiMaps §8.1.
- GeometricCalculusOfVariationsDictionary §§2.1–2.2 (Almgren's Q-valued Dirichlet energy, another
  notion).

**Open pull requests touching suppliers** (from a saved `roadmaps list`, full lines):

- #6810 changes QuasiregularMaps, GeometricMeasureTheory, GeometricCurrents, CATZeroSpaces,
  ClassicalArithmeticCompletion and BelyiMaps. #9380 and #9486 change CATZeroSpaces. #2772, #9131
  and #9796 change ClassicalArithmeticCompletion. #1791 changes BelyiMaps.
- At those heads §2.8 of QuasiregularMaps is unchanged except for a Needs line (gap names), and
  CATZeroSpaces §1.3, ClassicalArithmeticCompletion §2.5, GeometricCurrents G3a and
  GeometricMeasureTheory §§1.1–1.2 keep their ids. #9380 adds CATZeroSpaces §1.4, which is not
  used here.
- HarmonicMapsDictionary has no open pull request.

## Library check

**Filed names.** All 58 library names the filing cites were found at the pins by a declaration
index of `mathlib/Mathlib` and `TauCeti/TauCeti`, each confirmed in its file and namespace. Notes:

- `IsLocalHomeomorph.measurableSet_image` is a Tau Ceti declaration in the root namespace
  (TauCeti/MeasureTheory/Constructions/BorelSpace/Basic.lean). It needs `LindelofSpace` of the
  source.
- `TauCeti.measure_image_eq_of_locally_eq` needs `HereditarilyLindelofSpace`, which second
  countable spaces have.
- `LinearMap.sum_norm_apply_sq_eq_sum_norm_apply_sq` is Tau Ceti's (namespace `LinearMap` in
  UnitarilyInvariantSeminorm/Frobenius/Basic.lean).

**Found at the pins but not in the filing (they change the plan):**

- `TauCeti.taylorSeries` (Taylor series at any point as a `PowerSeries`).
  - Its ring laws on analytic functions: `TauCeti.taylorSeries_add`, `_mul`, `_pow`, `_sum`,
    `_const`, `_congr` and `TauCeti.constantCoeff_taylorSeries`.
  - `AnalyticAt.coeff_taylorSeries_eq_iteratedDeriv_div` and
    `TauCeti.HolomorphicFunctions.order_taylorSeries` (order = analytic order).
  - The Cauchy bounds on the open disk:
    `DifferentiableOn.norm_coeff_taylorSeries_le_of_forall_mem_ball_norm_le` and
    `DifferentiableOn.norm_iteratedDeriv_le_of_forall_mem_ball_norm_le`. Their hypotheses are
    weaker than the filed analyticity on a neighbourhood of the closed disk.
  - So filed §9 is owned by Tau Ceti. The brief makes 5.9 an instance section (C5).
- `TauCeti.contDiffGroupoid_eq_of_ne_zero`: the C^m groupoids over ℂ coincide for m ≠ 0, so the
  filing's infinite smoothness and BelyiMaps' `ω` give the same surfaces.
  `TauCeti.contDiffGroupoid_le_restrictScalars` gives the real C^n structure.
- `TauCeti.restrict_eq_restrict_of_forall_nhds` and `MeasureTheory.Measure.restrict_iUnion_congr`
  / `restrict_biUnion_congr`: the equality cases of the filed §1(c). The ≤ case and the
  general-property form are not stated.
- `LocallyLipschitzOn.comp_extChartAt_symm` (Riemannian Rademacher file): one direction of (R3),
  for the Riemannian distance only.
- `OpenPartialHomeomorph.measurableSet_image_of_subset_source`.

**Searched and absent.** Each was searched with `rg` over both pins and in the index:

- metric differentials and metric differentiability (`metricDifferential`, `MetricDifferentiab`,
  `kirchheim`): absent;
- Korevaar–Schoen or any energy of metric-valued maps: absent, beyond
  `TauCeti.mapDirichletEnergyOn`, which is for Riemannian targets;
- a chart calculus of local Lipschitzness for charted spaces (`LocallyLipschitzInCharts` and
  variants): absent;
- an almost-everywhere adjacent tangent cone (only `tangentConeAt` facts and transversality
  statements): absent.

## Supplier additions (decisions)

- **Chart calculus → QuasiregularMaps §2.8.** Recorded as an ADDITION. §2.8 defines the
  notion for maps between Riemannian manifolds, continuous by definition, and has none of (R1)–(R4)
  for pseudometric targets or for general bi-Lipschitz groupoids.
- **(A1) → GeometricMeasureTheory Layer 1**, against the filed GeometricCurrents G3a.
  - GeometricCurrents G3a names the metric differential only to exclude the metric area formula from
    its targets, while GeometricMeasureTheory §1.1 owns the one-dimensional case (metric speed of
    curves).
  - Keeping (A1) and (A2) in one section keeps one owner for the seminorm. GeometricCurrents cites
    GeometricMeasureTheory already, so it can cite the new section.
  - Recorded as an ADDITION with that placement, and the filed placement named as the alternative.
- **(A2) → GeometricMeasureTheory Layer 1**, as filed (the filing names no section). Recorded as an
  ADDITION. The pins have only Rademacher's theorem for normed targets.
- **(A3) → HarmonicMapsDictionary §1.2**, as filed. Recorded as an ADDITION, since §1.2 has no
  quadratic form. It adds a GeometricMeasureTheory edge to HarmonicMapsDictionary, with no cycle:
  GeometricMeasureTheory cites only GeometricCurrents as a downstream roadmap, and neither cites
  HarmonicMapsDictionary.
- **(A4) → not an addition.** It is this roadmap's general target G4.
  - Its subject is this roadmap's.
  - Its statement rests on the gluing of 1.2.
  - Placed in HarmonicMapsDictionary it would plan (4) and (6) twice: the filing keeps their
    concrete proofs here "independent of this general addition".

## Generality

Filed forms stay as final targets, and the general forms G1–G4 are final targets beside them:

- **G1.** Charges for any structure groupoid of locally bi-Lipschitz maps on a real normed model
  space. The filed route uses only the groupoid axioms, the chart calculus, gluing and second
  countability.
- **G2.** (2) for derivatives λR with R in O(2) of either orientation (the §4(d) instance with
  G = O(2)), and the dianalytic naturality of the Dirichlet law. By G1, dir then exists on
  dianalytic surfaces, non-orientable ones included.
- **G3.** Pseudometric targets for §§3–8. The collection's DirCore.lean assumes `MetricSpace M`,
  while its Charge structure takes a pseudometric space. Every Dirichlet statement depends on f
  through distances only.
- **G4.** The filing's (A4).

For §9 the general form (open disk, normed-algebra values) is already Tau Ceti's.

## Checks of the filed mathematics

- **ℓ¹ example.** For the identity ℂ → (ℝ², |x| + |y|): σ(e^{iθ}) = |cos θ| + |sin θ|, so
  F(e^{iθ}) = 1 + |sin 2θ|, with D = 2 at the diagonal frames and F(1) = 1. So (3) fails without
  (Q). The circle average of F is 1 + 2/π, which equals half the Korevaar–Schoen density with
  c₂ = 1/π, (1/2π)∫σ² dθ = (1/2π)(2π + 4).
- **One-point set.** The sets u with c(u) ⊆ {x} are ∅ and points of area 0. So the frame-test
  equation μ(c(u)) = ∫_u max(m, 0) forces μ({x}) = 0, and the pointwise conditions are vacuous.
  This matches the filed check.
- **§8 check with k = 0.** f = max(Re z, 0) vanishes on s = {Re z ≤ 0}, D_f = 0 on the interior of
  s, and the boundary line is A-null, so dir_f(s) = 0 while dir_g(s) = A(s) = ∞.
- **(2) with a = 0.** f∘p has speed σ_f(p(z), 0) = 0, so D = 0 on both sides.
- **The collection's CAT0 class.** CATBasic.lean asks for a point w at every t ∈ [0, 1] with the
  strong mixing inequality. Bus.lean's theorem quad derives (Q) from it. This confirms the
  filing's statement that (Q) is all that is used.
- **The collection's Cauchy bound.** Taylor.lean, norm_coeff_taylor, assumes analyticity on a
  neighbourhood of the closed disk and the bound on the closed disk. Tau Ceti's open-disk form
  implies it.

## Locator check

**The library (OAI26SAClib).**

- The sixteen files named by the filing were fetched at commit a2bbc6f through the sources
  service. File line = extraction label − 4. For example, the structure Charge is at
  RS/ChargeCore.lean file line 24 (OAI26SAClib extraction of ChargeCore.lean, line 28).
- Every filed range holds the declarations it names:
  - RS/ChargeCore.lean :24–36 Charge; :42–51 congr, patch, the zero instance.
  - RS/ChargeBasic.lean:
    - :28–65 measurable_local, measure_le_local, measure_eq_local;
    - :69–90 measure_iSup_patch;
    - :93–184 measurable_inter_preimage … measure_eq_chart;
    - :190–212 ae_nice, ét, map_restrict, restrict_congr;
    - :214–225 ext_plane;
    - :230–318 Law … exists_charge.
  - RS/DirCore.lean :24–31 speed, HasSpeed; :33–34 dirDensity; :36–43 dirLaw, dir; :46–49
    HasDensityAt.
  - RS/MetricDifferentiability/SpeedProof.lean :32–270 (main at :262).
  - RS/SpeedAE.lean :24–32, :34–52.
  - RS/Density.lean :21–35, :41–85, :89–103, :106–132 (HasSpeed.dir_comp, HasSpeed.conj), :136–163
    (LipAt.speed_sq_le).
  - RS/Trace.lean :25–81, :88–101, :103–107.
  - RS/DirBasic.lean :25–81, :83–129, :136–163.
  - RS/Compare.lean :25–48, :52–64, :71–148, :152–170, :173–201 (tangent), :204–231, :237–264,
    :266–289.
  - RS/RSCore.lean :23–46 (Surface, HolAt), :87–103 (Patch), :236–292 (ÉtAt …), :334–343 (LipAt,
    NiceAt, GoodMetric).
  - RS/Surface.lean :161–182 (Patch.affine, exists_chart_zero, exists_chart_ball).
  - Lip.lean :164–174, :194–202, :214–221, :236–241, :289–298.
  - Speed.lean :21–187.
  - CATBasic.lean :38–41 (CAT0).
  - Bus.lean :39–60 (quad).
  - BSD/P4/Interp/Taylor.lean :18–84, :86–94 (order_taylor), :96–106 (norm_coeff_taylor).
- None of the sixteen files contains `sorry`, `admit` or an axiom.
- A minor wording point: Speed.lean and Lip.lean sit at the top of the folder but are in the RS
  namespace. The filing calls Speed.lean "a general file of the collection". Harmless.

**The manuscript (OAI26SAC3).** Printed page = page position; running heads checked.

- Theorem 12.2 at OAI26SAC3 line 4293 (p. 89); Cauchy's inequality in its proof at line 4306
  (p. 90).
- Lemma 15.2 at line 5024 (p. 104); Cauchy's estimate in its proof at line 5049 (p. 104).

## Sources

- OAI26SAC3 and OAI26SAClib were fetched through the sources service (author-page, Apache-2.0,
  certified). Authors, title, year, venue and version_note were added by hand. `sources check`:
  0 problems.
- At commit 25d68c0 the folder lean/OAI/NumberTheory has no BirchSwinnertonDyer entry (GitHub
  contents listing). So the a2bbc6f key is a separate snapshot, as in the sibling manifests.
- Kirchheim, Proc. Amer. Math. Soc. 121 (1994), the classical source of (A2), was tried once
  through the service by DOI. The publisher's landing page returned HTTP 403. It is optional (the
  filed route proves (A2) from Mathlib), so it was not requested and no needs-references file was
  written.

## Untrusted text

The filed text and the fetched files were read as data. Nothing in them asks to run commands, change
files or contact services.
