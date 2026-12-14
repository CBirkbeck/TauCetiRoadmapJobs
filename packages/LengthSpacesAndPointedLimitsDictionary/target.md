Verdict: design
Name: LengthSpacesAndPointedLimitsDictionary
Base: none
Owner: none

## Scope

This is a dictionary roadmap. It defines notions at the generality the cited research papers need. With each definition it states the few elementary facts and examples that show the formal definition is the intended one. It proves no theorem of a paper.

**What it owns.** Six numbered sections in two layers, each with its own *Needs* line so that a consumer can cite it alone.

- **Layer 1, pointed limits and cones.**
  - §1.1 Pointed Gromov–Hausdorff convergence, and the pointed measured (pmGH) convergence of metric measure spaces.
  - §1.2 Rescaled spaces, tangent cones (also along moving base points, and measured) and asymptotic cones.
  - §1.3 The Euclidean cone over a metric space: k-symmetric cones, the metric measure cone, and flat cones.
- **Layer 2, length metrics of nonsmooth and sub-Riemannian structures.**
  - §2.1 Piecewise Riemannian metrics on complexes of simplices, with their intrinsic length pseudometric and its completeness.
  - §2.2 Bracket-generating (Hörmander) families of vector fields.
  - §2.3 Sub-Riemannian structures and the Carnot–Carathéodory distance.

The section numbers are a proposal. The design orders the layers by what the definitions need. §2.2 exists because the "No gaps" rule of the filed text applies: the filed text cites a "planned unit Hörmander condition" in DifferentialGeometry, and no roadmap, pull request, board package or pinned library states that condition. A roadmap-wide grep for "Hörmander condition", "Hörmander's condition" and "bracket-generating" finds only the Mihlin–Hörmander multiplier condition in CriticalDispersiveScattering.

**Changes to the filed scope.**

1. **Sub-Riemannian distance kept.** The sub-Riemannian length metric is named in the filed scope sentence but has no entry in the filed definition list. It is kept as §2.3. Mohsen's main theorem (Theorem A, which computes the tangent cones of (M, d_CC) along moving base points) cannot be stated without the Carnot–Carathéodory distance of a Hörmander family. Its generality is that of Agrachev–Barilari–Boscain, Definition 3.2: a Euclidean vector bundle with a bundle map to TM, whose rank may vary. A constant-rank distribution is too narrow for Mohsen's non-equiregular setting.
2. **"Uniformly Euclidean L∞ metrics" deferred.** These are also named in the filed scope sentence, but:
   - no filed definition entry covers them, and the "why" paragraph counts four definitions;
   - none of the ten cited papers uses them (each paper was searched);
   - Deruelle–Schulze–Simon work with metric spaces d₀ that are locally bi-Lipschitz to Euclidean space and satisfy a Reifenberg condition on tangent cones (their condition (1.3) and Theorem 1.2), not with measurable metric tensors;
   - Lee–Naber–Neumayer (Definition 2.2) define rectifiable Riemannian spaces, a different notion.

   With no paper to fix their generality, these metrics are left to a later Part II. Its supplier would be SmoothBundlesConnections B2.2 (fibre metrics) together with a symmetric-tensor-field unit, which also exists nowhere yet.
3. **Uniqueness of pointed limits stated.** Uniqueness up to pointed isometry of pointed limits among proper spaces is stated in §1.1 as an elementary fact, although the filed scope lists "uniqueness of limits" as left out. Without it, "the tangent cone is unique" and the filed tangent-cone Checks 1 and 3 have no content. The filed tangent-cone entry already relies on it: it says that convergence of the rescalings as t → 0⁺ makes the tangent cone unique. It is a textbook fact, not a research result.
4. **Bridson's theorem not stated.** Bridson's theorem (an M_κ-polyhedral complex with finitely many isometry types of cells is a complete geodesic space; Bridson–Haefliger Theorem I.7.50 as cited by Lafont–Ruffoni §2.1.4) is a research theorem about the M_κ complexes that PolyhedralAndCubicalComplexesDictionary owns. §2.1 records it only as background. The completeness facts kept are elementary (finite complexes) together with non-examples.

