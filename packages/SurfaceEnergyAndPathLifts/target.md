Verdict: design
Name: SurfaceEnergyAndPathLifts
Base: none
Owner: none

# Surface energy and path lifts, Part I: charges on surfaces, metric differentials and the Dirichlet density, the Dirichlet charge, costs with frame tests and the comparison of charges

## Scope

This is a new roadmap, Part I of a two-part family. Part II, SurfaceEnergyAndPathLiftsPartII, is
named by the filing but is not yet on the board. When it is filed, it is a `part-ii` roadmap on
this base. The filed text (`packages/SurfaceEnergyAndPathLifts/filed.md`) is the specification. The
report (`reports/TARGET-SurfaceEnergyAndPathLifts.md`) records the searches, the library checks and
the locator checks.

**Why `design`.** No roadmap on main, no open roadmap pull request, no package on the board and
nothing in the pinned Mathlib or Tau Ceti states any of the following (report, "Searches"):

- charges: rules that assign to every map from a second countable surface into a pseudometric space
  a Borel measure on the surface, null off the locus of local Lipschitzness in charts and natural
  under patches, together with their determination by the maps of the plane;
- the metric differential of a map from a normed space into a metric space at a point, and its
  almost everywhere existence (Kirchheim's metric differentiation theorem);
- the Dirichlet density D_f(z): the supremum over unit frames (v, iv) of the mean squared speed. It
  satisfies the conformal change law (2) and, under Reshetnyak's quadruple inequality (Q), the
  half-trace formula (3);
- the Dirichlet charge (4), costs with frame tests, and the comparisons (5) and (6).

The nearest owned objects are different:

- HarmonicMapsDictionary §1.2 owns the Korevaar–Schoen energy of maps from a Riemannian manifold
  into a complete metric space, defined by sphere averages of squared difference quotients. The
  Dirichlet charge lives on surfaces that carry no metric, uses the metric differential on the
  locally Lipschitz locus, and takes a maximum over frames. The two agree under (Q). They differ
  without it: for the identity from ℂ to ℝ² with the ℓ¹ norm, D = 2 while half the Korevaar–Schoen
  density with c₂ = 1/π is 1 + 2/π. This is a comparison, not an overlap.
- Tau Ceti `TauCeti.mapDirichletEnergyDensity`, `TauCeti.mapDirichletEnergyOn` and
  `TauCeti.Manifold.dirichletEnergy` are energies of differentiable maps into Riemannian targets, or
  of real functions. They are kept as agreement checks (filed §6, Relation).
- GeometricCalculusOfVariationsDictionary §2.1 (Almgren's Dirichlet energy of Q-valued maps) and
  the energy measures of Dirichlet forms (AnalysisOnTheSierpinskiGasket, RieszPotentialTheory)
  are other notions.

**Not a merge.** No open target or design on the board treats energies of metric-valued maps,
charges, metric differentials or costs in this sense (report, "Board"). The word "cost" is a
homonym of OperatorCostsGaugesAndLogVolume (metric modulars on preadditive categories) and of
MinimalCostLifts (envelopes of losses). Part II and the other family parts that the filing names
(GermsChannelsAndTheCentralGermPartVI, JetInterpolationAndCouplingOnTowersPartII–IV,
LocalConditionsAndMatricesAtFinitePrecisionPartIV) are not filed yet.

**What this part owns.** Four layers of mathematics as filed, and one instance section. Recommended
ids: the minor id is the filed § number, so that Part II and the family parts can cite "§N"
unchanged (C1).

- **Layer 1, charges (filed §§1–2).**
  - 1.1: surfaces and patches, charges and their consequences, and the general locality statements
    of §1(c).
  - 1.2: plane laws, uniqueness and existence (headline (1)), and the general form G1.
- **Layer 2, metric differentials and the Dirichlet density (filed §§3–5).**
  - 2.3: the cases of metric differentiation that are used (an instance section resting on the
    additions (A1), (A2)).
  - 2.4: the frame mean and the Dirichlet density, the general conformal covariance statement
    §4(d), headline (2), and G2(a).
  - 2.5: the half-trace formula (3) under (Q).
- **Layer 3, the Dirichlet charge (filed §6).** 3.6: headline (4), the plane formulas, surfaces,
  the form under (Q), and the symmetric derivative convention. G2(b) and G4 are placed here.
- **Layer 4, costs and comparison (filed §§7–8).**
  - 4.7: costs and frame tests with their calculus.
  - 4.8: (T), headlines (5) and (6), and their consequences.
- **Filed §9 (Taylor coefficients) is owned by the pinned Tau Ceti** (C5). It becomes an instance
  section 5.9 that only records the library declarations and the comparison of conventions. No
  Taylor statement is planned.

**Boundaries.**

- Part II (doubled disks, path flags, lifts of weighted samples) is not this part's.
- Energies on Riemannian domains, the Korevaar–Schoen density, harmonic maps, the tension field and
  the Hopf differential are HarmonicMapsDictionary's, cited only for comparison.
- Surfaces are charted spaces, not a new structure. Riemann surfaces (with Hausdorff separation)
  are those of BelyiMaps §8.1.
- The quadruple and quadrilateral inequalities in CAT(0) spaces are CATZeroSpaces §1.3 and Tau Ceti
  `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`. Nothing of CAT(0) geometry is restated.

**Constraints for the design.**

- **C1, ids and the filed § map.** Minor id = filed § number: 1.1 (§1), 1.2 (§2), 2.3 (§3),
  2.4 (§4), 2.5 (§5), 3.6 (§6), 4.7 (§7), 4.8 (§8), 5.9 (§9). Lettered items keep their filed
  letters (filed §6(b) is 3.6(b)). The headlines are (1) = 1.2(b), (2) = 2.4(d), (3) = 2.5,
  (4) = 3.6(a), (5) = 4.8(a) and (6) = 4.8(b). General forms take the next free letter of their
  section: G1 = 1.2(c), G2 = 2.4(f) and 3.6(f), G4 = 3.6(g) and 4.8(d). The README publishes this
  map.
- **C2, carriers.**
  - A surface is a topological space X with `ChartedSpace ℂ X` and `HasGroupoid` for
    `contDiffGroupoid` of the model ℂ. No Hausdorff hypothesis is made, because the charge axioms
    use this generality.
  - The filing takes infinite smoothness and BelyiMaps §8.1 takes `ω`. Tau Ceti
    `TauCeti.contDiffGroupoid_eq_of_ne_zero` says that the C^m groupoids over ℂ coincide for
    m ≠ 0. The design picks BelyiMaps' spelling `IsManifold 𝓘(ℂ) ω X` and cites that equality once.
  - A patch is an `OpenPartialHomeomorph` that is holomorphic both ways in charts. A chart is a
    patch from ℂ. The collection has its own class, an atlas of local homeomorphisms from ℂ with
    analytic transitions (RS/RSCore.lean, the class Surface and the structure Patch), and the README
    says once how it translates.
  - Charges quantify over all second countable surfaces in one universe. The design fixes a
    universe variable, where the collection fixes the lowest universe.
- **C3, placement of the additions** (Suppliers has the details).
  - The chart calculus goes to QuasiregularMaps §2.8.
  - (A1) and (A2) both go to GeometricMeasureTheory Layer 1, as a new section on metric
    differentials after §1.2. This departs from the filing, which sends (A1) to GeometricCurrents
    G3a. G3a states that the metric form of its area integrand "is not a target here", while GMT
    §1.1 owns metric speed, the one-dimensional case. Keeping (A1) and (A2) together also keeps one
    owner for the seminorm that (A2) produces.
  - (A3) goes to HarmonicMapsDictionary §1.2, as filed.
  - (A4) is not an addition: it becomes this roadmap's own general target G4 (see there).
  - The general statements without an owner (§1(c) locality, §4(d) conformal covariance, (T)) are
    written in their sections here, as filed. (T) may instead go to GeometricMeasureTheory §2.1
    (density points), if the design prefers, but not to both places.
- **C4, cite the pinned API that the filing does not list.** These declarations are at the pins,
  and the design cites them instead of reproving:
  - `TauCeti.contDiffGroupoid_eq_of_ne_zero` and `TauCeti.contDiffGroupoid_le_restrictScalars`: a
    complex surface is a real-analytic 2-manifold, so its transitions are locally bi-Lipschitz;
  - `TauCeti.restrict_eq_restrict_of_forall_nhds`: the topological form of §1(c) for equality, on
    hereditarily Lindelöf spaces;
  - `MeasureTheory.Measure.restrict_iUnion_congr` and
    `MeasureTheory.Measure.restrict_biUnion_congr`: the measurable-space form of §1(c) for
    equality on a countable cover;
  - `OpenPartialHomeomorph.measurableSet_image_of_subset_source`: Borel images under one patch;
  - `LocallyLipschitzOn.comp_extChartAt_symm`: one direction of (R3) when the manifold carries a
    Riemannian distance, a partial case of the QuasiregularMaps addition;
  - for 5.9, see C5.
- **C5, filed §9 is Tau Ceti's.**
  - `TauCeti.taylorSeries` is the Taylor series at any point as an element of `PowerSeries`. For
    functions analytic at the point it has sum, product, power, finite-sum and constant rules
    (`TauCeti.taylorSeries_add`, `TauCeti.taylorSeries_mul`, `TauCeti.taylorSeries_pow`,
    `TauCeti.taylorSeries_sum`, `TauCeti.taylorSeries_const`), germ invariance
    (`TauCeti.taylorSeries_congr`) and constant coefficient f(a)
    (`TauCeti.constantCoeff_taylorSeries`).
  - Its coefficients are iteratedDeriv/n! for analytic functions
    (`AnalyticAt.coeff_taylorSeries_eq_iteratedDeriv_div`).
  - Its order is the analytic order (`TauCeti.HolomorphicFunctions.order_taylorSeries`, for a
    function holomorphic on an open set; an f analytic at z is holomorphic on a disk about z).
  - The Cauchy bound ‖coeff n‖ ≤ B/rⁿ holds under the weaker hypothesis "differentiable and bounded
    by B on the open disk" (`DifferentiableOn.norm_coeff_taylorSeries_le_of_forall_mem_ball_norm_le`;
    for derivatives, `DifferentiableOn.norm_iteratedDeriv_le_of_forall_mem_ball_norm_le`).
  - The filed form (analytic on a neighbourhood of the closed disk, |f| ≤ B there) is a case of it.
  - 5.9 records these with status "instance". It also records the one difference of convention: the
    collection defines its coefficients as iteratedDeriv/n! for every f, while `TauCeti.taylorSeries`
    uses iterated divided differences. The two agree wherever f is analytic, which every filed
    statement assumes.
  - ClassicalArithmeticCompletion §2.5 (the series at 0) is compared, not used as the definition.
  - Family parts that need the Cauchy bound cite Tau Ceti directly, or 5.9.
- **C6, conventions.** The filing uses total conventions, and the README states each one with its
  hypotheses:
  - the speed takes a default value κ where the right limit fails;
  - D_f(z) = 0 where the frame means are unbounded;
  - integrals are taken in [0, ∞] with 0·∞ = 0, and real masses read an infinite measure as 0.
  
  2.4(c) (σ_z(v)² ≤ 2·D_f(z) on Lip(f) with no differentiability) is the only filed statement whose
  proof uses the default. The design writes the proof so that it holds for any real default.
- **C7, acceptance test.** Suggested.lean states, with `sorry`, the headlines (1)–(6) and G1, G2
  and G4. It needs only the simple definitions they use:
  - patches and charts on charted spaces over ℂ;
  - the locus Reg(f) of local Lipschitzness in charts;
  - the structure of a charge (a mass function with the two axioms);
  - plane laws, the speed, metric differentiability, the frame mean and the density;
  - costs and the three frame-test predicates.
  
  The Dirichlet charge is stated by its defining property, as "there is exactly one charge whose
  plane masses are …". No sorry'd data and no `set_option`. Imports are the Mathlib modules of
  charted spaces, measures and Rademacher's theorem, and the Tau Ceti modules it cites.
- **C8, locators.** The filing's Source lines give file:line ranges in the collection. In the README
  they become file and declaration names (for example "RS/Compare.lean, the lemma dir_le"), never
  line ranges. The report has the locator check.
- **C9, the hypothesis on the target.** §§5–7 are stated under (Q) alone, as filed. The
  collection's class CAT0 (CATBasic.lean) is stronger: it asks for strong mixing points. Its proof
  of (Q) (Bus.lean, the theorem quad) is compared, not used. CAT(0) ⇒ (Q) is cited from
  CATZeroSpaces §1.3.

## Final targets

M and N are pseudometric spaces when the filing allows it (charges) and metric spaces where the
filing asks for one (§§3–8; see G3). X and Y are second countable surfaces (C2). A is Lebesgue
measure on ℂ. Lip(f) is the open locus of local Lipschitzness of a map between pseudometric spaces.
Reg(f) is the locus of local Lipschitzness in charts. Source locators are to OAI26SAClib (files
under lean/OAI/NumberTheory/BirchSwinnertonDyer, "RS" = BSD/Ad/RS). All filed statements below are
the filing's, at the ids of C1.

1. **Charges** (1.1; RS/ChargeCore.lean Charge, congr, patch; RS/ChargeBasic.lean).
   - (a) A charge c on M assigns to every surface X and every f : X → M (no regularity) a Borel
     measure c_f such that c_f(X ∖ Reg(f)) = 0 (C1). It is also natural (C2): for every patch p from
     X to Y, all f : X → M and g : Y → M, and every measurable s ⊆ dom p with f = g∘p near s,
     c_g(p(s)) = c_f(s). The rule f ↦ 0 is a charge.
   - (b) Consequences: locality in f, the patch formula c_f(p(s)) = c_(f∘p)(s), images under maps
     that are local biholomorphisms at every point of s and injective on s (including the
     image-of-restriction identity), and c_f-a.e. point in Reg(f).
   - (c) General statements:
     - locality of measurable properties, in three forms: a measurable space with a countable cover,
       a second countable space with neighbourhoods, and a surface with chart images;
     - Borel images under maps that are homeomorphisms on the members of a countable open cover;
     - the local-equality form of image measures.

   Definition; T1.
2. **Charges from plane laws** (1.2; RS/ChargeBasic.lean ext_plane, Law, global, exists_charge).
   - (a) Two charges on M that agree on all maps ℂ → M are equal.
   - (b) **Headline (1).** A plane law on M is a rule that gives each f : ℂ → M a Borel measure
     m(f), null off Lip(f), such that m(g)(p(s)) = m(f)(s) for every patch p of ℂ and measurable
     s ⊆ dom p with f = g∘p near s. For every plane law there is exactly one charge c with c_f = m(f)
     on ℂ, and c_f(c′(t)) = m(f∘c′)(t) for every chart c′ of X and measurable t ⊆ dom c′.

   T1. General form G1.
3. **Metric differentials, the cases used** (2.3; Speed.lean; RS/DirCore.lean speed, HasSpeed;
   RS/MetricDifferentiability/SpeedProof.lean main; RS/SpeedAE.lean).
   - (a) The speed σ(f, x, v) and metric differentiability at x (the joint limit condition). Both
     are germ conditions. At such points σ_x(v) is `TauCeti.metricDerivative` of t ↦ f(x + tv) at 0.
   - (b) For E finite-dimensional with an additive Haar measure μ and any f : E → M: f is
     metrically differentiable at μ-a.e. point of Lip(f). For every s ⊆ Lip(f) and v, x ↦ σ_x(v) is
     a.e. measurable for μ restricted to s.

   Instance of (A1), (A2); the deduction is T1.
4. **The Dirichlet density** (2.4; RS/Density.lean frameSq, dirDensity_le, HasSpeed.frame_le,
   HasSpeed.dir_comp, HasSpeed.conj, LipAt.speed_sq_le, aemeasurable_dirDensity).
   - (a) The frame mean is F_z(v) = (σ_z(v)² + σ_z(iv)²)/2. D_f(z) is its supremum over |v| = 1 if
     bounded, else 0.
   - (b) At points of metric differentiability: F_z is continuous and 2-homogeneous and attains
     D_f(z). Moreover σ_z(v)² ≤ 2|v|²D_f(z), and D_f(z) ≤ K² under a local K-bound at z.
   - (c) On Lip(f), with no differentiability: σ_z(v)² ≤ 2·D_f(z) for every |v| = 1.
   - (d) **Headline (2).** General statement first: conformal covariance of isotropic homogeneous
     integrands I on continuous seminorms of a finite-dimensional inner product space E. If
     I(λτ) = λ^α I(τ), I(τ∘R) = I(τ) for R ∈ G ≤ O(E), h has derivative λR at x, and g is
     metrically differentiable at h(x), then I(σ(g∘h, x, ·)) = λ^α I(σ(g, h(x), ·)). Instance: if
     p : ℂ → ℂ has complex derivative a at z and f is metrically differentiable at p(z), then
     D_(f∘p)(z) = |a|²·D_f(p(z)). Conjugation likewise.
   - (e) For s ⊆ Lip(f), D_f is a.e. measurable for A restricted to s.

   Definitions; T1. General forms: §4(d) as filed, and G2(a).
5. **Headline (3), half a trace under (Q)** (2.5; RS/Trace.lean HasSpeed.frame, HasSpeed.trace). If
   M satisfies (Q) and f : ℂ → M is metrically differentiable at z, then F_z(v) = |v|²·F_z(1) and
   D_f(z) = (σ_z(1)² + σ_z(i)²)/2. Instance of (A3); T1.
6. **The Dirichlet charge** (3.6; RS/DirCore.lean dir, dirLaw; RS/DirBasic.lean).
   - (a) **Headline (4).** On every metric space M there is exactly one charge dir with
     dir_f(s) = ∫ over s ∩ Lip(f) of D_f dA for every f : ℂ → M and measurable s.
   - (b) Plane formulas:
     - absolute continuity;
     - dir_f(s) = ∫_s D_f for s ⊆ Lip(f);
     - integrability of D_f and of σ(v)² when the mass is finite;
     - the bounds K²·A(s).
   - (c) On surfaces: local finiteness on Reg(f); finiteness on compact subsets of Reg(f); zero for
     constants and on points.
   - (d) Under (Q), the real mass is ∫_s (σ(1)² + σ(i)²)/2, and the same holds in [0, ∞].
   - (e) The symmetric derivative at a point, a convention for later parts.
   - The Relation: D_f = ‖L‖²_F/2 for a Fréchet derivative L into an inner product space, with the
     three Tau Ceti comparisons. The identity of ℂ has charge A.

   Definition; T1. General forms G2(b), G3 and G4.
7. **Costs and frame tests** (4.7; RS/Compare.lean Cost, cost, Has, Ready, Attained, Exact and the
   calculus).
   - (a) Costs e = (δ, μ) with δ : X × X → ℝ arbitrary, their sum and nonnegative scaling, and
     cost(f) = (d(f(·), f(·))², dir_f).
   - (b) Frame data with a predicate 𝒫, and the three classes frame-bounded, frame-attained and
     frame-exact.
   - (c) The calculus: implications, sums, scaling.
   - (d) cost(f) is frame-attained on s ⊆ Reg(f), and frame-exact under (Q). Checks: cost(f) is not
     frame-exact for the ℓ¹ identity.

   Definitions; T1.
8. **Comparison** (4.8; RS/Compare.lean tangent, Attained.le_local, Attained.le, dir_le_local,
   dir_le, dir_le', dir_eq, dir_congr, dir_eq_of_dist_eq).
   - (T), a general statement. In a finite-dimensional real normed space with an additive Haar
     measure, at a.e. point of a measurable set u the adjacent tangent cone of u is the whole space.
   - (a) **Headline (5).** Let e be frame-attained and e′ frame-bounded on measurable s, with
     δ(y, x) ≤ δ′(y, x) for y ∈ s near each x ∈ s. Then μ(s) ≤ μ′(s).
   - (b) **Headline (6).** Let f : X → M be arbitrary, g : X → N with s ⊆ Reg(g), k ≥ 0 real, and
     d(f(y), f(x)) ≤ k·d(g(y), g(x)) for y ∈ s near each x ∈ s. Then dir_f(s) ≤ k²·dir_g(s).
   - (c) Equalities: for isometric restrictions with s ⊆ Reg(f) ∩ Reg(g), and globally with no
     regularity.

   T1.
9. **Taylor coefficients** (5.9, instance; BSD/P4/Interp/Taylor.lean taylor, order_taylor,
   norm_coeff_taylor). As filed: T_z f, its ring laws, order equal to the analytic order, and the
   Cauchy bound B/rⁿ. All of these are Tau Ceti's (C5). Instance.

General forms. These are final targets beside the filed ones, and each filed form is an instance of
its general form. The general statements the filing itself names (§1(c), §4(d), (T) for every
finite-dimensional real normed space with an additive Haar measure) stay as filed.

- **G1, charges for any groupoid of locally bi-Lipschitz transitions** (1.2(c)).
  - Setting: E is a real normed space (finite-dimensional in every use), G a structure groupoid on
    E whose members are locally Lipschitz with locally Lipschitz inverses, and M a pseudometric
    space.
  - Define G-patches, G-charts, Reg(f) and G-charges on second countable charted spaces over E
    with `HasGroupoid` for G, exactly as in 1.1, and E-laws as in 1.2 with G-patches of E.
  - Then restriction to maps E → M is a bijection from G-charges on M onto E-laws, with the chart
    formula.
  - Filed (1) is the case E = ℂ, G the holomorphic groupoid.
  - Route: the filed route, word for word. It uses only the groupoid axioms, the chart calculus of
    QuasiregularMaps §2.8 (with its addition) for (C1), `TauCeti.existsUnique_restrict_eq` for the
    gluing, and second countability.
  - Instances include `contDiffGroupoid 1 𝓘(ℝ, E)` (C¹ manifolds) and the dianalytic groupoid of
    G2(b).
- **G2, conformal changes that reverse orientation.**
  - (a) (2.4(f)) Let p : ℂ → ℂ be real-Fréchet-differentiable at z with derivative L = λR, where
    λ ≥ 0 and R is in the orthogonal group of the plane (both orientations). Let f be metrically
    differentiable at p(z). Then f∘p is metrically differentiable at z, and
    D_(f∘p)(z) = λ²·D_f(p(z)) = |det L|·D_f(p(z)). This is the instance of §4(d) with G = O(2), and
    it contains the filed holomorphic case and the conjugation case.
  - (b) (3.6(f)) The plane law of 3.6(a) is natural under dianalytic patches of ℂ (holomorphic or
    antiholomorphic near each point). So by G1 the Dirichlet charge exists on every second
    countable dianalytic surface (non-orientable ones included). On a Riemann surface, viewed as
    dianalytic, it is the filed dir.
  - Route for (b): as for (4). The change of variables for an antiholomorphic injection is the
    holomorphic one composed with conjugation, which preserves A. The chart calculus holds because
    C¹ diffeomorphisms are locally bi-Lipschitz.
- **G3, pseudometric targets** (§§3–8).
  - 2.3–4.8 hold for pseudometric M and N, as filed otherwise: the speed, metric differentiability,
    D_f, (2), (3), (4) and the Dirichlet charge on every pseudometric space, costs of maps, (5) and
    (6).
  - Every statement depends on f only through d(f(x), f(y)). (A2) for a pseudometric target
    follows from the metric quotient, whose projection preserves distances.
  - The collection assumes a metric space from §3 on. Charges are already defined on pseudometric
    spaces, as filed.
- **G4, conformal energy measures** (the filing's (A4), moved here; 3.6(g) and 4.8(d)).
  - Let Φ be a Borel function from continuous seminorms of ℂ, with pointwise convergence, to
    [0, ∞), such that Φ(τ(a·)) = |a|²Φ(τ) for every complex a.
  - The measures with density Φ(σ(f∘c, z, ·)) on Lip(f∘c) in each chart c, and zero elsewhere and
    at points where metric differentiability fails, are the chart masses of one charge E_Φ on every
    metric space.
  - Constants have zero mass.
  - If Φ is monotone for the pointwise order, E_Φ(f) is finite on compact subsets of Reg(f). Under
    the local bound of 4.8(b), E_Φ(f)(s) ≤ k²·E_Φ(g)(s).
  - For Φ(τ) the maximum over |v| = 1 of (τ(v)² + τ(iv)²)/2, E_Φ = dir, and the comparison is (6).
  - Placement: the filing sends this statement to HarmonicMapsDictionary §1.2. It stays here for
    three reasons. Its subject is this roadmap's (energy measures on surfaces built from metric
    differentials), not that section's (Korevaar–Schoen sphere averages on Riemannian domains). It
    rests on the gluing of 1.2, or restates it. And in HarmonicMapsDictionary it would plan (4) and
    (6) a second time, as instances of a theorem in another roadmap.
  - The design either proves (4) and (6) as instances of G4, or keeps the filed concrete proofs and
    derives G4's comparison from the cost calculus. It does not plan both as independent theorems.

## Suppliers

All roadmaps below are on main, so they are earlier in the merge order. Each cited section was read
on main and at every open pull request that changes its roadmap (#6810, #9380, #9486 for
CATZeroSpaces; #2772, #6810, #9131, #9796 for ClassicalArithmeticCompletion; #6810 for
QuasiregularMaps, GeometricMeasureTheory and GeometricCurrents). No pull request renumbers a cited
section (report, "Suppliers").

- **QuasiregularMaps §2.8** (locally Lipschitz maps). It defines "locally Lipschitz in charts" for
  maps between Riemannian manifolds and proves Rademacher's theorem for them.
  - ADDITION to §2.8: the chart calculus for maps from a charted space whose transition maps are
    locally bi-Lipschitz (any structure groupoid of such maps) into a pseudometric space. The
    locus Reg(f) is open. A single chart suffices to test it: c(z) ∈ Reg(f) iff z ∈ Lip(f∘c) on
    dom c. It is preserved and reflected by local homeomorphisms that are locally bi-Lipschitz in
    charts. If the manifold carries a distance for which a covering atlas is locally bi-Lipschitz,
    Reg(f) = Lip(f). A local bound d(g(a), g(b)) ≤ C·d(f(a), f(b)) carries Reg(f) into Reg(g). These
    are the filing's (R1)–(R4).
  - Searched: §2.8 states none of these (its maps go between manifolds and are continuous by
    definition). Tau Ceti has only `LocallyLipschitzOn.comp_extChartAt_symm`, one direction of (R3)
    for a Riemannian distance. Mathlib's `ContDiffAt.exists_lipschitzOnWith` gives the local
    Lipschitz bound for C¹ transitions.
- **GeometricMeasureTheory Layer 1** (metric speed and arclength). The recommended owner of both
  metric-differential additions, in a new section after §1.2 (C3).
  - ADDITION (A1): the metric differential of a map from a real normed space into a metric space at
    a point, in the joint sense of 2.3(a). Facts: σ_x is a continuous seminorm, bounded by K‖v‖
    under a local K-bound; the chain rule with a Fréchet-differentiable inner map; a
    Fréchet-differentiable map into a normed space has σ = ‖Lv‖; and the comparison with
    `TauCeti.metricDerivative`.
  - ADDITION (A2): the metric differentiation theorem. For E finite-dimensional with an additive
    Haar measure, A ⊆ E measurable and f : A → M Lipschitz, at a.e. x ∈ A there is a seminorm τ_x
    with d(f(y), f(z)) − τ_x(y − z) = o(‖y − x‖ + ‖z − x‖) as y, z → x in A.
  - Searched: §1.1 states only the one-dimensional case (the metric derivative of BV curves into
    finite-dimensional normed spaces, and Tau Ceti `TauCeti.metricDerivative`). Neither library
    has a metric differential. Mathlib's `LipschitzOnWith.ae_differentiableWithinAt` is (A2) for
    finite-dimensional normed targets only.
  - The filing names GeometricCurrents G3a for (A1). G3a mentions the metric differential only to
    exclude it from its targets, so GeometricCurrents can cite the GMT section instead.
- **HarmonicMapsDictionary §1.2** (Korevaar–Schoen energy).
  - ADDITION (A3): the infinitesimal parallelogram law. For a map from a real normed space into a
    metric space with the quadrilateral inequality of CATZeroSpaces §1.3, metrically
    differentiable at x, q = σ_x² is a continuous nonnegative quadratic form. On
    finite-dimensional Euclidean sources its trace is basis independent.
  - It needs (A1) from GeometricMeasureTheory, a new supplier edge for HarmonicMapsDictionary. No
    cycle: GeometricMeasureTheory cites nothing of HarmonicMapsDictionary.
  - Searched: §1.2 has directional energies but no quadratic form.
  - §1.2 is also the comparison for 3.6 (half the Korevaar–Schoen density with c₂ = 1/π is the
    circle average of the frame mean; it equals D_f under (Q)). (A4) is not an addition: it is G4
    here.
- **CATZeroSpaces §1.3** (Reshetnyak's quadruple inequality and the quadrilateral
  characterization), cited for (Q) in CAT(0) spaces (Tau Ceti
  `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`) and for the quadrilateral inequality used by
  (A3).
- **BelyiMaps §8.1** (the Riemann-surface carrier), a comparison for C2.
- **ClassicalArithmeticCompletion §2.5** (the Taylor series at 0), a comparison for 5.9 (C5).

Pinned libraries. Every name the filing lists was found at the pin (report, "Library check"):

- Mathlib:
  - charted spaces: `StructureGroupoid`, `contDiffGroupoid`, `HasGroupoid`,
    `OpenPartialHomeomorph`;
  - Lipschitz maps: `LocallyLipschitz`, `ContDiffAt.exists_lipschitzOnWith`,
    `LipschitzOnWith.extend_real`;
  - measures: `MeasurableSet.disjointed`, `MeasureTheory.Measure.restrict_iUnion_apply`,
    `MeasureTheory.Measure.ext_iff_of_iUnion_eq_univ`, `MeasureTheory.withDensity_apply`,
    `MeasureTheory.Measure.real`, `MeasureTheory.integral_eq_lintegral_of_nonneg_ae`;
  - differentiation: `LipschitzWith.ae_differentiableAt`,
    `LipschitzOnWith.ae_differentiableWithinAt`, `IsUnifLocDoublingMeasure.ae_tendsto_average`,
    `Besicovitch.ae_tendsto_rnDeriv`, `Besicovitch.ae_tendsto_measure_inter_div`,
    `MeasureTheory.Measure.eventually_nonempty_inter_smul_of_density_one`, `VitaliFamily.limRatio`,
    `hasDerivAt_integral_of_dominated_loc_of_lip`, `exists_hasDerivAt_eq_slope`;
  - measurability: `aemeasurable_of_tendsto_metrizable_ae`, `AEMeasurable.iSup`;
  - inner products: `InnerProductSpace.ofNorm`;
  - Taylor series: `iteratedDeriv_comp_const_add`, `Filter.EventuallyEq.iteratedDeriv_eq`,
    `PowerSeries.nat_le_order_iff`, `natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero`,
    `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le`.
- Tau Ceti:
  - measures: `TauCeti.exists_disjoint_measurableSet_cover_of_mem_nhds`,
    `IsLocalHomeomorph.measurableSet_image`, `TauCeti.measure_image_eq_of_locally_eq`,
    `TauCeti.existsUnique_restrict_eq`, `TauCeti.lintegral_image_eq_lintegral_enorm_deriv_sq_mul`;
  - curves: `TauCeti.metricDerivative`, `TauCeti.metricDerivative_eq_of_tendsto`;
  - CAT(0) spaces: `TauCeti.IsCATZeroSpace`, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`,
    `TauCeti.IsGeodesicSegment.dist_sq_le`;
  - traces: `LinearMap.sum_norm_apply_sq_eq_sum_norm_apply_sq`,
    `TauCeti.UnitarilyInvariantSeminorm.sq_frobenius_apply`;
  - energies: `TauCeti.mapDirichletEnergyDensity_eq_sum`, `TauCeti.Manifold.dirichletEnergy`.
- Not in the filing, to be cited (C4, C5): see those constraints.

## Consumers

- **SurfaceEnergyAndPathLiftsPartII** (not yet filed). Per the filing it takes 3.6(b), (c), the
  Relation of 3.6 and 4.8(c). It uses them for its flux identity, for identifying its form P(d)
  with an energy, for its orthogonality test and for its bound on doubled disks. It is `part-ii` on
  this roadmap.
- The family parts named in the filing, none filed yet: GermsChannelsAndTheCentralGermPartVI,
  JetInterpolationAndCouplingOnTowersPartII, JetInterpolationAndCouplingOnTowersPartIII,
  JetInterpolationAndCouplingOnTowersPartIV and LocalConditionsAndMatricesAtFinitePrecisionPartIV.
  They take statements of this part. For the Taylor bounds they should cite Tau Ceti (C5).
  DiskSeriesLatticePairsAndLegTwists uses Mathlib's Cauchy estimate directly and is not a consumer.
- The end goal the filing names, LeadingTermsOfLFunctionsOfAbelianVarieties, is not filed.
- Library consumers: roadmaps on energies and harmonic maps from surfaces into metric spaces can
  cite 1.2, 3.6, G1 and G4. HarmonicMapsDictionary is earlier in the order and cannot.

## Sources

| key | work | locators | licence | status |
|---|---|---|---|---|
| OAI26SAC3 | OpenAI, *Synthetic arithmetic cohomology III. Periods, heights and regulators*, OpenAI Math Release preprint, December 25, 2026 edition (openai/math at commit a2bbc6f) | Theorem 12.2 (Jet interpolation on a double cover), p. 89, with Cauchy's inequality in its proof on p. 90; Lemma 15.2 (Paired interpolation), p. 104, with Cauchy's estimate in its proof on the same page. Printed page = page position | Apache-2.0, authors' repository (author-page) | certified; compared only with 5.9 |
| OAI26SAClib | OpenAI, formal library in openai/math, folder lean/OAI/NumberTheory/BirchSwinnertonDyer, same commit | the sixteen files named in the filing, by file and declaration (C8); every filed range checked | Apache-2.0, authors' repository (author-page) | certified; 0 sorry, 0 axiom in the sixteen files |

- Mathlib and Tau Ceti at the pins of the content checkout are cited by declaration and are not
  manifest entries.
- The filing cites no book or paper. Optional: Kirchheim's metric differentiation theorem (Proc.
  Amer. Math. Soc. 121 (1994)) is the classical source of (A2). The sources service could not
  read it (the publisher's landing page refused the request). The filed route proves (A2) from
  Mathlib's Rademacher and density theorems, so nothing rests on it, and it is not requested.
- Korevaar–Schoen (Comm. Anal. Geom. 1 (1993)) is cited by HarmonicMapsDictionary by locator. It is
  a comparison only.

## Risks

- **Carrier translation (medium).**
  - The collection uses its own surface class and patch structure. Mathlib charted spaces with the
    holomorphic groupoid carry the same data (C2), but the translation must be done once, with
    non-Hausdorff spaces allowed.
  - Charges quantify over all second countable surfaces in one universe, so the charge structure
    lives one universe higher, and Suggested.lean must fix the universe carefully.
- **Supplier additions to three roadmaps on main (medium).** QuasiregularMaps §2.8, a new section
  of GeometricMeasureTheory Layer 1, and HarmonicMapsDictionary §1.2 must each accept a unit at
  the package stage.
  - (A2) is a real theorem (Kirchheim's), not a lemma. The filed route (a dense sequence of
    distance functions, Rademacher's theorem and the density theorem for averages) uses only
    Mathlib. It is the longest proof in the family's first layers.
- **Placement disputes (low).** C3 moves (A1) from GeometricCurrents G3a to GeometricMeasureTheory,
  and G4 keeps (A4) here. A reviewer holding to the filed placement is answered by G3a's own scope
  sentence and by the no-duplication principle.
- **Total conventions (low).** The speed's default value and the zero supremum must not leak into
  statements (C6).
- **Layer 5 already owned (low).** §9 must not be replanned (C5). Family filings that cite
  "SurfaceEnergyAndPathLifts §9(b)" are redirected to 5.9 and Tau Ceti.
- **Sources (low).** Both manifest sources are certified and readable. They are machine-written and
  unrefereed, and every statement is restated in the roadmap's own words. No text is missing, and
  no needs-references request is made.