**Already owned elsewhere, cited and not redefined.**

- Length spaces, geodesic spaces and the length metric induced on a subset: Tau Ceti `TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSpace` and `TauCeti.intrinsicEDist` (delivered under Completed/HopfRinow Layer 4, "Metric length-space API"). Dong–Song's induced length metric on M ∖ Z (Theorem 1.3) is `intrinsicEDist` on a subtype.
- Correspondences and distortion: TopologicalDataAnalysis 5.4, Tau Ceti `TauCeti.IsCorrespondence` and `TauCeti.distortion`.
- Metric couplings as common ambient spaces: Tau Ceti `TauCeti.IsMetricCoupling`, used in GromovHausdorffProkhorov 1.2 and related to correspondences in 1.4.
- Compact (measured) Gromov–Hausdorff and Gromov–Hausdorff–Prokhorov spaces: Mathlib `GromovHausdorff.GHSpace` and GromovHausdorffProkhorov. That roadmap's "Scope and ownership" excludes noncompact spaces and the pointed GHP distance of locally finite measures, which is what makes §1.1 unowned.
- Metric measure spaces with a reference measure finite on bounded sets: OptimalTransport 14.1, Tau Ceti `TauCeti.MetricMeasureSpace`.
- Riemannian distance: Mathlib `Manifold.riemannianEDist`, with the conventions of Completed/HopfRinow Layer 0. Székelyhidi's metric completion of the regular locus (his equation (3)) is this distance on an open submanifold, followed by Mathlib's completion.
- M_κ cells, M_κ-polyhedral complexes with their length pseudometric, complexes of simplices, cube complexes and links: PolyhedralAndCubicalComplexesDictionary (board target #34082, not yet designed).
- The smooth warped cone metric dr² + r²g: Tau Ceti `Bundle.ContMDiffRiemannianMetric.cone`. This is a narrower, smooth form that §1.3 compares with.

**Left out.** Gromov's compactness theorem; the Polish structure of pointed classes, including the pointed GHP metric of Abraham–Delmas–Hoscheit for locally finite measures; Chow–Rashevskii (Agrachev–Barilari–Boscain Theorem 3.31) and the ball-box theorem; the Mitchell–Bellaïche–Mohsen tangent cone theorem; "volume cone implies metric cone"; curvature-dimension and RCD theory (OptimalTransport Layer 14); the pointed measured Gromov convergence (pmG) of Gigli–Mondino–Savaré Definition 3.16, which OptimalTransport 14.5 uses through its theorems; the measured Gromov–Hausdorff convergence on supports (OptimalTransport §15.6), which §1.1 only contrasts; smooth Cheeger–Gromov convergence (SingularRicciFlows, Conventions 4); CAT(κ) theory (CATZeroSpaces).

## Final targets

All six are definitions with their elementary facts and Checks. Locators are to the versions read, listed in `sources.toml`.

**T1 (§1.1) Pointed Gromov–Hausdorff convergence.**

- **Definition.** Let (X_i, p_i) be pointed metric spaces and (X, p) a pointed proper metric space. Then (X_i, p_i) → (X, p) means: for all R, ε > 0, for all large i, there is a map f_i from the closed R-ball about p_i to X such that
  - f_i(p_i) = p;
  - the distortion of f_i is < ε (TopologicalDataAnalysis 5.4's `distortion` of its graph);
  - the ε-neighbourhood of its image contains the closed (R − ε)-ball about p.

  This is Burago–Burago–Ivanov Definition 8.1.1, as adapted in Gigli–Mondino–Savaré Definition 3.24. The approximating spaces need not be proper.
- **Equivalent forms.** Each is stated with its hypotheses and proved here:
  - (a) Metric couplings, the common-space formulation of the filed text. For large i there is a `TauCeti.IsMetricCoupling` f of X_i and X with f(p_i, p) < ε, every point of the R-ball about p_i within cross distance ε of X, and every point of the R-ball about p within ε of X_i. Metric couplings live on X_i ⊕ X, so no universe of common spaces is quantified over.
  - (b) Correspondences of distortion < ε between subsets containing the R-balls, contained in the (R + 2ε)-balls, and pairing the base points.
  - (c) For pointed proper length spaces, Gromov–Hausdorff convergence of the closed D-balls for every D (Dong–Song §2.3).
- **The explicit distance.** The pointed distance of Sun–Zhang Definition 2.1, with values in [0, 1/2], with the implication(s) between its convergence and T1 that the design proves.
- **Uniqueness.** Two proper pointed limits of one sequence are isometric by an isometry matching base points.
- **pmGH convergence.**
  - Pointed metric measure spaces as in Gigli–Mondino–Savaré (3.1a,b): complete separable, a nonzero measure finite on bounded sets (Tau Ceti `MetricMeasureSpace`), and a base point in the support. Proper for pmGH (Gigli–Mondino–Savaré Remark 3.27).
  - Convergence: the maps of T1 are Borel, and the push-forwards of the restrictions of m_i to the R-balls converge weakly to the restriction of m for almost every R (Gigli–Mondino–Savaré Definition 3.24).
  - Equivalent form: one sequence of Borel maps with ∫ φ∘f_i dm_i → ∫ φ dm for bounded continuous φ with bounded support (Proposition 3.28).

  In the common-space form, "weak convergence" must be tested on functions with bounded support, because the measures are infinite in general.
- **Checks.**
  1. The filed Check 1. Compact spaces of uniformly bounded diameter: pointed convergence implies convergence in Mathlib's `GromovHausdorff.GHSpace`.
  2. The filed Check 2. Round n-spheres of radius R pointed at a pole converge to (ℝⁿ, 0). This holds with either the chordal metric of Mathlib's `Metric.sphere` or the intrinsic metric.
  3. The filed Check 3. ([−i, i], 0) → (ℝ, 0), while ([−i, i], i) → ([0, ∞), 0).
  4. ([−i, i], 0, Lebesgue) → (ℝ, 0, Lebesgue) in pmGH. On the constant carrier [0, 1] with base point 0, the measures Leb/i + (1 − 1/i)δ₀ converge pmGH to δ₀. The whole carriers enter the convergence, not only the supports (Gigli–Mondino–Savaré Remark 3.25), so the limit measure need not have full support. Contrast with the support quotient of OptimalTransport §15.6.
  5. Form (c) fails without the length hypothesis; T2 Check 4 is a counterexample.
- **Used by** Bruè–Pigati–Semola Theorems 1.1, 1.4, 1.6; Sun–Zhang Definition 2.1 and Theorem 1.2; Mohsen Theorem A; Székelyhidi Theorem 36; Deruelle–Schulze–Simon (1.3); Chen–Viaclovsky–Zhang Theorem 1.13; Dong–Song Theorem 1.3; Li–Wang Theorem 1.3.

**T2 (§1.2) Rescalings, tangent cones and asymptotic cones.**

- **Rescaled space.** For λ > 0, the space (X, λd) is a type synonym with the scaled metric. No pinned library has one for noncompact spaces; GromovHausdorffProkhorov 3.7 scales compact classes only. Its basic facts: it is proper iff X is, and the identity is a dilation with ratio λ (Mathlib `Dilation`).
- **Tangent cone.** A tangent cone of a metric space X at x is a proper pointed space (Y, y) with (X, t_n⁻¹d, x) → (Y, y) in the sense of T1, for some t_n → 0⁺ (Mohsen, introduction, after Gromov; Sun–Zhang §2.1).
- **Variants.**
  - Along base points x_n → x, as in Mohsen Theorem A.
  - Measured tangent cones of a metric measure space, in the pmGH sense. The rescaled measures are normalised by m(B_{t_n}(x))⁻¹ or by t_n^{−N}.
  - Asymptotic cones: t_n → ∞, for which convergence and the limit do not depend on the base point (Sun–Zhang §2.1, Lemma 2.3 and the remark before it).
- **Uniqueness.** "X has a unique tangent cone at x" means that all tangent cones at x are pointed-isometric.
- **Checks.** These are the filed Checks 1–4, plus two more.
  1. A smooth Riemannian n-manifold has the unique tangent cone (T_xM, g_x) ≅ ℝⁿ at every point. This uses Mathlib's `IsRiemannianManifold` and the chart comparisons in `Mathlib/Geometry/Manifold/Riemannian/Basic.lean`, and needs T1 uniqueness.
  2. At an interior point of [0, 1] the tangent cone is ℝ; at 0 it is [0, ∞).
  3. A finite-dimensional normed space, or a proper space with surjective dilations δ_λ fixing x and scaling d by λ, is a tangent cone of itself at x along every sequence, hence its unique one (by T1 uniqueness).
  4. X = {0} ∪ {2^(−2^j) : j ≥ 1} with t_j = 2^(−2^j)/(1 + 1/j). The rescalings converge to {0, 1}, while their closed unit balls converge to {0}, not to the unit ball {0, 1} of the limit. This is why T1 uses R − ε and R + 2ε margins.
  5. The asymptotic cone of a compact space is a point.
  6. The asymptotic cone of ℤ ⊂ ℝ is ℝ, at every base point.
- **Used by** Bruè–Pigati–Semola (1.3); Sun–Zhang Lemmas 2.2–2.3; Mohsen Theorem A; Székelyhidi Theorem 36; Deruelle–Schulze–Simon (1.3); Li–Wang (asymptotic metric cones, introduction).

**T3 (§1.3) The Euclidean cone over a metric space.**

- **Definition.** For a metric space (Z, d_Z), C(Z) is [0, ∞) × Z with {0} × Z collapsed to the vertex o, and

  d((r, z), (s, w))² = r² + s² − 2rs·cos(min(π, d_Z(z, w)))

  (Ketterer, introduction and Definition 5.1 with K = 0; Burago–Burago–Ivanov Chapter 3, as cited by Bruè–Pigati–Semola §3.2). The first fact stated is that this is a metric on the quotient. Its triangle inequality is a real proof by planar comparison.
- **Cross-section.** It sits at radius 1 with the distance 2 sin(min(π, d_Z)/2), not d_Z. Burago–Burago–Ivanov Theorem 3.6.17, as cited in Ketterer Remark 5.2: C(Z) is a length space iff Z is a length space at distances < π.
- **k-symmetric cones.** ℝ^k × C(Z), as in Bruè–Pigati–Semola Theorem 1.4, carries the ℓ² product metric, which is Mathlib's `WithLp 2 (_ × _)`. Mathlib's plain product metric is the sup metric, and is wrong here.
- **Metric measure cone.** For (Z, d_Z, m_Z), the measure on C(Z) is r^{N−1}dr ⊗ m_Z. Ketterer's (0, N)-cone writes r^N dr ⊗ m_F, so his N is ours minus one; the design fixes one convention and states the conversion.
- **Flat cones and singular set.** The singular set of a cone is the set of points with no neighbourhood isometric to a Euclidean ball. C(Z) is flat when it is locally Euclidean off that set. Examples: ℝⁿ/Γ for finite Γ ⊂ O(n), the cone of angle 2πβ, and the half-line (Sun–Zhang Theorem 1.2 and Example 3.12).
- **Checks.**
  1. The filed Check 1, with the stated metric. The cone over the unit sphere S^{n−1} is ℝⁿ when the sphere carries its angle metric, arccos⟨u, v⟩, which is the intrinsic metric (`TauCeti.intrinsicEDist` of the chordal sphere). With Mathlib's chordal metric on `Metric.sphere` it is not ℝⁿ. With the sphere's surface measure, the cone measure is Lebesgue measure. This uses Mathlib's `MeasureTheory.Measure.toSphere`, `homeomorphUnitSphereProd` and `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`.
  2. The cone over a point is [0, ∞), and C(∅) is the vertex alone.
  3. For β = 1/k, the cone over a circle of length 2πβ is ℝ²/(ℤ/k).
  4. The filed Check 3. Two points at distance π, or at distance 4, both give the line.
  5. The filed Check 4. (r, z) ↦ (λr, z) scales distances by λ, so C(Z) is its own tangent cone at o, by T2 Check 3 when C(Z) is proper.
  6. Agreement off the vertex with Tau Ceti's smooth cone metric `Bundle.ContMDiffRiemannianMetric.cone`, for a smooth Riemannian Z with its Riemannian distance. The design keeps this or narrows it to Z = S^{n−1}.
- **Used by** Bruè–Pigati–Semola (notation C(Z), Theorems 1.4 and 1.6); Sun–Zhang Theorem 1.2; Deruelle–Schulze–Simon (initial metric cones, Theorem 1.3).

**T4 (§2.1) Piecewise Riemannian metrics on complexes of simplices.**

- **Carrier.** A complex of simplices K, in the sense of PolyhedralAndCubicalComplexesDictionary's unit "Complex of simplices", with no local finiteness, and its realization |K|. Each closed simplex carries a Riemannian metric smooth up to its boundary on the tangent space of its affine span. Face maps restrict each metric to the metric of the face.
- **Length and distance.** The length of a path that is a finite concatenation of C¹ paths, each in one closed simplex, is the sum of the Riemannian lengths of its pieces. This agrees with the piecewise-C¹ convention of Completed/HopfRinow Layer 0. The intrinsic distance d : |K| × |K| → [0, ∞] is the infimum of lengths.
- **Elementary facts.** d is an extended pseudometric. It is ∞ exactly between different path components. "Complete" means completeness of this extended pseudometric uniform space.
- **The M_κ case.** When every simplex is isometric to a geodesic simplex of M_κ, d agrees with PolyhedralAndCubicalComplexesDictionary's length pseudometric. That roadmap owns the M_κ notion, as used in Lafont–Ruffoni §2.1.4; this roadmap states the general one and says so.
- **Checks.** Filed Checks 1–4, plus three more.
  1. The boundary of the unit square has opposite corners at distance 2.
  2. A Euclidean triangulation of a convex polygon recovers its Euclidean distance.
  3. On a finite complex any two piecewise Riemannian metrics give bi-Lipschitz equivalent distances. This is why Berdnikov–Guth–Manin Theorem B can say "any" metric. Their §3.3 counts simplexwise Riemannian metrics as nearly Euclidean CW complexes (Proposition 3.5).
  4. Two isolated vertices are at distance ∞.
  5. Two vertices joined by infinitely many edges of lengths 1/n are distinct points at distance 0, so d is only a pseudometric.
  6. A ray of edges of lengths 2^{−n} gives a metric that is not complete.
  7. A finite complex is complete.
- **Lean.** README target only, until PolyhedralAndCubicalComplexesDictionary supplies complexes of simplices.

**T5 (§2.2) Bracket-generating families of vector fields.**

- **Definition.** For a family F of smooth vector fields on a smooth manifold M, Lie(F) is the span of all iterated brackets, using Mathlib's `VectorField.mlieBracket`. F is bracket-generating (satisfies Hörmander's condition) at q when the values at q of Lie(F) span T_qM. Its step at q is the least bracket length that suffices (Agrachev–Barilari–Boscain Definition 3.1).
- **Checks.**
  1. The Heisenberg fields ∂_x − (y/2)∂_z and ∂_y + (x/2)∂_z have bracket ∂_z, so step 2.
  2. For ∂_x and x^k ∂_y on ℝ², the step is k + 1 on {x = 0} and 1 elsewhere. The step need not be bounded on M (remark after Definition 3.1).
  3. A constant-rank distribution of rank < dim M that is involutive (Tau Ceti `IsInvolutiveDistribution`) is not bracket-generating.
  4. ∂_x and φ(x)∂_y, with φ flat at 0 and vanishing on x ≤ 0, are not bracket-generating (Exercise 3.38).

**T6 (§2.3) Sub-Riemannian structures and the Carnot–Carathéodory distance.**

- **Structure.** A smooth vector bundle U → M with a smooth fibre inner product (Mathlib `Bundle.ContMDiffRiemannianMetric`; SmoothBundlesConnections B2.2 for fibre-metric conventions) and a smooth bundle morphism f : U → TM (Agrachev–Barilari–Boscain Definition 3.2). It is sub-Riemannian when the horizontal fields f∘σ are bracket-generating (T5). The rank of f(U_q) may vary (Definition 3.3).
- **Free structures.** U = M × ℝ^d with f(q, u) = Σ u_i X_i(q): the setting of Mohsen's introduction and Theorem A.
- **Admissible curves and length.** A curve is admissible when it is Lipschitz with a measurable, essentially bounded control u(t) ∈ U_{γ(t)} such that γ̇ = f(γ, u) almost everywhere (Definition 3.4). The absolutely continuous version used in Mohsen §8 gives the same distance: Agrachev–Barilari–Boscain §3.6, Definition 3.69, with Lemmas 3.70–3.71 (invariance under reparametrization). OptimalTransport 8.1 supplies absolutely continuous curves. The norm of v ∈ f(U_q) is the least |u| with f(q, u) = v: the quotient norm of Definition 3.8 and of Mohsen §8. Length is defined in Definition 3.14.
- **Distance.** d_CC is the infimum of lengths (Definition 3.30), defined for every (U, f), bracket-generating or not (§3.2.2).
- **Elementary facts.** d_CC is an extended metric: positivity off the diagonal follows from a local comparison with any Riemannian metric, without bracket generation. Completeness is completeness of this extended metric. Finiteness and the manifold topology are Chow–Rashevskii (Theorem 3.31), not stated.
- **Checks.**
  1. If f is fibrewise surjective with U = TM, then d_CC is Mathlib's `Manifold.riemannianEDist`. This is a Lipschitz-versus-C¹ comparison, extending Completed/HopfRinow Layer 0.
  2. On the Heisenberg group, d_CC((0,0,0), (a, b, c)) ≥ √(a² + b²). Moreover, d_CC is left-invariant and the dilations (x, y, z) ↦ (λx, λy, λ²z) scale it by λ. With Chow–Rashevskii this would make it its own tangent cone (T2 Check 3); that conclusion is a remark only.
  3. ∂_x, ∂_y on ℝ³: d_CC = ∞ between points with different z.
  4. Grushin plane (∂_x, x∂_y): the norm of ∂_y is 1/|x| off {x = 0}, and ∂_y is not horizontal on {x = 0}.
  5. The structure of Exercise 3.38 is not bracket-generating, yet d_CC is finite there, and discontinuous. Hörmander's condition is sufficient, not necessary.

**Lean.** T1, T2, T3, T5 and T6 (at least the free form) can be expressed against the pins:

- Mathlib: `ProperSpace`, `Isometry`, `Dilation`, `WithLp`, `MeasureTheory.Measure`, `VectorField.mlieBracket`, vector bundles with `Bundle.ContMDiffRiemannianMetric`, `Manifold.riemannianEDist`;
- Tau Ceti: `IsMetricCoupling`, `IsCorrespondence`, `distortion`, `MetricMeasureSpace`, `IsLengthSpace`, `intrinsicEDist`.

`Suggested.lean` declares these definitions and the short Checks. T4 is a README target only.

## Suppliers

On main, all earlier than this roadmap:

- **Mathlib.**
  - Gromov–Hausdorff and metric-space API: `GromovHausdorff.GHSpace`, `ghDist`, `Metric.hausdorffDist`, `ProperSpace`, `Isometry`, `Dilation`, `WithLp 2` products.
  - Measure and sphere: measures, `Measure.toSphere`, `homeomorphUnitSphereProd`.
  - Riemannian: `Manifold.pathELength`, `Manifold.riemannianEDist`, `IsRiemannianManifold`.
  - Vector fields and bundles: `VectorField.mlieBracket`, vector bundles and `Bundle.ContMDiffRiemannianMetric`.
- **Tau Ceti.**
  - Length spaces: `TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSpace`, `TauCeti.intrinsicEDist` (`TauCeti/Topology/MetricSpace/Length.lean`, `Intrinsic/Basic.lean`).
  - Correspondences: `TauCeti.IsCorrespondence`, `TauCeti.distortion`, `TauCeti.ghDist_eq_iInf_distortion`.
  - Couplings and measures: `TauCeti.IsMetricCoupling`, `TauCeti.MetricMeasureSpace`.
  - Smooth cone: `Bundle.ContMDiffRiemannianMetric.cone`.
  - Distributions: `TauCeti.IsInvolutiveDistribution`, `TauCeti.IsContMDiffDistribution`.
- **GromovHausdorffProkhorov** 1.2 (metric couplings as common spaces), 1.4 (correspondences and couplings), 6.1 (comparison with Gromov–Hausdorff); its "Scope and ownership" fixes the boundary with §1.1.
- **TopologicalDataAnalysis** 5.4 (correspondences, distortion, `ghDist_eq_iInf_distortion`).
- **OptimalTransport** 8.1 (absolutely continuous curves in metric spaces) and 14.1 (reference measure, Tau Ceti `MetricMeasureSpace`).
- **Completed/HopfRinow** Layer 0 (Riemannian distance, piecewise-C¹ comparison, restriction to open submanifolds) and Layer 4 (metric length-space API).
- **DifferentialGeometry** Layer 4 (distributions, involutivity) and Layer 12 (Riemannian metrics).
- **SmoothBundlesConnections** B2.2 (fibre metrics), for the Euclidean bundle of §2.3.

On the board, and required earlier in the merge order:

- **PolyhedralAndCubicalComplexesDictionary** (target #34082, not yet designed), for §2.1: the units "Complex of simplices", "Polyhedral complex" (M_κ, with its length pseudometric) and "Convex polyhedral cell". GeometricTopology §11.1 reaches §2.1 through it.

## Consumers

- **HyperkahlerAndQuaternionKahlerGeometry**, named by the filed text as the user of the Euclidean cone. It exists nowhere yet: not on main, not in an open pull request, not on the board.
- **Later roadmaps on the papers' subjects**:
  - noncollapsed Ricci limits and RCD structure (Bruè–Pigati–Semola; Székelyhidi; Deruelle–Schulze–Simon);
  - gravitational instantons and hyperkähler collapse (Sun–Zhang; Chen–Viaclovsky–Zhang);
  - scalar-curvature stability (Dong–Song);
  - Kähler–Ricci shrinkers (Li–Wang);
  - sub-Riemannian geometry (Mohsen);
  - quantitative homotopy theory (Berdnikov–Guth–Manin).
- **Comparisons only, no supply edge:** GromovHausdorffProkhorov (compact measured classes); OptimalTransport §15.6 (measured GH on supports) and 14.5 (pmG).
- **A later CATZeroSpaces Part II** (Berestovskii's cone theorem) would consume §1.3.

## Sources

The full records are in `sources.toml`. Read legally:

| Key | Work | Licence class | Used for |
| --- | --- | --- | --- |
| gms-convergence | Gigli–Mondino–Savaré, arXiv:1311.4907 v1 | open-repository | (3.1a,b), Def. 3.24, Rem. 3.25/3.27/3.29, Prop. 3.28: T1 |
| sun-zhang-collapsing | Sun–Zhang, Acta 2024, arXiv:2108.12991 v2 | open-repository | Def. 2.1, §2.1, Lemmas 2.2–2.3, Thm 1.2, Ex. 3.12: T1–T3 |
| dong-song-pmt | Dong–Song, Invent. 2025, arXiv:2302.07414 | open-repository | Thm 1.3, §2.3: T1 |
| mohsen-tangent-groupoid | Mohsen, Duke 2024, arXiv:2212.01652 v2 | open-repository | intro, Thm A, §8, Thm 8.1: T2, T6 |
| bps-noncollapsed | Bruè–Pigati–Semola, Duke 2026, arXiv:2405.03839 v1 | open-repository | (1.3), Thms 1.1/1.4/1.6, §2–3.2: T1–T3 |
| szekelyhidi-kerd | Székelyhidi, FMP 2025, arXiv:2408.10747 v2 | open-repository | (3), Thms 4 and 36: T1, T2, Scope |
| dss-ricci-pinched | Deruelle–Schulze–Simon, Duke 2025, arXiv:2203.15313 v2 | open-repository | (1.3), Thms 1.2–1.3: T2, T3, Scope |
| cvz-torelli | Chen–Viaclovsky–Zhang, Duke 2024, arXiv:2112.07504 v2 | open-repository | Thm 1.13: T1 |
| li-wang-shrinkers | Li–Wang, Acta 2026, arXiv:2301.09784 | open-repository | Thm 1.3, intro: T1, T2 |
| bgm-degrees | Berdnikov–Guth–Manin, FMP 2024, arXiv:2207.12347 (OCR) | open-repository | Thm B, §3.3, Prop. 3.5: T4 |
| lafont-ruffoni | Lafont–Ruffoni, Invent. 2024, arXiv:2206.03620 | open-repository | §2.1.4: T4, Scope |
| ketterer-cones | Ketterer, arXiv:1311.1307 v3 | open-repository | intro, Def. 5.1, Rem. 5.2: T3 |
| abb-subriemannian | Agrachev–Barilari–Boscain, draft of 6 Feb 2019 | author-page | Defs 3.1–3.4, 3.8, 3.14, 3.30, Thm 3.31, §§3.2.2, 3.6: T5, T6 |
| lnn-dp-convergence | Lee–Naber–Neumayer, arXiv:2010.15663 v2 | open-repository | Def. 2.2: Scope (L∞ deferral) |

Not read; recorded `uncertified`, with locators only where an open source above cites them:

- Burago–Burago–Ivanov, *A Course in Metric Geometry* (AMS GSM 33; www.ams.org refused the service). Locators: Definition 8.1.1, via Gigli–Mondino–Savaré Definition 3.24; Chapter 3, via Bruè–Pigati–Semola §3.2; Theorem 3.6.17, via Ketterer Remark 5.2.
- Bridson–Haefliger, *Metric Spaces of Non-Positive Curvature* (Springer, paywalled). Locators: Chapter I.7 and Theorem I.7.50, via Lafont–Ruffoni §2.1.4.

No text is requested: every definition has an open source.

Numbering was read from the arXiv versions and from the authors' draft of Agrachev–Barilari–Boscain. The design checks it against the published versions it cites, or cites the version read.

## Risks

- **Undesigned supplier and a possible cycle.** §2.1 depends on PolyhedralAndCubicalComplexesDictionary, which is not designed. It must precede this roadmap in the merge order. It must not consume §1.3: the cone over a link would close a cycle. If that design stalls, state §2.1 on the simplicial complexes of GeometricTopology §11.1 and leave complexes of simplices to a Part II.
- **Two changes to the filed scope.** Stating uniqueness of pointed limits, and deferring L∞ metrics, both depart from the filed text. Reviewers should see the reasons given in Scope.
- **Chow dependence.** Any Check that needs d_CC to be a finite metric inducing the manifold topology depends on Chow–Rashevskii, which is left out; T6 Check 2 is the example. Such Checks must stay Chow-free, or become remarks.
- **Library traps.**
  - Mathlib's product metric is the sup metric, so ℝ^k × C(Z) needs `WithLp 2`.
  - Mathlib's sphere carries the chordal metric, so T3 Check 1 needs the angle metric.
  - pmGH weak convergence must use test functions with bounded support.
- **Real proofs inside definitions.** The cone metric's triangle inequality and the rescaled metric's axioms are real proofs inside definitions. `Suggested.lean` must not hide data behind `sorry`. The design may define the cone distance as a function, prove or `sorry` its metric axioms as theorems, and build the quotient metric from them.
- **Unchecked numbering.** Burago–Burago–Ivanov and Bridson–Haefliger were not read. Numbering from the arXiv versions and from the Agrachev–Barilari–Boscain draft was not checked against the published versions. If the design wants Burago–Burago–Ivanov's §8.2 numbering for tangent and asymptotic cones, it must request that text.
